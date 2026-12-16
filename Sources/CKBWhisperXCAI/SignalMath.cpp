#include "CKBWhisperXCAI.h"

#include <cmath>

namespace kbwx {
[[nodiscard]] static int64_t samples_for_duration_cpp(const double seconds, const int32_t sample_rate) {
    if (seconds <= 0.0 || sample_rate <= 0) {
        return 0;
    }

    return static_cast<int64_t>(std::llround(seconds * static_cast<double>(sample_rate)));
}
} // namespace kbwx

int64_t kbwx_samples_for_duration(const double seconds, const int32_t sample_rate) {
    return kbwx::samples_for_duration_cpp(seconds, sample_rate);
}
