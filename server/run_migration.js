const db = require('./db');
const fs = require('fs');
const path = require('path');

console.log('🔧 Running database migration...');

const runMigration = async () => {
  try {
    // Read the SQL file
    const sqlPath = path.join(__dirname, 'add_user_id_to_submission.sql');
    const sql = fs.readFileSync(sqlPath, 'utf8');
    
    // Split by semicolon and execute each statement
    const statements = sql.split(';').filter(stmt => stmt.trim());
    
    for (const statement of statements) {
      if (statement.trim()) {
        console.log(`Executing: ${statement.trim()}`);
        await new Promise((resolve, reject) => {
          db.query(statement, (err, result) => {
            if (err) {
              if (err.code === 'ER_DUP_KEYNAME' || err.code === 'ER_DUP_FIELDNAME') {
                console.log(`⚠️  Field/constraint already exists: ${err.message}`);
                resolve();
              } else {
                reject(err);
              }
            } else {
              console.log('✅ Statement executed successfully');
              resolve();
            }
          });
        });
      }
    }
    
    console.log('🎉 Migration completed successfully!');
  } catch (error) {
    console.error('❌ Migration failed:', error.message);
  } finally {
    db.end();
  }
};

runMigration();










