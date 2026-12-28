const inr = new Intl.NumberFormat('en-IN', { style: 'currency', currency: 'INR' });

export function formatPaise(paise: number): string {
  if (!Number.isSafeInteger(paise)) {
    throw new Error('Expected a whole number of paise');
  }
  return inr.format(paise / 100);
}
