//
//  Day05.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/14/26.
//

#import "Day05.h"

typedef NSString * (^MicrowaveOp)(NSString *, BOOL *);

@implementation Day05

- (NSString *)stringReprOf:(int)value isOctal:(BOOL)isOctal {
  NSString *formatString = isOctal ? @"%o" : @"%d";
  return [NSString stringWithFormat:formatString, value];
}

- (MicrowaveOp)operationToBlock:(NSString *)operationString {
  if ([operationString isEqualToString:@"bksp"]) {
    return ^(NSString *dispVal, BOOL *isOctal) {
      if ([dispVal isEqualToString:@"0"]) {
        return dispVal;
      }

      NSString *updatedStr = [dispVal substringToIndex:dispVal.length - 1];
      if (updatedStr.length == 0) {
        return @"0";
      }

      return updatedStr;
    };
  } else if ([operationString isEqualToString:@"oct"]) {
    return ^(NSString *dispVal, BOOL *isOctal) {
      *isOctal = !*isOctal;
      return [self stringReprOf:dispVal.intValue isOctal:isOctal];
    };
  } else if ([operationString containsString:@"->"]) {
    NSArray<NSString *> *parts =
        [operationString componentsSeparatedByString:@"->"];
    NSString *target = parts[0];
    NSString *replacement = parts[1];
    return ^(NSString *dispVal, BOOL *isOctal) {
      return [dispVal stringByReplacingOccurrencesOfString:target
                                                withString:replacement];
    };
  } else if ([operationString characterAtIndex:0] == '/') {
    int divisor = [operationString substringFromIndex:1].intValue;
    return ^(NSString *dispVal, BOOL *isOctal) {
      int intVal = [dispVal intValue] / divisor;
      return [NSString stringWithFormat:@"%d", intVal];
    };
  } else if ([operationString characterAtIndex:0] == '*') {
    int muliplier = [operationString substringFromIndex:1].intValue;
    return ^(NSString *dispVal, BOOL *isOctal) {
      int intVal = [dispVal intValue] * muliplier;
      return [NSString stringWithFormat:@"%d", intVal];
    };
  } else {
    // append
    return ^(NSString *dispVal, BOOL *isOctal) {
      if ([dispVal isEqualToString:@"0"]) {
        return operationString;
      }

      return [dispVal stringByAppendingString:operationString];
    };
  }
}

- (NSArray<MicrowaveOp> *)availableOperations:(NSString *)input {
  NSArray<NSString *> *parts = [input componentsSeparatedByString:@" "];
  NSMutableArray<MicrowaveOp> *ret = [[NSMutableArray alloc] init];
  for (NSString *p in parts) {
    NSString *operationContent =
        [p substringWithRange:NSMakeRange(1, p.length - 2)];
    [ret addObject:[self operationToBlock:operationContent]];
  }
  return ret;
}

- (int)part1:(NSString *)input {
  NSArray<MicrowaveOp> *operations = [self availableOperations:input];
  NSMutableSet *distinctNumbers = [[NSMutableSet alloc] init];
  int maxOpCombinations = 3;

  // Maps lists of operations to values going into (prior to executing) those
  // operations
  NSMutableArray *opsToTry = [[NSMutableArray alloc] init];
  NSArray<NSArray *> *currentLevel = @[ @[] ];
  for (NSUInteger len = 0; len < maxOpCombinations; len++) {
    NSMutableArray<NSArray *> *nextLevel = [[NSMutableArray alloc] init];
    for (NSArray *prefix in currentLevel) {
      for (MicrowaveOp op in operations) {
        [nextLevel addObject:[prefix arrayByAddingObject:op]];
      }
    }
    [opsToTry addObjectsFromArray:nextLevel];
    currentLevel = nextLevel;
  }

  for (NSArray *opSet in opsToTry) {
    NSString *displayValue = @"0";
    BOOL isOctal = 0;
    for (MicrowaveOp op in opSet) {
      displayValue = op(displayValue, &isOctal);
    }
    [distinctNumbers addObject:@([displayValue intValue])];
  }

  int sum = 0;
  for (NSNumber *n in distinctNumbers.allObjects) {
    sum += n.intValue;
  }
  return sum;
}

- (int)part2:(NSString *)input {
  // TODO: find sum of all possible numbers representable through any combo of button presses.
  // This will likely involve a large restructure of state (number + isOctal) and memoization that will prevent us from trying combinations that we've already tried. That sounds like a lot of work and not a lot of fun, so tabling this for now.
  return 0;
}

@end
