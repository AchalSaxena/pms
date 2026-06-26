// Quick Supabase connection verifier for the PVAP custom-login schema.
require('dotenv').config();
const { createClient } = require('@supabase/supabase-js');

const url = process.env.SUPABASE_URL;
const anonKey = process.env.SUPABASE_ANON_KEY;

const REQUIRED_TABLES = [
  'users',
  'strategic_goals',
  'goal_hierarchy',
  'reviews',
  'actions',
  'risks',
  'kpi_library',
];

console.log('\n=== Supabase Connection Verifier ===\n');
console.log('URL     :', url || 'MISSING');
console.log('AnonKey :', anonKey ? `${anonKey.substring(0, 30)}...` : 'MISSING');
console.log('');

if (!url || !anonKey) {
  console.error('Missing required credentials. Check SUPABASE_URL and SUPABASE_ANON_KEY in .env.');
  process.exit(1);
}

async function verify() {
  const supabase = createClient(url, anonKey);
  const failures = [];

  console.log('Checking required app tables...\n');
  for (const table of REQUIRED_TABLES) {
    const { error, count } = await supabase
      .from(table)
      .select('*', { count: 'exact', head: true });

    if (error) {
      failures.push({ table, message: error.message });
      console.log(`FAIL ${table}: ${error.message}`);
    } else {
      console.log(`OK   ${table}: ${count ?? 0} rows`);
    }
  }

  console.log('\n=== Summary ===');
  if (failures.length) {
    console.log('Some tables are missing or inaccessible.');
    console.log('Run db/schema.sql in the Supabase SQL Editor, then seed from the app overlay.');
    process.exitCode = 1;
  } else {
    console.log('Supabase is reachable and the PVAP tables are queryable.');
  }
}

verify().catch((err) => {
  console.error('Unexpected verifier error:', err.message);
  process.exit(1);
});
