CXX = g++
CXXFLAGS = -std=c++20 -Wall -Wextra -Wpedantic

TARGET = hello
SOURCE = hello.cpp

all: $(TARGET)

$(TARGET): $(SOURCE)
	$(CXX) $(CXXFLAGS) $(SOURCE) -o $(TARGET)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all run clean
