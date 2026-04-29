{{/*
Expand the name of the chart.
*/}}
{{- define "hunt.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Namespace to deploy into.
*/}}
{{- define "hunt.namespace" -}}
{{- .Values.namespace.name | default "security" }}
{{- end }}

{{/*
Common labels.
*/}}
{{- define "hunt.labels" -}}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
app.kubernetes.io/name: {{ include "hunt.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels for vigiles-probe DaemonSet.
*/}}
{{- define "hunt.selectorLabels" -}}
app.kubernetes.io/name: {{ include "hunt.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app: vigiles-probe
component: ebpf-sensor
{{- end }}
