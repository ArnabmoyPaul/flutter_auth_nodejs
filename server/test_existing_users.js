const http = require('http');

console.log('🧪 Testing Login with All Existing Users...');
console.log('==========================================');

// Test with all existing users from your database
const testUsers = [
    {
        email: 'mis@email.com',
        password: 'password123', // You might need to know the actual password
        description: 'Original user (mis)'
    },
    {
        email: 'test@example.com',
        password: 'password123', // You might need to know the actual password
        description: 'Test user'
    },
    {
        email: 'testuser@flutter.com',
        password: 'password123',
        description: 'Flutter test user (we know this works)'
    }
];

function testLogin(email, password) {
    return new Promise((resolve, reject) => {
        const postData = JSON.stringify({
            email: email,
            password: password
        });

        const options = {
            hostname: 'localhost',
            port: 3001,
            path: '/api/signin',
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Content-Length': Buffer.byteLength(postData)
            }
        };

        const req = http.request(options, (res) => {
            let data = '';
            
            res.on('data', (chunk) => {
                data += chunk;
            });
            
            res.on('end', () => {
                try {
                    const response = JSON.parse(data);
                    resolve({ statusCode: res.statusCode, data: response });
                } catch (e) {
                    resolve({ statusCode: res.statusCode, error: data });
                }
            });
        });

        req.on('error', (e) => {
            reject({ error: e.message });
        });

        req.write(postData);
        req.end();
    });
}

async function testAllUsers() {
    console.log('\n📋 Available users for testing:');
    testUsers.forEach((user, index) => {
        console.log(`${index + 1}. ${user.description}`);
        console.log(`   Email: ${user.email}`);
        console.log(`   Password: ${user.password}`);
        console.log('   ---');
    });

    console.log('\n🚀 Testing each user...\n');

    for (let i = 0; i < testUsers.length; i++) {
        const user = testUsers[i];
        console.log(`\n🔐 Testing ${user.description}...`);
        
        try {
            const result = await testLogin(user.email, user.password);
            
            if (result.statusCode === 200) {
                console.log('✅ Login successful!');
                console.log(`   User ID: ${result.data.id}`);
                console.log(`   Name: ${result.data.name}`);
                console.log(`   Email: ${result.data.email}`);
                console.log(`   Token: ${result.data.token.substring(0, 20)}...`);
            } else {
                console.log(`❌ Login failed: ${result.statusCode}`);
                if (result.data && result.data.message) {
                    console.log(`   Error: ${result.data.message}`);
                }
            }
        } catch (error) {
            console.log('❌ Login error:', error);
        }
    }

    console.log('\n🎉 Testing completed!');
    console.log('\n📱 Working credentials for your Flutter app:');
    console.log('==========================================');
    console.log('✅ Email: testuser@flutter.com');
    console.log('   Password: password123');
    console.log('\n💡 If other users failed, you may need to:');
    console.log('   1. Know their actual passwords');
    console.log('   2. Or create new users using the signup feature');
}

testAllUsers();


