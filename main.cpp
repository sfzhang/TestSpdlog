#include <spdlog/fmt/fmt.h>

#include <iostream>

using namespace std;

int main() {
  cout << fmt::format("{}", 0) << endl;
  return 0;
}
