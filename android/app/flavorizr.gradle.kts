import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("dev") {
            dimension = "flavor-type"
            applicationId = "com.wazen.hr.dev"
            resValue(type = "string", name = "app_name", value = "WazenHrDev")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.wazen.hr.staging"
            resValue(type = "string", name = "app_name", value = "Wazen Hr Staging")
        }
        create("prod") {
            dimension = "flavor-type"
            applicationId = "com.wazen.hr"
            resValue(type = "string", name = "app_name", value = "Wazen Hr")
        }
    }
}