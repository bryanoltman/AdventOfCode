//
//  main.m
//  AdventOfCode2026Runner
//
//  Created by Bryan Oltman on 12/11/26.
//

#import <Foundation/Foundation.h>

#import <AdventOfCode2026/AdventOfCode2026.h>

void day1(void) {
  NSBundle *bundle = [NSBundle bundleForClass:[Day01 class]];
  NSURL *dataFileUrl = [bundle URLForResource:@"01" withExtension:@"txt"];
  NSString *inputFileString =
      [NSString stringWithContentsOfURL:dataFileUrl
                               encoding:NSUTF8StringEncoding
                                  error:nil];

  Day01 *day1 = [[Day01 alloc] init];
  NSArray *input = [day1 parseInput:inputFileString];
  NSLog(@"Part 1: %d", [day1 part1:input]);
  NSLog(@"Part 2: %d", [day1 part2:input]);
}

void day2(void) {
  NSBundle *bundle = [NSBundle bundleForClass:[Day02 class]];
  NSURL *dataFileUrl = [bundle URLForResource:@"02" withExtension:@"txt"];
  NSString *input = [[NSString stringWithContentsOfURL:dataFileUrl
                                              encoding:NSUTF8StringEncoding
                                                 error:nil]
      stringByTrimmingCharactersInSet:[NSCharacterSet
                                          whitespaceAndNewlineCharacterSet]];

  Day02 *day2 = [[Day02 alloc] init];
  NSLog(@"Part 1: %d", [day2 part1:input]);
  NSLog(@"Part 2: %d", [day2 part2:input]);
}

void day3(void) {
  NSBundle *bundle = [NSBundle bundleForClass:[Day03 class]];
  NSURL *dataFileUrl = [bundle URLForResource:@"03" withExtension:@"txt"];
  NSString *input = [[NSString stringWithContentsOfURL:dataFileUrl
                                              encoding:NSUTF8StringEncoding
                                                 error:nil]
      stringByTrimmingCharactersInSet:[NSCharacterSet
                                          whitespaceAndNewlineCharacterSet]];

  Grid *grid = [[Grid alloc] initWithString:input];

  Day03 *day3 = [[Day03 alloc] init];
  NSLog(@"Part 1: %d", [day3 part1:grid]);
  NSLog(@"Part 2: %d", [day3 part2:grid]);
}

void day4(void) {
  NSBundle *bundle = [NSBundle bundleForClass:[Day04 class]];
  NSURL *dataFileUrl = [bundle URLForResource:@"04" withExtension:@"txt"];
  NSString *input = [[NSString stringWithContentsOfURL:dataFileUrl
                                              encoding:NSUTF8StringEncoding
                                                 error:nil]
      stringByTrimmingCharactersInSet:[NSCharacterSet
                                          whitespaceAndNewlineCharacterSet]];

  Day04 *day4 = [[Day04 alloc] init];
  NSLog(@"Part 1: %d", [day4 part1:input]);
  NSLog(@"Part 2: %d", [day4 part2:input]);
}

void day5(void) {
  NSBundle *bundle = [NSBundle bundleForClass:[Day05 class]];
  NSURL *dataFileUrl = [bundle URLForResource:@"05" withExtension:@"txt"];
  NSString *input = [[NSString stringWithContentsOfURL:dataFileUrl
                                              encoding:NSUTF8StringEncoding
                                                 error:nil]
      stringByTrimmingCharactersInSet:[NSCharacterSet
                                          whitespaceAndNewlineCharacterSet]];

  Day05 *day5 = [[Day05 alloc] init];
  NSLog(@"Part 1: %d", [day5 part1:input]);
  NSLog(@"Part 2: %d", [day5 part2:input]);
}

void day6(void) {
  NSBundle *bundle = [NSBundle bundleForClass:[Day06 class]];
  NSURL *dataFileUrl = [bundle URLForResource:@"06" withExtension:@"txt"];
  NSString *input = [[NSString stringWithContentsOfURL:dataFileUrl
                                              encoding:NSUTF8StringEncoding
                                                 error:nil]
      stringByTrimmingCharactersInSet:[NSCharacterSet
                                          whitespaceAndNewlineCharacterSet]];

  Day06 *day6 = [[Day06 alloc] init];
  NSLog(@"Part 1: %d", [day6 part1:input]);
  NSLog(@"Part 2: %d", [day6 part2:input]);
}

void day7(void) {
  NSBundle *bundle = [NSBundle bundleForClass:[Day07 class]];
  NSURL *dataFileUrl = [bundle URLForResource:@"07" withExtension:@"txt"];
  NSString *inputStr = [[NSString stringWithContentsOfURL:dataFileUrl
                                                 encoding:NSUTF8StringEncoding
                                                    error:nil]
      stringByTrimmingCharactersInSet:[NSCharacterSet
                                          whitespaceAndNewlineCharacterSet]];

  Day07 *day7 = [[Day07 alloc] init];
  NSArray *input = [day7 parseInput:inputStr];
  NSLog(@"Part 1: %@", [day7 part1:input]);
  NSLog(@"Part 2: %@", [day7 part2:input]);
}

void day8(void) {
  Day08 *day8 = [[Day08 alloc] init];
  NSLog(@"Part 1: %@", [day8 part1WithSeed:@"gwcsktvn"
                             passwordStart:1573
                            passwordLength:16]);
  NSLog(@"Part 2: %@", [day8 part2WithSeed:@"gwcsktvn"
                             passwordStart:1573
                            passwordLength:16]);
}

void day9(void) {
  NSBundle *bundle = [NSBundle bundleForClass:[Day09 class]];
  NSURL *dataFileUrl = [bundle URLForResource:@"09" withExtension:@"txt"];
  NSString *inputStr = [[NSString stringWithContentsOfURL:dataFileUrl
                                                 encoding:NSUTF8StringEncoding
                                                    error:nil]
      stringByTrimmingCharactersInSet:[NSCharacterSet
                                          whitespaceAndNewlineCharacterSet]];

  Day09 *day9 = [[Day09 alloc] init];
  NSLog(@"Part 1: %d", [day9 part1:inputStr]);
  NSLog(@"Part 2: %d", [day9 part2:inputStr]);

}

int main(int argc, const char *argv[]) {
  @autoreleasepool {
    day9();
  }
  return EXIT_SUCCESS;
}
