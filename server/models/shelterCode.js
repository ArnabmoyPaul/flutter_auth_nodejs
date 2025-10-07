const db = require('../db');

// Function to determine which table to use
const getTableName = (callback) => {
    // First check if flood_shelters exists
    db.query("SHOW TABLES LIKE 'flood_shelters'", (err, results) => {
        if (err) {
            callback(err, null);
            return;
        }
        
        if (results.length > 0) {
            callback(null, 'flood_shelters');
        } else {
            // Fallback to shelter_codes table
            db.query("SHOW TABLES LIKE 'shelter_codes'", (err, results) => {
                if (err) {
                    callback(err, null);
                    return;
                }
                
                if (results.length > 0) {
                    callback(null, 'shelter_codes');
                } else {
                    callback(new Error('Neither flood_shelters nor shelter_codes table exists'), null);
                }
            });
        }
    });
};

// Function to get all shelter codes
const getAllShelterCodes = (callback) => {
    getTableName((err, tableName) => {
        if (err) {
            callback(err, null);
            return;
        }
        
        const query = `SELECT id, unique_db_id as code, latitude, longitude FROM ${tableName} ORDER BY unique_db_id`;
        db.query(query, (err, results) => {
            if (err) {
                callback(err, null);
                return;
            }
            callback(null, results);
        });
    });
};

// Function to get shelter code by ID
const getShelterCodeById = (id, callback) => {
    getTableName((err, tableName) => {
        if (err) {
            callback(err, null);
            return;
        }
        
        const query = `SELECT id, unique_db_id as code, latitude, longitude FROM ${tableName} WHERE id = ?`;
        db.query(query, [id], (err, results) => {
            if (err) {
                callback(err, null);
                return;
            }
            callback(null, results[0]);
        });
    });
};

// Function to get shelter code by code
const getShelterCodeByCode = (code, callback) => {
    getTableName((err, tableName) => {
        if (err) {
            callback(err, null);
            return;
        }
        
        const query = `SELECT id, unique_db_id as code, latitude, longitude FROM ${tableName} WHERE unique_db_id = ?`;
        db.query(query, [code], (err, results) => {
            if (err) {
                callback(err, null);
                return;
            }
            callback(null, results[0]);
        });
    });
};

// Function to add a new shelter code
const addShelterCode = (code, latitude, longitude, callback) => {
    getTableName((err, tableName) => {
        if (err) {
            callback(err, null);
            return;
        }
        
        const query = `INSERT INTO ${tableName} (unique_db_id, latitude, longitude) VALUES (?, ?, ?)`;
        db.query(query, [code, latitude, longitude], (err, results) => {
            if (err) {
                callback(err, null);
                return;
            }
            callback(null, results.insertId);
        });
    });
};

// Function to update a shelter code
const updateShelterCode = (id, code, latitude, longitude, callback) => {
    getTableName((err, tableName) => {
        if (err) {
            callback(err, null);
            return;
        }
        
        const query = `UPDATE ${tableName} SET unique_db_id = ?, latitude = ?, longitude = ? WHERE id = ?`;
        db.query(query, [code, latitude, longitude, id], (err, results) => {
            if (err) {
                callback(err, null);
                return;
            }
            callback(null, results.affectedRows > 0);
        });
    });
};

// Function to delete a shelter code
const deleteShelterCode = (id, callback) => {
    getTableName((err, tableName) => {
        if (err) {
            callback(err, null);
            return;
        }
        
        const query = `DELETE FROM ${tableName} WHERE id = ?`;
        db.query(query, [id], (err, results) => {
            if (err) {
                callback(err, null);
                return;
            }
            callback(null, results.affectedRows > 0);
        });
    });
};

// Function to search shelter codes by prefix
const searchShelterCodesByPrefix = (prefix, callback) => {
    getTableName((err, tableName) => {
        if (err) {
            callback(err, null);
            return;
        }
        
        const query = `SELECT id, unique_db_id as code, latitude, longitude FROM ${tableName} WHERE unique_db_id LIKE ? ORDER BY unique_db_id`;
        db.query(query, [`${prefix}%`], (err, results) => {
            if (err) {
                callback(err, null);
                return;
            }
            callback(null, results);
        });
    });
};

module.exports = {
    getAllShelterCodes,
    getShelterCodeById,
    getShelterCodeByCode,
    addShelterCode,
    updateShelterCode,
    deleteShelterCode,
    searchShelterCodesByPrefix
}; 