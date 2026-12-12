//
//  Day02Test.m
//  AdventOfCode2026Tests
//
//  Created by Bryan Oltman on 12/11/26.
//

#import <XCTest/XCTest.h>

#import <AdventOfCode2026/Day02.h>

@interface Day02Test : XCTestCase

@end

@implementation Day02Test

- (void)testPart1 {
  Day02 *day2 = [[Day02 alloc] init];
  XCTAssertEqual([day2 part1:@"obbvb"], 16);
  XCTAssertEqual([day2 part1:@"roygbv"], 11);
  XCTAssertEqual([day2 part1:@"vbgyor"], 30);
  XCTAssertEqual([day2 part1:@"vvvvvv"], 35);
  XCTAssertEqual([day2 part1:@"oygbvroygb"], 10);
}

- (void)testPart2 {
  Day02 *day2 = [[Day02 alloc] init];
  XCTAssertEqual([day2 part2:@"rybryb"], 32);
  XCTAssertEqual([day2 part2:@"vrvbvg"], 33);
  XCTAssertEqual([day2 part2:@"groovyyoyo"], 55);
  XCTAssertEqual([day2 part2:@"roygbvroygbvroygbv"], 103);
}

@end
