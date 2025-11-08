{{- define "travel-booking-system.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{- define "travel-booking-system.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := default .Chart.Name .Values.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end }}

{{- define "travel-booking-system.labels" -}}
helm.sh/chart: {{ include "travel-booking-system.chart" . }}
app.kubernetes.io/name: {{ include "travel-booking-system.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "travel-booking-system.selectorLabels" -}}
app.kubernetes.io/name: {{ include "travel-booking-system.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "travel-booking-system.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" -}}
{{- end }}

{{- define "travel-booking-system.componentName" -}}
{{- printf "%s-%s" (include "travel-booking-system.fullname" .root) .component | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{- define "travel-booking-system.backendName" -}}
{{- include "travel-booking-system.componentName" (dict "root" . "component" "backend") -}}
{{- end }}

{{- define "travel-booking-system.frontendName" -}}
{{- include "travel-booking-system.componentName" (dict "root" . "component" "frontend") -}}
{{- end }}

{{- define "travel-booking-system.mysqlName" -}}
{{- include "travel-booking-system.componentName" (dict "root" . "component" "mysql") -}}
{{- end }}
