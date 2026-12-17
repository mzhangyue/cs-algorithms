CXX = g++
CXXFLAGS = -std=c++20 -Wall -Wextra -Wpedantic -I include

BUILD_DIR = build

TARGET = $(BUILD_DIR)/cs_alg
SOURCES = test/sorting_tests.cpp src/sorting.cpp

OBJECTS = $(patsubst %.cpp,$(BUILD_DIR)/%.o,$(SOURCES))
$(info $(OBJECTS))

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

$(BUILD_DIR)/%.o: %.cpp
	mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(OBJECTS) $(TARGET)

.PHONY: all run clean
