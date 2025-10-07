const db = require('./db');

console.log('🔍 Verifying flood_shelters table structure...');

// Check table structure
db.query("DESCRIBE flood_shelters", (err, results) => {
    if (err) {
        console.error('❌ Error describing flood_shelters table:', err);
        return;
    }
    
    console.log('📋 flood_shelters table structure:');
    console.table(results);
    
    // Check if we have the required columns
    const columns = results.map(row => row.Field);
    const requiredColumns = ['id', 'code', 'latitude', 'longitude'];
    
    console.log('\n🔍 Checking required columns...');
    requiredColumns.forEach(col => {
        if (columns.includes(col)) {
            console.log(`✅ ${col} column exists`);
        } else {
            console.log(`❌ ${col} column missing`);
        }
    });
    
    // Test a sample query
    console.log('\n🧪 Testing sample query...');
    db.query("SELECT code, latitude, longitude FROM flood_shelters LIMIT 5", (err, results) => {
        if (err) {
            console.error('❌ Error in sample query:', err);
            return;
        }
        
        console.log('✅ Sample query successful!');
        console.log('📊 Sample data:');
        console.table(results);
        
        // Count total records
        db.query("SELECT COUNT(*) as count FROM flood_shelters", (err, results) => {
            if (err) {
                console.error('❌ Error counting records:', err);
                return;
            }
            
            console.log(`📊 Total records in flood_shelters: ${results[0].count}`);
            console.log('🎉 Table verification completed successfully!');
            process.exit(0);
        });
    });
});

