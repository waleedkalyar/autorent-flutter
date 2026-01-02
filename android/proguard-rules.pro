
# Stripe SDK classes
-keep class com.stripe.android.pushProvisioning.** { *; }
# Stripe Push Provisioning - Don't warn
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivity$g
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Args
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Error
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivityStarter
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningEphemeralKeyProvider

# OkHttp classes
-keep class okhttp3.** { *; }
# OkHttp - Don't warn
-dontwarn okhttp3.Cache
-dontwarn okhttp3.MediaType
-dontwarn okhttp3.OkHttpClient$Builder
-dontwarn okhttp3.OkHttpClient
-dontwarn okhttp3.logging.HttpLoggingInterceptor$Level
-dontwarn okhttp3.logging.HttpLoggingInterceptor

# Retrofit classes
-keep class retrofit2.** { *; }
# Retrofit - Don't warn
-dontwarn retrofit2.Call
-dontwarn retrofit2.Callback
-dontwarn retrofit2.Converter$Factory
-dontwarn retrofit2.Retrofit$Builder
-dontwarn retrofit2.Retrofit
-dontwarn retrofit2.converter.gson.GsonConverterFactory
-dontwarn retrofit2.http.Body
-dontwarn retrofit2.http.Headers
-dontwarn retrofit2.http.POST
-dontwarn retrofit2.http.Url
