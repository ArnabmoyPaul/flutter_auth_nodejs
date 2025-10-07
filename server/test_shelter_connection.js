const { getAllShelterCodes } = require('./models/shelterCode');

console.log('🧪 Testing shelter code connection...');

getAllShelterCodes((err, results) => {
    if (err) {
        console.error('❌ Error:', err);
        return;
    }
    
    console.log('✅ Connection successful!');
    console.log(`📊 Found ${results.length} shelter codes`);
    
    if (results.length > 0) {
        console.log('📋 Sample data:');
        console.table(results.slice(0, 3));
    }
    
    process.exit(0);
});

