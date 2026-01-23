import { WebPlugin } from '@capacitor/core';

import type {
  CurrentEntitlementsResponse,
  LatestTransactionResponse,
  ProductDetailsResponse,
  PurchaseProductResponse,
  PurchasesPlugin,
  RestorePurchasesResponse,
} from './definitions';

export class PurchasesWeb extends WebPlugin implements PurchasesPlugin {
  setGoogleVerificationDetails(options: { googleVerifyEndpoint: string; bid: string }): void {
    console.info(options);
  }
  async echo(options: { value: string }): Promise<{ value: string }> {
    return options;
  }
  async getProductDetails(options: { productIdentifier: string }): Promise<ProductDetailsResponse> {
    console.info(options);
    return {
      responseCode: -1,
      responseMessage: 'Incompatible with web',
    };
  }
  async purchaseProduct(options: {
    productIdentifier: string;
    accountToken?: string;
  }): Promise<PurchaseProductResponse> {
    console.info(options);
    return {
      responseCode: -1,
      responseMessage: 'Incompatible with web',
    };
  }
  async getCurrentEntitlements(): Promise<CurrentEntitlementsResponse> {
    return {
      responseCode: -1,
      responseMessage: 'Incompatible with web',
    };
  }
  async getLatestTransaction(options: { productIdentifier: string }): Promise<LatestTransactionResponse> {
    console.info(options);
    return {
      responseCode: -1,
      responseMessage: 'Incompatible with web',
    };
  }
  manageSubscriptions(): void {
    // Do nothing
  }

  async restorePurchases(): Promise<RestorePurchasesResponse> {
    return { completed: false };
  }
}
