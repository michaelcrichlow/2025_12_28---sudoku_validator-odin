package test

import "core:fmt"
print :: fmt.println

main :: proc() {

    valid_grid := [][]int{
        {5,3,4,6,7,8,9,1,2},
        {6,7,2,1,9,5,3,4,8},
        {1,9,8,3,4,2,5,6,7},
        {8,5,9,7,6,1,4,2,3},
        {4,2,6,8,5,3,7,9,1},
        {7,1,3,9,2,4,8,5,6},
        {9,6,1,5,3,7,2,8,4},
        {2,8,7,4,1,9,6,3,5},
        {3,4,5,2,8,6,1,7,9},
    }

    invalid_grid := [][]int{
        {5,3,4,6,7,8,9,1,2},
        {6,7,2,1,9,5,3,4,8},
        {1,9,8,3,4,2,5,6,7},
        {8,5,9,7,6,1,4,2,3},
        {4,2,6,8,5,3,7,9,1},
        {7,1,3,9,2,4,8,5,6},
        {9,6,1,5,3,7,2,8,4},
        {2,8,7,4,1,9,6,3,5},
        {3,4,5,2,8,6,1,7,7}, // duplicate '7' in last row
    }

    print(sudoku_validator(valid_grid))    // returns true
    print(sudoku_validator(invalid_grid))  // returns false

}

/*
2. **Sudoku Row/Column Validator**
   - Write a function that checks if a given 9×9 Sudoku grid is valid (no duplicates in any row or column).  
   - You don’t need to check sub‑grids yet — just rows and columns.
*/

sudoku_row_column_validator :: proc(grid: [][]int) -> bool {
    // ----------------------------------------------------------------------------------
    // guard clauses

    // check length is valid
    if len(grid) != 9 || len(grid[0]) != 9 {
        return false
    }

    // check values are from 1 to 9
    for i in 0 ..< len(grid) {
        for j in 0 ..< len(grid[0]) {
            if grid[i][j] < 1 || grid[i][j] > 9 {
                return false
            }
        }
    }
    // ----------------------------------------------------------------------------------
    
    local_set := make(map[int]struct{})
    defer delete(local_set)
    
    // check rows
    for i in 0 ..< len(grid) {
        for j in 0 ..< len(grid[0]) {
            if grid[i][j] not_in local_set {
                local_set[grid[i][j]] = {}
            } else {
                return false
            }
        }
        clear_map(&local_set)
    }

    // check columns
    for i in 0 ..< len(grid) {
        for j in 0 ..< len(grid[0]) {
            if grid[j][i] not_in local_set {
                local_set[grid[j][i]] = {}
            } else {
                return false
            }
        }
        clear_map(&local_set)
    }

    return true
}


/*
(2a). Problem expanded to include 3x3 sub-grids and completeness (each row, column and 3x3 sub-grid 
has to have the values 1 to 9.) 
*/

sudoku_validator :: proc(grid: [][]int) -> bool {
    if len(grid) != 9 || len(grid[0]) != 9 {
        return false
    }

    local_set := make(map[int]struct{})
    defer delete(local_set)

    // Rows
    for row in 0 ..< 9 {
        for col in 0 ..< 9 {
            val := grid[row][col]
            if val < 1 || val > 9 {
                return false
            }
            if val in local_set {
                return false
            }
            local_set[val] = {}
        }
        if len(local_set) != 9 {
            return false
        }
        clear_map(&local_set)
    }

    // Columns
    for col in 0 ..< 9 {
        for row in 0 ..< 9 {
            val := grid[row][col]
            if val < 1 || val > 9 {
                return false
            }
            if val in local_set {
                return false
            }
            local_set[val] = {}
        }
        if len(local_set) != 9 {
            return false
        }
        clear_map(&local_set)
    }

    // 3x3 sub-grids
    it_rows := make_range_iterator(0, 9, 3)
    for r0 in range_iterator(&it_rows) {
        it_cols := make_range_iterator(0, 9, 3)
        for c0 in range_iterator(&it_cols) {
            for dr in 0 ..< 3 {
                for dc in 0 ..< 3 {
                    val := grid[r0 + dr][c0 + dc]
                    if val < 1 || val > 9 {
                        return false
                    }
                    if val in local_set {
                        return false
                    }
                    local_set[val] = {}
                }
            }
            if len(local_set) != 9 {
                return false
            }
            clear_map(&local_set)
        }
    }

    return true
}

