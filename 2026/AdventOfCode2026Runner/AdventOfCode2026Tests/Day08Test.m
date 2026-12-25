//
//  Day08Test.m
//  AdventOfCode2026Tests
//
//  Created by Bryan Oltman on 12/24/26.
//

#import <AdventOfCode2026/AdventOfCode2026.h>
#import <XCTest/XCTest.h>

@interface Day08Test : XCTestCase

@end

@implementation Day08Test

- (void)testPart1 {
  Day08 *day8 = [[Day08 alloc] init];
  NSString *result = [day8 part1WithSeed:@"abcde"
                           passwordStart:60
                          passwordLength:8];
  XCTAssertEqualObjects(result, @"dceacbed");
}

- (void)testPart2 {
  Day08 *day8 = [[Day08 alloc] init];
  NSString *result = [day8 part2WithSeed:@"abcde"
                           passwordStart:60
                          passwordLength:8];
  XCTAssertEqualObjects(result, @"edebcaac");
}

@end
