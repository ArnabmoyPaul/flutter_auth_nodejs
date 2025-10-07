# Migration Guide: From Local Data to Database-Driven Shelter Codes

## Overview
This guide explains how to migrate your Flutter app from using local shelter data (`unique_data.dart`) to fetching shelter codes from the database (`flood_shelters` table).

## What Has Changed

### 1. Server-Side Changes
- **Database Table**: Changed from `shelter_codes` to `flood_shelters`
- **Model Updates**: All database queries now reference the `flood_shelters` table
- **API Endpoints**: Same endpoints, but now fetch from the new table

### 2. Frontend Changes
- **No Changes Required**: The frontend already uses `ShelterCodeService` which fetches from the database
- **Automatic Migration**: Your app will automatically start using database data once the server is updated

## Setup Instructions

### Step 1: Create the Database Table
Run the SQL script to create the `flood_shelters` table:

```sql
-- Use the create_flood_shelters_table.sql file
-- This creates the table structure and inserts sample data
```

### Step 2: Import All Shelter Data
Run the comprehensive import script:

```sql
-- Use the import_all_shelters.sql file
-- This imports all 500+ shelter codes from your unique_data.dart file
```

### Step 3: Restart Your Server
After updating the database, restart your Node.js server:

```bash
cd server
npm start
```

### Step 4: Test the Migration
1. Open your Flutter app
2. Navigate to the Shelter Code selection page
3. Verify that shelter codes are loading from the database
4. Test the search functionality

## Database Schema

The `flood_shelters` table has the following structure:

```sql
CREATE TABLE flood_shelters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    latitude DECIMAL(10, 8) NOT NULL,
    longitude DECIMAL(11, 8) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_code (code),
    INDEX idx_location (latitude, longitude)
);
```

## API Endpoints

Your existing API endpoints remain the same:

- `GET /api/shelter-codes` - Get all shelter codes
- `GET /api/shelter-codes/:id` - Get shelter by ID
- `GET /api/shelter-codes/code/:code` - Get shelter by code
- `GET /api/shelter-codes/search/:prefix` - Search shelters by prefix
- `POST /api/shelter-codes` - Add new shelter
- `PUT /api/shelter-codes/:id` - Update shelter
- `DELETE /api/shelter-codes/:id` - Delete shelter

## Benefits of the Migration

1. **Centralized Data**: All shelter codes are now stored in one database
2. **Real-time Updates**: Changes can be made without app updates
3. **Scalability**: Easy to add new shelters or modify existing ones
4. **Consistency**: All users see the same data
5. **Backup**: Database data can be easily backed up and restored

## Troubleshooting

### Issue: No shelter codes are loading
- Check if the `flood_shelters` table exists
- Verify the table has data
- Check server logs for database connection errors

### Issue: Search not working
- Ensure the database indexes are created
- Check if the search endpoint is responding

### Issue: App crashes when selecting shelter
- Verify the data structure matches the `UniqueShelterCode` model
- Check for null values in the database

## Rollback Plan

If you need to revert to the old system:

1. **Frontend**: No changes needed - it already handles both local and database data
2. **Server**: Change the table references back to `shelter_codes` in `shelterCode.js`
3. **Database**: Keep the `flood_shelters` table as backup

## Next Steps

After successful migration:

1. **Remove Local Data**: You can delete the `unique_data.dart` file once you're confident the database is working
2. **Add New Shelters**: Use the API endpoints to add new shelter codes
3. **Monitor Performance**: Watch for any performance issues with large datasets
4. **Backup Strategy**: Implement regular database backups

## Support

If you encounter any issues during migration:

1. Check the server console for error messages
2. Verify database connectivity
3. Test API endpoints directly (e.g., using Postman)
4. Check the Flutter app console for network errors

