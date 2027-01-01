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
        if (project.name == "on_audio_query_android") {
            if (androidExtension != null) {
                val setCompileSdk = androidExtension.javaClass.methods.firstOrNull {
                    it.name == "setCompileSdk" && it.parameterTypes.size == 1 && it.parameterTypes[0] == Int::class.javaPrimitiveType
                }
                val setCompileSdkVersion = androidExtension.javaClass.methods.firstOrNull {
                    it.name == "compileSdkVersion" && it.parameterTypes.size == 1 && it.parameterTypes[0] == Int::class.javaPrimitiveType
                }
                if (setCompileSdk != null) {
                    setCompileSdk.invoke(androidExtension, 36)
                } else if (setCompileSdkVersion != null) {
                    setCompileSdkVersion.invoke(androidExtension, 36)
                }
            }
            tasks.matching { it.name.contains("Kotlin") }.configureEach {
                try {
                    val compilerOptions = javaClass.methods.firstOrNull { it.name == "getCompilerOptions" }?.invoke(this)
                    val jvmTargetProp = compilerOptions?.javaClass?.methods?.firstOrNull { it.name == "getJvmTarget" }?.invoke(compilerOptions)
                    val targetClass = Class.forName("org.jetbrains.kotlin.gradle.dsl.JvmTarget")
                    val jvm11 = targetClass.enumConstants?.firstOrNull { it.toString() == "JVM_11" }
                    val setMethod = jvmTargetProp?.javaClass?.methods?.firstOrNull {
                        it.name == "set" && it.parameterTypes.size == 1 && jvm11 != null && it.parameterTypes[0].isAssignableFrom(jvm11.javaClass)
                    }
                    if (setMethod != null && jvm11 != null) {
                        setMethod.invoke(jvmTargetProp, jvm11)
                    }
                } catch (_: Throwable) {
                    // Ignore if task does not expose Kotlin compilerOptions.
                }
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
