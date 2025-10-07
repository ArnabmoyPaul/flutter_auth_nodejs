const db = require('./db');

console.log('🔍 Checking submission tables structure...');

const describe = (table) =>
  new Promise((resolve, reject) => {
    db.query(`DESCRIBE ${table}`, (err, results) => {
      if (err) return reject(err);
      resolve(results);
    });
  });

const showSample = (table) =>
  new Promise((resolve, reject) => {
    db.query(`SELECT * FROM ${table} LIMIT 3`, (err, results) => {
      if (err) return reject(err);
      resolve(results);
    });
  });

(async () => {
  try {
    for (const t of ['submission', 'submission_subtasks']) {
      try {
        const s = await describe(t);
        console.log(`\n📐 Structure of ${t}:`);
        console.table(s);
        
        const sample = await showSample(t);
        console.log(`\n📊 Sample data from ${t}:`);
        console.table(sample);
      } catch (e) {
        console.log(`\n❌ Could not access ${t}:`, e.code || e.message);
      }
    }
  } catch (e) {
    console.error('❌ Error:', e.message);
  } finally {
    db.end();
  }
})();

