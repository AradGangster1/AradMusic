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

    afterEvaluate {
        val androidExtension = extensions.findByName("android")
        if (androidExtension != null) {
            val getNamespace = androidExtension.javaClass.methods.firstOrNull { it.name == "getNamespace" }
            val setNamespace = androidExtension.javaClass.methods.firstOrNull {
                it.name == "setNamespace" && it.parameterTypes.size == 1 && it.parameterTypes[0] == String::class.java
            }
            if (getNamespace != null && setNamespace != null && getNamespace.invoke(androidExtension) == null) {
                val fallback = project.group.toString().takeIf { it.isNotBlank() } ?: "com.arad.${project.name.replace('-', '_')}"
                setNamespace.invoke(androidExtension, fallback)
            }
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
