{{/*
Expand the name of the chart.
*/}}
{{- define "chrisn-xyz.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "chrisn-xyz.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "chrisn-xyz.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "chrisn-xyz.labels" -}}
helm.sh/chart: {{ include "chrisn-xyz.chart" . }}
{{ include "chrisn-xyz.selectorLabels" . }}
{{ include "chrisn-xyz.partOfLabel" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "chrisn-xyz.selectorLabels" -}}
app.kubernetes.io/name: {{ include "chrisn-xyz.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
The app this belongs to, for coven's alerts (see docs/deploying-apps.md in omelette-gay/coven). By coven's convention it
is the app's namespace. Not a selector label, as a Deployment's selector can't change
*/}}
{{- define "chrisn-xyz.partOf" -}}
chrisn-xyz
{{- end }}

{{- define "chrisn-xyz.partOfLabel" -}}
app.kubernetes.io/part-of: {{ include "chrisn-xyz.partOf" . }}
{{- end }}
