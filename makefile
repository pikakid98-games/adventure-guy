PROJ_DIR = ${CURDIR}/adventure-guy.gm82
PROJ_FILE = ${PROJ_DIR}/adventure-guy.gm82
BUILD = ${CURDIR}/build
GM82 = C:\\users\\${USER}\\AppData\\Roaming\\GameMaker8.2\\GameMaker.exe adventure-guy.gm82\\adventure-guy.gm82 --build
OUTPUT_FILE = adventure-guy_v0.2
TEMP_DIR = /tmp/adventure-guy
TEMP_BUILD = ${TEMP_DIR}/uncompressed
p7zdir = ${TEMP_DIR}/p7zip

init:
	@mkdir -p "${BUILD}" "${TEMP_DIR}" "${TEMP_BUILD}"

is_win:
	@if [ "${OSTYPE}" != "cygwin" ]; then \
		echo "None MSYS2 environment detected. Running through WINE" ; \
		env WINEPREFIX="${HOME}/.wine/GameMaker8.2" wine ${GM82} "Z:\\tmp\\adventure-guy\\uncompressed\\Adventure Guy.exe" ; \
	else \
		${GM82} --build "${BUILD}" "C:\\msys64\\tmp\\adventure-guy\\uncompressed\\Adventure Guy.exe" ; \
	fi

build_win: clean init is_win
	@cp -ru "${PROJ_DIR}/Data" "${TEMP_BUILD}/Data"
	@7z a "${BUILD}/${OUTPUT_FILE}.7z" ${TEMP_BUILD}/*

build_lin: build_lin_no_clean
	@rm -rf "${BUILD}/adventure-guy_v0.2.7z"

build_lin_no_clean: build_win
	@mkdir -p "${TEMP_BUILD}/bin" "${p7zdir}"
	@wget -O "${p7zdir}/p7zip.deb" -c "http://ftp.de.debian.org/debian/pool/main/p/p7zip/p7zip_16.02+dfsg-8_i386.deb"
	@7z x "${p7zdir}/p7zip.deb" -o"${p7zdir}"
	@7z x "${p7zdir}/data.tar" -o"${p7zdir}"
	@mv "${p7zdir}/usr/lib/p7zip/7zr" "${TEMP_BUILD}/bin"
	@rm -rf ${TEMP_BUILD}/*.exe "${TEMP_BUILD}/Data"
	@cp "${BUILD}/${OUTPUT_FILE}.7z" "${TEMP_BUILD}/data"
	@cp "${CURDIR}/linux_build/AdventureGuy_linux.sh" "${TEMP_BUILD}/AdventureGuy_linux"
	@cp "${CURDIR}/linux_build/install.sh" "${TEMP_BUILD}/install.sh"
	@convert "${PROJ_DIR}/settings/icon.ico" "${TEMP_BUILD}/icon.png"
	@mv "${TEMP_BUILD}/icon-1.png" "${TEMP_BUILD}/icon.png"
	@chmod +x "${TEMP_BUILD}/AdventureGuy_linux"
	@chmod +x "${TEMP_BUILD}/install.sh"
	@rm -rf "${TEMP_BUILD}/icon-0.png"
	@7z a "${BUILD}/${OUTPUT_FILE}_linux_non-native.7z" ${TEMP_BUILD}/*
	@rm -rf "${TEMP_DIR}"
	
all: build_win build_lin_no_clean
	
clean:
	@rm -rf "${BUILD}" "${TEMP_DIR}"

