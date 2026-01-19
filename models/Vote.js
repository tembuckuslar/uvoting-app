const mongoose = require('mongoose');

const voteSchema = new mongoose.Schema({
  candidate: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Candidate',
    required: true,
  },
  voterId: {
    type: String,
    required: true,
    unique: true,
  },
});

module.exports = mongoose.model('Vote', voteSchema);

