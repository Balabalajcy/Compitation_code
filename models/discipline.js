const { Sequelize, DataTypes } = require('sequelize');

const createDisciplineModels = (sequelize) => {
  const models = {};
  
  models.Subject = sequelize.define('Subject', {
    id: {
      type: DataTypes.INTEGER,
      primaryKey: true,
      autoIncrement: true
    },
    subject_code: {
      type: DataTypes.STRING(20),
      allowNull: false,
      unique: true,
      comment: '学科代码'
    },
    subject_name: {
      type: DataTypes.STRING(50),
      allowNull: false,
      comment: '学科名称'
    },
    subject_icon: {
      type: DataTypes.STRING(10),
      comment: '学科图标'
    },
    description: {
      type: DataTypes.TEXT,
      comment: '学科描述'
    },
    category: {
      type: DataTypes.STRING(20),
      defaultValue: 'discipline',
      comment: '分类'
    },
    sort_order: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
      comment: '排序'
    },
    is_active: {
      type: DataTypes.BOOLEAN,
      defaultValue: true,
      comment: '是否激活'
    }
  }, {
    tableName: 'subjects',
    timestamps: false,
	
    comment: '学科分类表'
  });


  models.SubjectArticle = sequelize.define('SubjectArticle', {
    id: {
      type: DataTypes.INTEGER,
      primaryKey: true,
      autoIncrement: true
    },
    subject_id: {
      type: DataTypes.INTEGER,
      allowNull: false,
      comment: '关联学科ID'
    },
    title: {
      type: DataTypes.STRING(200),
      allowNull: false,
      comment: '文章标题'
    },
    content: {
      type: DataTypes.TEXT('long'),
      allowNull: false,
      comment: '文章内容'
    },
    description: {
      type: DataTypes.TEXT,
      comment: '文章摘要'
    },
    cover_image: {
      type: DataTypes.STRING(200),
      comment: '封面图片'
    },
    author: {
      type: DataTypes.STRING(50),
      defaultValue: '系统',
      comment: '作者'
    },
    view_count: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
      comment: '浏览数'
    },
    like_count: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
      comment: '点赞数'
    },
    share_count: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
      comment: '分享数'
    },
    difficulty_level: {
      type: DataTypes.ENUM('easy', 'medium', 'hard'),
      defaultValue: 'medium',
      comment: '难度级别'
    },
    estimated_read_time: {
      type: DataTypes.INTEGER,
      comment: '预计阅读时间'
    },
    tags: {
      type: DataTypes.STRING(200),
      comment: '标签'
    },
    is_published: {
      type: DataTypes.BOOLEAN,
      defaultValue: true,
      comment: '是否发布'
    },
    publish_time: {
      type: DataTypes.DATE,
      comment: '发布时间'
    }
  }, {
    tableName: 'subject_articles',
    timestamps: false,
    comment: '学科文章表'
  });


  models.KnowledgePoint = sequelize.define('KnowledgePoint', {
    id: {
      type: DataTypes.INTEGER,
      primaryKey: true,
      autoIncrement: true
    },
    subject_id: {
      type: DataTypes.INTEGER,
      allowNull: false,
      comment: '关联学科ID'
    },
    point_name: {
      type: DataTypes.STRING(100),
      allowNull: false,
      comment: '知识点名称'
    },
    point_content: {
      type: DataTypes.TEXT,
      allowNull: false,
      comment: '知识点内容'
    },
    parent_id: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
      comment: '父级知识点ID'
    },
    level: {
      type: DataTypes.INTEGER,
      defaultValue: 1,
      comment: '层级'
    },
    sort_order: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
      comment: '排序'
    },
    is_important: {
      type: DataTypes.BOOLEAN,
      defaultValue: false,
      comment: '是否重点'
    },
    related_articles: {
      type: DataTypes.STRING(200),
      comment: '关联文章ID'
    }
  }, {
    tableName: 'knowledge_points',
    timestamps: false,

    comment: '知识点表'
  });
  return models;
};


const defineAssociations = (models) => {

  models.Subject.hasMany(models.SubjectArticle, {
    foreignKey: 'subject_id',
    as: 'articles'
  });
  
  models.SubjectArticle.belongsTo(models.Subject, {
    foreignKey: 'subject_id',
    as: 'subject'
  });

  
  models.Subject.hasMany(models.KnowledgePoint, {
    foreignKey: 'subject_id',
    as: 'knowledgePoints'
  });
  
  models.KnowledgePoint.belongsTo(models.Subject, {
    foreignKey: 'subject_id',
    as: 'subject'
  });


  models.KnowledgePoint.hasMany(models.KnowledgePoint, {
    foreignKey: 'parent_id',
    as: 'children'
  });
  
  models.KnowledgePoint.belongsTo(models.KnowledgePoint, {
    foreignKey: 'parent_id',
    as: 'parent'
  });
  
  console.log('模型关联定义完成');
};

module.exports = {
  createDisciplineModels,
  defineAssociations
};
