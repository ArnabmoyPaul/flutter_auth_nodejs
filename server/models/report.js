const util = require('util');
const db = require('../db');

// Promisify the mysql connection methods to allow the use of async/await
// This converts the callback-based functions into promise-based functions.
const beginTransaction = util.promisify(db.beginTransaction).bind(db);
const query = util.promisify(db.query).bind(db);
const commit = util.promisify(db.commit).bind(db);
const rollback = util.promisify(db.rollback).bind(db);

/**
 * Saves a complete report to the database using a transaction.
 * This function is atomic: either all data is saved, or no data is saved.
 * @param {object} reportData - The report data to save.
 * @returns {Promise<number>} - A promise that resolves with the ID of the new submission.
 * @throws {Error} - Throws an error if the database transaction fails.
 */
const saveReport = async (reportData) => {
    const {
        shelterCode,
        majorTaskId,
        subTaskIds,
        comment,
        photoPaths,
        photoCaptions,
        gps,
        userId
    } = reportData;

    // 1. Start a new database transaction.
    await beginTransaction();

    try {
        // 2. Insert the main report data into the 'submission' table.
        const submissionSql = `
            INSERT INTO submission (
                shelter,
                datetime,
                status,
                major_task_id,
                field_comments_engineer,
                gps,
                user_id
            ) VALUES (?, NOW(), 'pending', ?, ?, ?, ?)
        `;
        const submissionResult = await query(submissionSql, [shelterCode, majorTaskId, comment, gps, userId]);
        const submissionId = submissionResult.insertId;

        // 3. If there are sub-tasks, insert them into the 'submission_subtasks' table.
        if (subTaskIds && subTaskIds.length > 0) {
            const subTaskValues = subTaskIds.map(subTaskId => [submissionId, subTaskId]);
            const subTaskSql = 'INSERT INTO submission_subtasks (submission_id, sub_task_id) VALUES ?';
            await query(subTaskSql, [subTaskValues]);
        }

        // 4. If there are photos, insert their paths and captions into the 'photos' table.
        if (photoPaths && photoPaths.length > 0) {
            const photoValues = photoPaths.map((path, index) => [
                submissionId,
                path,
                photoCaptions ? photoCaptions[index] || '' : '' // Handle case where captions might not exist
            ]);
            const photoSql = 'INSERT INTO photos (submission_id, photo_path, caption) VALUES ?';
            await query(photoSql, [photoValues]);
        }

        // 5. If all previous queries succeeded, commit the transaction to save the changes permanently.
        await commit();

        // 6. Return the ID of the newly created submission.
        return submissionId;

    } catch (error) {
        // 7. If any of the 'await' calls in the 'try' block failed, this 'catch' block will execute.
        
        // a. Roll back the transaction to undo any partial changes.
        await rollback();
        
        // b. Re-throw the error so it can be caught by the route handler in 'reportRoutes.js'.
        // This allows the route to send a 500 Server Error response.
        throw error;
    }
};

/**
 * Retrieves all reports submitted by a specific user.
 * @param {number} userId - The ID of the user.
 * @returns {Promise<Array>} - A promise that resolves with an array of report objects.
 */
const getReportsByUser = async (userId) => {
    const sql = `
        SELECT
            s.id,
            s.shelter,
            s.datetime,
            s.status,
            s.field_comments_engineer as comment,
            s.gps,
            mt.title as major_task_title,
            GROUP_CONCAT(DISTINCT st.title SEPARATOR ', ') as sub_task_titles,
            GROUP_CONCAT(DISTINCT p.photo_path SEPARATOR ', ') as photo_paths
        FROM submission s
        LEFT JOIN major_tasks mt ON s.major_task_id = mt.id
        LEFT JOIN submission_subtasks ss ON s.id = ss.submission_id
        LEFT JOIN sub_tasks st ON ss.sub_task_id = st.id
        LEFT JOIN photos p ON s.id = p.submission_id
        WHERE s.user_id = ?
        GROUP BY s.id
        ORDER BY s.datetime DESC
    `;
    const results = await query(sql, [userId]);
    return results;
};

// Export the functions to be used in other files (like reportRoutes.js)
module.exports = {
    saveReport,
    getReportsByUser
};
