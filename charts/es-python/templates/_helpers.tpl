{{- define "es-python.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "es-python.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else if contains (include "es-python.name" .) .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name (include "es-python.name" .) | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}

{{- define "es-python.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
{{ include "es-python.selectorLabels" . }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "es-python.selectorLabels" -}}
app.kubernetes.io/name: {{ include "es-python.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "es-python.secretName" -}}
{{- if .Values.eyalsec.existingSecret }}
{{- .Values.eyalsec.existingSecret }}
{{- else }}
{{- printf "%s-eyalsec" (include "es-python.fullname" .) }}
{{- end }}
{{- end }}

{{- define "es-python.secretKey" -}}
{{- if .Values.eyalsec.existingSecret }}
{{- .Values.eyalsec.existingSecretKey }}
{{- else }}
{{- "api-key" }}
{{- end }}
{{- end }}

{{- define "es-python.image" -}}
{{- if not .Values.image.repository }}
{{- fail "set image.repository to your Python service's image" }}
{{- end }}
{{- printf "%s:%s" .Values.image.repository (.Values.image.tag | default "latest") }}
{{- end }}

{{- define "es-python.checks" -}}
{{- if not .Values.eyalsec.authorized }}
{{- fail "set eyalsec.authorized=true to confirm you own these workloads or are authorized to monitor them" }}
{{- end }}
{{- if and (not .Values.eyalsec.apiKey) (not .Values.eyalsec.existingSecret) }}
{{- fail "set eyalsec.existingSecret (a Secret holding your EyalSec API key) or eyalsec.apiKey" }}
{{- end }}
{{- end }}
