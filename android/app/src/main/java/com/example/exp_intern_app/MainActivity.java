package com.example.exp_intern_app;
import android.content.ComponentName;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;

import androidx.activity.result.ActivityResultLauncher;
import androidx.annotation.NonNull;

import com.oppwa.mobile.connect.checkout.meta.CheckoutActivityResult;
import com.oppwa.mobile.connect.checkout.meta.CheckoutActivityResultContract;
import com.oppwa.mobile.connect.checkout.meta.CheckoutSettings;
import com.oppwa.mobile.connect.checkout.meta.CheckoutStorePaymentDetailsMode;
import com.oppwa.mobile.connect.exception.PaymentError;
import com.oppwa.mobile.connect.payment.BrandsValidation;
import com.oppwa.mobile.connect.payment.CheckoutInfo;
import com.oppwa.mobile.connect.payment.ImagesRequest;
import com.oppwa.mobile.connect.provider.Connect;
import com.oppwa.mobile.connect.provider.ITransactionListener;
import com.oppwa.mobile.connect.provider.Transaction;
import com.oppwa.mobile.connect.provider.TransactionType;

import java.util.LinkedHashSet;
import java.util.Set;

import io.flutter.embedding.android.FlutterFragmentActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterFragmentActivity implements ITransactionListener, MethodChannel.Result {

    private String checkoutId = "";
    private MethodChannel.Result resultChannel;
    private String type = "";
    private String mode = "";
    private String brands = "";
    private String lang = "";
    private String shopperResultUrl = "";
    private String setStorePaymentDetailsMode = "";

    private final Handler handler = new Handler(Looper.getMainLooper());

    private final ActivityResultLauncher<CheckoutSettings> checkoutLauncher =
            registerForActivityResult(new CheckoutActivityResultContract(), this::handleCheckoutResult);

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);

        String channel = "Hyperpay.demo.fultter/channel";
        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), channel)
                .setMethodCallHandler((call, result) -> {

                    resultChannel = result;

                    if (call.method.equals("gethyperpayresponse")) {

                        type = call.argument("type");
                        mode = call.argument("mode");
                        checkoutId = call.argument("checkoutid");
                        lang = call.argument("lang");
                        shopperResultUrl = call.argument("ShopperResultUrl");
                        brands = call.argument("brand");
                        setStorePaymentDetailsMode = call.argument("setStorePaymentDetailsMode");

                        switch (type) {
                            case "ReadyUI":
                                openCheckoutUI(checkoutId);
                                break;
                            case "StoredCards":
                            case "CustomUI":
                                notImplemented();
                                break;
                            default:
                                error("1", "THIS TYPE NO IMPLEMENT IN ANDROID", "");
                                break;
                        }

                    } else {
                        error("1", "METHOD NAME IS NOT FOUND", "");
                    }
                });
    }

    private void openCheckoutUI(String checkoutId) {

        Set<String> paymentBrands = new LinkedHashSet<>();

        switch (brands) {
            case "MADA":
                paymentBrands.add("MADA");
                break;
            case "STC_PAY":
                paymentBrands.add("STC_PAY");
                break;
            case "VISA":
                paymentBrands.add("VISA");
                break;
            case "MASTER":
                paymentBrands.add("MASTER");
                break;
            case "TAMARA":
                paymentBrands.add("TAMARA");
                break;
            default:
                paymentBrands.add("MASTER");
                paymentBrands.add("VISA");
                break;
        }

        CheckoutSettings checkoutSettings;
        if (mode.equals("LIVE")) {
            checkoutSettings = new CheckoutSettings(checkoutId, paymentBrands, Connect.ProviderMode.LIVE);
        } else {
            checkoutSettings = new CheckoutSettings(checkoutId, paymentBrands, Connect.ProviderMode.TEST);
        }

        checkoutSettings.setLocale(lang);
        checkoutSettings.setCardScanningEnabled(false);
        checkoutSettings.setTotalAmountRequired(true);

        if ("true".equals(setStorePaymentDetailsMode)) {
            checkoutSettings.setStorePaymentDetailsMode(CheckoutStorePaymentDetailsMode.PROMPT);
        }

        checkoutSettings.setThemeResId(R.style.NewCheckoutTheme);

        ComponentName componentName = new ComponentName(
                getPackageName(), CheckoutBroadcastReceiver.class.getName());
        checkoutSettings.setComponentName(componentName);

        checkoutLauncher.launch(checkoutSettings);
    }

    private void handleCheckoutResult(CheckoutActivityResult result) {
        if (result.isCanceled()) {
            error("2", "Canceled", "");
            return;
        }
        if (result.isErrored()) {
            error("3", "Checkout Result Error", "");
            return;
        }
        Transaction transaction = result.getTransaction();
        if (transaction != null && transaction.getTransactionType() == TransactionType.SYNC) {
            success("SYNC");
        }
    }

    @Override
    public void success(final Object result) {
        handler.post(() -> resultChannel.success(result));
    }

    @Override
    public void error(@NonNull final String errorCode, final String errorMessage, final Object errorDetails) {
        handler.post(() -> resultChannel.error(errorCode, errorMessage, errorDetails));
    }

    @Override
    public void notImplemented() {
        handler.post(() -> resultChannel.notImplemented());
    }

    @Override
    protected void onNewIntent(@NonNull Intent intent) {
        super.onNewIntent(intent);
        if (intent.getScheme() != null && intent.getScheme().equals(shopperResultUrl)) {
            success("success");
        }
    }

    @Override
    public void transactionCompleted(@NonNull Transaction transaction) {
        if (transaction.getTransactionType() == TransactionType.SYNC) {
            success("SYNC");
        } else {
            Uri uri = Uri.parse(transaction.getRedirectUrl());
            startActivity(new Intent(Intent.ACTION_VIEW, uri));
        }
    }

    @Override
    public void transactionFailed(@NonNull Transaction transaction, @NonNull PaymentError paymentError) {
        error("transactionFailed", paymentError.getErrorMessage(), "transactionFailed");
    }

    @Override
    public void brandsValidationRequestSucceeded(@NonNull BrandsValidation brandsValidation) {
    }

    @Override
    public void brandsValidationRequestFailed(@NonNull PaymentError paymentError) {
    }

    @Override
    public void imagesRequestSucceeded(@NonNull ImagesRequest imagesRequest) {
    }

    @Override
    public void imagesRequestFailed() {
    }

    @Override
    public void paymentConfigRequestSucceeded(@NonNull CheckoutInfo checkoutInfo) {
    }

    @Override
    public void paymentConfigRequestFailed(@NonNull PaymentError paymentError) {
    }
}
