const http = require('http');

console.log('🧪 Testing Login with Existing Users...');
console.log('======================================');

// Test with the user we know has a bcrypt hashed password
const testUser = {
    email: 'testuser@flutter.com',
    password: 'password123'
};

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

async function runTest() {
    console.log('\n📋 Testing login with:');
    console.log(`   Email: ${testUser.email}`);
    console.log(`   Password: ${testUser.password}`);

    console.log('\n🚀 Testing server connection...');
    
    // Test server connection first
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
                
                // Now test login
                console.log('\n🔐 Testing login...');
                testLogin(testUser.email, testUser.password)
                    .then(result => {
                        if (result.statusCode === 200) {
                            console.log('✅ Login successful!');
                            console.log('📝 Response:', JSON.stringify(result.data, null, 2));
                            console.log('\n🎉 Authentication is working correctly!');
                            console.log('\n📱 You can now use these credentials in your Flutter app:');
                            console.log(`   Email: ${testUser.email}`);
                            console.log(`   Password: ${testUser.password}`);
                        } else {
                            console.log(`❌ Login failed: ${result.statusCode}`);
                            console.log('Response:', result.data);
                        }
                    })
                    .catch(error => {
                        console.log('❌ Login error:', error);
                    });
            } else {
                console.log(`❌ Server test failed: ${res.statusCode}`);
                console.log('Response:', data);
                console.log('\n💡 Make sure your server is running: npm run dev');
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

runTest();


