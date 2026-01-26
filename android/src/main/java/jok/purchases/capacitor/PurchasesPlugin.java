package jok.purchases.capacitor;

import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;

import android.content.Intent;
import android.net.Uri;

@CapacitorPlugin(name = "Purchases")
public class PurchasesPlugin extends Plugin {

  private Purchases implementation;


  public PurchasesPlugin () {
  }


  @Override
  public void load() {
    implementation = new Purchases(this);
  }

  @PluginMethod
  public void setGoogleVerificationDetails(PluginCall call) {
    String googleVerifyEndpoint = call.getString("googleVerifyEndpoint");
    String bid = call.getString("bid");

    if(googleVerifyEndpoint != null && bid != null) {
      implementation.setGoogleVerificationDetails(googleVerifyEndpoint, bid);
    } else {
      call.reject("Missing required parameters");
    }
  }

  @PluginMethod
  public void echo(PluginCall call) {
    String value = call.getString("value");

    JSObject ret = new JSObject();
    ret.put("value", implementation.echo(value));
    call.resolve(ret);
  }

  @PluginMethod
  public void getProductDetails(PluginCall call) {

    String productIdentifier = call.getString("productIdentifier");

    if (productIdentifier == null) {
      call.reject("Must provide a productID");
    }

    implementation.getProductDetails(productIdentifier, call);

  }

  @PluginMethod
  public void purchaseProduct(PluginCall call) {

    String productIdentifier = call.getString("productIdentifier");
    String accountToken = call.getString("accountToken", "");

    if(productIdentifier == null) {
      call.reject("Must provide a productID");
    }

    implementation.purchaseProduct(productIdentifier, accountToken, call);

  }

  @PluginMethod
  public void getLatestTransaction(PluginCall call) {

    String productIdentifier = call.getString("productIdentifier");

    if(productIdentifier == null) {
      call.reject("Must provide a productID");
    }

    implementation.getLatestTransaction(productIdentifier, call);

  }

  @PluginMethod
  public void getCurrentEntitlements(PluginCall call) {

    implementation.getCurrentEntitlements(call);

  }

  @PluginMethod
  public void manageSubscriptions(PluginCall call) {

    String productIdentifier = call.getString("productIdentifier");
    String bid = call.getString("bid");

    if(productIdentifier == null) {
      call.reject("Must provide a productID");
    }

    if(bid == null) {
      call.reject("Must provide a bundleID");
    }

    Intent browserIntent = new Intent(Intent.ACTION_VIEW,
      Uri.parse("https://play.google.com/store/account/subscriptions?sku=" + productIdentifier + "&package=" + bid));
    getActivity().startActivity(browserIntent);
  }
}
