CXX = g++
CXXFLAGS = -std=c++20 -Wall -Wextra -Wpedantic -I include

TARGET = cs_alg
SOURCES = test/sorting_tests.cpp src/sorting.cpp

OBJECTS = $(SOURCES:.cpp=.o)

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(OBJECTS) $(TARGET)

.PHONY: all run clean
