const db = require('./db');

console.log('🔍 Checking users table structure...');
console.log('==================================');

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
            process.exit(1);
        }
        
        console.log('✅ Users table exists');
        
        // Get table structure
        db.query('DESCRIBE users', (err, results) => {
            if (err) {
                console.error('❌ Error describing users table:', err.message);
                process.exit(1);
            }
            
            console.log('\n📋 Users table structure:');
            console.log('========================');
            results.forEach((column) => {
                console.log(`- ${column.Field}: ${column.Type} ${column.Null === 'NO' ? 'NOT NULL' : 'NULL'} ${column.Key ? `(${column.Key})` : ''}`);
            });
            
            // Get all data from users table
            console.log('\n📊 All users data:');
            console.log('==================');
            db.query('SELECT * FROM users', (err, results) => {
                if (err) {
                    console.error('❌ Error querying users:', err.message);
                    process.exit(1);
                }
                
                if (results.length === 0) {
                    console.log('❌ No users found in database');
                    console.log('\n💡 You need to create a user first.');
                    console.log('You can either:');
                    console.log('1. Use the signup feature in your Flutter app');
                    console.log('2. Or manually insert a user into the database');
                } else {
                    console.log(`Found ${results.length} user(s):`);
                    results.forEach((user, index) => {
                        console.log(`\n${index + 1}. User Record:`);
                        Object.keys(user).forEach(key => {
                            if (key === 'password') {
                                console.log(`   ${key}: [HIDDEN - ${user[key].length} characters]`);
                            } else {
                                console.log(`   ${key}: ${user[key]}`);
                            }
                        });
                    });
                    
                    console.log('\n🔑 To login, use any of the email addresses above');
                    console.log('📱 Open your Flutter app and try logging in with:');
                    results.forEach((user) => {
                        if (user.email_address) {
                            console.log(`   Email: ${user.email_address}`);
                            console.log(`   Username: ${user.username}`);
                        }
                    });
                    
                    console.log('\n⚠️  IMPORTANT: Your database structure is different from what the app expects!');
                    console.log('   The app expects: name, email, password');
                    console.log('   Your database has: username, email_address, password');
                    console.log('\n💡 You need to update the authentication code to match your database structure.');
                }
                
                db.end();
            });
        });
    });
});
