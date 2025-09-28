const { DataTypes } = require("sequelize");
const sequelize = require("../db/database");
const Days = require("./day");
const Attractions = sequelize.define("attractions", {
  attraction_id: {
    type: DataTypes.UUIDV4,
    primaryKey: true,
    defaultValue: DataTypes.UUIDV4,
    allowNull: false,
  },
  title: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  cover: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  introduction: {
    type: DataTypes.TEXT,
    allowNull: false,
  },
  day_id:{
    type:DataTypes.UUIDV4,
    allowNull: false,
  }
  
});

module.exports=Attractions