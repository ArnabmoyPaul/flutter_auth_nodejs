const express = require('express');
const router = express.Router();
const verifyToken = require('../middleware/auth');
const { saveReport, getReportsByUser } = require('../models/report');

/**
 * @route   POST /api/reports
 * @desc    Submit a new report
 * @access  Private
 */
router.post('/reports', verifyToken, async (req, res) => {
  try {
    // 1. Construct the reportData object from the request body and the authenticated user's ID
    const reportData = {
      shelterCode: req.body.shelterCode,
      majorTaskId: req.body.majorTaskId,
      subTaskIds: req.body.subTaskIds,
      comment: req.body.comment,
      photoPaths: req.body.photoPaths,
      photoCaptions: req.body.photoCaptions,
      gps: req.body.gps,
      userId: req.userId // Injected by the verifyToken middleware
    };

    // 2. Basic validation to ensure required fields are present
    if (!reportData.shelterCode || !reportData.majorTaskId) {
      return res.status(400).json({ message: 'Missing required fields: shelterCode and majorTaskId are required.' });
    }

    // 3. Call the async saveReport function and wait for it to complete
    // This function handles the database transaction (begin, commit, rollback)
    const submissionId = await saveReport(reportData);
    
    // 4. If successful, send a 201 Created response with the new submission ID
    res.status(201).json({
      message: 'Report submitted successfully',
      submissionId: submissionId
    });

  } catch (error) {
    // 5. If any error occurs in the try block (including within saveReport), it's caught here
    console.error('Failed to save report:', error);
    res.status(500).json({ message: 'Server error while saving report' });
  }
});


/**
 * @route   GET /api/reports
 * @desc    Get all reports for the authenticated user
 * @access  Private
 */
router.get('/reports', verifyToken, async (req, res) => {
    try {
        // 1. Call the async getReportsByUser function with the authenticated user's ID
        const reports = await getReportsByUser(req.userId);

        // 2. If successful, send a 200 OK response with the fetched reports
        res.status(200).json(reports);
        
    } catch (error) {
        // 3. If any error occurs, log it and send a 500 Server Error response
        console.error('Failed to fetch reports:', error);
        res.status(500).json({ message: 'Server error while fetching reports' });
    }
});


module.exports = router;
