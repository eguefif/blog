build:
  uv run nikola build

run:
  just build
  uv run nikola serve -b

new:
  uv run nikola new_post -e -f markdown
