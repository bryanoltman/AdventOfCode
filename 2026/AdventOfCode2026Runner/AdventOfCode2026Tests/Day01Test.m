//
//  Day01Test.m
//  AdventOfCode2026Tests
//
//  Created by Bryan Oltman on 12/11/26.
//

#import <XCTest/XCTest.h>

#import <AdventOfCode2026/AdventOfCode2026.h>

@interface Day01Test : XCTestCase

@end

@implementation Day01Test

+ (NSString *)input {
  NSBundle *bundle = [NSBundle bundleForClass:self];
  NSURL *dataFileUrl = [bundle URLForResource:@"01" withExtension:@"txt"];
  NSData *bits = [NSData dataWithContentsOfURL:dataFileUrl];
  NSString *fileStr = [[NSString alloc] initWithData:bits
                                            encoding:NSUTF8StringEncoding];
  return fileStr;
}

- (void)testPart1 {
  Day01 *day1 = [[Day01 alloc] init];
  NSArray<NSNumber *> *parsedInput = [day1 parseInput:[Day01Test input]];
  int result = [day1 part1:parsedInput];
  XCTAssertEqual(result, 186276);
}

- (void)testPart2 {
  Day01 *day1 = [[Day01 alloc] init];
  NSArray<NSNumber *> *parsedInput = [day1 parseInput:[Day01Test input]];
  int result = [day1 part2:parsedInput];
  XCTAssertEqual(result, 193050);
}

@end
