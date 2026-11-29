{{- define "authentik.labels" -}}
app.kubernetes.io/part-of: efg-storm
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version | replace "+" "_" }}
{{- end }}
