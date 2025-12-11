import UIKit

enum Direction {
    case left
    case right
}

struct DialInstruction {
    let places: Int
    let direction: Direction
}

struct RotationResult {
    let newPosition : Int
    let numberOfZeros : Int
}

struct Dial {
    var position = 50
    var numberOfZeros = 0
}

struct DialSolver {
    
    static func translate(rawInstruction:String) -> DialInstruction {
        
        let direction = switch(rawInstruction.first){
            case "L": Direction.left
            case "R": Direction.right
            default : Direction.right
        }
        
        guard let places = Int(rawInstruction.dropFirst()) else {
            
            return DialInstruction(places: 0, direction: direction)
            
        }
        
        return DialInstruction(places: places, direction: direction)
    }
    
    static func rotate(dial: Dial, instruction: DialInstruction) -> Dial {
        
        let result = DialSolver.move(from: dial.position, instruction: instruction)
        
        return Dial(
            position: result.newPosition,
            numberOfZeros: dial.numberOfZeros + result.numberOfZeros
        )
    }
    
    private static func move(from startingPosition: Int, instruction: DialInstruction) -> RotationResult {
        
        let movement = switch instruction.direction {
            case .right: instruction.places
            case .left: -instruction.places
        }
        
        let endingPosition = startingPosition + movement
        
        let timesDialPassedOrLandedOnZero: Int
        if movement > 0 {
            timesDialPassedOrLandedOnZero = floorDivide(endingPosition, by: 100) - floorDivide(startingPosition, by: 100)
        } else {
            let startingPositionExcludingZero = startingPosition - 1
            let endingPositionExcludingZero = endingPosition - 1
            timesDialPassedOrLandedOnZero = floorDivide(startingPositionExcludingZero, by: 100) - floorDivide(endingPositionExcludingZero, by: 100)
        }
        
        return RotationResult(
            newPosition: wrapToDialPosition(endingPosition),
            numberOfZeros: timesDialPassedOrLandedOnZero
        )
    }

    private static func floorDivide(_ value: Int, by divisor: Int) -> Int {
        let quotientAndRemainder = value.quotientAndRemainder(dividingBy: divisor)
        let needsFloorAdjustment = quotientAndRemainder.remainder < 0
        return needsFloorAdjustment ? quotientAndRemainder.quotient - 1 : quotientAndRemainder.quotient
    }
    
    private static func wrapToDialPosition(_ unwrappedPosition: Int) -> Int {
        let remainder = unwrappedPosition.quotientAndRemainder(dividingBy: 100).remainder
        let isNegative = remainder < 0
        return isNegative ? remainder + 100 : remainder
    }
}

var currentDial = Dial()
for rawInstruction in instructions  {
    currentDial = DialSolver.rotate(dial: currentDial, instruction: DialSolver.translate(rawInstruction: rawInstruction))
}

print(currentDial.numberOfZeros)

var fullDial = Dial()
for rawInstruction in instructionsFull  {
    fullDial = DialSolver.rotate(dial: fullDial, instruction: DialSolver.translate(rawInstruction: rawInstruction))
}

print(fullDial.numberOfZeros)



