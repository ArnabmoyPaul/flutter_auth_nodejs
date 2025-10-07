const db = require('./db');
const bcrypt = require('bcryptjs');

console.log('👤 Creating a test user with known credentials...');
console.log('==============================================');

async function createTestUser() {
    try {
        // Test user credentials
        const testUser = {
            username: 'testuser_flutter',
            email: 'testuser@flutter.com',
            password: 'password123'
        };

        console.log('📝 Creating user with:');
        console.log(`   Username: ${testUser.username}`);
        console.log(`   Email: ${testUser.email}`);
        console.log(`   Password: ${testUser.password}`);

        // Check if user already exists
        db.query("SELECT * FROM users WHERE email_address = ?", [testUser.email], async (err, results) => {
            if (err) {
                console.error('❌ Error checking existing user:', err.message);
                process.exit(1);
            }

            if (results.length > 0) {
                console.log('⚠️  User already exists with this email');
                console.log('💡 You can use these credentials to login:');
                console.log(`   Email: ${testUser.email}`);
                console.log(`   Password: ${testUser.password}`);
                process.exit(0);
            }

            // Hash the password
            const hashedPassword = await bcrypt.hash(testUser.password, 12);

            // Insert the new user
            const insertQuery = `
                INSERT INTO users (
                    User_type_id, 
                    username, 
                    email_address, 
                    mobile_number, 
                    designation_id, 
                    password, 
                    created_by, 
                    created_date, 
                    updated_by, 
                    updated_date, 
                    isRemoved, 
                    organization_id
                ) VALUES (?, ?, ?, ?, ?, ?, ?, NOW(), ?, NOW(), ?, ?)
            `;

            const insertValues = [
                1, // User_type_id
                testUser.username,
                testUser.email,
                null, // mobile_number
                null, // designation_id
                hashedPassword,
                1, // created_by
                1, // updated_by
                0, // isRemoved
                1  // organization_id
            ];

            db.query(insertQuery, insertValues, (err, result) => {
                if (err) {
                    console.error('❌ Error creating user:', err.message);
                    process.exit(1);
                }

                console.log('✅ Test user created successfully!');
                console.log(`   User ID: ${result.insertId}`);
                console.log('\n🔑 Login credentials for your Flutter app:');
                console.log('==========================================');
                console.log(`   Email: ${testUser.email}`);
                console.log(`   Password: ${testUser.password}`);
                console.log('\n📱 Use these credentials in your Flutter app to login.');
                
                db.end();
            });
        });

    } catch (error) {
        console.error('❌ Error:', error.message);
        process.exit(1);
    }
}

createTestUser();
