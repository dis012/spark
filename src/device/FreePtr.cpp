#include "FreePtr.h"

#include <cuda_runtime.h>

namespace spark {
namespace device {

void FreePtr::operator()(void *ptr) const noexcept {
  if (ptr) {
    cudaFree(ptr);
  }
}
} // namespace device
} // namespace spark
