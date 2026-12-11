#pragma once

namespace spark {

namespace device {

struct FreePtr {
  void operator()(void *ptr) const noexcept;
};
} // namespace device
} // namespace spark
