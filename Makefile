VERDE  := \033[0;32m
ROJO   := \033[0;31m
RESET  := \033[0m

all:
	@if [ "$$(id -u)" -ne 0 ]; then \
		echo "Tienes que ejecutar 'make' con sudo"; \
		exit 2; \
	fi
	@lb config \
		--distribution trixie \
		--architectures amd64 \
		--archive-areas "main contrib non-free non-free-firmware" \
		--binary-images iso-hybrid \
		--iso-application "LyndsOS GNU/Linux" \
		--iso-preparer "David Bana Szymaniak" \
		--iso-publisher "LyndsOS Project" \
		--iso-volume "LyndsOS 1.26.08 Light"
	@lb build

get-zen:
	@infernal ./get-zen.inf
	@echo "$(VERDE)Zen Browser instalado$(RESET)"
clean-zen:
	@rm -rf ./config/includes.chroot/usr/local/casata/apps/zen-browser-amd64
	@echo "$(VERDE)Zen Browser borrado$(RESET)"

clean:
	@if [ "$$(id -u)" -ne 0 ]; then \
		echo "Tienes que ejecutar 'make distclean' con sudo"; \
		exit 2; \
	fi
	@lb clean

distclean:
	@if [ "$$(id -u)" -ne 0 ]; then \
		echo "Tienes que ejecutar 'make clean' con sudo"; \
		exit 2; \
	fi
	@lb clean --purge
	@rm -r ./config/includes.chroot/usr/local/casata/apps/zen-browser-amd64/

help:
	@echo "Comandos:"
	@echo "  all       - construye la ISO"
	@echo "  get-zen   - descarga Zen Browser"
	@echo "  clean-zen - borra Zen Browser"
	@echo "  clean     - limpia la build"
	@echo "  distclean - limpia la build y su cache"
