//
//  Day09Test.m
//  AdventOfCode2026Tests
//
//  Created by Bryan Oltman on 12/24/26.
//

#import <AdventOfCode2026/AdventOfCode2026.h>
#import <XCTest/XCTest.h>

@interface Day09Test : XCTestCase

@end

@implementation Day09Test

- (void)testTimeToPrint {
  Day09 *day9 = [[Day09 alloc] init];
  NSString *case1 = @"F-7\n"
                     "|#|\n"
                     "L-J\n";
  Grid *case1Grid = [[Grid alloc] initWithString:case1];
  XCTAssertEqual([day9 timeToPrint:case1Grid], 50104);

  NSString *case2 = @"F7F-.....7\n"
                     "|||F..|L..\n"
                     "..||FJL-..\n"
                     "...LJF-..J\n"
                     "L..7#L..-7\n"
                     "F..JF-.F7|\n"
                     "|F7#L..|||\n"
                     "|||F...JLJ\n"
                     "||||..---7\n"
                     "LJLJL----J\n";
  Grid *case2Grid = [[Grid alloc] initWithString:case2];
  XCTAssertEqual([day9 timeToPrint:case2Grid], 1853455);
}

- (void)testPart1 {
  NSString *case1 = @"F-7\n"
                     "|#|\n"
                     "L-J\n";

  Day09 *day9 = [[Day09 alloc] init];
  XCTAssertEqual([day9 part1:case1], 50104);
}

- (void)testPart2 {
}

@end
