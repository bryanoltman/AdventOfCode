//
//  Day04Test.m
//  AdventOfCode2026Tests
//
//  Created by Bryan Oltman on 12/13/26.
//

#import <XCTest/XCTest.h>

#import <AdventOfCode2026/Day04.h>

@interface Day04Test : XCTestCase

@end

@implementation Day04Test

- (void)testPart1 {
  Day04 *day4 = [[Day04 alloc] init];
  XCTAssertEqual([day4 part1:@"rgbrgbrgbr"], 3);
  XCTAssertEqual([day4 part1:@"o??v???y"], 5);
  XCTAssertEqual([day4 part1:@"??bg?v??"], 4);
  XCTAssertEqual([day4 part1:@"??b?????"], 1);
  XCTAssertEqual([day4 part1:@"???"], 1);

  NSString *fullStr = @"rgbrgbrgbr\n"
                       "?rv\n"
                       "o??v???y\n"
                       "??bg?v??\n"
                       "??b?????\n"
                       "???\n";
  XCTAssertEqual([day4 part1:fullStr], 16);
}

- (void)testPart2 {
  Day04 *day4 = [[Day04 alloc] init];
  XCTAssertEqual([day4 part2:@"rro???g?g?????r???????g???yy?v?o???vb?g???y??v?"
                             @"or????r?o????????r??v?r"],
                 16);
}

@end
