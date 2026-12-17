#include <iostream>

#include "sorting.hpp"

void insertionSort(std::vector<int>& arr) {
	int tmp;
	// put arr[i] in correct sorted position in sorted prefix arr[0,i]
	for (int i = 1; i < arr.size(); i++) {
		// arr[j+1] is current elmt being sorted. arr[j] is next elmt it is being compared to
		for (int j = i; j > 0; j--) {
			tmp = arr[j];
			if (tmp < arr[j-1]) {
				arr[j] = arr[j-1];
				arr[j-1] = tmp;
			} else { break; }	
		}
	}
}
