#include "Device.h"

namespace spark {
namespace device {

template <typename T>
SparkDevice<T>::SparkDevice(std::size_t count) : m_size(count), m_bytes(sizeof(T) * count) {

}
}
}
