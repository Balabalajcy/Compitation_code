const sharp = require('sharp');

const processAvatar = async (filePath) => {
  await sharp(filePath)
    .resize(300, 300) // 等比缩放至300x300
    .jpeg({ quality: 80 }) // 转码为高质量JPEG
    .toFile(filePath); // 覆盖原文件
};
module.exports = {
  processAvatar
}