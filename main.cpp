#include <iostream>

using namespace std;

// macro from spdlog/fmt/bundled/format.h line 1114
#define FMT_INC(T) (((sizeof(#T) - 1ull) << 32) - T)

int main() {
  // In spdlog.cmake,
  // if set add_compile_definitions(SPDLOG_ACTIVE_LEVEL 0), a is 4294967295.
  // if set add_compile_definitions(SPDLOG_ACTIVE_LEVEL 1), a is 4294967296
  auto a = FMT_INC(0);
  return 0;
}
