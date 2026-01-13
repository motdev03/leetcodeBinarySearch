//
//  BinarySearch.swift
//  LeetcodeBinarySearch
//
//  Created by Tom Manuel on 12/01/26.
//

import Foundation

struct BinarySearch {
    static func run() {
        print("****** Binary Search ******")
        print(search([-1,0,3,5,9,12], 9))
        print(search([-1,0,3,5,9,12], 2))
    }
    
    static func search(_ nums: [Int], _ target: Int) -> Int {
        let endIndex = nums.count - 1
        var middleIndex = endIndex / 2
        while middleIndex < nums.count {
            if nums[middleIndex] == target {
                return middleIndex
            } else if nums[middleIndex] < target {
                middleIndex = (middleIndex + endIndex) / 2
            } else {
                middleIndex = middleIndex / 2
            }
        }
        return -1
    }
}
