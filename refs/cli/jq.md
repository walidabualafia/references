# jq · ref cli/jq

Query and reshape JSON.

| Command | Action |
|---|---|
| `jq . file.json` | Pretty-print |
| `jq '.scripts' package.json` | Read npm scripts |
| `jq -r '.name' package.json` | Raw string, no quotes |
| `jq 'keys' file.json` | Top-level keys |
| `jq '.items[0]'` | First array element |
| `jq '.items[].name'` | One field from every element |
| `jq '.items \| length'` | Count elements |
| `jq '.[] \| select(.age > 30)'` | Filter by a condition |
| `jq 'map({id, name})'` | Keep only some fields |
| `jq -c '.[]'` | One compact object per line |
| `jq -s '.' a.json b.json` | Combine files into one array |
| `jq --arg v "$X" '.key = $v'` | Use a shell variable safely |

```sh
curl -s https://api.github.com/repos/jqlang/jq | jq '.stargazers_count'
```
