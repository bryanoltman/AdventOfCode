//
//  Day06Test.m
//  AdventOfCode2026Tests
//
//  Created by Bryan Oltman on 12/16/26.
//

#import <AdventOfCode2026/AdventOfCode2026.h>
#import <XCTest/XCTest.h>

@interface Day06Test : XCTestCase

@end

@implementation Day06Test

- (void)testPart1 {
  NSString *input = @"7-8\n"
                     "6-9,8\n"
                     "1-4,6\n"
                     "5-7,6,2\n"
                     "9-2,4\n"
                     "3-1\n"
                     "8-3\n";
  Day06 *day6 = [[Day06 alloc] init];
  XCTAssertEqual([day6 part1:input], 6);
}

- (void)testPart2 {
  NSString *input = @"7-8\n"
                     "6-9,8\n"
                     "1-4,6\n"
                     "5-7,6,2\n"
                     "9-2,4\n"
                     "3-1\n"
                     "8-3\n";
  Day06 *day6 = [[Day06 alloc] init];
  XCTAssertEqual([day6 part2:input], 2026);
}

@end
