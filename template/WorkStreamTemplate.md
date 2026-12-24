<%*
// 根据路径逐级检查文件夹，不存在则自动创建
async function ensureFolder(path) {
  let current = "";
  for (const part of path.split("/")) {
    current = current ? `${current}/${part}` : part;
    if (!app.vault.getAbstractFileByPath(current)) {
      await app.vault.createFolder(current);
    }
  }
}

// 1. 获取当前日记标题作为日期，若标题非标准日期则回退到今天
const noteTitle = tp.file.title;
const parsed = moment(noteTitle.slice(0, 10), "YYYY-MM-DD", true);
const dateObj = parsed.isValid() ? parsed : moment();

// 2. 定义目标图片文件夹路径（可按需修改结构）
// 示例结果：90_assets/202612/resource20261224
const dateStr = dateObj.format("YYYYMMDD");
const folderPath = `90_assets/${dateObj.format("YYYYMM")}/resource${dateStr}`;

// 3. 创建图片文件夹
await ensureFolder(folderPath);
-%>
# <% dateObj.format("YYYY-MM-DD") %>_WorkStream

<%* tR += dateObj.format("dddd MMMM D [Day] DDD [Week] ww [of] YYYY") %>

## 1.TodoList



## 2.MCA课程学习进度

<% dateObj.format("YYYY") %>年<% dateObj.format("MM") %>月<% dateObj.format("D") %>号学习进展：
1. 复习《》
2. 阅读
   大概用时：小时

## 3.💻 功能开发



## 4.📝 会议与沟通碎片




## 5. 🚨 故障排除与错误日志（Troubleshooting）






