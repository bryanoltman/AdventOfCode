//
//  Day03Test.m
//  AdventOfCode2026Tests
//
//  Created by Bryan Oltman on 12/12/26.
//

#import <XCTest/XCTest.h>

#import <AdventOfCode2026/Day03.h>
#import <AdventOfCode2026/Grid.h>

@interface Day03Test : XCTestCase

@end

@implementation Day03Test

- (NSString *)oneSquare1 {
  return @"#...#\n"
          ".....\n"
          ".....\n"
          ".....\n"
          "#...#\n";
}

- (NSString *)oneSquare2 {
  return @".#..#\n"
          ".....\n"
          ".....\n"
          ".#..#\n"
          ".....\n";
}

- (NSString *)oneSquare3 {
  return @".....\n"
          ".....\n"
          ".##..\n"
          ".##..\n"
          ".....\n";
}

- (NSString *)oneSquare4 {
  return @"#.###\n"
          ".##.#\n"
          "##.##\n"
          ".#.#.\n"
          ".##.#\n";
}

- (NSString *)twoSquares1 {
  return @"#..#\n"
          ".##.\n"
          ".##.\n"
          "#..#\n";
}

- (NSString *)twoSquares2 {
  return @"#...#\n"
          ".....\n"
          "..#.#\n"
          ".....\n"
          "#.#.#\n";
}

- (NSString *)twoSquares3 {
  return @"#...#..\n"
          ".......\n"
          "..#...#\n"
          ".......\n"
          "#...#..\n"
          ".......\n"
          "..#...#\n";
}

- (NSString *)twoSquares4 {
  return @".##..\n"
          ".##.#\n"
          ".....\n"
          "#.##.\n"
          "..##.\n";
}

- (NSString *)fiveSquares {
  return @"#.#.#\n"
          ".....\n"
          "#.#.#\n"
          ".....\n"
          "#.#.#\n";
}

- (NSString *)thirtySquares {
  return @"#####\n"
          "#####\n"
          "#####\n"
          "#####\n"
          "#####\n";
}

- (void)testPart1 {
  Day03 *day3 = [[Day03 alloc] init];

  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self oneSquare1]]], 1);
  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self oneSquare2]]], 1);
  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self oneSquare3]]], 1);
  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self oneSquare4]]], 1);

  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self twoSquares1]]], 2);
  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self twoSquares2]]], 2);
  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self twoSquares3]]], 2);
  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self twoSquares4]]], 2);

  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self fiveSquares]]], 5);

  XCTAssertEqual([day3 part1:[[Grid alloc] initWithString:[self thirtySquares]]], 30);
}

- (NSString *)part2OneSquare1 {
  return @"#...#\n"
          ".....\n"
          ".....\n"
          ".....\n"
          "#...#\n";
}

- (NSString *)part2OneSquare2 {
  return @".#...\n"
          "....#\n"
          ".....\n"
          "#....\n"
          "...#.\n";
}

- (NSString *)part2OneSquare3 {
  return @"..#..\n"
          ".....\n"
          "#...#\n"
          ".....\n"
          "..#..\n";
}

- (NSString *)part2OneSquare4 {
  return @"....#..\n"
          ".......\n"
          "#......\n"
          ".......\n"
          "......#\n"
          ".......\n"
          "..#....\n";
}

- (NSString *)part2SixSquares1 {
  return @"#..#..#\n"
          ".......\n"
          ".......\n"
          "#..#..#\n"
          ".......\n"
          ".......\n"
          "#..#..#\n";
}

- (NSString *)part2SixSquares2 {
  return @"..#....\n"
          "....#..\n"
          ".#....#\n"
          "...#...\n"
          "#....#.\n"
          "..#....\n"
          "....#..\n";
}

- (NSString *)part2FiveSquares {
  return @"#.###\n"
          ".##.#\n"
          "##.##\n"
          ".#.#.\n"
          ".##.#\n";
}

- (NSString *)part2OneHundredNinetySixSquares {
  return @"#######\n"
          "#######\n"
          "#######\n"
          "#######\n"
          "#######\n"
          "#######\n"
          "#######\n";
}

- (void)testPart2 {
  Day03 *day3 = [[Day03 alloc] init];

  XCTAssertEqual([day3 part2:[[Grid alloc] initWithString:[self part2OneSquare1]]], 1);
  XCTAssertEqual([day3 part2:[[Grid alloc] initWithString:[self part2OneSquare2]]], 1);
  XCTAssertEqual([day3 part2:[[Grid alloc] initWithString:[self part2OneSquare3]]], 1);
  XCTAssertEqual([day3 part2:[[Grid alloc] initWithString:[self part2OneSquare4]]], 1);

  XCTAssertEqual([day3 part2:[[Grid alloc] initWithString:[self part2SixSquares1]]], 6);
  XCTAssertEqual([day3 part2:[[Grid alloc] initWithString:[self part2SixSquares2]]], 6);

  XCTAssertEqual([day3 part2:[[Grid alloc] initWithString:[self part2FiveSquares]]], 5);
}

@end
