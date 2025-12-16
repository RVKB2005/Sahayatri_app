allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

// Ensure Kotlin compile tasks across all subprojects target JVM 17 to match Java toolchain
subprojects {
    // Configure Java toolchain first
    plugins.withType<JavaPlugin>().configureEach {
        extensions.configure<JavaPluginExtension> {
            toolchain {
                languageVersion.set(JavaLanguageVersion.of(17))
            }
        }
    }

    // Configure Kotlin compile tasks (covers plugin modules in pub cache)
    tasks.withType<org.jetbrains.kotlin.gradle.tasks.KotlinCompile>().configureEach {
        kotlinOptions {
            jvmTarget = "17"
        }
    }

    // Force Java compile tasks to target Java 17 (sets --release 17)
    // For Android modules, using --release is incompatible with the Android Gradle plugin
    // (it prevents setting the bootclasspath). Use source/target compatibility instead.
    tasks.withType<JavaCompile>().configureEach {
        sourceCompatibility = org.gradle.api.JavaVersion.VERSION_17.toString()
        targetCompatibility = org.gradle.api.JavaVersion.VERSION_17.toString()
        // Do not set options.release here to avoid the Android plugin incompatibility
    }

    // If the Kotlin JVM extension is available, set the jvm toolchain to 17
    plugins.withType(org.jetbrains.kotlin.gradle.plugin.KotlinBasePluginWrapper::class.java) {
        extensions.findByType(org.jetbrains.kotlin.gradle.dsl.KotlinJvmProjectExtension::class.java)
            // Use the Int overload (or an action) for jvmToolchain; pass 17 to match Java 17
            ?.jvmToolchain(17)
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
