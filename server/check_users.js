const db = require('./db');

console.log('🔍 Checking users table and getting credentials...');
console.log('================================================');

// Test database connection first
db.query('SELECT 1', (err, results) => {
    if (err) {
        console.error('❌ Database connection failed:', err.message);
        process.exit(1);
    }
    console.log('✅ Database connection successful');
    
    // Check if users table exists
    db.query('SHOW TABLES LIKE "users"', (err, results) => {
        if (err) {
            console.error('❌ Error checking users table:', err.message);
            process.exit(1);
        }
        
        if (results.length === 0) {
            console.log('❌ Users table does not exist!');
            console.log('\n📝 You need to create the users table first.');
            console.log('Run: node setup_database.js');
            process.exit(1);
        }
        
        console.log('✅ Users table exists');
        
        // Get all users (without passwords for security)
        db.query('SELECT id, name, email, created_at FROM users ORDER BY id', (err, results) => {
            if (err) {
                console.error('❌ Error querying users:', err.message);
                process.exit(1);
            }
            
            console.log(`\n📊 Found ${results.length} user(s) in database:`);
            console.log('==========================================');
            
            if (results.length === 0) {
                console.log('❌ No users found in database');
                console.log('\n💡 You need to create a user first.');
                console.log('You can either:');
                console.log('1. Use the signup feature in your Flutter app');
                console.log('2. Or manually insert a user into the database');
            } else {
                results.forEach((user, index) => {
                    console.log(`${index + 1}. ID: ${user.id}`);
                    console.log(`   Name: ${user.name}`);
                    console.log(`   Email: ${user.email}`);
                    console.log(`   Created: ${user.created_at}`);
                    console.log('   ---');
                });
                
                console.log('\n🔑 To login, use any of the email addresses above');
                console.log('📱 Open your Flutter app and try logging in with:');
                results.forEach((user) => {
                    console.log(`   Email: ${user.email}`);
                });
                console.log('\n⚠️  Note: You\'ll need to know the password for these accounts');
                console.log('   If you don\'t know the password, you can:');
                console.log('   1. Use the signup feature to create a new account');
                console.log('   2. Or reset the password in the database');
            }
            
            // Check if shelter_codes table exists
            console.log('\n🔍 Checking shelter_codes table...');
            db.query('SHOW TABLES LIKE "shelter_codes"', (err, results) => {
                if (err) {
                    console.error('❌ Error checking shelter_codes table:', err.message);
                } else if (results.length === 0) {
                    console.log('❌ shelter_codes table does not exist');
                    console.log('💡 Run: node fix_database.js to set up shelter codes');
                } else {
                    console.log('✅ shelter_codes table exists');
                    db.query('SELECT COUNT(*) as count FROM shelter_codes', (err, results) => {
                        if (err) {
                            console.error('❌ Error counting shelter codes:', err.message);
                        } else {
                            console.log(`📊 Found ${results[0].count} shelter codes`);
                        }
                        db.end();
                    });
                }
            });
        });
    });
});
