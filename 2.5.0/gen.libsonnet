{
  configuration: {
    // Transforms each element using the function f.
    mapPackages(f): { configuration+: { packages: std.map(f, super.packages) } },
    // A list of Configuration packages to install.
    withPackages(packages): { configuration+: { packages: if std.isArray(v=packages) then packages else [packages] } },
    // A list of Configuration packages to install.
    //
    // **Note:** This function appends passed data to existing values
    withPackagesMixin(packages): { configuration+: { packages+: if std.isArray(v=packages) then packages else [packages] } },
  },
  functionCache: {
    // Set to `Memory` to hold the function cache in a RAM backed file system. Useful for Crossplane development.
    //
    // Default: `""`
    withMedium(medium): { functionCache+: { medium: medium } },
    // The name of a PersistentVolumeClaim to use as the function cache. Disables the default function cache `emptyDir` Volume.
    //
    // Default: `""`
    withPvc(pvc): { functionCache+: { pvc: pvc } },
    // The size limit for the function cache. If medium is `Memory` the `sizeLimit` can't exceed Node memory.
    //
    // Default: `"512Mi"`
    withSizeLimit(sizeLimit): { functionCache+: { sizeLimit: sizeLimit } },
  },
  function_: {
    // Transforms each element using the function f.
    mapPackages(f): { 'function'+: { packages: std.map(f, super.packages) } },
    // A list of Function packages to install
    withPackages(packages): { 'function'+: { packages: if std.isArray(v=packages) then packages else [packages] } },
    // A list of Function packages to install
    //
    // **Note:** This function appends passed data to existing values
    withPackagesMixin(packages): { 'function'+: { packages+: if std.isArray(v=packages) then packages else [packages] } },
  },
  image: {
    // Do not use the {{ .image.tag }} value to compute the image uri.
    //
    // Default: `false`
    withIgnoreTag(ignoreTag): { image+: { ignoreTag: ignoreTag } },
    // The image pull policy used for Crossplane and RBAC Manager pods.
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Repository for the Crossplane pod image.
    //
    // Default: `"xpkg.crossplane.io/crossplane/crossplane"`
    withRepository(repository): { image+: { repository: repository } },
    // The Crossplane image tag. Defaults to the value of `appVersion` in `Chart.yaml`.
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  // Transforms each element using the function f.
  mapArgs(f): { args: std.map(f, super.args) },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapSidecarsCrossplane(f): { sidecarsCrossplane: std.map(f, super.sidecarsCrossplane) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  metrics: {
    // Enable Prometheus path, port and scrape annotations and expose port 8080 for both the Crossplane and RBAC Manager pods.
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    // The port the metrics server listens on.
    //
    // Default: `""`
    withPort(port): { metrics+: { port: port } },
  },
  packageCache: {
    // The name of a ConfigMap to use as the package cache. Disables the default package cache `emptyDir` Volume.
    //
    // Default: `""`
    withConfigMap(configMap): { packageCache+: { configMap: configMap } },
    // Set to `Memory` to hold the package cache in a RAM backed file system. Useful for Crossplane development.
    //
    // Default: `""`
    withMedium(medium): { packageCache+: { medium: medium } },
    // The name of a PersistentVolumeClaim to use as the package cache. Disables the default package cache `emptyDir` Volume.
    //
    // Default: `""`
    withPvc(pvc): { packageCache+: { pvc: pvc } },
    // The size limit for the package cache. If medium is `Memory` the `sizeLimit` can't exceed Node memory.
    //
    // Default: `"20Mi"`
    withSizeLimit(sizeLimit): { packageCache+: { sizeLimit: sizeLimit } },
  },
  provider: {
    // Transforms each element using the function f.
    mapDefaultActivations(f): { provider+: { defaultActivations: std.map(f, super.defaultActivations) } },
    // Transforms each element using the function f.
    mapPackages(f): { provider+: { packages: std.map(f, super.packages) } },
    // Define entries for the default managed resource activation policy. If defined, a default MRAP will contain these activations.
    withDefaultActivations(defaultActivations): { provider+: { defaultActivations: if std.isArray(v=defaultActivations) then defaultActivations else [defaultActivations] } },
    // Define entries for the default managed resource activation policy. If defined, a default MRAP will contain these activations.
    //
    // **Note:** This function appends passed data to existing values
    withDefaultActivationsMixin(defaultActivations): { provider+: { defaultActivations+: if std.isArray(v=defaultActivations) then defaultActivations else [defaultActivations] } },
    // A list of Provider packages to install.
    withPackages(packages): { provider+: { packages: if std.isArray(v=packages) then packages else [packages] } },
    // A list of Provider packages to install.
    //
    // **Note:** This function appends passed data to existing values
    withPackagesMixin(packages): { provider+: { packages+: if std.isArray(v=packages) then packages else [packages] } },
  },
  rbacManager: {
    // Transforms each element using the function f.
    mapArgs(f): { rbacManager+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapTolerations(f): { rbacManager+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { rbacManager+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Add `affinities` to the RBAC Manager pod deployment.
    withAffinity(affinity): { rbacManager+: { affinity: affinity } },
    // Add `affinities` to the RBAC Manager pod deployment.
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { rbacManager+: { affinity+: affinity } },
    // Add custom arguments to the RBAC Manager pod.
    withArgs(args): { rbacManager+: { args: if std.isArray(v=args) then args else [args] } },
    // Add custom arguments to the RBAC Manager pod.
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { rbacManager+: { args+: if std.isArray(v=args) then args else [args] } },
    // Deploy the RBAC Manager pod and its required roles.
    //
    // Default: `true`
    withDeploy(deploy): { rbacManager+: { deploy: deploy } },
    // Enable [leader election](https://docs.crossplane.io/latest/guides/pods/#leader-election) for the RBAC Manager pod.
    //
    // Default: `true`
    withLeaderElection(leaderElection): { rbacManager+: { leaderElection: leaderElection } },
    // Add `nodeSelectors` to the RBAC Manager pod deployment.
    withNodeSelector(nodeSelector): { rbacManager+: { nodeSelector: nodeSelector } },
    // Add `nodeSelectors` to the RBAC Manager pod deployment.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { rbacManager+: { nodeSelector+: nodeSelector } },
    // The number of RBAC Manager pod `replicas` to deploy.
    //
    // Default: `1`
    withReplicas(replicas): { rbacManager+: { replicas: replicas } },
    // The number of RBAC Manager ReplicaSets to retain.
    withRevisionHistoryLimit(revisionHistoryLimit): { rbacManager+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Don't install aggregated Crossplane ClusterRoles.
    //
    // Default: `false`
    withSkipAggregatedClusterRoles(skipAggregatedClusterRoles): { rbacManager+: { skipAggregatedClusterRoles: skipAggregatedClusterRoles } },
    // Add `tolerations` to the RBAC Manager pod deployment.
    withTolerations(tolerations): { rbacManager+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Add `tolerations` to the RBAC Manager pod deployment.
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { rbacManager+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Add `topologySpreadConstraints` to the RBAC Manager pod deployment.
    withTopologySpreadConstraints(topologySpreadConstraints): { rbacManager+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Add `topologySpreadConstraints` to the RBAC Manager pod deployment.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { rbacManager+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
  },
  readiness: {
    // The port the readyz server listens on.
    //
    // Default: `""`
    withPort(port): { readiness+: { port: port } },
  },
  registryCaBundleConfig: {
    // The ConfigMap key containing a custom CA bundle to enable fetching packages from registries with unknown or untrusted certificates.
    //
    // Default: `""`
    withKey(key): { registryCaBundleConfig+: { key: key } },
    // The ConfigMap name containing a custom CA bundle to enable fetching packages from registries with unknown or untrusted certificates.
    //
    // Default: `""`
    withName(name): { registryCaBundleConfig+: { name: name } },
  },
  resourcesCrossplane: {
    limits: {
      // CPU resource limits for the Crossplane pod.
      //
      // Default: `"500m"`
      withCpu(cpu): { resourcesCrossplane+: { limits+: { cpu: cpu } } },
      // Memory resource limits for the Crossplane pod.
      //
      // Default: `"1024Mi"`
      withMemory(memory): { resourcesCrossplane+: { limits+: { memory: memory } } },
    },
    requests: {
      // CPU resource requests for the Crossplane pod.
      //
      // Default: `"100m"`
      withCpu(cpu): { resourcesCrossplane+: { requests+: { cpu: cpu } } },
      // Memory resource requests for the Crossplane pod.
      //
      // Default: `"256Mi"`
      withMemory(memory): { resourcesCrossplane+: { requests+: { memory: memory } } },
    },
    withLimits(limits): { resourcesCrossplane+: { limits: limits } },
    // **Note:** This function merges passed data with existing values
    withLimitsMixin(limits): { resourcesCrossplane+: { limits+: limits } },
    withRequests(requests): { resourcesCrossplane+: { requests: requests } },
    // **Note:** This function merges passed data with existing values
    withRequestsMixin(requests): { resourcesCrossplane+: { requests+: requests } },
  },
  resourcesRBACManager: {
    limits: {
      // CPU resource limits for the RBAC Manager pod.
      //
      // Default: `"100m"`
      withCpu(cpu): { resourcesRBACManager+: { limits+: { cpu: cpu } } },
      // Memory resource limits for the RBAC Manager pod.
      //
      // Default: `"512Mi"`
      withMemory(memory): { resourcesRBACManager+: { limits+: { memory: memory } } },
    },
    requests: {
      // CPU resource requests for the RBAC Manager pod.
      //
      // Default: `"100m"`
      withCpu(cpu): { resourcesRBACManager+: { requests+: { cpu: cpu } } },
      // Memory resource requests for the RBAC Manager pod.
      //
      // Default: `"256Mi"`
      withMemory(memory): { resourcesRBACManager+: { requests+: { memory: memory } } },
    },
    withLimits(limits): { resourcesRBACManager+: { limits: limits } },
    // **Note:** This function merges passed data with existing values
    withLimitsMixin(limits): { resourcesRBACManager+: { limits+: limits } },
    withRequests(requests): { resourcesRBACManager+: { requests: requests } },
    // **Note:** This function merges passed data with existing values
    withRequestsMixin(requests): { resourcesRBACManager+: { requests+: requests } },
  },
  secrets: {
    // Add custom annotations to Crossplane Secret resources.
    withCustomAnnotations(customAnnotations): { secrets+: { customAnnotations: customAnnotations } },
    // Add custom annotations to Crossplane Secret resources.
    //
    // **Note:** This function merges passed data with existing values
    withCustomAnnotationsMixin(customAnnotations): { secrets+: { customAnnotations+: customAnnotations } },
  },
  securityContextCrossplane: {
    // Enable `allowPrivilegeEscalation` for the Crossplane pod.
    //
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContextCrossplane+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    // Set the Crossplane pod root file system as read-only.
    //
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContextCrossplane+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // The group ID used by the Crossplane pod.
    //
    // Default: `65532`
    withRunAsGroup(runAsGroup): { securityContextCrossplane+: { runAsGroup: runAsGroup } },
    // The user ID used by the Crossplane pod.
    //
    // Default: `65532`
    withRunAsUser(runAsUser): { securityContextCrossplane+: { runAsUser: runAsUser } },
  },
  securityContextRBACManager: {
    // Enable `allowPrivilegeEscalation` for the RBAC Manager pod.
    //
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContextRBACManager+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    // Set the RBAC Manager pod root file system as read-only.
    //
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContextRBACManager+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // The group ID used by the RBAC Manager pod.
    //
    // Default: `65532`
    withRunAsGroup(runAsGroup): { securityContextRBACManager+: { runAsGroup: runAsGroup } },
    // The user ID used by the RBAC Manager pod.
    //
    // Default: `65532`
    withRunAsUser(runAsUser): { securityContextRBACManager+: { runAsUser: runAsUser } },
  },
  service: {
    // Configure annotations on the service object. Only enabled when webhooks.enabled = true
    withCustomAnnotations(customAnnotations): { service+: { customAnnotations: customAnnotations } },
    // Configure annotations on the service object. Only enabled when webhooks.enabled = true
    //
    // **Note:** This function merges passed data with existing values
    withCustomAnnotationsMixin(customAnnotations): { service+: { customAnnotations+: customAnnotations } },
  },
  serviceAccount: {
    // Specifies whether Crossplane ServiceAccount should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // Add custom `annotations` to the Crossplane ServiceAccount.
    withCustomAnnotations(customAnnotations): { serviceAccount+: { customAnnotations: customAnnotations } },
    // Add custom `annotations` to the Crossplane ServiceAccount.
    //
    // **Note:** This function merges passed data with existing values
    withCustomAnnotationsMixin(customAnnotations): { serviceAccount+: { customAnnotations+: customAnnotations } },
    // Provide the name of an already created Crossplane ServiceAccount. Required when `serviceAccount.create` is `false`
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  usages: {
    // Enable support for deletion ordering and resource protection with Usages (beta, enabled by default). When disabled, the Usage deletion protection webhook is not installed.
    //
    // Default: `true`
    withEnabled(enabled): { usages+: { enabled: enabled } },
  },
  webhooks: {
    usage: {
      // The `failurePolicy` of the Usage deletion protection webhook (`crossplane-no-usages`). One of `Fail` or `Ignore`. Set to `Ignore` for compatibility with managed Kubernetes operations that reject `Fail`-policy webhooks with wildcard rules, such as Azure AKS cluster stop.
      //
      // Default: `"Fail"`
      withFailurePolicy(failurePolicy): { webhooks+: { usage+: { failurePolicy: failurePolicy } } },
    },
    // Enable webhooks for Crossplane and installed Provider packages.
    //
    // Default: `true`
    withEnabled(enabled): { webhooks+: { enabled: enabled } },
    // The port the webhook server listens on.
    //
    // Default: `""`
    withPort(port): { webhooks+: { port: port } },
    withUsage(usage): { webhooks+: { usage: usage } },
    // **Note:** This function merges passed data with existing values
    withUsageMixin(usage): { webhooks+: { usage+: usage } },
  },
  // Add `affinities` to the Crossplane pod deployment.
  withAffinity(affinity): { affinity: affinity },
  // Add `affinities` to the Crossplane pod deployment.
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Add custom arguments to the Crossplane pod.
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // Add custom arguments to the Crossplane pod.
  //
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  withConfiguration(configuration): { configuration: configuration },
  // **Note:** This function merges passed data with existing values
  withConfigurationMixin(configuration): { configuration+: configuration },
  // Add custom `annotations` to the Crossplane pod deployment.
  withCustomAnnotations(customAnnotations): { customAnnotations: customAnnotations },
  // Add custom `annotations` to the Crossplane pod deployment.
  //
  // **Note:** This function merges passed data with existing values
  withCustomAnnotationsMixin(customAnnotations): { customAnnotations+: customAnnotations },
  // Add custom `labels` to the Crossplane pod deployment.
  withCustomLabels(customLabels): { customLabels: customLabels },
  // Add custom `labels` to the Crossplane pod deployment.
  //
  // **Note:** This function merges passed data with existing values
  withCustomLabelsMixin(customLabels): { customLabels+: customLabels },
  // The deployment strategy for the Crossplane and RBAC Manager pods.
  //
  // Default: `"RollingUpdate"`
  withDeploymentStrategy(deploymentStrategy): { deploymentStrategy: deploymentStrategy },
  // Specify the `dnsPolicy` to be used by the Crossplane pod.
  //
  // Default: `""`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // Add custom environmental variables to the Crossplane pod deployment application container. Replaces any `.` in a variable name with `_`. For example, `SAMPLE.KEY=value1` becomes `SAMPLE_KEY=value1`.
  withExtraEnvVarsCrossplane(extraEnvVarsCrossplane): { extraEnvVarsCrossplane: extraEnvVarsCrossplane },
  // Add custom environmental variables to the Crossplane pod deployment init container. Replaces any `.` in a variable name with `_`. For example, `SAMPLE.KEY=value1` becomes `SAMPLE_KEY=value1`.
  withExtraEnvVarsCrossplaneInit(extraEnvVarsCrossplaneInit): { extraEnvVarsCrossplaneInit: extraEnvVarsCrossplaneInit },
  // Add custom environmental variables to the Crossplane pod deployment init container. Replaces any `.` in a variable name with `_`. For example, `SAMPLE.KEY=value1` becomes `SAMPLE_KEY=value1`.
  //
  // **Note:** This function merges passed data with existing values
  withExtraEnvVarsCrossplaneInitMixin(extraEnvVarsCrossplaneInit): { extraEnvVarsCrossplaneInit+: extraEnvVarsCrossplaneInit },
  // Add custom environmental variables to the Crossplane pod deployment application container. Replaces any `.` in a variable name with `_`. For example, `SAMPLE.KEY=value1` becomes `SAMPLE_KEY=value1`.
  //
  // **Note:** This function merges passed data with existing values
  withExtraEnvVarsCrossplaneMixin(extraEnvVarsCrossplane): { extraEnvVarsCrossplane+: extraEnvVarsCrossplane },
  // Add custom environmental variables to the RBAC Manager pod deployment. Replaces any `.` in a variable name with `_`. For example, `SAMPLE.KEY=value1` becomes `SAMPLE_KEY=value1`.
  withExtraEnvVarsRBACManager(extraEnvVarsRBACManager): { extraEnvVarsRBACManager: extraEnvVarsRBACManager },
  // Add custom environmental variables to the RBAC Manager pod deployment. Replaces any `.` in a variable name with `_`. For example, `SAMPLE.KEY=value1` becomes `SAMPLE_KEY=value1`.
  //
  // **Note:** This function merges passed data with existing values
  withExtraEnvVarsRBACManagerMixin(extraEnvVarsRBACManager): { extraEnvVarsRBACManager+: extraEnvVarsRBACManager },
  // To add arbitrary Kubernetes Objects during a Helm Install
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // To add arbitrary Kubernetes Objects during a Helm Install
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Add custom `volumeMounts` to the Crossplane pod. Supports template expressions.
  withExtraVolumeMountsCrossplane(extraVolumeMountsCrossplane): { extraVolumeMountsCrossplane: extraVolumeMountsCrossplane },
  // Add custom `volumeMounts` to the Crossplane pod. Supports template expressions.
  //
  // **Note:** This function merges passed data with existing values
  withExtraVolumeMountsCrossplaneMixin(extraVolumeMountsCrossplane): { extraVolumeMountsCrossplane+: extraVolumeMountsCrossplane },
  // Add custom `volumes` to the Crossplane pod. Supports template expressions.
  withExtraVolumesCrossplane(extraVolumesCrossplane): { extraVolumesCrossplane: extraVolumesCrossplane },
  // Add custom `volumes` to the Crossplane pod. Supports template expressions.
  //
  // **Note:** This function merges passed data with existing values
  withExtraVolumesCrossplaneMixin(extraVolumesCrossplane): { extraVolumesCrossplane+: extraVolumesCrossplane },
  withFunction(function_): { 'function': function_ },
  withFunctionCache(functionCache): { functionCache: functionCache },
  // **Note:** This function merges passed data with existing values
  withFunctionCacheMixin(functionCache): { functionCache+: functionCache },
  // **Note:** This function merges passed data with existing values
  withFunctionMixin(function_): { 'function'+: function_ },
  // Enable `hostNetwork` for the Crossplane deployment. Caution: enabling `hostNetwork` grants the Crossplane Pod access to the host network namespace. Consider setting `dnsPolicy` to `ClusterFirstWithHostNet`.
  //
  // Default: `false`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // The imagePullSecret names to add to the Crossplane ServiceAccount.
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // The imagePullSecret names to add to the Crossplane ServiceAccount.
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Enable [leader election](https://docs.crossplane.io/latest/guides/pods/#leader-election) for the Crossplane pod.
  //
  // Default: `true`
  withLeaderElection(leaderElection): { leaderElection: leaderElection },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // Add `nodeSelectors` to the Crossplane pod deployment.
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Add `nodeSelectors` to the Crossplane pod deployment.
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPackageCache(packageCache): { packageCache: packageCache },
  // **Note:** This function merges passed data with existing values
  withPackageCacheMixin(packageCache): { packageCache+: packageCache },
  // Add a custom `securityContext` to the Crossplane pod.
  withPodSecurityContextCrossplane(podSecurityContextCrossplane): { podSecurityContextCrossplane: podSecurityContextCrossplane },
  // Add a custom `securityContext` to the Crossplane pod.
  //
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextCrossplaneMixin(podSecurityContextCrossplane): { podSecurityContextCrossplane+: podSecurityContextCrossplane },
  // Add a custom `securityContext` to the RBAC Manager pod.
  withPodSecurityContextRBACManager(podSecurityContextRBACManager): { podSecurityContextRBACManager: podSecurityContextRBACManager },
  // Add a custom `securityContext` to the RBAC Manager pod.
  //
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextRBACManagerMixin(podSecurityContextRBACManager): { podSecurityContextRBACManager+: podSecurityContextRBACManager },
  // The PriorityClass name to apply to the Crossplane and RBAC Manager pods.
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withProvider(provider): { provider: provider },
  // **Note:** This function merges passed data with existing values
  withProviderMixin(provider): { provider+: provider },
  withRbacManager(rbacManager): { rbacManager: rbacManager },
  // **Note:** This function merges passed data with existing values
  withRbacManagerMixin(rbacManager): { rbacManager+: rbacManager },
  withReadiness(readiness): { readiness: readiness },
  // **Note:** This function merges passed data with existing values
  withReadinessMixin(readiness): { readiness+: readiness },
  withRegistryCaBundleConfig(registryCaBundleConfig): { registryCaBundleConfig: registryCaBundleConfig },
  // **Note:** This function merges passed data with existing values
  withRegistryCaBundleConfigMixin(registryCaBundleConfig): { registryCaBundleConfig+: registryCaBundleConfig },
  // The number of Crossplane pod `replicas` to deploy.
  //
  // Default: `1`
  withReplicas(replicas): { replicas: replicas },
  withResourcesCrossplane(resourcesCrossplane): { resourcesCrossplane: resourcesCrossplane },
  // **Note:** This function merges passed data with existing values
  withResourcesCrossplaneMixin(resourcesCrossplane): { resourcesCrossplane+: resourcesCrossplane },
  withResourcesRBACManager(resourcesRBACManager): { resourcesRBACManager: resourcesRBACManager },
  // **Note:** This function merges passed data with existing values
  withResourcesRBACManagerMixin(resourcesRBACManager): { resourcesRBACManager+: resourcesRBACManager },
  // The number of Crossplane ReplicaSets to retain.
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // The runtimeClassName name to apply to the Crossplane and RBAC Manager pods.
  //
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  withSecrets(secrets): { secrets: secrets },
  // **Note:** This function merges passed data with existing values
  withSecretsMixin(secrets): { secrets+: secrets },
  withSecurityContextCrossplane(securityContextCrossplane): { securityContextCrossplane: securityContextCrossplane },
  // **Note:** This function merges passed data with existing values
  withSecurityContextCrossplaneMixin(securityContextCrossplane): { securityContextCrossplane+: securityContextCrossplane },
  withSecurityContextRBACManager(securityContextRBACManager): { securityContextRBACManager: securityContextRBACManager },
  // **Note:** This function merges passed data with existing values
  withSecurityContextRBACManagerMixin(securityContextRBACManager): { securityContextRBACManager+: securityContextRBACManager },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Add sidecar containers to the Crossplane pod. Supports template expressions.
  withSidecarsCrossplane(sidecarsCrossplane): { sidecarsCrossplane: if std.isArray(v=sidecarsCrossplane) then sidecarsCrossplane else [sidecarsCrossplane] },
  // Add sidecar containers to the Crossplane pod. Supports template expressions.
  //
  // **Note:** This function appends passed data to existing values
  withSidecarsCrossplaneMixin(sidecarsCrossplane): { sidecarsCrossplane+: if std.isArray(v=sidecarsCrossplane) then sidecarsCrossplane else [sidecarsCrossplane] },
  // Add `tolerations` to the Crossplane pod deployment.
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Add `tolerations` to the Crossplane pod deployment.
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Add `topologySpreadConstraints` to the Crossplane pod deployment.
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Add `topologySpreadConstraints` to the Crossplane pod deployment.
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withUsages(usages): { usages: usages },
  // **Note:** This function merges passed data with existing values
  withUsagesMixin(usages): { usages+: usages },
  withWebhooks(webhooks): { webhooks: webhooks },
  // **Note:** This function merges passed data with existing values
  withWebhooksMixin(webhooks): { webhooks+: webhooks },
}
