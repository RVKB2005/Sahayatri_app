#!/usr/bin/env python3
"""
String Replacer for Flutter/Dart i18n
Replaces hardcoded strings with context.t.section.key calls.
Run this AFTER reviewing the extraction report and updating translation files.
"""

import re
from pathlib import Path

# Configuration
SCRIPT_DIR = Path(__file__).parent.resolve()
PROJECT_DIR = SCRIPT_DIR.parent
SRC_DIR = PROJECT_DIR / 'lib'

# Mapping of common hardcoded strings to their translation keys
# Format: 'English text': 'context.t.section.key'
REPLACEMENTS = {
    # Common actions
    'Retry': 'context.t.common.retry',
    'Cancel': 'context.t.common.cancel',
    'Close': 'context.t.common.close',
    'Back': 'context.t.common.back',
    'Remove': 'context.t.bookmarks.remove',
    'View': 'context.t.actions.view',
    'Refresh': 'context.t.common.refresh',
    
    # Bookmarks
    'Remove bookmark?': 'context.t.bookmarks.remove_bookmark',
    'This itinerary will be removed from bookmarks.': 'context.t.bookmarks.remove_confirm',
    'Bookmark removed': 'context.t.bookmarks.bookmark_removed',
    'No bookmarked itineraries yet': 'context.t.bookmarks.empty_title',
    
    # Home
    'Recommended for You': 'context.t.home.recommended_for_you',
    'See all': 'context.t.home.see_all',
    'View all': 'context.t.dashboard.view_all',
    'Gallery': 'context.t.home.gallery',
    'Connect with Jharkhand': 'context.t.home.connect_with_jharkhand',
    'No destinations available': 'context.t.home.no_destinations',
    'Weather': 'context.t.home.weather',
    'Air Quality': 'context.t.home.air_quality',
    
    # Chat
    'Sahayatri ChatBot': 'context.t.chat.chatbot_title',
    'Generated Itinerary': 'context.t.chat.generated_itinerary',
    'Ask about Jharkhand tourism...': 'context.t.chat.ask_placeholder',
    
    # Destination
    'Please select a rating': 'context.t.destination.select_rating',
    'Edit your review above': 'context.t.destination.edit_review',
    'Entry Fee': 'context.t.destination.entry_fee',
    'Free Entry': 'context.t.destination.free_entry',
    'Open in Maps': 'context.t.destination.open_in_maps',
    'Reviews': 'context.t.destination.reviews',
    'No reviews yet': 'context.t.destination.no_reviews',
    'You': 'context.t.destination.you',
    'Edit': 'context.t.common.edit',
    
    # Marketplace
    'Cart feature coming soon!': 'context.t.marketplace.cart_coming_soon',
    'Featured items': 'context.t.marketplace.featured_items',
    'Popular Handicrafts': 'context.t.marketplace.popular_handicrafts',
    'View Cart': 'context.t.marketplace.view_cart',
    
    # Guides
    'Select Date': 'context.t.guides.select_date',
    'Select Time': 'context.t.guides.select_time',
    'Booking Confirmed!': 'context.t.guides.booking_confirmed',
    'Book a Guide': 'context.t.guides.book_a_guide',
    'Duration (hours)': 'context.t.guides.duration_hours',
    'Total Price:': 'context.t.guides.total_price',
    'Confirm Booking': 'context.t.guides.confirm_booking',
    
    # Vendor
    'Business': 'context.t.vendor.business',
    'Business name': 'context.t.vendor.business_name',
    'Business address': 'context.t.vendor.business_address',
    'Business type': 'context.t.vendor.business_type',
    'Select your business type': 'context.t.vendor.select_business_type',
    'Bank': 'context.t.vendor.bank',
    'Account Holder Name': 'context.t.vendor.account_holder_name',
    'Account Number': 'context.t.vendor.account_number',
    'IFSC Code': 'context.t.vendor.ifsc_code',
    'UPI ID': 'context.t.vendor.upi_id',
    'Select Your Role': 'context.t.vendor.select_role',
    'Choose a role to continue': 'context.t.vendor.choose_role',
    
    # Map
    'All Destinations': 'context.t.map.all_destinations',
    
    # AR/VR
    'Panoview': 'context.t.arvr.panoview',
    'AR View': 'context.t.arvr.ar_view',
    
    # Language picker
    'Change Language': 'context.t.language_picker.change_language',
    
    # Emergency
    'Contact picker coming soon!': 'context.t.emergency.contact_picker_soon',
    
    # Itinerary
    'Add Activity': 'context.t.itinerary.add_activity',
    'Save Itinerary': 'context.t.itinerary.save_itinerary',
    'Save as PDF': 'context.t.itinerary.save_as_pdf',
    'Add feature coming soon': 'context.t.itinerary.add_coming_soon',
    'Edit feature coming soon': 'context.t.itinerary.edit_coming_soon',
}

def replace_in_file(filepath: Path, dry_run: bool = True):
    """Replace hardcoded strings in a single file"""
    content = filepath.read_text(encoding='utf-8')
    original = content
    changes = []
    
    for eng_text, tr_key in REPLACEMENTS.items():
        # Pattern for Text('exact string') or Text("exact string")
        patterns = [
            (rf"Text\(\s*'{re.escape(eng_text)}'\s*\)", f"Text({tr_key})"),
            (rf'Text\(\s*"{re.escape(eng_text)}"\s*\)', f"Text({tr_key})"),
            (rf"const\s+Text\(\s*'{re.escape(eng_text)}'\s*\)", f"Text({tr_key})"),
            (rf'const\s+Text\(\s*"{re.escape(eng_text)}"\s*\)', f"Text({tr_key})"),
        ]
        
        for pattern, replacement in patterns:
            new_content = re.sub(pattern, replacement, content)
            if new_content != content:
                changes.append(f"  '{eng_text}' -> {tr_key}")
                content = new_content
    
    if content != original:
        rel_path = filepath.relative_to(PROJECT_DIR)
        print(f"\n{rel_path}:")
        for change in changes:
            print(change)
        
        if not dry_run:
            filepath.write_text(content, encoding='utf-8')
            print(f"  [UPDATED]")
        else:
            print(f"  [DRY RUN - no changes written]")
        
        return True
    return False

def main():
    import sys
    
    dry_run = '--apply' not in sys.argv
    
    print("=" * 60)
    print("Flutter String Replacer")
    print("=" * 60)
    
    if dry_run:
        print("\n⚠️  DRY RUN MODE - No files will be modified")
        print("   Run with --apply to actually replace strings\n")
    else:
        print("\n🔧 APPLY MODE - Files will be modified\n")
    
    dart_files = list(SRC_DIR.rglob('*.dart'))
    print(f"Scanning {len(dart_files)} Dart files...\n")
    
    modified_count = 0
    for filepath in dart_files:
        if replace_in_file(filepath, dry_run):
            modified_count += 1
    
    print(f"\n{'=' * 60}")
    print(f"Files {'that would be' if dry_run else ''} modified: {modified_count}")
    
    if dry_run and modified_count > 0:
        print("\nTo apply changes, run:")
        print("  python tools/replace_strings.py --apply")
    
    print("\n⚠️  IMPORTANT: After replacing, you need to:")
    print("   1. Add 'import '../i18n/strings.g.dart';' to files using translations")
    print("   2. Ensure widgets have access to BuildContext for context.t")
    print("   3. Review changes and fix any edge cases manually")

if __name__ == '__main__':
    main()
