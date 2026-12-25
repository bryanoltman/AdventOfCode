//
//  Day09.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/24/26.
//

#import "Day09.h"

@implementation Day09

- (int)msForChar:(unichar)c {
  switch (c) {
  case '|':
    return 2;
  case '-':
    return 3;
  case 'F':
    return 5;
  case '7':
    return 7;
  case 'L':
    return 11;
  case 'J':
    return 13;
  default:
    NSLog(@"unrecognized char %c", c);
    return 0;
  }
}

- (int)timeToPrint:(Grid *)grid {
  //  | takes 2 microseconds to print.
  //  - takes 3 microseconds to print.
  //  F takes 5 microseconds to print.
  //  7 takes 7 microseconds to print.
  //  L takes 11 microseconds to print.
  //  J takes 13 microseconds to print.
  //
  //  The position factor starts at 1; it goes up by 1 for each tile between
  //  this tile and the top edge of the board, and it goes up by 1000 for each
  //  tile between this tile and the left edge of the board.

  int sum = 0;
  for (int x = 0; x < grid.width; x++) {
    for (int y = 0; y < grid.height; y++) {
      unichar c = [[grid valueAtPoint:CGPointMake(x, y)] characterAtIndex:0];
      int positionFactor = 1 + y + (1000 * x);
      sum += ([self msForChar:c] * positionFactor);
    }
  }

  return sum;
}

- (int)part1:(NSString *)input {
  Grid *grid = [[Grid alloc] initWithString:input];

  return 0;
}

- (int)part2:(NSString *)input {
  return 0;
}

@end
