const express = require('express');
const router = express.Router();
const positionController = require('../controllers/positionController');

router.post('/add', positionController.addPosition);
router.get('/', positionController.getAllPositions);
router.get('/debug', (req, res) => {
  res.json({ message: 'Position route is alive!' });
});



module.exports = router;
/*const express = require('express');
const router = express.Router();
const Position = require('../models/Position');

// GET all positions
router.get('/', async(req, res) => {
    try {
        const positions = await Position.find();
        res.json(positions);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// POST add position
router.post('/add', async(req, res) => {
    try {
        const position = new Position(req.body);
        await position.save();
        res.json(position);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;*/