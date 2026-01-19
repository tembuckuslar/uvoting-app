const Vote = require('../models/Vote');

// Cast a vote
exports.castVote = async (req, res) => {
  try {
    const vote = new Vote(req.body);
    await vote.save();
    res.status(201).json(vote);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};

// Get all votes
exports.getAllVotes = async (req, res) => {
  try {
    const votes = await Vote.find().populate('candidate');
    res.json(votes);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};


