require('dotenv').config();
const express = require('express')
const app = express()
const port = 3000
const cors = require('cors')
const authRoutes = require('./routes/auth')
const userRoutes = require('./routes/user')
const disposeRoutes = require('./routes/dispose')
const spotRoutes = require('./routes/spot')
const raiderRoutes = require('./routes/raider')
const bodyParser = require('body-parser')
const chatRoutes = require('./routes/chat')
const festivalRoutes = require('./routes/festival')
const courseRoutes = require('./routes/courseRoute')
const examRoutes = require('./routes/examRoute')
const disciplineRouter = require('./routes/discipline');

const authMiddleware = require('./middleware/auth')
const sequelize = require('./db/database')


app.use(bodyParser.json())
app.use(cors())
app.use("/api/auth",authRoutes)
app.use("/api/user",userRoutes)
app.use("/api/dispose",disposeRoutes)
app.use("/api/spot",spotRoutes)
app.use("/api/chat",chatRoutes)
app.use("/api/raider",raiderRoutes)
app.use("/api/festival",festivalRoutes)
app.use("/api/course",courseRoutes)
app.use("/api/exam",examRoutes)//"s"???
app.use('/api/discipline', require('./routes/discipline'));//disciplineRouter

//静态资源开发
app.use('/avatars',express.static("public/avatars"))
app.use('/images',express.static("public/images"))
app.use('/spot',express.static("public/spot"))


app.get('/', (req, res) => {
  res.send('后端已启动！')
})

app.listen(port, () => {
 

  console.log(`应用启动成功，访问地址为 http://localhost:${port}`)
})

