allprojects {
    repositories {
        google()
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

    project.evaluationDependsOn(":app")

    // Some plugins (e.g. flutter_volume_controller) ship an Android module
    // still compiled against an old SDK, which fails AGP's AAR metadata
    // check against newer AndroidX transitive dependencies. Force every
    // plugin library module to compile against the same SDK our app itself
    // targets. Skip :app — it's an application module (not a library, so
    // this override wouldn't match anyway), and by the time the loop
    // reaches :app here it may already be fully evaluated (forced early by
    // an earlier subproject's evaluationDependsOn(":app") above), so
    // registering afterEvaluate on it at this point throws.
    if (project.name != "app") {
        afterEvaluate {
            extensions.findByType(com.android.build.gradle.LibraryExtension::class.java)?.let { android ->
                android.compileSdk = 36
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
