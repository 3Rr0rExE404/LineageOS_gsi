export USE_CCACHE=1
export CCACHE_COMPRESS=1
export CCACHE_MAXSIZE=50G
export CCACHE_EXEC=$(command -v ccache)
export SOONG_BUILD_GOMEMLIMIT=40GiB
export GRADLE_OPTS=-Dorg.gradle.daemon=false

# One job per CPU core, but at most one per 8 GB of RAM; memory-heavy jobs (R8) one per 16 GB
ram=$(awk '/MemTotal/ {print int($2 / 1048576)}' /proc/meminfo)
jobs=$(( $(nproc) < ram / 8 ? $(nproc) : ram / 8 ))
export NINJA_HIGHMEM_NUM_JOBS=$(( ram / 16 > 0 ? ram / 16 : 1 ))

. build/envsetup.sh
ccache -M 50G -F 0
./treble_app/build.sh
breakfast lineage_arm64_bvNE-cp2a-userdebug
make systemimage -j$(( jobs > 0 ? jobs : 1 ))
