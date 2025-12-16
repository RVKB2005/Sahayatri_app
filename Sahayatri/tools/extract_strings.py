#!/usr/bin/env python3
"""
String Extractor for Flutter/Dart i18n
Scans .dart files and extracts hardcoded UI strings for translation.
"""

import re
import json
import sys
from pathlib import Path
from collections import defaultdict
import hashlib

# Configuration - use script directory as base
SCRIPT_DIR = Path(__file__).parent.resolve()
PROJECT_DIR = SCRIPT_DIR.parent
SRC_DIR = PROJECT_DIR / 'lib'
OUTPUT_JSON = PROJECT_DIR / 'assets' / 'translations' / 'extracted_strings.json'
OUTPUT_REPORT = PROJECT_DIR / 'assets' / 'translations' / 'extraction_report.md'

# Patterns to find hardcoded strings
PATTERNS = [
    # Text widget with string literal
    (r"Text\s*\(\s*'([^'\\]*(?:\\.[^'\\]*)*)'\s*[,\)]", 'Text'),
    (r'Text\s*\(\s*"([^"\\]*(?:\\.[^"\\]*)*)"\s*[,\)]', 'Text'),
    
    # const Text
    (r"const\s+Text\s*\(\s*'([^'\\]*(?:\\.[^'\\]*)*)'\s*[,\)]", 'const Text'),
    (r'const\s+Text\s*\(\s*"([^"\\]*(?:\\.[^"\\]*)*)"\s*[,\)]', 'const Text'),
    
    # SnackBar content
    (r"SnackBar\s*\([^)]*content:\s*(?:const\s+)?Text\s*\(\s*'([^'\\]*(?:\\.[^'\\]*)*)'\s*[,\)]", 'SnackBar'),
    (r'SnackBar\s*\([^)]*content:\s*(?:const\s+)?Text\s*\(\s*"([^"\\]*(?:\\.[^"\\]*)*)"\s*[,\)]', 'SnackBar'),
    
    # AlertDialog title/content
    (r"AlertDialog\s*\([^)]*title:\s*(?:const\s+)?Text\s*\(\s*'([^'\\]*(?:\\.[^'\\]*)*)'\s*[,\)]", 'AlertDialog title'),
    (r'AlertDialog\s*\([^)]*title:\s*(?:const\s+)?Text\s*\(\s*"([^"\\]*(?:\\.[^"\\]*)*)"\s*[,\)]', 'AlertDialog title'),
    
    # AppBar title
    (r"AppBar\s*\([^)]*title:\s*(?:const\s+)?Text\s*\(\s*'([^'\\]*(?:\\.[^'\\]*)*)'\s*[,\)]", 'AppBar title'),
    (r'AppBar\s*\([^)]*title:\s*(?:const\s+)?Text\s*\(\s*"([^"\\]*(?:\\.[^"\\]*)*)"\s*[,\)]', 'AppBar title'),
    
    # Button child Text
    (r"(?:TextButton|ElevatedButton|OutlinedButton|FlatButton)\s*\([^)]*child:\s*(?:const\s+)?Text\s*\(\s*'([^'\\]*(?:\\.[^'\\]*)*)'\s*[,\)]", 'Button'),
    (r'(?:TextButton|ElevatedButton|OutlinedButton|FlatButton)\s*\([^)]*child:\s*(?:const\s+)?Text\s*\(\s*"([^"\\]*(?:\\.[^"\\]*)*)"\s*[,\)]', 'Button'),
    
    # ListTile title
    (r"ListTile\s*\([^)]*title:\s*(?:const\s+)?Text\s*\(\s*'([^'\\]*(?:\\.[^'\\]*)*)'\s*[,\)]", 'ListTile title'),
    (r'ListTile\s*\([^)]*title:\s*(?:const\s+)?Text\s*\(\s*"([^"\\]*(?:\\.[^"\\]*)*)"\s*[,\)]', 'ListTile title'),
    
    # Step title
    (r"Step\s*\([^)]*title:\s*(?:const\s+)?Text\s*\(\s*'([^'\\]*(?:\\.[^'\\]*)*)'\s*[,\)]", 'Step title'),
    (r'Step\s*\([^)]*title:\s*(?:const\s+)?Text\s*\(\s*"([^"\\]*(?:\\.[^"\\]*)*)"\s*[,\)]', 'Step title'),
    
    # hint/label text
    (r"hintText:\s*'([^'\\]*(?:\\.[^'\\]*)*)'", 'hintText'),
    (r'hintText:\s*"([^"\\]*(?:\\.[^"\\]*)*)"', 'hintText'),
    (r"labelText:\s*'([^'\\]*(?:\\.[^'\\]*)*)'", 'labelText'),
    (r'labelText:\s*"([^"\\]*(?:\\.[^"\\]*)*)"', 'labelText'),
    
    # tooltip
    (r"tooltip:\s*'([^'\\]*(?:\\.[^'\\]*)*)'", 'tooltip'),
    (r'tooltip:\s*"([^"\\]*(?:\\.[^"\\]*)*)"', 'tooltip'),
]

# Strings to skip (technical, not user-facing)
SKIP_PATTERNS = [
    r'^[\d\s\.\-\+\*\/\%\$\#\@\!\&\|\^\~\`]+$',  # Numbers/symbols only
    r'^[a-z_]+$',  # snake_case identifiers
    r'^[A-Z_]+$',  # CONSTANT_CASE
    r'^\s*$',  # Empty/whitespace
    r'^https?://',  # URLs
    r'^assets/',  # Asset paths
    r'^\d+\.\d+\.\d+',  # Version numbers
    r'^[a-zA-Z0-9_]+\.[a-zA-Z0-9_]+',  # Dotted identifiers
    r'^[\{\}\[\]\(\)]',  # JSON/code brackets
    r'^\\n$',  # Just newline
    r'^\$',  # Variable interpolation start
]

def should_skip(text):
    """Check if string should be skipped"""
    if len(text.strip()) < 2:
        return True
    for pattern in SKIP_PATTERNS:
        if re.match(pattern, text):
            return True
    return False

def make_key(text, category='misc'):
    """Generate a translation key from text"""
    # Clean and normalize
    clean = re.sub(r'[^a-zA-Z0-9\s]', '', text).strip().lower()
    words = clean.split()[:5]  # Max 5 words
    base = '_'.join(words) if words else 'text'
    
    # Add short hash for uniqueness
    h = hashlib.md5(text.encode('utf-8')).hexdigest()[:4]
    return f"{base}_{h}"

def extract_strings():
    """Extract all hardcoded strings from Dart files"""
    results = defaultdict(list)  # text -> list of {file, line, context}
    
    dart_files = list(SRC_DIR.rglob('*.dart'))
    print(f"Scanning {len(dart_files)} Dart files...")
    
    for filepath in dart_files:
        try:
            content = filepath.read_text(encoding='utf-8')
            lines = content.split('\n')
            
            # Get relative path for reporting
            rel_path = str(filepath.relative_to(SRC_DIR.parent))
            
            for pattern, context_type in PATTERNS:
                for match in re.finditer(pattern, content, re.MULTILINE | re.DOTALL):
                    text = match.group(1)
                    
                    # Skip if matches skip patterns
                    if should_skip(text):
                        continue
                    
                    # Find line number
                    start_pos = match.start()
                    line_num = content[:start_pos].count('\n') + 1
                    
                    results[text].append({
                        'file': rel_path,
                        'line': line_num,
                        'context': context_type,
                        'match': match.group(0)[:100]  # First 100 chars of match
                    })
        except Exception as e:
            print(f"Error processing {filepath}: {e}")
    
    return results

def categorize_string(text, locations):
    """Try to categorize string based on file location"""
    files = [loc['file'] for loc in locations]
    
    # Check file paths for category hints
    if any('login' in f.lower() for f in files):
        return 'login'
    if any('home' in f.lower() for f in files):
        return 'home'
    if any('profile' in f.lower() for f in files):
        return 'profile'
    if any('emergency' in f.lower() for f in files):
        return 'emergency'
    if any('map' in f.lower() for f in files):
        return 'map'
    if any('explore' in f.lower() for f in files):
        return 'explore'
    if any('dashboard' in f.lower() for f in files):
        return 'dashboard'
    if any('guide' in f.lower() for f in files):
        return 'guides'
    if any('chat' in f.lower() for f in files):
        return 'chat'
    if any('itinerary' in f.lower() for f in files):
        return 'itinerary'
    if any('marketplace' in f.lower() for f in files):
        return 'marketplace'
    if any('vendor' in f.lower() for f in files):
        return 'vendor'
    if any('booking' in f.lower() for f in files):
        return 'bookmarks'
    if any('destination' in f.lower() for f in files):
        return 'destination'
    
    return 'common'

def generate_output(results):
    """Generate JSON and report files"""
    OUTPUT_JSON.parent.mkdir(parents=True, exist_ok=True)
    
    # Build categorized output
    categorized = defaultdict(dict)
    all_strings = {}
    
    for text, locations in results.items():
        category = categorize_string(text, locations)
        key = make_key(text, category)
        
        categorized[category][key] = text
        all_strings[f"{category}.{key}"] = {
            'text': text,
            'locations': locations,
            'suggested_key': f"{category}.{key}"
        }
    
    # Write JSON for translations
    with OUTPUT_JSON.open('w', encoding='utf-8') as f:
        json.dump(categorized, f, indent=2, ensure_ascii=False)
    
    # Write detailed report
    with OUTPUT_REPORT.open('w', encoding='utf-8') as f:
        f.write("# Extracted Strings Report\n\n")
        f.write(f"Total unique strings found: {len(results)}\n\n")
        
        for category in sorted(categorized.keys()):
            f.write(f"\n## {category.title()}\n\n")
            for key, text in categorized[category].items():
                f.write(f"### `{category}.{key}`\n")
                f.write(f"**Text:** `{text}`\n\n")
                
                full_key = f"{category}.{key}"
                if full_key in all_strings:
                    f.write("**Locations:**\n")
                    for loc in all_strings[full_key]['locations'][:5]:  # Max 5 locations
                        f.write(f"- `{loc['file']}:{loc['line']}` ({loc['context']})\n")
                f.write("\n")
    
    print(f"\nExtracted {len(results)} unique strings")
    print(f"Output written to:")
    print(f"  - {OUTPUT_JSON}")
    print(f"  - {OUTPUT_REPORT}")
    
    return categorized

def generate_yaml_additions(categorized):
    """Generate YAML additions for strings_en.i18n.yaml"""
    yaml_output = PROJECT_DIR / 'assets' / 'translations' / 'new_strings_en.yaml'
    
    with yaml_output.open('w', encoding='utf-8') as f:
        f.write("# New strings to add to strings_en.i18n.yaml\n")
        f.write("# Review and merge these into your existing translation files\n\n")
        
        for category in sorted(categorized.keys()):
            f.write(f"\n# === {category.upper()} ===\n")
            f.write(f"# Add these under '{category}:' section\n")
            for key, text in categorized[category].items():
                # Escape quotes in text
                escaped = text.replace('"', '\\"')
                f.write(f'  {key}: "{escaped}"\n')
    
    print(f"  - {yaml_output}")

if __name__ == '__main__':
    print("Flutter String Extractor")
    print("=" * 40)
    
    results = extract_strings()
    categorized = generate_output(results)
    generate_yaml_additions(categorized)
    
    print("\nNext steps:")
    print("1. Review extracted_strings.json and extraction_report.md")
    print("2. Merge new_strings_en.yaml into strings_en.i18n.yaml")
    print("3. Add translations to strings_hi.i18n.yaml and strings_mun.i18n.yaml")
    print("4. Run 'dart run slang' to regenerate strings.g.dart")
    print("5. Replace hardcoded strings with context.t.category.key")
