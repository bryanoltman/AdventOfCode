//
//  Day03.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/12/26.
//

#import "Day03.h"

@implementation Day03

- (int)part1:(Grid *)input {
  int numSquares = 0;
  for (int y = 0; y < input.height; y++) {
    for (int x = 0; x < input.width; x++) {
      NSString *value = [input valueAtPoint:CGPointMake(x, y)];
      if (![value isEqualToString:@"#"]) {
        continue;
      }
      NSUInteger maxHeight = input.height - y;
      NSUInteger maxWidth = input.width - x;
      NSUInteger maxEdge = MIN(maxHeight, maxWidth);
      for (int i = 1; i < maxEdge; i++) {
        NSString *topRight = [input valueAtPoint:CGPointMake(x + i, y)];
        NSString *bottomLeft = [input valueAtPoint:CGPointMake(x, y + i)];
        NSString *bottomRight = [input valueAtPoint:CGPointMake(x + i, y + i)];
        if ([topRight isEqualToString:@"#"] &&
            [bottomLeft isEqualToString:@"#"] &&
            [bottomRight isEqualToString:@"#"]) {
          ++numSquares;
        }
      }
    }
  }

  return numSquares;
}

- (int)part2:(Grid *)input {
  int numSquares = 0;
  for (int y = 0; y < input.height; y++) {
    for (int x = 0; x < input.width; x++) {
      NSString *value = [input valueAtPoint:CGPointMake(x, y)];
      if (![value isEqualToString:@"#"]) {
        continue;
      }
      CGPoint topLeft = CGPointMake(x, y);
      NSUInteger maxHeight = input.height - y;
      NSUInteger maxWidth = input.width - x;
      NSUInteger maxEdge = MAX(maxHeight, maxWidth);
      for (int i = 1; i < maxEdge; i++) {
        // We can rotate the square clockwise one less than its edge length
        // If we rotated it further, its bottom left point would then be its top
        // left point and we would be looking at a different square.
        for (int rotation = 0; rotation < i; rotation++) {
          // Rise and run are somewhat arbitrarily named, as the axis they have the
          // most effect on is dependant on which corner of the square we're transforming.
          NSUInteger rise = i - rotation;
          NSUInteger run = rotation;

          CGPoint topRight = CGPointMake(topLeft.x + rise, topLeft.y + run);
          CGPoint bottomRight = CGPointMake(topRight.x - run, topRight.y + rise);
          CGPoint bottomleft = CGPointMake(topLeft.x - run, topLeft.y + rise);

          NSString *topRightStr = [input valueAtPoint:topRight];
          NSString *bottomRightStr = [input valueAtPoint:bottomRight];
          NSString *bottomLeftStr = [input valueAtPoint:bottomleft];

          if ([topRightStr isEqualToString:@"#"] &&
              [bottomLeftStr isEqualToString:@"#"] &&
              [bottomRightStr isEqualToString:@"#"]) {
            ++numSquares;
          }
        }
      }
    }
  }

  return numSquares;
}

@end
