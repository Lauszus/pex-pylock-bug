.PHONY: works bug latest

PACKAGE ?= b

UV_EXPORT_CMD = uv --directory $(PACKAGE) --quiet \
	export --format pylock.toml --output-file pylock.toml --no-dev

PEX_ARGS = \
	-v \
	--pylock $(PACKAGE)/pylock.toml \
	-o $(PACKAGE).pex \
	-c hello

works:
	$(UV_EXPORT_CMD)
	uvx pex@2.90.3 $(PEX_ARGS)

bug:
	$(UV_EXPORT_CMD)
	uvx pex@2.91.0 $(PEX_ARGS)

latest:
	$(UV_EXPORT_CMD)
	uvx pex@latest $(PEX_ARGS)
