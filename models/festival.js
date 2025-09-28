const { DataTypes } = require("sequelize");
const db = require("../db/database");

const Festival = db.define(
  "festivals",
  {
    festival_id: {
      type: DataTypes.UUIDV4,
      defaultValue: DataTypes.UUIDV4,
      primaryKey: true,
    },
    name: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    date: {
      type: DataTypes.DATE,
      allowNull: false,
    },
    cover: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    description: {
      type: DataTypes.STRING,
      allowNull: false,
    },

  },
  {
    timestamps: true,
  }
);
module.exports = Festival;
