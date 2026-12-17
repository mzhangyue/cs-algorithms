#include <iostream>
#include <vector>
#include <cassert>

#include "sorting.hpp"

void testNormalInput() {
	std::vector<int> arr = {5, 2, 8, 1, 3};
	insertionSort(arr);
	assert((arr == std::vector<int>{1, 2, 3, 5, 8}));
	std::cout << "Normal input: PASSED" << std::endl;
}

int main() {
	testNormalInput();

	std::cout << "All tests passed!" << std::endl;

	return 0;
}
