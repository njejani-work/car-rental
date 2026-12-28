import { describe, expect, it } from 'vitest';
import { formatPaise } from './money.js';

describe('formatPaise', () => {
  it('shows paise as rupees with two decimals', () => {
    expect(formatPaise(250_050)).toBe('₹9,999.99');      // ₹2,500.50
  });

  it('groups digits the Indian way (lakh, crore)', () => {
    expect(formatPaise(12_345_600)).toBe('₹1,23,456.00');
  });

  it('rejects a fraction of a paisa', () => {
    expect(() => formatPaise(10.5)).toThrow('whole number of paise');
  });
});
