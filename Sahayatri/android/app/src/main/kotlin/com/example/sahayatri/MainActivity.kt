package com.example.sahayatri

import io.flutter.embedding.android.FlutterActivity
import android.os.Bundle
import android.view.WindowManager

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Allow screenshots and screen recording
        window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
    }
}
