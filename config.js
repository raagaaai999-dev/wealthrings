// Public settings for optional login. Both values are meant to be visible in the browser.
// Never put a secret key (sb_secret_... or service_role), a database password or a Google client secret here.
// While url or publishableKey is empty, the app runs without login.
window.WEALTHRINGS_CONFIG = {
  url: 'https://bulkqwodobjfihxtvbzx.supabase.co',
  publishableKey: 'sb_publishable_Y1-gy9mzT3CwqFeNBzQmXQ_x7_Ia5aZ',
  googleSignIn: false, // Turn on after Google is set up in Supabase.
};
