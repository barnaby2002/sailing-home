function combinedArray = combineArrays(arr1, arr2, arr3, arr4, arr5, arr6)
    % Find the maximum number of columns (n) among all input arrays
    nMax = max([size(arr1, 2), size(arr2, 2), size(arr3, 2), size(arr4, 2), size(arr5, 2), size(arr6, 2)]);
    
    % Initialize the combined array with zeros (or NaNs if preferred)
    combinedArray = zeros(6, nMax, 6);
    
    % Resize each array to match the maximum number of columns
    combinedArray(:, 1:size(arr1, 2), 1) = arr1;
    combinedArray(:, 1:size(arr2, 2), 2) = arr2;
    combinedArray(:, 1:size(arr3, 2), 3) = arr3;
    combinedArray(:, 1:size(arr4, 2), 4) = arr4;
    combinedArray(:, 1:size(arr5, 2), 5) = arr5;
    combinedArray(:, 1:size(arr6, 2), 6) = arr6;
end

array1 = rand(6, 3);
array2 = rand(6, 7);
array3 = rand(6, 4);
array4 = rand(6, 5);
array5 = rand(6, 6);
array6 = rand(6, 3);

arr = combineArrays(array1, array2, array3, array4, array5, array6);
disp(arr);