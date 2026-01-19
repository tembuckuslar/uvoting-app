const express = require('express');
const router = express.Router();
const electionController = require('../controllers/electionController');

router.post('/add', electionController.addElection);
router.get('/', electionController.getAllElections);

module.exports = router;
