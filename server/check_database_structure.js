const db = require('./db');

console.log('🔍 Checking database structure...');

// Check if flood_shelters table exists
db.query("SHOW TABLES LIKE 'flood_shelters'", (err, results) => {
    if (err) {
        console.error('❌ Error checking tables:', err);
        return;
    }
    
    if (results.length === 0) {
        console.log('❌ flood_shelters table does not exist');
        
        // Check if shelter_codes table exists instead
        db.query("SHOW TABLES LIKE 'shelter_codes'", (err, results) => {
            if (err) {
                console.error('❌ Error checking shelter_codes table:', err);
                return;
            }
            
            if (results.length > 0) {
                console.log('✅ shelter_codes table exists');
                // Show structure of shelter_codes table
                db.query("DESCRIBE shelter_codes", (err, results) => {
                    if (err) {
                        console.error('❌ Error describing shelter_codes table:', err);
                        return;
                    }
                    console.log('📋 shelter_codes table structure:');
                    console.table(results);
                });
            } else {
                console.log('❌ Neither flood_shelters nor shelter_codes table exists');
            }
        });
    } else {
        console.log('✅ flood_shelters table exists');
        // Show structure of flood_shelters table
        db.query("DESCRIBE flood_shelters", (err, results) => {
            if (err) {
                console.error('❌ Error describing flood_shelters table:', err);
                return;
            }
            console.log('📋 flood_shelters table structure:');
            console.table(results);
            
            // Count records
            db.query("SELECT COUNT(*) as count FROM flood_shelters", (err, results) => {
                if (err) {
                    console.error('❌ Error counting records:', err);
                    return;
                }
                console.log(`📊 Total records in flood_shelters: ${results[0].count}`);
                process.exit(0);
            });
        });
    }
});

// Show all tables in the database
db.query("SHOW TABLES", (err, results) => {
    if (err) {
        console.error('❌ Error showing tables:', err);
        return;
    }
    console.log('📋 All tables in database:');
    console.table(results);
});
