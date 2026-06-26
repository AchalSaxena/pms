/**
 * PVAP seed note
 *
 * The current app uses browser-side custom table login and an in-app seed flow.
 * Run db/schema.sql in Supabase SQL Editor first, then open the app and click
 * "Seed Database with Mock Data" when the connected-empty prompt appears.
 */

console.log(`
PVAP seeding is handled from the app UI.

Steps:
1. Run db/schema.sql in Supabase SQL Editor.
2. Start the app with: npm start
3. Open http://localhost:3000
4. Paste your Supabase URL and anon key.
5. Click "Seed Database with Mock Data" when prompted.

Default app password for seeded users: Password123
`);
