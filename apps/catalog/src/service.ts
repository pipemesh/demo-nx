import { format } from '@demo/money';
import { ok } from '@demo/http';

// Prices come in cents; the response carries them formatted, e.g. $12.00 USD.
export function price(sku: string, cents: number) {
  return ok({ sku, price: format(cents) });
}
