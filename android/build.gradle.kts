allprojects {
    repositories {
        google()
        // Google-hosted Maven Central mirror avoids transient Maven Central rate limits.
        maven { url = uri("https://maven-central.storage-download.googleapis.com/maven2/") }
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)

    // Release APK does not need library lint analysis; avoid memory-heavy
    // lintVitalAnalyzeRelease tasks in Flutter plugin subprojects.
    tasks.configureEach {
        if (name.startsWith("lint")) {
            enabled = false
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
