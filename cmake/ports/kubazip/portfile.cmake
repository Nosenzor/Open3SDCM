# Overlay of the vcpkg kubazip 0.3.3 port (baseline efb1e743); only SHA512 differs.
# kuba--/zip rewrote its history on 2026-11-20: tag v0.3.3 moved from commit
# 81314fff to 2ea4541a with the same Git tree (62df2704), so the sources are
# unchanged but GitHub's archive, which records the commit id, hashes differently.
# Remove this overlay once builtin-baseline moves to a kubazip with a valid hash.
vcpkg_check_linkage(ONLY_STATIC_LIBRARY)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO kuba--/zip
    REF "v${VERSION}"
    SHA512 6aead2b203533011b6c93cacfa58531722d284f68f63bdf2f52e8b8de004a44fe6ffc609b598c761fa7da12ca198aeceaa7206272cd1de28e0a034db4a5d0ed7
    HEAD_REF master
    PATCHES
        fix_targets.patch
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH lib/cmake/kubazip)
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.txt")
