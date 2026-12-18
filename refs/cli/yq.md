# yq · ref cli/yq

jq-style queries for YAML (also JSON, TOML and XML). This sheet
covers mikefarah/yq (`brew install yq`).

| Command | Action |
|---|---|
| `yq '.services' compose.yaml` | Read Compose services |
| `yq '.services \| keys' compose.yaml` | Service names only |
| `yq '.jobs.*.runs-on' ci.yml` | A field from every job |
| `yq -i '.version = "2.0"' file.yaml` | Edit a file in place |
| `yq -o json file.yaml` | Convert YAML to JSON |
| `yq -p json -o yaml file.json` | Convert JSON to YAML |
| `yq ea '. as $i ireduce ({}; . * $i)' a.yaml b.yaml` | Deep-merge files |

`-i` rewrites the file. Commit or back it up first.
