const { Sequelize, DataTypes } = require('sequelize');
const sequelize = require('../db/database');

const dialect = sequelize.define('dialect', {
    dialect_id: {
        type: DataTypes.UUIDV4,
        allowNull: false,
        primaryKey: true,
        defaultValue: DataTypes.UUIDV4,
    },
    standard:{
        type: DataTypes.STRING,
        allowNull: false,
    },
    dialect: {
        type: DataTypes.STRING,
        allowNull: false,
    },
    pinyin: {
        type: DataTypes.STRING,
        allowNull: false,
    },

},{
    timestamps:true
})
module.exports = dialect;

