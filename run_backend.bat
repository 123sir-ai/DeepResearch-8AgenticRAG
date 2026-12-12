:: set APP_TOKEN=你的LLM API Key
:: set LLM_BASE_URL=你的LLM服务URL

:: set MCP_APP_ID=你的MCP工具ID
:: 明确禁用 LangSmith/LangChain 追踪
@REM set LANGCHAIN_TRACING_V2=false
@REM set LANGCHAIN_ENDPOINT=
@REM set LANGCHAIN_API_KEY=
@REM set LANGCHAIN_PROJECT=
:: LANGSMITH_API_KEY=你的LangSmith API

cd backend
@REM pip install -e .
langgraph dev --no-browser --no-reload --allow-blocking
::langgraph serve




@REM --no-browser启动即弹 Studio 页面只打印链接页面在国内打不开，省事
@REM --no-reload改代码自动重启稳定不重启长任务不能被掐断；避免 Windows 下反复重启
@REM --allow-blocking同步 I/O 直接抛错只警告，放行你有 5 处同步调用，不加根本跑不起来？