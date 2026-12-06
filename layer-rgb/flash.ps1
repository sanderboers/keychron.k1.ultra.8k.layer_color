# Serves the WebHID flasher on localhost (a secure context, so WebHID works).
$port = 8765
Write-Host "Open http://localhost:$port/flasher/ in Chrome or Edge. Ctrl+C to stop."
python -m http.server $port --bind 127.0.0.1 --directory $PSScriptRoot
