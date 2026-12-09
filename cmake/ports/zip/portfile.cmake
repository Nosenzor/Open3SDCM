# Overlay providing the `zip` package: kuba--/zip built under its upstream
# project name, so it installs zipConfig.cmake, the zip::zip target and the
# <zip/zip.h> header. vcpkg removed the builtin `zip` port in favor of
# `kubazip`, but assimp 6.x (builtin-baseline 2026.10.16) still runs
# find_package(zip CONFIG REQUIRED) and links zip::zip, so the package has to
# come from an overlay.
# SHA512 matches the rewritten v0.3.3 tag (same source tree 62df2704 as the
# original tag, different GitHub archive hash).
vcpkg_check_linkage(ONLY_STATIC_LIBRARY)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO kuba--/zip
    REF "v${VERSION}"
    SHA512 6aead2b203533011b6c93cacfa58531722d284f68f63bdf2f52e8b8de004a44fe6ffc609b598c761fa7da12ca198aeceaa7206272cd1de28e0a034db4a5d0ed7
    HEAD_REF master
    PATCHES
        fix-version.patch
        disable-werror.patch
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DCMAKE_DISABLE_TESTING=ON
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/zip")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.txt")
