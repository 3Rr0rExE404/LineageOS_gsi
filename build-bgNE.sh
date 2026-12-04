export USE_CCACHE=1
export CCACHE_COMPRESS=1
export CCACHE_MAXSIZE=50G

. build/envsetup.sh
ccache -M 50G -F 0
./treble_app/build.sh
breakfast lineage_arm64_bgNE-bp4a-userdebug
make systemimage -j$(nproc --all)
