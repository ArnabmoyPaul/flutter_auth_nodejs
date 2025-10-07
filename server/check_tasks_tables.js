const db = require('./db');

console.log('🔍 Checking major_tasks and sub_tasks tables...');

const describe = (table) =>
  new Promise((resolve, reject) => {
    db.query(`DESCRIBE ${table}`, (err, results) => {
      if (err) return reject(err);
      resolve(results);
    });
  });

const showAll = () =>
  new Promise((resolve, reject) => {
    db.query('SHOW TABLES', (err, results) => {
      if (err) return reject(err);
      resolve(results);
    });
  });

(async () => {
  try {
    const tables = await showAll();
    console.log('📋 All tables:');
    console.table(tables);

    for (const t of ['major_tasks', 'sub_tasks']) {
      try {
        const s = await describe(t);
        console.log(`\n📐 Structure of ${t}:`);
        console.table(s);
      } catch (e) {
        console.log(`\n❌ Could not DESCRIBE ${t}:`, e.code || e.message);
      }
    }
  } catch (e) {
    console.error('❌ Error:', e.message);
  } finally {
    db.end();
  }
})();





