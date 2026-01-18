{{- define "demoapp.name" -}}
demoapp
{{- end }}

{{- define "demoapp.fullname" -}}
{{- printf "%s-%s" .Release.Name "app" | trunc 63 | trimSuffix "-" -}}
{{- end }}
