const { DataTypes } = require("sequelize");
const db = require("../db/database")

const Custom = db.define(
  "customs",
  {
    custom_id: {
      type: DataTypes.UUIDV4,
      defaultValue: DataTypes.UUIDV4,
      primaryKey: true,
    },
    title: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    desc: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    festival_id:{
        type: DataTypes.UUIDV4,
        allowNull: false,
        references: {
            model: 'festivals',
            key: 'festival_id',
        },
        onUpdate: 'CASCADE',
        onDelete: 'CASCADE',
    }
  },
  {
    timestamps: true,
  }
);
module.exports = Custom;