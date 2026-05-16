{{- define "nginx-demo.fullname" -}}
{{ .Release.Name }}
{{- end }}

{{- define "nginx-demo.labels" -}}
app: {{ .Release.Name }}
{{- end }}
