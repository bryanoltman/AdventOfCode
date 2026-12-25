//
//  Day07Test.m
//  AdventOfCode2026Tests
//
//  Created by Bryan Oltman on 12/23/26.
//

#import <AdventOfCode2026/AdventOfCode2026.h>
#import <XCTest/XCTest.h>

@interface Day07Test : XCTestCase

@end

@implementation Day07Test

+ (NSString *)input1 {
  return @"A is at 10606,13707\n"
          "B is +17,-161 from A\n"
          "C is -91,+60 from D\n"
          "E is at 10379,13888\n"
          "G is +0,-0 from H\n"
          "SHOVEL is between F and C\n"
          "F is at 9960,13817\n"
          "D is between E and B\n";
}

+ (NSString *)input2 {
  return @"A is at 10606,13707\n"
          "B is +17,-161 from A\n"
          "B is between H and A\n"
          "C is -91,+60 from D\n"
          "E is at 10379,13888\n"
          "G is +0,-0 from H\n"
          "SHOVEL is between F and C\n"
          "F is at 9960,13817\n"
          "D is between E and B\n";
}

- (void)testPart1 {
  Day07 *day7 = [[Day07 alloc] init];
  NSArray *descriptors = [day7 parseInput:[Day07Test input1]];
  Coordinate *answer = [day7 part1:descriptors];
  XCTAssertEqualObjects(answer, [Coordinate x:10185 y:13797]);
}

- (void)testPart2 {
  Day07 *day7 = [[Day07 alloc] init];
  NSArray *descriptors = [day7 parseInput:[Day07Test input2]];
  Coordinate *answer = [day7 part2ForTest:descriptors];
  XCTAssertEqualObjects(answer, [Coordinate x:10640 y:13385]);
}

@end
