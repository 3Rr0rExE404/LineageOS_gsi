export USE_CCACHE=1
export CCACHE_COMPRESS=1
export CCACHE_MAXSIZE=50G
export CCACHE_EXEC=$(command -v ccache)
export SOONG_BUILD_GOMEMLIMIT=40GiB

. build/envsetup.sh
ccache -M 50G -F 0
./treble_app/build.sh
breakfast lineage_arm64_bvN4-bp4a-userdebug
make systemimage -j$(nproc --all)
