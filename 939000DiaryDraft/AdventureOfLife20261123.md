Monday November 23 Day 327 week 48 of 2026

## 1.TodoList




## 2.MCA课程学习进度

2026年11月23号学习进展：
1. 复习
2. 阅读
   大概用时：小时


## 3.如何在本地电脑部署Kong

如何在本地电脑部署Kong


Docker 部署 Kong云原生API网关
https://blog.csdn.net/networken/article/details/148932916


Docker部署Kong网关：从零到一的完整指南
https://cloud.baidu.com/article/4482800

Kong 网关
https://liwenzhou.com/courses/cloud-native/kong/



https://hub.docker.com/r/kong/kong-gateway


深度解析：Kong Hybrid 模式与 KIC (Gateway API) 架构演进与核心异同
https://blog.csdn.net/nvd11/article/details/160725570

2026年主流开源API网关选型实战指南：Kong、Envoy Gateway、MAI与APISIX深度对比
https://blog.csdn.net/weixin_33491377/article/details/164886908


Kubernetes Gateway API生产迁移与流量治理
https://yan-jian.com/KubernetesGatewayAPI%E7%94%9F%E4%BA%A7%E8%BF%81%E7%A7%BB%E4%B8%8E%E6%B5%81%E9%87%8F%E6%B2%BB%E7%90%86.html

大模型 API 中转器与 LLM Gateway 综述
https://aik8s.run/ai-k8s/inference/llm-api-relay-gateway-overview/


Kong AI Gateway
https://developer.konghq.com/ai-gateway/


选择 API 网关：Kong、Tyk、Traefik、Envoy、NGINX 与 AWS 对比
https://news.lavx.hu/zh-Hans/article/xuan-ze-api-wang-guan-kong-tyk-traefik-envoy-nginx-yu-aws-dui-bi

魔芋企业AI网关
https://www.moyu.cn/

武汉市魔芋数字科技有限公司推出的企业级大模型统一接入与治理平台

AI网关怎么部署？MAI Gateway部署实操教程
https://blog.csdn.net/youdiyunan/article/details/169559253


```shell
MAI Gateway（全称Microservice API Intelligent Gateway）是2024年Q4开源的项目，代码托管在GitHub（mai-gateway/mai-gateway），采用Apache 2.0协议。它没有堆砌“AI驱动”“智能路由”等虚词，而是直击国内企业最痛的三个点： 国产化适配、低延迟要求、运维友好性 。

它的架构非常“反潮流”：不基于Envoy，也不用Go写控制面，而是用 Rust写数据面 + Java写控制面 。理由很实在——Rust能榨干单核性能（我们实测单节点QPS达12.8万，延迟P99<5ms），而Java生态对Spring Cloud、Dubbo等国内主流微服务框架的集成更成熟。

最值得深挖的是它的 动态规则引擎 。不同于Kong的Lua插件（需重启生效）或Envoy的xDS热更新（需序列化/反序列化开销），MAI用Rust实现了基于WASM的沙箱化规则执行。规则以 .wasm 文件形式上传，网关在内存中直接加载执行，整个过程耗时<3ms，且完全隔离——一个规则崩溃不会影响其他规则。

我们曾用它实现一个“灰度发布”场景：

规则1：识别Header中 x-deploy-version: v2 的请求，转发至v2集群；
规则2：对 /order/create 接口，按用户ID哈希取模，10%流量切v2；
规则3：当v2集群健康检查失败率>5%，自动降级至v1。
这三条规则被打包成一个WASM模块，上传后立即生效。而同样逻辑在Kong中需写3个Lua插件+1个Prometheus告警+1个脚本调用Admin API，维护成本高出5倍。

MAI的Dashboard也极具中国特色：

原生支持国密SM2/SM4证书导入；
日志审计模块符合等保2.0三级要求，操作留痕精确到毫秒；
最关键的是，它提供“配置快照回滚”功能——每次配置变更自动生成快照，点击即可秒级回退。这个功能在某银行项目中救了我们两次：一次是误删了全局限流策略，另一次是错误启用了某个实验性插件导致CPU飙升。
————————————————
版权声明：本文为CSDN博主「孙玲的空间」的原创文章，遵循CC 4.0 BY-SA版权协议，转载请附上原文出处链接及本声明。
原文链接：https://blog.csdn.net/weixin_33491377/article/details/164886908
```

