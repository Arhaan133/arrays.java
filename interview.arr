public class MaxMinArray {
    public static void main(String[] args) {
        int[] arr = {4, 7, 1, 9, 3};
        int max = arr[0], min = arr[0];
        for (int num : arr) {
            if (num > max) max = num;
            if (num < min) min = num;
        }
        System.out.println("Maximum: " + max + ", Minimum: " + min);
    }
 }
Interviewer possibilities:

Can you do this in one pass? (Yes, as above)

What if the array is empty? (Check before access)

Time complexity? (O(n))

minmax question


// reverse an array

import java.util.Arrays;

public class ReverseArray {
    public static void main(String[] args) {
        int[] arr = {1, 2, 3, 4, 5};
        int start = 0, end = arr.length - 1;
        while (start < end) {
            int temp = arr[start];
            arr[start++] = arr[end];
            arr[end--] = temp;
        }
        System.out.println("Reversed: " + Arrays.toString(arr));
    }
}

Interviewer possibilities:

Can you reverse it in-place? (Yes)

Time and space complexity? (O(n), O(1))



//check if an array is sorted

public class CheckSorted {
    public static void main(String[] args) {
        int[] arr = {1, 2, 3, 4, 5};
        boolean sorted = true;
        for (int i = 0; i < arr.length - 1; i++) {
            if (arr[i] > arr[i + 1]) {
                sorted = false;
                break;
            }
        }
        System.out.println("Sorted? " + sorted);
    }
}

Interviewer possibilities:

How to check descending order?

What about duplicates?

Time complexity? (O(n))


//4. Find the second largest and second smallest elements in an array.

import java.util.Arrays;

public class SecondLargestSmallest {
    public static void main(String[] args) {
        int[] arr = {7, 2, 10, 4, 6};
        Arrays.sort(arr);
        System.out.println("Second Smallest: " + arr[1]);
        System.out.println("Second Largest: " + arr[arr.length - 2]);
    }
}

Interviewer possibilities:

Can you do it without sorting? (Yes, one pass)

What if array length < 2?

//5. Remove duplicates from a sorted array.

public class RemoveDuplicatesSorted {
    public static void main(String[] args) {
        int[] arr = {1, 1, 2, 2, 3, 4, 4};
        int j = 0;
        for (int i = 1; i < arr.length; i++) {
            if (arr[i] != arr[j]) {
                j++;
                arr[j] = arr[i];
            }
        }
        for (int i = 0; i <= j; i++) System.out.print(arr[i] + " ");
    }
}
Interviewer possibilities:

Can you do it in-place? (Yes)

What is the new length? (j + 1)

//6. Left rotate the array by one position.

import java.util.Arrays;

public class LeftRotateByOne {
    public static void main(String[] args) {
        int[] arr = {1, 2, 3, 4, 5};
        int first = arr[0];
        for (int i = 1; i < arr.length; i++) {
            arr[i - 1] = arr[i];
        }
        arr[arr.length - 1] = first;
        System.out.println("Rotated: " + Arrays.toString(arr));
    }
}
Interviewer possibilities:

In-place rotation? (Yes)

Time complexity? (O(n))

//7. Left rotate the array by d positions.

import java.util.Arrays;

public class RotateByD {
    static void reverse(int[] arr, int start, int end) {
        while (start < end) {
            int temp = arr[start];
            arr[start++] = arr[end];
            arr[end--] = temp;
        }
    }

    public static void main(String[] args) {
        int[] arr = {1, 2, 3, 4, 5, 6, 7};
        int d = 3;
        int n = arr.length;

        d = d % n; // Handle d > n
        reverse(arr, 0, d - 1);
        reverse(arr, d, n - 1);
        reverse(arr, 0, n - 1);

        System.out.println("Rotated by " + d + ": " + Arrays.toString(arr));
    }
}
Interviewer possibilities:

Reversal algorithm explanation.

Can you do it in O(1) extra space? (Yes)

//8. Find the frequency of each element in an array.

import java.util.HashMap;

public class Frequency {
    public static void main(String[] args) {
        int[] arr = {1, 2, 2, 3, 1, 4, 2};
        HashMap<Integer, Integer> map = new HashMap<>();
        for (int num : arr) {
            map.put(num, map.getOrDefault(num, 0) + 1);
        }
        map.forEach((k, v) -> System.out.println(k + " => " + v));
    }
}
Interviewer possibilities:

Can you do it without extra space? (For sorted arrays, yes)

How about space and time complexity? (O(n) time, O(n) space)

//9. Count occurrences of a given element.

public class CountX {
    public static void main(String[] args) {
        int[] arr = {1, 2, 3, 2, 4, 2};
        int x = 2, count = 0;
        for (int num : arr) if (num == x) count++;
        System.out.println(x + " occurs " + count + " times");
    }
}
Interviewer possibilities:

How to optimize if array is sorted? (Use binary search)

Time complexity? (O(n))

//10. Find the sum and average of array elements.

public class SumAverage {
    public static void main(String[] args) {
        int[] arr = {1, 2, 3, 4, 5};
        int sum = 0;
        for (int num : arr) sum += num;
        double avg = (double) sum / arr.length;
        System.out.println("Sum: " + sum + ", Average: " + avg);
    }
}
Interviewer possibilities:

What about integer overflow? (Use long or BigInteger)

How to handle floating-point averages?

//Arrays in Java are like a list of elements of the same type i.e. a list of integers, a list of booleans etc. 

//a.	Creating an Array (method 1) - with new keyword
int[] marks = new int[3];
marks[0] = 97;
marks[1] = 98;
marks[2] = 95;

//b.	Creating an Array (method 2)
int[] marks = {98, 97, 95};

//2D Arrays In Java

//It is similar to 2D matrices that we studied in 11th and 12th class.

//a.	Creating a 2D Array - with new keyword
int[][] marks = new int[3][3];


🔹LeetCode DSA – Arrays Part 1 (Plain Text Format Below)
1. Two Sum (LC 1)
Problem: Find indices of two numbers that add up to a target.
Java Code:

public int[] twoSum(int[] nums, int target) {
    Map<Integer, Integer> map = new HashMap<>();
    for (int i = 0; i < nums.length; i++) {
        int complement = target - nums[i];
        if (map.containsKey(complement)) {
            return new int[] { map.get(complement), i };
        }
        map.put(nums[i], i);
    }
    return new int[] {};
}
Explanation: Store each number’s index while checking if the complement exists.
Interview Tip: Brute force is O(n²). This optimized version is O(n) using HashMap.

2. Best Time to Buy and Sell Stock (LC 121)
Problem: Maximize profit with one buy and one sell.
Java Code:


public int maxProfit(int[] prices) {
    int minPrice = Integer.MAX_VALUE, maxProfit = 0;
    for (int price : prices) {
        if (price < minPrice) minPrice = price;
        else maxProfit = Math.max(maxProfit, price - minPrice);
    }
    return maxProfit;
}
Explanation: Track min price and update max profit at each step.
Interview Tip: Follow-up: What if multiple transactions allowed? (See LC 122)

3. Contains Duplicate (LC 217)
Problem: Check if array contains any duplicates.
Java Code:


public boolean containsDuplicate(int[] nums) {
    Set<Integer> seen = new HashSet<>();
    for (int num : nums) {
        if (!seen.add(num)) return true;
    }
    return false;
}
Explanation: HashSet detects duplicate during insert.
Interview Tip: Asked without extra space? Sort and compare neighbors.

4. Product of Array Except Self (LC 238)
Problem: Return array where each element is product of all others (without using division).
Java Code:


public int[] productExceptSelf(int[] nums) {
    int n = nums.length;
    int[] res = new int[n];
    int left = 1, right = 1;
    
    for (int i = 0; i < n; i++) {
        res[i] = left;
        left *= nums[i];
    }
    for (int i = n - 1; i >= 0; i--) {
        res[i] *= right;
        right *= nums[i];
    }
    return res;
}
Explanation: Prefix pass stores left-product; suffix pass multiplies right-product.
Interview Tip: Avoid division. Test this logic carefully in dry runs.

5. Maximum Subarray (Kadane’s Algo) (LC 53)
Problem: Find the largest sum of contiguous subarray.
Java Code:


public int maxSubArray(int[] nums) {
    int maxSoFar = nums[0], currentSum = nums[0];
    for (int i = 1; i < nums.length; i++) {
        currentSum = Math.max(nums[i], currentSum + nums[i]);
        maxSoFar = Math.max(maxSoFar, currentSum);
    }
    return maxSoFar;
}
Explanation: Either add to current sum or start fresh.
Interview Tip: Time = O(n). Can be asked to return the subarray too.

