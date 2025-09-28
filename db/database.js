const { Sequelize } = require('sequelize')  
  
const sequelize = new Sequelize('travel_db', 'root', '132354', {  
  host: 'localhost',  
  dialect: 'mysql',  
  pool: {  
    max: 10,  
    min: 0,  
    acquire: 30000,  
    idle: 10000  
  },  
  logging: false ,// 生产环境建议设置为false  
})  
  
module.exports = sequelize 

console.log('实际连接的数据库:', sequelize.config.database);
sequelize.authenticate().then(() => {
  console.log('连接成功，当前数据库:', sequelize.getDatabaseName());
}).catch(err => {
  console.error('连接失败:', err);
});