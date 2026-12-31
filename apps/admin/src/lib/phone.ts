/** Digits of an Egyptian mobile as Supabase stores them: "201XXXXXXXXX", from 010…, 10…, +20… or 0020…. */
export function egyptMobile(input: string): string {
  return '20' + input.replace(/\D/g, '').replace(/^(?:00)?20(?=0?1)/, '').replace(/^0/, '');
}
export const isEgyptMobile = (input: string) => /^201[0125]\d{8}$/.test(egyptMobile(input));
