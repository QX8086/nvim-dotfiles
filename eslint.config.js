// ESLint 配置文件（v9+ 新格式：eslint.config.js）
// 作用：告诉 ESLint 按照什么规则检查 JavaScript 代码
export default [
  {
    // 语言解析相关设置
    languageOptions: {
      // 使用最新的 ES 语法（支持所有现代 JS 特性）
      ecmaVersion: "latest",
      // 模块类型：module = 支持 import/export；script = 传统浏览器脚本
      sourceType: "module",
      // 全局变量声明：告诉 ESLint 这些变量是预先定义好的，不算未定义
      globals: {
        browser: true,    // 启用浏览器全局变量（window、document 等）
        es2021: true,     // 启用 ES2021 新特性的全局变量
        node: true,       // 启用 Node.js 全局变量（require、module、process 等）
        console: "readonly", // 允许使用 console，并且不允许被重写
      },
    },

    // 检查规则：控制哪些代码算错误/警告
    rules: {
      // 规则等级：error = 报错（红色），warn = 警告（黄色），off = 关闭

      // 禁止使用未定义的变量（比如直接用 b 但没 let/const b）
      "no-undef": "error",

      // 禁止定义了却没使用的变量（减少无用代码）
      "no-unused-vars": [
        "warn", // 只报黄色警告，不阻止运行
        {
          // 忽略以下划线 _ 开头的变量（比如 let _unused = 123 不会报未使用）
          varsIgnorePattern: "^_",
        },
      ],
    },
  },
];