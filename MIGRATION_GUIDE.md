# Step-by-Step Guide: Converting Unique Data from Dart to MySQL Database

## Overview
This guide will help you migrate your unique shelter codes data from the Dart file (`lib/data/unique_data.dart`) to a MySQL database while maintaining all existing functionality.

## Prerequisites
- MySQL server installed and running
- Node.js and npm installed
- Your Flutter app and Node.js server already set up

## Step 1: Database Setup

### 1.1 Create MySQL Database
```sql
CREATE DATABASE IF NOT EXISTS your_database_name;
USE your_database_name;
```

### 1.2 Run the Database Setup Script
Execute the generated SQL script to create the table and insert all data:

```bash
# Option 1: Using MySQL command line
mysql -u your_username -p your_database_name < server/complete_database_setup.sql

# Option 2: Using MySQL Workbench or phpMyAdmin
# Copy and paste the contents of server/complete_database_setup.sql
```

The script will:
- Create the `shelter_codes` table with proper structure
- Insert all 831 shelter codes from your Dart data
- Create indexes for better performance

### 1.3 Verify Database Setup
```sql
-- Check if table was created
DESCRIBE shelter_codes;

-- Check total number of records
SELECT COUNT(*) FROM shelter_codes;

-- Check a few sample records
SELECT * FROM shelter_codes LIMIT 5;
```

## Step 2: Environment Configuration

### 2.1 Update .env File
Create or update your `server/.env` file:

```env
DB_HOST=localhost
DB_USER=your_mysql_username
DB_PASSWORD=your_mysql_password
DB_NAME=your_database_name
PORT=3001
JWT_SECRET=your_jwt_secret
```

### 2.2 Test Database Connection
```bash
cd server
npm install
node -e "require('./db.js')"
```

You should see: "database connection successful"

## Step 3: Update Flutter App

### 3.1 Update Shelter Code Service
Replace the content in `lib/services/shelter_code_service.dart`:

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/unique_shelter_code_model.dart';
import '../utils/constants.dart';

class ShelterCodeService {
  static const String baseUrl = ApiConstants.baseUrl;

  // Get all shelter codes from database
  static Future<List<UniqueShelterCode>> getAllShelterCodes() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/shelter-codes'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => UniqueShelterCode.fromMap(json)).toList();
      } else {
        throw Exception('Failed to load shelter codes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching shelter codes: $e');
    }
  }

  // Get shelter code by ID
  static Future<UniqueShelterCode?> getShelterCodeById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/shelter-codes/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return UniqueShelterCode.fromMap(data);
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw Exception('Failed to load shelter code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching shelter code: $e');
    }
  }

  // Get shelter code by code
  static Future<UniqueShelterCode?> getShelterCodeByCode(String code) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/shelter-codes/code/$code'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return UniqueShelterCode.fromMap(data);
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw Exception('Failed to load shelter code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching shelter code: $e');
    }
  }

  // Search shelter codes by prefix
  static Future<List<UniqueShelterCode>> searchShelterCodes(String prefix) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/shelter-codes/search/$prefix'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => UniqueShelterCode.fromMap(json)).toList();
      } else {
        throw Exception('Failed to search shelter codes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching shelter codes: $e');
    }
  }
}
```

### 3.2 Update Unique Shelter Code Model
Update `lib/models/unique_shelter_code_model.dart`:

```dart
class UniqueShelterCode {
  final int? id;
  final String code;
  final double latitude;
  final double longitude;
  final String? createdAt;
  final String? updatedAt;

  UniqueShelterCode({
    this.id,
    required this.code,
    required this.latitude,
    required this.longitude,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code, 
      'latitude': latitude, 
      'longitude': longitude,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  factory UniqueShelterCode.fromMap(Map<String, dynamic> map) {
    return UniqueShelterCode(
      id: map['id']?.toInt(),
      code: map['code'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      createdAt: map['created_at'],
      updatedAt: map['updated_at'],
    );
  }

  @override
  String toString() =>
      'UniqueShelterCode(id: $id, code: $code, latitude: $latitude, longitude: $longitude)';
}
```

### 3.3 Update Screens to Use Database
Update your screens to use the new service instead of the static data:

```dart
// In your shelter code screen
class ShelterCodeScreen extends StatefulWidget {
  @override
  _ShelterCodeScreenState createState() => _ShelterCodeScreenState();
}

class _ShelterCodeScreenState extends State<ShelterCodeScreen> {
  List<UniqueShelterCode> shelterCodes = [];
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _loadShelterCodes();
  }

  Future<void> _loadShelterCodes() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final codes = await ShelterCodeService.getAllShelterCodes();
      setState(() {
        shelterCodes = codes;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text('Shelter Codes')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (error != null) {
      return Scaffold(
        appBar: AppBar(title: Text('Shelter Codes')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: $error'),
              ElevatedButton(
                onPressed: _loadShelterCodes,
                child: Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Shelter Codes')),
      body: ListView.builder(
        itemCount: shelterCodes.length,
        itemBuilder: (context, index) {
          final shelter = shelterCodes[index];
          return ListTile(
            title: Text(shelter.code),
            subtitle: Text('${shelter.latitude}, ${shelter.longitude}'),
            onTap: () {
              // Handle shelter selection
            },
          );
        },
      ),
    );
  }
}
```

## Step 4: Test the Migration

### 4.1 Start the Server
```bash
cd server
npm run dev
```

### 4.2 Test API Endpoints
```bash
# Test getting all shelter codes
curl http://localhost:3001/api/shelter-codes

# Test getting a specific shelter code
curl http://localhost:3001/api/shelter-codes/1

# Test searching by prefix
curl http://localhost:3001/api/shelter-codes/search/NIL

# Test adding a new shelter code
curl -X POST http://localhost:3001/api/shelter-codes \
  -H "Content-Type: application/json" \
  -d '{"code":"TEST-001","latitude":25.0,"longitude":90.0}'
```

### 4.3 Test Flutter App
1. Run your Flutter app
2. Navigate to the shelter codes screen
3. Verify that all data is loading from the database
4. Test search functionality
5. Test any other features that use shelter codes

## Step 5: Remove Old Dart Data (Optional)

Once you've confirmed everything is working:

1. **Backup the old file**: `cp lib/data/unique_data.dart lib/data/unique_data.dart.backup`
2. **Remove the static data**: You can either delete the file or keep it as a backup
3. **Update imports**: Remove any imports of the old `unique_data.dart` file

## Step 6: Additional Features

### 6.1 Add Caching (Optional)
Implement local caching in your Flutter app to improve performance:

```dart
// Add to your service
static Future<List<UniqueShelterCode>> getAllShelterCodesWithCache() async {
  // Check local cache first
  // If not available or expired, fetch from server
  // Store in cache
}
```

### 6.2 Add Offline Support (Optional)
Implement offline functionality using local storage:

```dart
// Store data locally when online
// Use local data when offline
// Sync when connection is restored
```

## Troubleshooting

### Common Issues:

1. **Database Connection Error**
   - Check your `.env` file configuration
   - Verify MySQL server is running
   - Check database credentials

2. **CORS Issues**
   - Update CORS configuration in `server/index.js`
   - Ensure your Flutter app's IP is allowed

3. **Data Not Loading**
   - Check server logs for errors
   - Verify API endpoints are working
   - Check network connectivity

4. **Performance Issues**
   - Add database indexes
   - Implement pagination for large datasets
   - Add caching layer

## Benefits of This Migration

1. **Scalability**: Easy to add/update shelter codes without app updates
2. **Performance**: Database queries are faster than parsing large Dart files
3. **Flexibility**: Can add new features like search, filtering, geolocation
4. **Maintainability**: Centralized data management
5. **Real-time Updates**: Changes reflect immediately across all users

## API Endpoints Summary

- `GET /api/shelter-codes` - Get all shelter codes
- `GET /api/shelter-codes/:id` - Get shelter code by ID
- `GET /api/shelter-codes/code/:code` - Get shelter code by code
- `POST /api/shelter-codes` - Add new shelter code
- `PUT /api/shelter-codes/:id` - Update shelter code
- `DELETE /api/shelter-codes/:id` - Delete shelter code
- `GET /api/shelter-codes/search/:prefix` - Search by prefix

## Database Schema

```sql
CREATE TABLE shelter_codes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,
    latitude DECIMAL(10, 8) NOT NULL,
    longitude DECIMAL(11, 8) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

Your migration is now complete! The functionality remains the same, but now you have a robust, scalable database-driven solution. 