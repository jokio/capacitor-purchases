import Foundation
import Capacitor
import StoreKit

/**
 * Please read the Capacitor iOS Plugin Development Guide
 * here: https://capacitorjs.com/docs/plugins/ios
 */
@objc(PurchasesPlugin)
@CapacitorPlugin(name: "CapacitorPurchases")
public class PurchasesPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "PurchasesPlugin"
    public let jsName = "Purchases"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "echo", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getProductDetails", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "purchaseProduct", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getCurrentEntitlements", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "restorePurchases", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getLatestTransaction", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "manageSubscriptions", returnType: CAPPluginReturnPromise),
    ]
    private let implementation = Purchases()

    @objc func echo(_ call: CAPPluginCall) {
        let value = call.getString("value") ?? ""
        call.resolve([
            "value": implementation.echo(value)
        ])
    }
    
    @available(iOS 15.0.0, *)
    @objc func getProductDetails(_ call: CAPPluginCall) {
        guard let productIdentifier = call.getString("productIdentifier") else {
            call.reject("Must provide a productID")
            return
        }

        Task {
            do {
                let response = await implementation.getProductDetails(productIdentifier)
                call.resolve(response)
            } 
        }
    }

    @available(iOS 15.0.0, *)
    @objc func purchaseProduct(_ call: CAPPluginCall) {
        guard let productIdentifier = call.getString("productIdentifier") else {
            call.reject("Must provide a productID")
            return
        }
      
        let userId = call.getString("userId")

        Task {
            do {
              let response = await implementation.purchaseProduct(productIdentifier, userId: userId)
                call.resolve(response)
            }
        }
    }

    @available(iOS 15.0.0, *)
    @objc func getCurrentEntitlements(_ call: CAPPluginCall) {
        Task {
            do {
                let response = await implementation.getCurrentEntitlements()
                call.resolve(response)
            }
        }
    }


    @available(iOS 15.0.0, *)
    @objc func restorePurchases(_ call: CAPPluginCall) {
        Task {
            do {
               try await AppStore.sync()
               // Optionally alert the user that restore succeeded
              
              call.resolve(["completed": true])
            } catch {
              print("Restore purchases failed:", error)
                 // Handle error (e.g., show alert)
              call.resolve(["completed": false])
            }
        }
    }

    
    @available(iOS 15.0.0, *)
    @objc func getLatestTransaction(_ call: CAPPluginCall) {
        guard let productIdentifier = call.getString("productIdentifier") else {
            call.reject("Must provide a productID")
            return;
        }
        
        Task {
            do {
                let response = await implementation.getLatestTransaction(productIdentifier)
                call.resolve(response)
            }
        }
    }
    
    @available(iOS 15.0.0, *)
    @objc func manageSubscriptions(_ call: CAPPluginCall) {
        Task {
            do {
                await implementation.manageSubscriptions()
                call.resolve(["Success": "Opened"])
            }
        }
    }
    
}
