include(FetchContent)

add_compile_definitions(SPDLOG_ACTIVE_LEVEL 0) # 0 is trace, 1 is debug, ..., see spdlog/common.h

set(SPDLOG_BUILD_SHARED ON CACHE BOOL "Build spdlog as a shared library" FORCE)
set(SPDLOG_HEADER_ONLY OFF CACHE BOOL "Build spdlog as a header-only library" FORCE)
#set(SPDLOG_FMT_EXTERNAL ON CACHE BOOL "Build spdlog with external fmt" FORCE)

set(SPDLOG_GIT_TAG  v1.16.0)
set(SPDLOG_GIT_URL  https://github.com/gabime/spdlog.git)

FetchContent_Declare(
  spdlog
  GIT_REPOSITORY    ${SPDLOG_GIT_URL}
  GIT_TAG           ${SPDLOG_GIT_TAG}
)

FetchContent_MakeAvailable(spdlog)
