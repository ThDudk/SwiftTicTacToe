//
//  Board.swift
//  TicTacToe
//
//  Created by Michael Aspinall on 2026-01-28.
//

import Foundation

struct Board {
    enum Player {
        case none
        case x
        case o
    }
    enum BoardError: Error {
        case OutOfBoundsError(x: Int?, y:Int?)
        case PlacedOnOtherPlayersTile(x:Int, y:Int, tile: Player)
    }
    
    // row -> col
    private(set) var board: [[Player]] = []
    private(set) var piecesPlaced: Int = 0
    var numRows: Int {return board.count}
    var numCols: Int {return board[0].count}
    
    init(width: UInt8, height:UInt8) {
        for row in 0..<height {
            board.append([])
            for _ in 0..<width {
                board[Int(row)].append(Player.none)
            }
        }
    }
    
    func isPointInside(x: Int, y:Int) -> Bool {
        return isXInBounds(x) && isYInBounds(y)
    }
    func isXInBounds(_ x:Int) -> Bool {
        return x >= 0 && x < board[0].count
    }
    func isYInBounds(_ y:Int) -> Bool {
        return y >= 0 && y < board.count
    }
    
    mutating func placeTile(player: Player, x: Int, y: Int) throws {
        guard isPointInside(x: x, y: y) else {
            let xOutOfBounds = !isXInBounds(x)
            let yOutOfBounds = !isYInBounds(y)
            
            throw BoardError.OutOfBoundsError(
                x: (xOutOfBounds) ? Optional.some(x) : Optional.none,
                y: (yOutOfBounds) ? Optional.some(y) : Optional.none
            );
        }
        guard board[x][y] == Player.none else {
            throw BoardError.PlacedOnOtherPlayersTile(x: x, y: y, tile: board[x][y])
        }
        
        piecesPlaced += 1
        board[x][y] = player
    }
    
    func str() -> String {
        var str = "";
        for row in 0..<numRows {
            for col in 0..<numCols {
                switch board[row][col] {
                case .none: str += "*"
                case .x: str += "x"
                case .o: str += "o"
                }
            }
            
            if(row != numRows - 1) { str += "\n" }
        }
        
        return str;
    }
    func isTilePlacedAt(x:Int, y:Int) -> Bool {
        return board[x][y] != Board.Player.none
    }
    func checkWinner() -> Player? {
        if piecesPlaced == numRows * numCols {return Optional.some(.none)}
        
        for row in 0..<numRows {
            if let winner = checkWinnerOnRow(row: row) {return Optional.some(winner)}
        }
        for col in 0..<numCols {
            if let winner = checkWinnerOnCol(col: col) {return Optional.some(winner)}
        }
        return Optional.none
    }
    private func checkWinnerOnRow(row: Int) -> Player? {
        let player: Player = board[row][0]
        
        if player == .none {return Optional.none}
        
        for col in 1..<numRows {
            if board[row][col] != player {return Optional.none}
        }
        
        return Optional.some(player)
    }
    private func checkWinnerOnCol(col: Int) -> Player? {
        let player: Player = board[0][col]
        
        if player == .none {return Optional.none}
        
        for row in 1..<numCols {
            if board[row][col] != player {return Optional.none}
        }
        
        return Optional.some(player)
    }
}
