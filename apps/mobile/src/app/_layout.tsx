// Root of the app. Decides which group of screens a parent can reach:
//   signed out           → (auth): language, phone, code
//   signed in, no family → (onboarding): create/join family, first child
//   ready                → (tabs) + detail screens
// This only controls navigation. Data protection lives in the database.
import { APP_NAME } from '@/lib/brand';
import { LocaleProvider, Stack } from 'expo-router';
import { StatusBar } from 'expo-status-bar';
import * as SplashScreen from 'expo-splash-screen';
import { useEffect } from 'react';
import { ActivityIndicator, Image, View } from 'react-native';
import { SafeAreaProvider } from 'react-native-safe-area-context';
import { Button, Txt } from '@/components/ui';
import { I18nProvider, useI18n } from '@/lib/i18n';
import { SessionProvider, useSession } from '@/lib/session';
import { isConfigured } from '@/lib/supabase';
import { colors } from '@/theme';

// Keep the logo splash on screen until we know where to send the parent.
SplashScreen.preventAutoHideAsync().catch(() => {});

export default function RootLayout() {
  return (
    <SafeAreaProvider>
      <I18nProvider>
        <SessionProvider>
          <StatusBar style="dark" />
          <Gate />
        </SessionProvider>
      </I18nProvider>
    </SafeAreaProvider>
  );
}

function Gate() {
  const { t, isRTL, hasChosen } = useI18n();
  const { session, membership, hasChildren, loadFailed, refresh } = useSession();
  const loading = hasChosen === null || session === undefined || (session && (membership === undefined || (membership && hasChildren === undefined)));
  const showingScreen = !isConfigured || Boolean(session && loadFailed) || !loading;
  useEffect(() => {
    if (showingScreen) SplashScreen.hideAsync().catch(() => {});
  }, [showingScreen]);

  if (!isConfigured) {
    return (
      <View style={{ flex: 1, justifyContent: 'center', padding: 24, backgroundColor: colors.sandLight }}>
        <Txt>{t.notConfigured}</Txt>
      </View>
    );
  }

  if (session && loadFailed) {
    return (
      <View style={{ flex: 1, justifyContent: 'center', padding: 24, gap: 16, backgroundColor: colors.sandLight }}>
        <Txt style={{ textAlign: 'center' }}>{t.offline}</Txt>
        <Button title={t.retry} onPress={() => refresh().catch(() => {})} testID="retry-load" />
      </View>
    );
  }

  if (loading) {
    // Same look as the phone's launch screen, so there's no jump between them.
    return (
      <View style={{ flex: 1, alignItems: 'center', justifyContent: 'center', gap: 24, backgroundColor: colors.teal }}>
        <Image source={require('../../assets/splash-logo.png')} style={{ width: 200, height: 200 }} accessibilityIgnoresInvertColors alt={APP_NAME.en} />
        <ActivityIndicator color={colors.white} accessibilityLabel={t.loading} />
      </View>
    );
  }

  const signedIn = Boolean(session);
  const ready = signedIn && Boolean(membership) && Boolean(hasChildren);

  return (
    <LocaleProvider direction={isRTL ? 'rtl' : 'ltr'}>
      <Stack
        screenOptions={{
          headerTintColor: colors.tealDark,
          headerStyle: { backgroundColor: colors.sandLight },
          headerShadowVisible: false,
          contentStyle: { backgroundColor: colors.sandLight },
          headerBackButtonDisplayMode: 'minimal',
        }}
      >
        <Stack.Screen name="index" options={{ headerShown: false }} />
        <Stack.Screen name="privacy" options={{ title: t.privacyNotice }} />
        <Stack.Protected guard={!signedIn}>
          <Stack.Screen name="(auth)" options={{ headerShown: false }} />
        </Stack.Protected>
        <Stack.Protected guard={signedIn && !ready}>
          <Stack.Screen name="(onboarding)" options={{ headerShown: false }} />
        </Stack.Protected>
        <Stack.Protected guard={ready}>
          <Stack.Screen name="(tabs)" options={{ headerShown: false }} />
          <Stack.Screen name="child/new" options={{ title: t.addChild, presentation: 'modal' }} />
          <Stack.Screen name="child/[id]" options={{ title: t.editChild }} />
          <Stack.Screen name="event/new" options={{ title: t.addEvent, presentation: 'modal' }} />
          <Stack.Screen name="event/[id]" options={{ title: t.editEvent }} />
          <Stack.Screen name="vaccines/[childId]" options={{ title: t.vaccineSchedule }} />
          <Stack.Screen name="dose/[id]" options={{ title: t.vaccine }} />
          <Stack.Screen name="supply/new" options={{ title: t.addSupply, presentation: 'modal' }} />
          <Stack.Screen name="supply/[id]" options={{ title: t.editSupply }} />
          <Stack.Screen name="supplies/suggestions" options={{ title: t.suggestedItems }} />
          <Stack.Screen name="guide/[id]" options={{ title: t.guides }} />
          <Stack.Screen name="tips/[childId]" options={{ title: t.tips }} />
          <Stack.Screen name="settings/notifications" options={{ title: t.notifications }} />
          <Stack.Screen name="settings/privacy" options={{ title: t.privacyAndData }} />
        </Stack.Protected>
      </Stack>
    </LocaleProvider>
  );
}
