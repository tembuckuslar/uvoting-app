const express = require('express');
const router = express.Router();
const Vote = require('../models/Vote');
const Candidate = require('../models/Candidate');

// Results per election
router.get('/results/:electionId', async (req, res) => {
  try {
    const electionId = req.params.electionId;

    const results = await Vote.aggregate([
      {
        $lookup: {
          from: 'candidates',
          localField: 'candidate',
          foreignField: '_id',
          as: 'candidateInfo'
        }
      },
      { $unwind: '$candidateInfo' },
      { $match: { 'candidateInfo.election': electionId } },
      {
        $group: {
          _id: '$candidateInfo._id',
          candidateName: { $first: '$candidateInfo.name' },
          votes: { $sum: 1 }
        }
      },
      { $sort: { votes: -1 } }
    ]);

    res.json(results);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;

