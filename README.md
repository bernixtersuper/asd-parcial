# ASD Parcial - Arquitectura de Soluciones Digitales (ITBA 81.57)

Skill de Claude Code + materiales de estudio para resolver el parcial de ASD.

## Que incluye

```
skill/        SKILL.md y RUBRICA.md: instrucciones para Claude Code
resumen/      Resumen completo de la materia
apuntes/      Apuntes de clase 2026 (1C)
slides/       Slides de cada unidad convertidos a Markdown
parciales/    Parciales 2024 y 2025 con respuestas esperadas
```

## Instalacion

Requiere [Claude Code](https://claude.ai/code).

```bash
git clone <este-repo> ~/asd-parcial
cd ~/asd-parcial
chmod +x install.sh
./install.sh
```

El script copia la skill a `~/.claude/skills/asd-parcial/` y configura los paths automaticamente.

## Uso

En Claude Code, pega el enunciado del parcial y ejecuta:

```
/asd-parcial
```

Claude va a leer los materiales, resolver cada pregunta y autoevaluar cada respuesta contra la rubrica antes de entregarla.

## Estructura del parcial tipo

| Parte | Preguntas | Ponderacion |
|-------|-----------|-------------|
| P1 (con material) | Diagrama de contexto, Drivers + Atributos, Arquitectura, CI/CD | 40% |
| P2 (sin material) | Evolucion + Capas, SRE, Riesgos | 60% |

Aprobacion: 60% (nota 4).
