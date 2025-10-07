const util = require('util');
const db = require('../db');

const query = util.promisify(db.query).bind(db);

const getAllMajorTasks = async () => {
    const sql = 'SELECT id, title FROM major_tasks ORDER BY id';
    const rows = await query(sql);
    return rows.map(r => ({ id: String(r.id), title: r.title }));
};

const getSubTasksByMajorId = async (majorTaskId) => {
    const sql = 'SELECT id, title FROM sub_tasks WHERE major_task_id = ? ORDER BY id';
    const rows = await query(sql, [majorTaskId]);
    return rows.map(r => ({ id: String(r.id), title: r.title }));
};

const getAllMajorWithSubs = async () => {
    const sql = `
        SELECT mt.id AS majorId, mt.title AS majorTitle, st.id AS subId, st.title AS subTitle
        FROM major_tasks mt
        LEFT JOIN sub_tasks st ON st.major_task_id = mt.id
        ORDER BY mt.id, st.id
    `;
    const rows = await query(sql);
    
    const byMajor = new Map();
    for (const row of rows) {
        const majorId = String(row.majorId);
        if (!byMajor.has(majorId)) {
            byMajor.set(majorId, {
                id: majorId,
                title: row.majorTitle,
                subTasks: [],
            });
        }
        if (row.subId != null) {
            byMajor.get(majorId).subTasks.push({
                id: String(row.subId),
                title: row.subTitle
            });
        }
    }
    return Array.from(byMajor.values());
};

module.exports = {
    getAllMajorTasks,
    getSubTasksByMajorId,
    getAllMajorWithSubs,
};
