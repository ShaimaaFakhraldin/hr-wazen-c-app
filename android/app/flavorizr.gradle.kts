import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("dev") {
            dimension = "flavor-type"
            applicationId = "com.mywazen.hrapp"
            resValue(type = "string", name = "app_name", value = "My Wazen")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.mywazen.hrapp"
            resValue(type = "string", name = "app_name", value = "My Wazen Staging")
        }
        create("prod") {
            dimension = "flavor-type"
            applicationId = "com.mywazen.hrapp"
            resValue(type = "string", name = "app_name", value = "My Wazen")
        }
    }
}