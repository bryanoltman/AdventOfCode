//
//  Day05Test.m
//  AdventOfCode2026Tests
//
//  Created by Bryan Oltman on 12/14/26.
//

#import <XCTest/XCTest.h>

#import <AdventOfCode2026/Day05.h>

@interface Day05Test : XCTestCase

@end

@implementation Day05Test

- (void)testPart1 {
  Day05 *day5 = [[Day05 alloc] init];
  XCTAssertEqual([day5 part1:@"[9] [*9] [/2] [1->9] [oct] [bksp]"], 4268);
}

- (void)testPart2 {
  Day05 *day5 = [[Day05 alloc] init];
  XCTAssertEqual([day5 part2:@"[9] [*9] [/2] [1->9] [oct] [bksp]"], 35332647);
}

@end
