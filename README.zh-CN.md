# Bifrost AI Gateway

简体中文 ｜ [English](./README.md)

<a href="https://trendshift.io/repositories/14529?utm_source=repository-badge&amp;utm_medium=repository&amp;utm_campaign=repository-14529" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/repositories/14529" alt="maximhq%2Fbifrost | Trendshift" width="250" height="55"/></a>

[![Discord badge](https://img.shields.io/badge/Discord-Join%20Community-5865F2?logo=discord&logoColor=white)](https://discord.gg/exN5KAydbU)
[![codecov](https://codecov.io/gh/maximhq/bifrost/branch/main/graph/badge.svg)](https://codecov.io/gh/maximhq/bifrost)
![Docker Pulls](https://img.shields.io/docker/pulls/maximhq/bifrost)
[<img src="https://run.pstmn.io/button.svg" alt="Run In Postman" style="width: 95px; height: 21px;">](https://app.getpostman.com/run-collection/31642484-2ba0e658-4dcd-49f4-845a-0c7ed745b916?action=collection%2Ffork&source=rip_markdown&collection-url=entityId%3D31642484-2ba0e658-4dcd-49f4-845a-0c7ed745b916%26entityType%3Dcollection%26workspaceId%3D63e853c8-9aec-477f-909c-7f02f543150e)
[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/bifrost)](https://artifacthub.io/packages/search?repo=bifrost)
[![CodSpeed](https://img.shields.io/endpoint?url=https://codspeed.io/badge.json)](https://app.codspeed.io/maximhq/bifrost?utm_source=badge)
[![License](https://img.shields.io/github/license/maximhq/bifrost)](LICENSE)

## 构建永不宕机的 AI 应用，这是最快的路径

Bifrost 是一个高性能 AI 网关：它用一套 OpenAI 兼容的 API，把 23+ 家供应商（OpenAI、Anthropic、AWS Bedrock、Google Vertex 等）统一起来。零配置即可秒级部署，开箱即得自动故障转移、负载均衡、语义缓存以及企业级能力。

## 快速开始

![Get started](./docs/media/getting-started.png)

**一分钟内，从零搭好一个可直接上生产的 AI 网关。**

**第 1 步：** 启动 Bifrost 网关

```bash
# 本地安装并运行
npx -y @maximhq/bifrost

# 或者使用 Docker
docker run -p 8080:8080 maximhq/bifrost
```

**第 2 步：** 通过 Web UI 完成配置

```bash
# 打开内置的 Web 管理界面
open http://localhost:8080
```

**第 3 步：** 发出第一个 API 请求

```bash
curl -X POST http://localhost:8080/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "openai/gpt-4o-mini",
    "messages": [{"role": "user", "content": "Hello, Bifrost!"}]
  }'
```

**就是这样。** 网关已经开始运行，并自带 Web 界面，可以做可视化配置、实时监控和数据分析。

**完整安装指南：**

- [网关部署](https://docs.getbifrost.ai/quickstart/gateway/setting-up)：以 HTTP API 方式部署
- [Go SDK 接入](https://docs.getbifrost.ai/quickstart/go-sdk/setting-up)：直接在 Go 代码中集成

---

## 企业级部署

面向规模化运行生产 AI 系统的团队，Bifrost 提供企业级私有化部署方案。除了私有网络、自定义安全策略和治理能力之外，企业版还开放了自适应负载均衡、集群部署、Guardrails（内容护栏）、MCP 网关等能力，专门为大规模、高可靠的场景而设计。

<img src=".github/assets/features.png" alt="Book a Demo" width="100%" style="margin-top:5px;"/>


<div align="center" style="display: flex; flex-direction: column;">
  <a href="https://calendly.com/maximai/bifrost-demo">
    <img src=".github/assets/book-demo-button.png" alt="Book a Demo" width="170" style="margin-top:5px;"/>
  </a>
  <div>
  <a href="https://www.getmaxim.ai/bifrost/enterprise" target="_blank" rel="noopener noreferrer">了解企业版能力</a>
  </div>
</div>

---

## 核心特性

### 基础设施

- **[统一接口](https://docs.getbifrost.ai/providers/supported-providers/overview)**：所有供应商共用同一套 OpenAI 兼容 API
- **[多供应商支持](https://docs.getbifrost.ai/quickstart/gateway/provider-configuration)**：OpenAI、Anthropic、AWS Bedrock、Google Vertex、Azure、Cerebras、Cohere、Mistral、Ollama、Groq 等
- **[自动降级](https://docs.getbifrost.ai/features/retries-and-fallbacks)**：在供应商与模型之间无缝切换，故障转移全程业务零中断
- **[负载均衡](https://docs.getbifrost.ai/features/retries-and-fallbacks)**：在多个 API Key 与多个供应商之间智能分发请求

### 进阶能力

- **[模型上下文协议（MCP）](https://docs.getbifrost.ai/mcp/overview)**：让 AI 模型调用外部工具（文件系统、联网搜索、数据库等）
- **[语义缓存](https://docs.getbifrost.ai/features/semantic-caching)**：基于语义相似度命中缓存响应，同时降低成本与延迟
- **[多模态支持](https://docs.getbifrost.ai/quickstart/gateway/streaming)**：文本、图像、音频与流式输出统一收敛到同一套接口
- **[自定义插件](https://docs.getbifrost.ai/enterprise/custom-plugins)**：可扩展的中间件架构，用于分析、监控和自定义逻辑
- **[治理](https://docs.getbifrost.ai/features/governance/virtual-keys)**：用量追踪、限流与细粒度访问控制

### 企业与安全

- **[预算管理](https://docs.getbifrost.ai/features/governance/budget-and-limits)**：通过虚拟密钥、团队、客户三级预算实现分层成本控制
- **[用户同步（OIDC）](https://docs.getbifrost.ai/enterprise/user-provisioning)**：支持 OAuth 2.0 / OIDC 登录，并在后台自动同步目录中的团队、角色与业务单元
- **[可观测性](https://docs.getbifrost.ai/features/observability/default)**：原生 Prometheus 指标、分布式链路追踪和完整日志
- **[密钥管理](https://docs.getbifrost.ai/deployment-guides/config-json#environment-variable-references)**：通过环境变量和部署密钥安全地管理 API Key

### 开发者体验

- **[零配置启动](https://docs.getbifrost.ai/quickstart/gateway/setting-up)**：无需预先配置即可启动，供应商配置支持运行时动态下发
- **[无缝替换](https://docs.getbifrost.ai/features/drop-in-replacement)**：改一行代码，就能替换掉 OpenAI / Anthropic / GenAI 的 API 地址
- **[SDK 集成](https://docs.getbifrost.ai/integrations/what-is-an-integration)**：原生适配主流 AI SDK，业务代码零改动
- **[配置方式灵活](https://docs.getbifrost.ai/quickstart/gateway/provider-configuration)**：Web UI、API 驱动、配置文件三种方式任选

---

## 仓库结构

Bifrost 采用模块化架构，以换取最大的灵活性：

```text
bifrost/
├── npx/                 # 一键安装用的 NPX 脚本
├── core/                # 核心功能与共享组件
│   ├── providers/       # 各供应商的具体实现（OpenAI、Anthropic 等）
│   ├── schemas/         # 全项目通用的接口与结构体
│   └── bifrost.go       # Bifrost 主实现
├── framework/           # 数据持久化相关的框架组件
│   ├── configstore/     # 配置存储后端
│   ├── logstore/        # 请求日志存储后端
│   └── vectorstore/     # 向量存储
├── transports/          # HTTP 网关及其他接入层
│   └── bifrost-http/    # HTTP 传输层实现
├── ui/                  # HTTP 网关配套的 Web 界面
├── plugins/             # 可扩展的插件体系
│   ├── governance/      # 预算管理与访问控制
│   ├── jsonparser/      # JSON 解析与处理工具
│   ├── logging/         # 请求日志与分析
│   ├── maxim/           # Maxim 可观测性集成
│   ├── mocker/          # 测试与开发用的 Mock 响应
│   ├── semanticcache/   # 智能响应缓存
│   └── telemetry/       # 监控与可观测性
├── docs/                # 文档与指南
└── tests/               # 完整的测试套件
```

---

## 接入方式选择

按你的实际需求，挑选最合适的部署方式：

### 1. 网关模式（HTTP API）

**适用场景：** 跨语言集成、微服务、生产环境部署

```bash
# NPX —— 30 秒上手
npx -y @maximhq/bifrost

# Docker —— 生产可用
docker run -p 8080:8080 -v $(pwd)/data:/app/data maximhq/bifrost
```

**特性：** Web UI、实时监控、多供应商管理、零配置启动

**了解更多：** [网关部署指南](https://docs.getbifrost.ai/quickstart/gateway/setting-up)

### 2. Go SDK 模式

**适用场景：** 在 Go 项目里直接集成，追求极致性能与完全可控

```bash
go get github.com/maximhq/bifrost/core
```

**特性：** 原生 Go API、嵌入式部署、自定义中间件集成

**了解更多：** [Go SDK 指南](https://docs.getbifrost.ai/quickstart/go-sdk/setting-up)

### 3. 无缝替换模式

**适用场景：** 迁移已有应用，代码零改动

```diff
# OpenAI SDK
- base_url = "https://api.openai.com"
+ base_url = "http://localhost:8080/openai"

# Anthropic SDK
- base_url = "https://api.anthropic.com"
+ base_url = "http://localhost:8080/anthropic"

# Google GenAI SDK
- api_endpoint = "https://generativelanguage.googleapis.com"
+ api_endpoint = "http://localhost:8080/genai"
```

**了解更多：** [集成指南](https://docs.getbifrost.ai/integrations/what-is-an-integration)

---

## 性能表现

Bifrost 几乎不会给你的 AI 请求增加额外开销。在持续 5,000 RPS 的压测中，网关平均每个请求只引入了 **11 µs** 的额外延迟。

| 指标 | t3.medium | t3.xlarge | 改善幅度 |
|--------|-----------|-----------|-------------|
| 新增延迟（Bifrost 自身开销） | 59 µs | **11 µs** | **-81%** |
| 5k RPS 下的成功率 | 100% | 100% | 零失败请求 |
| 平均排队等待时间 | 47 µs | **1.67 µs** | **-96%** |
| 平均请求延迟（含供应商耗时） | 2.12 s | **1.61 s** | **-24%** |

**性能亮点：**

- **成功率满分**：即使在 5k RPS 下也保持 100% 成功，没有任何失败请求
- **开销极低**：每个请求的额外延迟低于 15 µs
- **排队高效**：平均等待时间低于 1 微秒
- **选 Key 飞快**：加权挑选 API Key 只需约 10 ns

**完整压测报告：** [性能分析](https://docs.getbifrost.ai/benchmarking/getting-started)

---

## 文档

**完整文档：** [https://docs.getbifrost.ai](https://docs.getbifrost.ai)

### 快速开始

- [网关部署](https://docs.getbifrost.ai/quickstart/gateway/setting-up)：30 秒完成 HTTP API 部署
- [Go SDK 接入](https://docs.getbifrost.ai/quickstart/go-sdk/setting-up)：在 Go 项目中直接集成
- [供应商配置](https://docs.getbifrost.ai/quickstart/gateway/provider-configuration)：多供应商接入配置

### 功能

- [多供应商支持](https://docs.getbifrost.ai/providers/supported-providers/overview)：一套 API 打通所有供应商
- [MCP 集成](https://docs.getbifrost.ai/mcp/overview)：外部工具调用
- [语义缓存](https://docs.getbifrost.ai/features/semantic-caching)：智能响应缓存
- [降级与负载均衡](https://docs.getbifrost.ai/features/retries-and-fallbacks)：可靠性保障机制
- [预算管理](https://docs.getbifrost.ai/features/governance/budget-and-limits)：成本控制与治理

### 集成

- [OpenAI SDK](https://docs.getbifrost.ai/integrations/openai-sdk/overview)：直接替换 OpenAI
- [Anthropic SDK](https://docs.getbifrost.ai/integrations/anthropic-sdk/overview)：直接替换 Anthropic
- [AWS Bedrock SDK](https://docs.getbifrost.ai/integrations/bedrock-sdk/overview)：AWS Bedrock 集成
- [Google GenAI SDK](https://docs.getbifrost.ai/integrations/genai-sdk/overview)：直接替换 GenAI
- [LiteLLM SDK](https://docs.getbifrost.ai/integrations/litellm-sdk)：LiteLLM 集成
- [LangChain SDK](https://docs.getbifrost.ai/integrations/langchain-sdk)：LangChain 集成

### 企业版

- [自定义插件](https://docs.getbifrost.ai/enterprise/custom-plugins)：按需扩展网关能力
- [集群部署](https://docs.getbifrost.ai/enterprise/clustering)：多节点部署
- [密钥管理](https://docs.getbifrost.ai/deployment-guides/config-json#environment-variable-references)：安全的密钥管理
- [生产部署](https://docs.getbifrost.ai/deployment-guides/k8s)：扩缩容与监控

---

## 需要帮助？

**[加入我们的 Discord](https://discord.gg/exN5KAydbU)**，与社区一起交流、求助。

可以帮你解决：

- 快速上手的协助与故障排查
- 最佳实践与配置建议
- 社区讨论与支持
- 集成问题的实时答疑

---

## 参与贡献

我们欢迎任何形式的贡献！请参阅[贡献指南](https://docs.getbifrost.ai/contributing/setting-up-repo)，了解：

- 如何搭建开发环境
- 代码规范与最佳实践
- 如何提交 Pull Request
- 如何在本地构建与测试

开发环境要求和构建步骤，见[开发环境搭建指南](https://docs.getbifrost.ai/contributing/setting-up-repo#development-environment-setup)。

---

## 许可证

本项目基于 Apache 2.0 许可证发布，详见 [LICENSE](LICENSE) 文件。

由 [Maxim](https://github.com/maximhq) 用心打造。
