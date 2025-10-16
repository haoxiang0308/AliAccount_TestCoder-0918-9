plugins {
    kotlin("jvm") version "2.2.20"
    application
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.8.1")
    implementation(kotlin("stdlib"))
}

application {
    mainClass.set("FinalNetworkCoroutineExampleKt")
}

tasks.compileKotlin {
    kotlinOptions.jvmTarget = "11"
}