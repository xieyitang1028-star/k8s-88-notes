# k8s-88-notes
# Kubernetes 88篇学习笔记 · 完整大纲

---

## 第一部分：基础入门篇（01–10）

| 编号 | 主题                    | 核心内容                                                     |
| ---- | ----------------------- | ------------------------------------------------------------ |
| 01   | K8s 概述与核心理念      | 容器编排的背景、K8s 诞生历史、核心设计哲学（声明式、自愈、不可变基础设施） |
| 02   | K8s 架构全景            | Control Plane vs Worker Node、整体架构图解                   |
| 03   | etcd 详解               | 分布式 KV 存储原理、Raft 共识算法、数据存储结构              |
| 04   | API Server 详解         | RESTful 接口设计、认证/鉴权/准入控制链、watch 机制           |
| 05   | Controller Manager 详解 | 控制循环（Reconcile Loop）、各内置控制器职责                 |
| 06   | Scheduler 详解          | 调度流程（预选→优选）、调度策略与扩展点                      |
| 07   | kubelet 详解            | Pod 生命周期管理、CRI 交互、节点状态上报                     |
| 08   | kube-proxy 详解         | iptables / IPVS / nftables 三种模式对比                      |
| 09   | 集群部署实战（kubeadm） | kubeadm init/join 流程、证书体系、高可用部署                 |
| 10   | kubectl 使用大全        | 常用命令速查、输出格式化、JSONPath 与 custom-columns         |

---

## 第二部分：核心资源对象篇（11–30）

| 编号 | 主题                                | 核心内容                                                     |
| ---- | ----------------------------------- | ------------------------------------------------------------ |
| 11   | Pod 基础                            | Pod 模型、多容器 Pod 设计模式（Sidecar / Init / Ambassador） |
| 12   | Pod 生命周期                        | 状态机（Pending→Running→Succeeded/Failed）、Phase 与 Conditions |
| 13   | Pod 健康检查                        | Liveness / Readiness / Startup Probe、HTTP/TCP/Exec 探针     |
| 14   | Pod 资源管理                        | requests/limits、QoS 等级（Guaranteed/Burstable/BestEffort） |
| 15   | ReplicaSet 与 ReplicationController | 副本控制、标签选择器、集合式 vs 等式选择器                   |
| 16   | Deployment 详解                     | 滚动更新策略、回滚机制、revision 历史                        |
| 17   | StatefulSet 详解                    | 有状态应用编排、稳定网络标识、有序部署/缩容                  |
| 18   | DaemonSet 详解                      | 每节点一个 Pod、污点容忍、典型场景（日志/监控 Agent）        |
| 19   | Job 与 CronJob                      | 批处理任务、并行度控制、Cron 表达式、失败策略                |
| 20   | Service 基础                        | ClusterIP / NodePort / LoadBalancer / ExternalName 四种类型  |
| 21   | Service 进阶                        | Headless Service、SessionAffinity、拓扑感知路由              |
| 22   | Endpoints 与 EndpointSlice          | 端点发现机制、外部服务接入                                   |
| 23   | Ingress 详解                        | Ingress 资源定义、路由规则、TLS 终止                         |
| 24   | Ingress Controller 对比             | Nginx / Traefik / HAProxy / Kong / Istio Gateway 横评        |
| 25   | ConfigMap 详解                      | 配置解耦、环境变量注入、Volume 挂载、热更新                  |
| 26   | Secret 详解                         | 类型（Opaque/TLS/DockerConfig）、编码 vs 加密、最佳实践      |
| 27   | Namespace 与资源隔离                | 多租户基础、ResourceQuota、LimitRange                        |
| 28   | Label / Annotation / Finalizer      | 元数据管理、选择器、保护性删除                               |
| 29   | PersistentVolume 与 PVC             | 存储抽象模型、生命周期（Provisioning→Binding→Using→Reclaiming） |
| 30   | StorageClass 与动态供给             | Provisioner 机制、参数配置、回收策略                         |

---

## 第三部分：网络篇（31–40）

| 编号 | 主题               | 核心内容                                                |
| ---- | ------------------ | ------------------------------------------------------- |
| 31   | K8s 网络模型基础   | 三大基本要求、IP-per-Pod 模型                           |
| 32   | CNI 插件概述       | CNI 规范、插件生命周期、常见插件分类                    |
| 33   | Flannel 详解       | VXLAN / host-gw 后端、适用场景                          |
| 34   | Calico 详解        | BGP 路由、NetworkPolicy 引擎、eBPF 数据面               |
| 35   | Cilium 详解        | eBPF 原生网络、Service Mesh 集成、Hubble 可观测         |
| 36   | CoreDNS 与集群 DNS | DNS 解析链路、自定义域名、Stub Domain                   |
| 37   | NetworkPolicy 详解 | 入站/出站规则、命名空间级隔离、策略组合                 |
| 38   | Service Mesh 基础  | Sidecar 模式、数据面 vs 控制面                          |
| 39   | Istio 核心概念     | VirtualService / DestinationRule / Gateway、流量管理    |
| 40   | Gateway API        | 新一代 Ingress 标准、GatewayClass / Gateway / HTTPRoute |

---

## 第四部分：存储篇（41–46）

| 编号 | 主题               | 核心内容                                                   |
| ---- | ------------------ | ---------------------------------------------------------- |
| 41   | Volume 类型总览    | emptyDir / hostPath / NFS / configMap / secret / projected |
| 42   | CSI 插件机制       | CSI 架构、Driver 开发要点、Sidecar 容器                    |
| 43   | 本地存储方案       | Local PV、TopoLVM、OpenEBS LocalPV                         |
| 44   | 分布式存储集成     | Ceph (Rook) / Longhorn / MinIO 对比                        |
| 45   | 有状态应用存储实践 | MySQL / PostgreSQL / Redis 存储方案设计                    |
| 46   | 数据备份与迁移     | Velero 备份恢复、PV 数据迁移、跨集群迁移                   |

---

## 第五部分：安全篇（47–56）

| 编号 | 主题                 | 核心内容                                                     |
| ---- | -------------------- | ------------------------------------------------------------ |
| 47   | 认证体系             | X.509 证书、ServiceAccount Token、OIDC 集成                  |
| 48   | RBAC 授权            | Role / ClusterRole / Binding、权限设计最佳实践               |
| 49   | 准入控制器           | Mutating / Validating Webhook、常见内置准入控制器            |
| 50   | Pod 安全标准         | Pod Security Admission（PSA）、Privileged/Baseline/Restricted |
| 51   | SecurityContext 详解 | runAsUser / fsGroup / capabilities / readOnlyRootFs          |
| 52   | Secret 加密与管理    | etcd 静态加密、External Secrets Operator、Vault 集成         |
| 53   | 镜像安全             | 镜像签名（Cosign）、漏洞扫描（Trivy）、准入策略              |
| 54   | 网络安全纵深         | mTLS、NetworkPolicy 进阶、零信任网络                         |
| 55   | 审计日志             | Audit Policy 配置、日志级别、审计后端                        |
| 56   | 供应链安全           | SBOM、SLSA 框架、Sigstore 工具链                             |

---

## 第六部分：调度与弹性篇（57–64）

| 编号 | 主题               | 核心内容                                                     |
| ---- | ------------------ | ------------------------------------------------------------ |
| 57   | 调度策略进阶       | nodeSelector / nodeAffinity / podAffinity / podAntiAffinity  |
| 58   | 污点与容忍         | Taint / Toleration、NoSchedule / PreferNoSchedule / NoExecute |
| 59   | 拓扑分布约束       | TopologySpreadConstraints、跨 AZ 均匀分布                    |
| 60   | 优先级与抢占       | PriorityClass、抢占调度流程                                  |
| 61   | HPA 水平自动扩缩   | metrics-server、CPU/Memory/自定义指标扩缩                    |
| 62   | VPA 垂直自动扩缩   | 资源推荐、自动调整 requests/limits                           |
| 63   | Cluster Autoscaler | 节点级弹性、扩缩策略、云厂商集成                             |
| 64   | KEDA 事件驱动扩缩  | ScaledObject、外部事件源触发（Kafka/RabbitMQ/Prometheus）    |

---

## 第七部分：可观测性篇（65–72）

| 编号 | 主题                 | 核心内容                                          |
| ---- | -------------------- | ------------------------------------------------- |
| 65   | 监控体系总览         | Metrics / Logging / Tracing 三大支柱              |
| 66   | Prometheus 与 K8s    | ServiceMonitor / PodMonitor、PromQL 常用查询      |
| 67   | Grafana 仪表盘       | K8s 核心 Dashboard 设计、告警规则                 |
| 68   | 日志采集方案         | Fluentd / Fluent Bit / Vector、DaemonSet 采集架构 |
| 69   | EFK/ELK 日志栈       | Elasticsearch + Kibana 部署、索引策略             |
| 70   | 分布式追踪           | OpenTelemetry、Jaeger / Tempo 部署与使用          |
| 71   | kubectl debug 与排障 | ephemeral container、常见故障排查 Checklist       |
| 72   | 事件与告警           | Event Exporter、告警分级与通知链路                |

---

## 第八部分：CI/CD 与 GitOps 篇（73–78）

| 编号 | 主题             | 核心内容                                         |
| ---- | ---------------- | ------------------------------------------------ |
| 73   | 容器镜像构建     | Dockerfile 最佳实践、多阶段构建、Buildpacks      |
| 74   | Helm 包管理      | Chart 结构、模板语法、Release 管理、Hooks        |
| 75   | Kustomize 实践   | Overlay 管理、Base + Patches、与 Helm 的取舍     |
| 76   | ArgoCD GitOps    | Application CRD、同步策略、多集群管理            |
| 77   | Tekton 云原生 CI | Pipeline / Task / Trigger、与 Jenkins 对比       |
| 78   | 渐进式发布       | Canary / Blue-Green / A-B Testing、Argo Rollouts |

---

## 第九部分：进阶架构篇（79–85）

| 编号 | 主题                 | 核心内容                                                 |
| ---- | -------------------- | -------------------------------------------------------- |
| 79   | CRD 与 Operator 模式 | 自定义资源定义、控制器开发（kubebuilder / Operator SDK） |
| 80   | Webhook 开发         | Admission Webhook 实战、证书管理                         |
| 81   | 多集群管理           | Federation v2、Karmada、Clusternet                       |
| 82   | 边缘计算与 K8s       | KubeEdge / OpenYurt / SuperEdge                          |
| 83   | Serverless on K8s    | Knative Serving / Eventing、冷启动优化                   |
| 84   | GPU 与异构调度       | Device Plugin、NVIDIA GPU Operator、调度扩展             |
| 85   | K8s 性能调优         | API Server 优化、etcd 调优、大规模集群最佳实践           |

---

## 第十部分：生产实践与生态篇（86–88）

| 编号 | 主题                   | 核心内容                                                   |
| ---- | ---------------------- | ---------------------------------------------------------- |
| 86   | 生产集群运维手册       | 升级策略、证书轮转、etcd 备份、故障演练                    |
| 87   | K8s 安全加固 Checklist | CIS Benchmark、最小权限、Runtime 安全（Falco）             |
| 88   | 云原生全景与未来趋势   | CNCF Landscape 解读、WebAssembly/Wasm、eBPF、AI Infra 趋势 |

---

## 学习路径建议

**阶段一 · 打基础**（01–30）：掌握架构和核心资源对象，能独立部署和管理基本工作负载。

**阶段二 · 深入网络与存储**（31–46）：理解网络模型和存储方案，能设计有状态应用部署方案。

**阶段三 · 安全与弹性**（47–64）：掌握安全体系和弹性策略，能构建生产级安全集群。

**阶段四 · 可观测与交付**（65–78）：建设监控告警体系，实现 GitOps 自动化交付。

**阶段五 · 进阶与实战**（79–88）：Operator 开发、多集群管理、性能调优，成为 K8s 架构师。

---

> 每篇笔记建议结构：**概念讲解 → 架构图 → YAML 示例 → 实操演练 → 常见问题**
