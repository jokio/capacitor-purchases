import { WebPlugin } from '@capacitor/core';

import type { PurchasesPlugin } from './definitions';

export class PurchasesWeb extends WebPlugin implements PurchasesPlugin {
  async echo(options: { value: string }): Promise<{ value: string }> {
    console.log('ECHO', options);
    return options;
  }
}
