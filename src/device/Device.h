#pragma once

#include "FreePtr.h"

#include <memory>

namespace spark {
namespace device {
template <typename T> using device_ptr = std::unique_ptr<T, FreePtr>;

template <typename T> class SparkDevice {
public:
  explicit SparkDevice(std::size_t count);
  ~SparkDevice() = default;

  void hostToDevice(const T *ptr, std::size_t count);
  void deviceToHost(const T *ptr, std::size_t count);
  std::size_t size() const noexcept;
  std::size_t bytes() const noexcept;

  T *data() const noexcept;

private:
  device_ptr<T[]> m_device = nullptr;
  std::size_t m_size = 0;
  std::size_t m_bytes = 0;
};
} // namespace device
} // namespace spark
