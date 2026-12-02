// Fee amounts mirrored from Flutter FeesData for server-side validation.
// Keep in sync with lib/screens/fees/fees_data.dart.
export const FEE_INVOICES = [
  { id: 'fee-1', amount: 9500 },
  { id: 'fee-2', amount: 3500 },
  { id: 'fee-3', amount: 1500 },
];

export const EARLY_BIRD_DISCOUNT = 725;

export function computeAllowedPayableAmounts() {
  const amounts = new Set();
  const n = FEE_INVOICES.length;
  for (let mask = 1; mask < (1 << n); mask += 1) {
    let sum = 0;
    for (let i = 0; i < n; i += 1) {
      if (mask & (1 << i)) sum += FEE_INVOICES[i].amount;
    }
    amounts.add(sum);
    const discounted = sum - EARLY_BIRD_DISCOUNT;
    if (discounted > 0) amounts.add(discounted);
  }
  return amounts;
}

export const ALLOWED_PAYABLE_AMOUNTS = computeAllowedPayableAmounts();
