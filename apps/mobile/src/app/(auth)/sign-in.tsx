// Step 1 of sign-in: the parent types their Egyptian mobile number.
// Supabase Auth sends a one-time code by SMS. We never handle passwords.
import { router } from 'expo-router';
import { useEffect, useState } from 'react';
import { Button, ErrorText, Field, Muted, Screen, Title } from '@/components/ui';
import { onSignOutReason, takeSignOutReason } from '@/lib/authGuard';
import { Captcha, captchaSiteKey } from '@/components/Captcha';
import { useI18n } from '@/lib/i18n';
import { toEgyptE164 } from '@/lib/phone';
import { supabase } from '@/lib/supabase';
import { Image, View } from 'react-native';
import { space } from '@/theme';

export default function SignIn() {
  const { t, locale, setLocale } = useI18n();
  const [phone, setPhone] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [captchaToken, setCaptchaToken] = useState<string | null>(null);
  // Set when the app signed out by itself because the account is gone.
  const [gone, setGone] = useState(() => takeSignOutReason() === 'account_gone');
  useEffect(() => onSignOutReason(() => setGone(takeSignOutReason() === 'account_gone')), []);

  async function send() {
    const e164 = toEgyptE164(phone);
    if (!e164) return setError(t.invalidPhone);
    if (captchaSiteKey && !captchaToken) return setError(t.captchaNeeded);
    setError(null);
    setBusy(true);
    const { error: err } = await supabase.auth.signInWithOtp({ phone: e164, options: { captchaToken: captchaToken ?? undefined } });
    setBusy(false);
    if (err) return setError(t.somethingWrong);
    router.push({ pathname: '/verify', params: { phone: e164, captcha: captchaToken ?? '' } });
  }

  return (
    <Screen>
      <View style={{ marginTop: space.xxl, gap: space.sm }}>
        <Image source={require('../../../assets/logo.webp')} style={{ width: 72, height: 72, borderRadius: 18, alignSelf: 'center' }} accessibilityIgnoresInvertColors alt={t.appName} />
        <Title>{t.signInTitle}</Title>
        <Muted>{t.signInHint}</Muted>
      </View>
      {gone ? <ErrorText>{t.accountGone}</ErrorText> : null}
      <Field
        label={`${t.phoneLabel} (+20)`}
        placeholder={t.phonePlaceholder}
        value={phone}
        onChangeText={setPhone}
        keyboardType="phone-pad"
        textContentType="telephoneNumber"
        autoComplete="tel"
        maxLength={16}
        error={error}
        testID="phone"
        style={{ textAlign: 'left', writingDirection: 'ltr' }}
      />
      <Captcha onToken={setCaptchaToken} locale={locale} />
      <Button title={t.sendCode} onPress={send} loading={busy} testID="send-code" />
      <Button
        variant="link"
        title={locale === 'ar' ? 'English' : 'العربية'}
        onPress={() => setLocale(locale === 'ar' ? 'en' : 'ar')}
      />
    </Screen>
  );
}
