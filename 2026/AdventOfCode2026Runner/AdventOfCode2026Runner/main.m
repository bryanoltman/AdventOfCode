//
//  main.m
//  AdventOfCode2026Runner
//
//  Created by Bryan Oltman on 12/11/26.
//

#import <Foundation/Foundation.h>

#import <AdventOfCode2026/AdventOfCode2026.h>

int main(int argc, const char *argv[]) {
  @autoreleasepool {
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
  return EXIT_SUCCESS;
}
