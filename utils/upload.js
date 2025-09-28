//图片的保存
const multer = require("multer");
const path = require("path");
const storage = multer.diskStorage({
  destination: function (req, file, cb) {
    cb(null, "public/avatars");
  },
  filename: (req, file, cb) => {
    console.log(req.body)
    // 生成唯一文件名: userID+时间戳+后缀
    const ext = path.extname(file.originalname);
    const filename = `avatar_${req.body.userId}_${Date.now()}${ext}`;
    cb(null, filename);
  },
});
const upload = multer({ 
  storage,
  limits: { fileSize: 2 * 1024 * 1024 }, // 限制2MB
  fileFilter: (req, file, cb) => {
    // 只允许图片格式
    if (['image/jpeg', 'image/png', 'image/webp'].includes(file.mimetype)) {
      cb(null, true);
    } else {
      cb(new Error('只支持 JPG/PNG/WEBP 格式'), false);
    }
  }
});

module.exports = upload;