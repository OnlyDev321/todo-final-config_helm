{{/* 리소스 이름: fullnameOverride -> 차트 이름 */}}
{{- define "todo-app.fullname" -}}
{{- default .Chart.Name .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/* selector 라벨 (immutable) */}}
{{- define "todo-app.selectorLabels" -}}
app.kubernetes.io/name: {{ include "todo-app.fullname" . }}
{{- end -}}

{{/* 공통 메타데이터 라벨 (모든 리소스에 student-id 포함) */}}
{{- define "todo-app.labels" -}}
{{ include "todo-app.selectorLabels" . }}
student-id: {{ required "studentId 를 학번으로 지정하세요" .Values.studentId | quote }}
{{- with .Values.environment }}
app.kubernetes.io/environment: {{ . }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
{{- end -}}

{{/* 이미지 참조 (<repository>:<tag>@sha256:...) */}}
{{- define "todo-app.image" -}}
{{- $tag := required "image.tag 를 values-<env>.yaml 에 Digest 포함하여 지정하세요" .Values.image.tag -}}
{{- if eq (toString $tag) "latest" -}}
{{- fail "image.tag 에 latest 는 쓸 수 없습니다 — Digest 또는 커밋 SHA 를 쓰세요" -}}
{{- end -}}
{{- printf "%s:%s" .Values.image.repository (toString $tag) -}}
{{- end -}}
