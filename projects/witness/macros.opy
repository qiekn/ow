#!mainFile "main.opy"

# All macros and constants

# Start node position (bottom-left)
macro START_NODE = vect(GRID_SIZE, 0, 0)
# End node position (top-right)
macro END_NODE = vect(0, GRID_SIZE, 0)

# Convert grid position (row, col) to world position (center of cell)
macro gridToWorld(row, col):
    GRID_ORIGIN + vect((col - GRID_SIZE / 2 + 0.5) * CELL_SIZE, 0, (row - GRID_SIZE / 2 + 0.5) * CELL_SIZE)

# Convert grid node position to world position (nodes are at intersections)
macro nodeToWorld(row, col):
    GRID_ORIGIN + vect((col - GRID_SIZE / 2) * CELL_SIZE, 0, (row - GRID_SIZE / 2) * CELL_SIZE)

# Check if edge is in player path
macro isEdgeInPath(node1, node2):
    any([
        (eventPlayer.pathNodes[i] == node1 and eventPlayer.pathNodes[i + 1] == node2) or
        (eventPlayer.pathNodes[i] == node2 and eventPlayer.pathNodes[i + 1] == node1)
        for i in range(len(eventPlayer.pathNodes) - 1)
    ])

# Check if player can move to node
macro canMoveTo(fromNodeArg, toNodeArg):
    not isEdgeInPath(fromNodeArg, toNodeArg)

# Check if edge is in player path (for puzzle validation)
macro isEdgeInPlayerPath(node1, node2):
    any([
        (eventPlayer.pathNodes[i] == node1 and eventPlayer.pathNodes[i + 1] == node2) or
        (eventPlayer.pathNodes[i] == node2 and eventPlayer.pathNodes[i + 1] == node1)
        for i in range(len(eventPlayer.pathNodes) - 1)
    ])

# Check if path blocks between two adjacent cells
macro isPathBlockingCells(row1, col1, row2, col2):
    (
        # Horizontal neighbor (same row, different col)
        (row1 == row2 and (
            isEdgeInPlayerPath(vect(row1, max(col1, col2), 0), vect(row1 + 1, max(col1, col2), 0))
        )) or
        # Vertical neighbor (same col, different row)
        (col1 == col2 and (
            isEdgeInPlayerPath(vect(max(row1, row2), col1, 0), vect(max(row1, row2), col1 + 1, 0))
        ))
    )
