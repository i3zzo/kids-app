// Egyptian mobile numbers: 010, 011, 012 or 015 and 8 more digits.
// We accept spaces, a leading 0020/+20, a missing first 0, and Arabic-Indic digits (٠١٢…).

const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
const persianDigits = '۰۱۲۳۴۵۶۷۸۹';

export function normaliseDigits(input: string): string {
  return input.replace(/[٠-٩۰-۹]/g, (c) => {
    const a = arabicDigits.indexOf(c);
    return String(a >= 0 ? a : persianDigits.indexOf(c));
  });
}

/** Returns "+201XXXXXXXXX" or null if it isn't a valid Egyptian mobile number. */
export function toEgyptE164(input: string): string | null {
  const digits = normaliseDigits(input).replace(/[^\d]/g, '').replace(/^(?:00)?20(?=0?1)/, '').replace(/^0/, '');
  return /^1[0125]\d{8}$/.test(digits) ? `+20${digits}` : null;
}
