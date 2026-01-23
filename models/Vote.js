const mongoose = require('mongoose');

const voteSchema = new mongoose.Schema({
   candidate: { type: mongoose.Schema.Types.ObjectId, ref: 'Candidate', required: true },
   election: { type: mongoose.Schema.Types.ObjectId, ref: 'Election', required: true },
   voterId: { type: String, required: true }
 });

 // 👇 Add the compound unique index here
 voteSchema.index({ voterId: 1, election: 1 }, { unique: true });

 module.exports = mongoose.model('Vote', voteSchema);
