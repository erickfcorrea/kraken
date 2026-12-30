"""Adapta uma skill copiada: nome certo, sem ocupar o contexto de toda conversa, links que funcionam e a origem anotada."""
import os, re, sys
from pathlib import Path
d, nome, repo, commit, skills = Path(sys.argv[1]), sys.argv[2], sys.argv[3], sys.argv[4], Path(sys.argv[5])
p = d / "SKILL.md"
s = p.read_text(encoding="utf-8")
cab, corpo = re.match(r"---\n(.*?)\n---\n(.*)", s, re.S).groups()
cab = re.sub(r"(?m)^name:.*$", f"name: {nome}", cab, count=1)
# o agente kraken-<nome> lê o arquivo; assim a descrição não gasta contexto quando ninguém precisa dela
cab = re.sub(r"(?m)^disable-model-invocation:.*\n?", "", cab).rstrip() + "\ndisable-model-invocation: true"
corpo = corpo.replace("{{CHANNEL_TABLE}}", "Rode `agent-reach channels` para ver a lista de canais.")
cab = cab.replace("{{VERSION}}", commit[:7])
p.write_text(f"---\n{cab}\n---\n<!-- Origem: https://github.com/{repo} (commit {commit[:7]}). Copiada por scripts/skills-embutidas.sh; não edite aqui. -->\n{corpo}", encoding="utf-8")
base = f"https://github.com/{repo}/blob/main/"
raiz_skill = {"coreyhaines31/marketingskills": f"skills/{nome}"}.get(repo)
if raiz_skill:
    for m in d.rglob("*.md"):
        def troca(x):
            alvo = x.group(1)
            real = os.path.normpath(os.path.join(raiz_skill, m.relative_to(d).parent.as_posix(), alvo)).replace("\\", "/")
            v = real.split("/")
            if v[0] == "skills" and (v[1] == nome or f"`{v[1]}`" in (skills / "kraken/EMBUTIDAS.md").read_text(encoding="utf-8")):
                return x.group(0)
            return f"]({base}{real}"
        t = m.read_text(encoding="utf-8")
        n = re.sub(r"\]\(((?:\.\./)+[A-Za-z0-9/_.-]+)", troca, t)
        if n != t: m.write_text(n, encoding="utf-8")
