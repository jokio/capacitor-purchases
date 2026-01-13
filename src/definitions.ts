export interface PurchasesPlugin {
  echo(options: { value: string }): Promise<{ value: string }>;
}
