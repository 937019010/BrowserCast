package com.browser.screencast;

import android.app.Activity;
import android.os.Bundle;
import android.widget.TextView;

public class MainActivity extends Activity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        TextView tvStatus = findViewById(R.id.tv_status);
        TextView tvUrl = findViewById(R.id.tv_url);
        if (tvStatus != null) tvStatus.setText("APK 已成功内置编译");
        if (tvUrl != null) tvUrl.setText("下一步可继续补投屏服务");
    }
}
