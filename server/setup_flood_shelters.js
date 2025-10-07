const db = require('./db');

console.log('🚀 Setting up flood_shelters table...');

// Step 1: Create the flood_shelters table
const createTableQuery = `
CREATE TABLE IF NOT EXISTS flood_shelters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    latitude DECIMAL(10, 8) NOT NULL,
    longitude DECIMAL(11, 8) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_code (code),
    INDEX idx_location (latitude, longitude)
)`;

db.query(createTableQuery, (err, results) => {
    if (err) {
        console.error('❌ Error creating flood_shelters table:', err);
        return;
    }
    console.log('✅ flood_shelters table created successfully');
    
    // Step 2: Check if table has data
    db.query("SELECT COUNT(*) as count FROM flood_shelters", (err, results) => {
        if (err) {
            console.error('❌ Error checking table data:', err);
            return;
        }
        
        const recordCount = results[0].count;
        console.log(`📊 Current records in flood_shelters: ${recordCount}`);
        
        if (recordCount === 0) {
            console.log('📝 Inserting sample shelter data...');
            insertSampleData();
        } else {
            console.log('✅ Table already has data, skipping insertion');
            process.exit(0);
        }
    });
});

function insertSampleData() {
    const sampleData = [
        ['NIL-001', 26.298908, 88.776003],
        ['NIL-002', 26.292126, 88.782559],
        ['NIL-003', 26.233399, 88.790051],
        ['NIL-004', 26.248584, 88.778211],
        ['NIL-005', 26.279185, 88.802459],
        ['LAL-001', 26.190556, 89.062308],
        ['LAL-002', 26.184965, 89.096693],
        ['LAL-003', 26.170421, 89.097898],
        ['SUN-001', 25.041689, 91.279232],
        ['SUN-002', 25.031842, 91.268803],
        ['GAI-001', 25.316944, 89.583056],
        ['GAI-002', 25.325833, 89.586667],
        ['GOP-001', 23.095720, 89.899010],
        ['GOP-002', 22.971545, 89.841878],
        ['KUR-001', 26.062977, 89.702364],
        ['KUR-002', 26.115242, 89.652390],
        ['HAB-001', 24.594747, 91.287678],
        ['HAB-002', 24.562500, 91.272222],
        ['PAB-001', 23.988501, 89.637332],
        ['PAB-002', 23.886814, 89.627894],
        ['SIR-001', 24.323304, 89.731283],
        ['SIR-002', 24.354468, 89.735920],
        ['RAN-001', 25.931667, 89.108056],
        ['RAN-002', 25.842222, 89.293333],
        ['RAJ-001', 23.652781, 89.573280],
        ['RAJ-002', 23.625497, 89.527562],
        ['FAR-001', 23.313570, 89.636493],
        ['FAR-002', 23.318727, 89.703596],
        ['MAD-001', 23.110048, 90.261823],
        ['MAD-002', 23.121484, 90.181836],
        ['BOG-001', 24.988253, 89.428813],
        ['BOG-002', 24.844143, 89.511074]
    ];
    
    const insertQuery = `INSERT INTO flood_shelters (code, latitude, longitude) VALUES ?`;
    
    db.query(insertQuery, [sampleData], (err, results) => {
        if (err) {
            console.error('❌ Error inserting sample data:', err);
            return;
        }
        
        console.log(`✅ Successfully inserted ${results.affectedRows} sample shelter records`);
        
        // Verify the insertion
        db.query("SELECT COUNT(*) as count FROM flood_shelters", (err, results) => {
            if (err) {
                console.error('❌ Error verifying insertion:', err);
                return;
            }
            
            console.log(`📊 Total records now in flood_shelters: ${results[0].count}`);
            console.log('🎉 Database setup completed successfully!');
            process.exit(0);
        });
    });
}

