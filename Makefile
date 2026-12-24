.PHONY: check check-brand

# Exact versions, so CI and a laptop check with the same tools.
SHELLCHECK = uvx --from shellcheck-py==0.11.0.1 shellcheck
RUFF = uvx --from ruff==0.17.2 ruff

define CHECK_BRAND_SCRIPT
import pathlib, sys

brand = (pathlib.Path(".") / "BRAND.md").read_text(encoding="utf-8")
parts = brand.split("\n---\n", 1)
errors = []
if not (brand.startswith("---\n") and len(parts) == 2):
    errors.append("BRAND.md missing valid YAML frontmatter delimiters")
else:
    fm_lines = parts[0].splitlines()[1:]
    parsed = {}
    cur_map = None
    for idx, raw in enumerate(fm_lines, 2):
        if not raw.strip() or raw.strip().startswith("#"):
            continue
        if raw.startswith("  ") and cur_map is not None:
            if ":" not in raw:
                errors.append(f"BRAND.md:{idx}: malformed nested frontmatter line")
                continue
            k, v = raw.strip().split(":", 1)
            parsed[cur_map][k.strip()] = v.strip()
        elif ":" in raw:
            k, v = raw.split(":", 1)
            k, v = k.strip(), v.strip()
            if v == "":
                parsed[k] = {}
                cur_map = k
            else:
                parsed[k] = v
                cur_map = None
        else:
            errors.append(f"BRAND.md:{idx}: malformed frontmatter line")

    req_scalars = (
        "schema_version", "org", "style_id", "construction_mode", "color_mode",
        "master_viewbox", "requires_light_dark_variants", "contact_sheet_check_sizes_px",
        "favicon_viewbox", "favicon_ico_sizes_px", "og_card_size_px", "og_card_surface",
        "readme_mark_width_px",
    )
    for k in req_scalars:
        val = parsed.get(k)
        if not isinstance(val, str) or not val or val in {"[]", '""', "''"}:
            errors.append(f"BRAND.md frontmatter missing or empty {k}")
    if parsed.get("construction_mode") not in {"raster_to_vector", "pure_svg"}:
        errors.append("BRAND.md construction_mode must be raster_to_vector or pure_svg")
    if parsed.get("color_mode") not in {"monochrome", "ink_plus_accent"}:
        errors.append("BRAND.md color_mode must be monochrome or ink_plus_accent")
    for nested in ("surfaces", "ink"):
        sub = parsed.get(nested)
        if not isinstance(sub, dict) or not sub.get("light") or not sub.get("dark"):
            errors.append(f"BRAND.md frontmatter {nested} requires non-empty light and dark entries")

if errors:
    print("\n".join(errors), file=sys.stderr)
    sys.exit(1)
print("OK: BRAND.md frontmatter parsed.")
endef
export CHECK_BRAND_SCRIPT

check-brand:
	@python3 -c "$$CHECK_BRAND_SCRIPT"

# Offline once uv has the tools. ruff loads ruff.toml as its config, which also catches a rule it no longer knows.
check: check-brand
	$(SHELLCHECK) code-standards/sync.sh test.sh
	./test.sh
	$(RUFF) check --config code-standards/ruff.toml --no-cache --stdin-filename check.py - </dev/null
