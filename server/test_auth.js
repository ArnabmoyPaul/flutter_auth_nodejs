const http = require('http');

console.log('🧪 Testing Authentication with existing users...');
console.log('==============================================');

// Test credentials from your database
const testUsers = [
    {
        email: 'mis@email.com',
        password: 'password123' // You'll need to know the actual password
    },
    {
        email: 'test@example.com',
        password: 'password123' // You'll need to know the actual password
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
                    reject({ statusCode: res.statusCode, error: data });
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

async function runTests() {
    console.log('\n📋 Available test users:');
    testUsers.forEach((user, index) => {
        console.log(`${index + 1}. Email: ${user.email}`);
    });

    console.log('\n⚠️  Note: You need to know the actual passwords for these accounts.');
    console.log('   If you don\'t know the passwords, you can:');
    console.log('   1. Check the database for the actual password hashes');
    console.log('   2. Create a new user using the signup feature');
    console.log('   3. Or reset the password in the database');

    console.log('\n🚀 Testing server connection...');
    
    // Test server connection
    const testOptions = {
        hostname: 'localhost',
        port: 3001,
        path: '/api/test',
        method: 'GET'
    };

    const testReq = http.request(testOptions, (res) => {
        let data = '';
        
        res.on('data', (chunk) => {
            data += chunk;
        });
        
        res.on('end', () => {
            if (res.statusCode === 200) {
                console.log('✅ Server is running and accessible');
                console.log('📝 Server response:', data);
                
                console.log('\n💡 To test login, start your Flutter app and try:');
                console.log('   Email: mis@email.com');
                console.log('   Email: test@example.com');
                console.log('\n🔧 If login fails, check the password or create a new account.');
            } else {
                console.log(`❌ Server test failed: ${res.statusCode}`);
                console.log('Response:', data);
            }
        });
    });

    testReq.on('error', (e) => {
        console.log(`❌ Server connection failed: ${e.message}`);
        console.log('\n💡 Make sure your server is running:');
        console.log('   npm run dev');
    });

    testReq.end();
}

runTests();
