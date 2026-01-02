package com.autorentcab.app

import android.annotation.SuppressLint
import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.MediaStore
import android.util.Log
import com.ccavenue.dubaisdk.PaymentOptions
import com.ccavenue.dubaisdk.externalModel.AvenuesTransactionCallBack
import com.ccavenue.dubaisdk.externalModel.BillingAddress
import com.ccavenue.dubaisdk.externalModel.MerchantDetails
import com.ccavenue.dubaisdk.externalModel.ShippingAddress
import com.ccavenue.dubaisdk.externalModel.StandardInstructions
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.webkit.MimeTypeMap
import android.content.pm.PackageManager


class MainActivity : FlutterFragmentActivity(), AvenuesTransactionCallBack.stateListener {

    companion object {
        const val CHANNEL: String = "plugin_ccavenue"
        private var flutterResult: MethodChannel.Result? = null
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        createNotificationChannel()
    }


    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->
            // Note: this method is invoked on the main thread.
            if (call.method == "payCCAvenue") {
                flutterResult = result
                AvenuesTransactionCallBack.getInstance().setListener(this)
                val m = MerchantDetails()
                m.accessCode = call.argument<Any>("accessCode").toString()
                m.merchantId = call.argument<Any>("mId").toString()
                m.currency = call.argument<Any>("currency").toString()
                m.amount = call.argument<Any>("amount").toString()
                m.redirectUrl = call.argument<Any>("redirect_url").toString()
                m.setCancel_url(call.argument<Any>("cancel_url").toString())
                m.orderId = call.argument<Any>("order_id").toString()
                m.customerId = call.argument<Any>("customer_id").toString()
                m.trackingId = call.argument<Any>("tracking_id").toString()
                m.requestHash = call.argument<Any>("request_hash").toString()
                if (call.argument<Any>("display_address").toString() == "Y") {
                    m.isShowAddr = true
                }
                m.isCCAvenuePromo = true
                m.promoCode = call.argument<Any>("promo").toString()
                m.add1 = call.argument<Any>("merchantParam1").toString()
                m.add2 = call.argument<Any>("merchantParam2").toString()
                m.add3 = call.argument<Any>("merchantParam3").toString()
                m.add4 = call.argument<Any>("merchantParam4").toString()
                m.add5 = call.argument<Any>("merchantParam5").toString()
                val b = BillingAddress()
                b.name = call.argument<Any>("billing_name").toString()
                b.address = call.argument<Any>("billing_address").toString()
                b.country = call.argument<Any>("billing_country").toString()
                b.state = call.argument<Any>("billing_state").toString()
                b.city = call.argument<Any>("billing_city").toString()
                b.telephone = call.argument<Any>("billing_telephone").toString()
                b.email = call.argument<Any>("billing_email").toString()
                val s = ShippingAddress()
                s.name = call.argument<Any>("shipping_name").toString()
                s.address = call.argument<Any>("shipping_address").toString()
                s.country = call.argument<Any>("shipping_country").toString()


                s.state = call.argument<Any>("shipping_state").toString()
                s.city = call.argument<Any>("shipping_city").toString()
                s.telephone = call.argument<Any>("shipping_telephone").toString()
                val si = StandardInstructions()
                si.si_type = call.argument<Any>("siType").toString()
                si.si_mer_ref_no = call.argument<Any>("siRef").toString()
                si.si_is_setup_amt = call.argument<Any>("siSetupAmount").toString()
                si.si_amount = call.argument<Any>("siAmount").toString()
                si.si_start_date = call.argument<Any>("siStartDate").toString()
                si.si_frequency_type = call.argument<Any>("siFreqType").toString()
                si.si_frequency = call.argument<Any>("siFreq").toString()
                si.si_bill_cycle = call.argument<Any>("siBillCycle").toString()
                val i = Intent(this, PaymentOptions::class.java)
                i.putExtra("merchant", m)
                i.putExtra("billing", b)
                i.putExtra("shipping", s)
                i.putExtra("standard instructions", si)
                startActivity(i)
            } else if (call.method == "saveFileToDownloads") {
                val fileName = call.argument<String>("filename")!!
                val bytes = call.argument<ByteArray>("bytes")!!
                val mimeType = call.argument<String>("mimeType") ?: "application/pdf"
                val context = this.applicationContext

                val resolver = context.contentResolver
                val contentValues = ContentValues().apply {
                    put(MediaStore.Downloads.DISPLAY_NAME, fileName)
                    put(MediaStore.Downloads.MIME_TYPE, mimeType)
                    put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS)
                    put(MediaStore.Downloads.IS_PENDING, 1)
                }

                val uri: Uri? =
                    resolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, contentValues)
                uri?.let {
                    resolver.openOutputStream(it)?.use { outputStream ->
                        outputStream.write(bytes)
                    }
                    contentValues.clear()
                    contentValues.put(MediaStore.Downloads.IS_PENDING, 0)
                    resolver.update(uri, contentValues, null, null)
                    result.success(it.toString())
                } ?: result.error("FAILED", "Failed to create file", null)


            } else if (call.method == "openContentUri") {
                val uriString = call.argument<String>("uri")
                try {
                    openContentUri(this, uriString!!)
                    result.success(true)
                } catch (e: Exception) {
                    result.error("OPEN_FAILED", "Could not open file: ${e.message}", null)
                }
            }  else {
                result.notImplemented()
            }
        }
    }


    override fun onSuccess(p0: String?) {
        Log.d("CCAVENUE", "onSuccess: $p0")
        runOnUiThread { flutterResult?.success(p0) }
    }

    override fun onError(p0: String?) {
        Log.d("CCAVENUE", "onError: $p0")
        runOnUiThread { flutterResult?.success(p0) }
    }

    override fun onCancel(p0: String?) {
        Log.d("CCAVENUE", "onCancel: $p0")
        runOnUiThread { flutterResult?.success(p0) }
    }


    @SuppressLint("ServiceCast")
    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channelId = "high_importance_channel"
            val name = "High Importance Notifications"
            val descriptionText = "This channel is used for important notifications."
            val importance = NotificationManager.IMPORTANCE_HIGH
            val channel = NotificationChannel(channelId, name, importance).apply {
                description = descriptionText
            }

            val notificationManager: NotificationManager =
                getSystemService(NOTIFICATION_SERVICE) as NotificationManager
            notificationManager.createNotificationChannel(channel)
        }
    }

    private fun openContentUri(context: Context, uriString: String) {
        val uri = Uri.parse(uriString)
        val mimeType = context.contentResolver.getType(uri)

        val intent = Intent(Intent.ACTION_VIEW).apply {
            setDataAndType(uri, mimeType)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }

        val chooser = Intent.createChooser(intent, "Open with")
        if (intent.resolveActivity(context.packageManager) != null) {
            context.startActivity(chooser)
        }
    }



}
