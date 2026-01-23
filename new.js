/*const Election = require('../models/Election');

// Add a new election
exports.addElection = async (req, res) => {
  try {
    // 1. Basic Validation check
    if (!req.body.title) {
      return res.status(400).json({ error: "Election title is required" });
    }

    const election = new Election(req.body);
    await election.save();
    
    console.log(`Election created: ${election.title}`); // Useful for debugging
    res.status(201).json(election);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};

// Get all elections
exports.getAllElections = async (req, res) => {
  try {
    // 2. Added sorting (-1 means newest first) 
    // This makes the dashboard feel faster as users see current elections immediately
    const elections = await Election.find().sort({ createdAt: -1 });
    
    res.json(elections);
  } catch (err) {
    console.error("Error fetching elections:", err);
    res.status(500).json({ error: "Internal Server Error" });
  }
};