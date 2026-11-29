{{- define "efg-storm.labels" -}}
app.kubernetes.io/part-of: efg-storm
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version | replace "+" "_" }}
{{- end }}

{{- define "efg-storm.imagePullSecrets" -}}
{{- range .Values.storm.imagePullSecrets }}
- name: {{ . }}
{{- end }}
{{- end }}

