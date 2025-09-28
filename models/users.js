const { DataTypes } = require('sequelize')
const sequelize=require('../db/database')


//用户表
const Users = sequelize.define('users', {
    userId: {
        type: DataTypes.UUIDV4,    //自动生成UUid
        primaryKey: true,
        defaultValue: DataTypes.UUIDV4,
        allowNull: false
    },
    username: {
        type: DataTypes.STRING,
        allowNull: false
    },
    password: {
        type: DataTypes.STRING,
        allowNull: false
    },
    email: {
        type: DataTypes.STRING,
        allowNull: false
    },
    avatar: {
        type: DataTypes.STRING,
        allowNull: true
    },

},{
    timestamps:true,
})
module.exports=Users