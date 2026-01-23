const express = require('express');
const router = express.Router();
const mongoose = require('mongoose');
const Vote = require('../models/Vote');

// 👉 Cast a vote
router.post('/cast', async (req, res) => {
  try {
    const { candidate, election, voterId } = req.body;

    if (!candidate || !election || !voterId) {
      return res.status(400).json({ error: 'candidate, election, and voterId are required' });
    }

    const newVote = new Vote({ candidate, election, voterId });
    await newVote.save();

    res.json({ message: 'Vote cast successfully', vote: newVote });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

// 👉 Get results (tallies per candidate)
router.get('/results/:electionId', async (req, res) => {
  try {
    const results = await Vote.aggregate([
      { $match: { election: new mongoose.Types.ObjectId(req.params.electionId) } },
      { $group: { _id: "$candidate", totalVotes: { $sum: 1 } } },
      {
        $lookup: {
          from: "candidates",
          localField: "_id",
          foreignField: "_id",
          as: "candidate"
        }
      },
      { $unwind: "$candidate" },
      { $project: { candidateName: "$candidate.name", totalVotes: 1 } }
    ]);

    res.json(results);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;



