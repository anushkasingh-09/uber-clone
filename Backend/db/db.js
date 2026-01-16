const mongoose = require('mongoose');


function connectToDb() {
    console.log('Attempting to connect to DB...');
    console.log('DB_CONNECT:', process.env.DB_CONNECT ? 'Set' : 'Not set');

    mongoose.connect(process.env.DB_CONNECT
    ).then(() => {
        console.log('Connected to DB');
    }).catch(err => {
        console.log('DB Connection Error:', err.message);
        console.log('Server will continue without database connection');
    });
}


module.exports = connectToDb;