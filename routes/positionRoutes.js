const express = require('express');
const router = express.Router();
const positionController = require('../controllers/positionController');

router.post('/add', positionController.addPosition);
router.get('/', positionController.getAllPositions);

module.exports = router;
