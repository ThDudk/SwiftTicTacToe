//
//  main.swift
//  TicTacToe
//
//  Created by Michael Aspinall on 2026-01-28.
//

import Foundation

struct Point {
    let x: Int
    let y: Int
}

var board:Board = Board(width: 3, height: 3);

var player = Board.Player.x

while(true) {
    print("\n" + board.str())
    let point = readPositionInput(board)
    try? board.placeTile(player: player, x: point.x, y: point.y)
    
    if let winner = board.checkWinner() {
        print("\n" + board.str())
        
        switch winner {
        case .none: print("-- tie --")
        case .x: print("-- x wins --")
        case .o: print("-- o wins --")
        }
        break
    }
    
    player = (player == .x) ? .o : .x;
}

enum ReadingError : Error {
    case NoInput
    case MoreThanTwoValues
    case FailedToParseNumber
    case tileAlreadyPlacedThere
    case OutOfBounds
}

func readPositionInput(_ board: Board) -> Point {
    while(true) {
        do {
            if let result = readLine() {
                if result == "" {throw ReadingError.NoInput}
                
                let split = result.split(separator: " ")
                
                if(split.count != 2) {
                    throw ReadingError.MoreThanTwoValues
                }
                
                let x: Int! = Int(split[0])
                let y: Int! = Int(split[1])
                
                if x == nil {throw ReadingError.FailedToParseNumber}
                if y == nil {throw ReadingError.FailedToParseNumber}
                                
                if !board.isPointInside(x: x, y: y) {throw ReadingError.OutOfBounds}
                
                if board.isTilePlacedAt(x: x, y: y) {throw ReadingError.tileAlreadyPlacedThere}
                
                return Point(x: x, y: y)
            } else {throw ReadingError.NoInput}
        } catch ReadingError.OutOfBounds {
            print("position out of bounds.")
        } catch ReadingError.tileAlreadyPlacedThere {
            print("Tile already placed there ):<")
        } catch ReadingError.NoInput {
            continue;
        } catch {
            print("invalid input. Please format as \"x y\"")
        }
    }
}
