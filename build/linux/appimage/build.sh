#!/usr/bin/env bash

set -ex

CALLER_DIR=$( pwd )

cd "$( dirname "${BASH_SOURCE[0]}" )"

if [[ "${VSCODE_ARCH}" == "x64" ]]; then
  if [[ -n "${GITHUB_TOKEN:-}" ]]; then
    GITHUB_RESPONSE=$( curl --silent --location -H "Authorization: Bearer ${GITHUB_TOKEN}" "https://api.github.com/repos/AppImage/pkg2appimage/releases/latest" )
  else
    GITHUB_RESPONSE=$( curl --silent --location "https://api.github.com/repos/AppImage/pkg2appimage/releases/latest" )
  fi
  APPIMAGE_URL=$( echo "${GITHUB_RESPONSE}" | jq --raw-output '.assets | map(select( .name | test("x86_64.AppImage(?!.zsync)"))) | map(.browser_download_url)[0]' )

  if [[ -z "${APPIMAGE_URL}" ]]; then
    echo "The url for pkg2appimage.AppImage hasn't been found"
    exit 1
  fi

  wget -c "${APPIMAGE_URL}" -O pkg2appimage.AppImage

  chmod +x ./pkg2appimage.AppImage

  ./pkg2appimage.AppImage --appimage-extract && mv ./squashfs-root ./pkg2appimage.AppDir

  # pkg2appimage's rootfs bundles old libraries (glib 2.56, libselinux, ...) in
  # usr/lib and usr/lib/x86_64-linux-gnu, and its AppRun prepends those dirs to
  # LD_LIBRARY_PATH for the whole build. Every host tool pkg2appimage invokes
  # (find, sed, glib-compile-schemas, ...) then loads them: on Ubuntu 24.04
  # runners glib-compile-schemas (glib 2.84) dies with
  # "undefined symbol: g_string_free_and_steal" (glib >= 2.76), and find/sed
  # print "no version information available" warnings from the old libselinux.
  # The bundled dpkg-deb/desktop-file-validate that pkg2appimage actually runs
  # still resolve against the runner's libraries (glibc/glib are
  # backwards-compatible), so drop the shadowing copies.
  rm -rf pkg2appimage.AppDir/usr/lib/x86_64-linux-gnu
  rm -f pkg2appimage.AppDir/usr/lib/libglib-2.0.so* \
        pkg2appimage.AppDir/usr/lib/libgio-2.0.so* \
        pkg2appimage.AppDir/usr/lib/libgobject-2.0.so* \
        pkg2appimage.AppDir/usr/lib/libgmodule-2.0.so* \
        pkg2appimage.AppDir/usr/lib/libgthread-2.0.so*

  # add update's url
  sed -i 's/generate_type2_appimage/generate_type2_appimage -u "gh-releases-zsync|Sreeju7733|bharatcode-studio|latest|*.AppImage.zsync"/' pkg2appimage.AppDir/AppRun

  # remove check so build in docker can succeed
  sed -i 's/grep docker/# grep docker/' pkg2appimage.AppDir/usr/share/pkg2appimage/functions.sh

  if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
    sed -i 's|@@NAME@@|BharatCode-Studio-Insiders|g' recipe.yml
    sed -i 's|@@APPNAME@@|bharatcode-studio-insiders|g' recipe.yml
    sed -i 's|@@ICON@@|bharatcode-studio-insiders|g' recipe.yml
  else
    sed -i 's|@@NAME@@|BharatCode-Studio|g' recipe.yml
    sed -i 's|@@APPNAME@@|bharatcode-studio|g' recipe.yml
    sed -i 's|@@ICON@@|bharatcode-studio|g' recipe.yml
  fi

  # workaround that enforces x86 ARCH for pkg2appimage
  export ARCH=x86_64
  bash -ex pkg2appimage.AppDir/AppRun recipe.yml

  rm -f pkg2appimage-*.AppImage
  rm -rf pkg2appimage.AppDir
  rm -rf BharatCode-Studio*
fi

cd "${CALLER_DIR}"
