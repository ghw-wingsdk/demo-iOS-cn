#!/bin/bash
# ============================================================
# 主构建脚本 - 编译 SDK framework
#
# 用法:
#   ./build_sdk.sh          编译 BUILD_MODULES 中配置的模块
#   ./build_sdk.sh all      编译所有模块
#
# BUILD_MODULES 配置示例:
#   只编译基础:   ("WACommon" "WASdkIntf" "WASdkImpl")
#   只编译核心:   ("WASdkImpl")
#   基础+实现:   ("WACommon" "WASdkIntf" "WASdkImpl" "WAApV2Impl" "WAFbImpl")
# ============================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "${SCRIPT_DIR}/config.sh"
source "${SCRIPT_DIR}/lib/build.sh"

# 确保编译结束后还原 Run Script（即使中断也还原）
trap '_restore_run_scripts' EXIT

usage() {
    cat <<EOF
用法:
  ./build_sdk.sh          编译 BUILD_MODULES 中配置的模块
  ./build_sdk.sh all      编译所有模块

当前 BUILD_MODULES: ${BUILD_MODULES[*]:-（空）}
产物输出: ${BUILD_OUTPUT}
EOF
}

# 判断数组中是否包含某个元素
contains() {
    local target="$1"
    shift
    for item in "$@"; do
        [[ "$item" == "$target" ]] && return 0
    done
    return 1
}

# 根据 BUILD_MODULES 智能编译
build_from_config() {
    local modules=("$@")

    if [[ ${#modules[@]} -eq 0 ]]; then
        log_warn "BUILD_MODULES 为空，没有要编译的模块"
        return 0
    fi

    # 临时禁用 Run Script（编译完由 trap 自动还原）
    _disable_run_scripts

    # 按依赖顺序编译基础模块
    if contains "WACommon" "${modules[@]}"; then
        build_and_merge "$(get_project_path "WACommon")" "$(get_scheme "WACommon")" "WACommon"
        collect_to_channel "$(get_scheme "WACommon")" "WACommon"
    fi

    if contains "WASdkIntf" "${modules[@]}"; then
        build_and_merge "$(get_project_path "WASdkIntf")" "$(get_scheme "WASdkIntf")" "WASdkIntf"
        collect_to_channel "$(get_scheme "WASdkIntf")" "WASdkIntf"
    fi

    if contains "WASdkImpl" "${modules[@]}"; then
        build_and_merge "$(get_project_path "WASdkImpl")" "$(get_scheme "WASdkImpl")" "WASdkImpl"
        collect_to_channel "$(get_scheme "WASdkImpl")" "WASdkImpl"
    fi

    # 编译其他实现模块
    for module in "${modules[@]}"; do
        case "${module}" in
            WACommon|WASdkIntf|WASdkImpl) continue ;;  # 已处理
            *) build_impl_module "${module}" ;;
        esac
    done
}

command="${1:-custom}"

case "${command}" in
    custom)
        build_from_config "${BUILD_MODULES[@]}"
        ;;
    all)
        build_from_config "WACommon" "WASdkIntf" "WASdkImpl" "${ALL_IMPL_MODULES[@]}"
        ;;
    -h|--help|help)
        usage
        ;;
    *)
        echo "未知命令: ${command}"
        usage
        exit 1
        ;;
esac

echo ""
log_info "========== 构建完成 =========="
log_info "产物目录: ${BUILD_OUTPUT}"
ls -la "${BUILD_OUTPUT}" 2>/dev/null || true
