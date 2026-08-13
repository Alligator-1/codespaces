#include <stdexcept>

extern "C" {
    // Явно указываем видимость функции для экспорта в Linux
    __attribute__((visibility("default"))) void causeException();
}

void causeException() {
    // Генерируем исключение C++
    throw std::runtime_error("Test exception from GCC Linux SO");
}
