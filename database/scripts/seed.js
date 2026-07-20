#!/usr/bin/env node
/**
 * Executa seeds SQL em ordem.
 * Uso: npm run db:seed
 */
const fs = require('fs');
const path = require('path');

async function seed() {
  const databaseUrl = process.env.DATABASE_URL;
  if (!databaseUrl) {
    console.log('DATABASE_URL não configurada. Pulando seed.');
    process.exit(0);
  }

  let pg;
  try {
    pg = require('pg');
  } catch {
    console.error('Instale pg: npm install pg --workspace-root');
    process.exit(1);
  }

  const client = new pg.Client({ connectionString: databaseUrl });
  await client.connect();

  const seedsDir = path.join(__dirname, '..', 'seeds');
  const files = fs.readdirSync(seedsDir).filter((f) => f.endsWith('.sql')).sort();

  for (const file of files) {
    const sql = fs.readFileSync(path.join(seedsDir, file), 'utf8');
    console.log(`▶  Executando seed ${file}...`);
    await client.query(sql);
    console.log(`✅ ${file}`);
  }

  await client.end();
  console.log('Seeds concluídos.');
}

seed().catch((err) => {
  console.error('Erro no seed:', err.message);
  process.exit(1);
});
