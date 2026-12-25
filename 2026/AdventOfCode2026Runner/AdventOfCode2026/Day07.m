//
//  Day07.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/23/26.
//

#import "Day07.h"
#import "NSString+Util.h"

@implementation Coordinate

+ (instancetype)x:(NSInteger)x y:(NSInteger)y {
  return [[self alloc] initWithX:x y:y];
}

- (instancetype)initWithX:(NSInteger)x y:(NSInteger)y {
  if (self = [super init]) {
    _x = x;
    _y = y;
  }
  return self;
}

- (Coordinate *)adding:(Coordinate *)other {
  return [Coordinate x:(self.x + other.x) y:(self.y + other.y)];
}

- (id)copyWithZone:(nullable NSZone *)zone {
  // Immutable, so returning self is safe and avoids an extra allocation.
  return self;
}

- (BOOL)isEqual:(id)object {
  if (self == object) {
    return YES;
  }

  if (![object isKindOfClass:[Coordinate class]]) {
    return NO;
  }

  Coordinate *other = (Coordinate *)object;
  return self.x == other.x && self.y == other.y;
}

- (NSUInteger)hash {
  return ((NSUInteger)self.x * 31) ^ (NSUInteger)self.y;
}

- (NSString *)description {
  return [NSString stringWithFormat:@"(%ld, %ld)", (long)self.x, (long)self.y];
}

@end

@implementation LocationDescriptor

- (instancetype)initWithName:(NSString *)name {
  if (self = [super init]) {
    _name = [name copy];
  }
  return self;
}

@end

@implementation DirectLocationDescriptor

+ (instancetype)name:(NSString *)name location:(Coordinate *)location {
  return [[self alloc] initWithName:name location:location];
}

- (instancetype)initWithName:(NSString *)name location:(Coordinate *)location {
  if (self = [super initWithName:name]) {
    _location = location;
  }
  return self;
}

- (BOOL)isEqual:(id)object {
  if (self == object) {
    return YES;
  }
  if (![object isKindOfClass:[DirectLocationDescriptor class]]) {
    return NO;
  }
  DirectLocationDescriptor *other = (DirectLocationDescriptor *)object;
  return [self.name isEqualToString:other.name] &&
         [self.location isEqual:other.location];
}

- (NSUInteger)hash {
  return self.name.hash ^ (self.location.hash * 31);
}

- (NSString *)description {
  return [NSString stringWithFormat:@"%@ is at %@", self.name, self.location];
}

@end

@implementation RelativeLocationDescriptor

+ (instancetype)name:(NSString *)name
      relativeToName:(NSString *)relativeToName
              offset:(Coordinate *)offset {
  return [[self alloc] initWithName:name
                     relativeToName:relativeToName
                             offset:offset];
}

- (instancetype)initWithName:(NSString *)name
              relativeToName:(NSString *)relativeToName
                      offset:(Coordinate *)offset {
  if (self = [super initWithName:name]) {
    _relativeToName = [relativeToName copy];
    _offset = offset;
  }
  return self;
}

- (BOOL)isEqual:(id)object {
  if (self == object) {
    return YES;
  }
  if (![object isKindOfClass:[RelativeLocationDescriptor class]]) {
    return NO;
  }
  RelativeLocationDescriptor *other = (RelativeLocationDescriptor *)object;
  return [self.name isEqualToString:other.name] &&
         [self.relativeToName isEqualToString:other.relativeToName] &&
         [self.offset isEqual:other.offset];
}

- (NSUInteger)hash {
  return self.name.hash ^ (self.relativeToName.hash * 31) ^
         (self.offset.hash * 961);
}

- (NSString *)description {
  return [NSString stringWithFormat:@"%@ is %@ from %@", self.name, self.offset,
                                    self.relativeToName];
}

@end

@implementation BetweenLocationDescriptor

+ (instancetype)name:(NSString *)name
     firstRelativeToName:(NSString *)firstRelativeToName
    secondRelativeToName:(NSString *)secondRelativeToName {
  return [[self alloc] initWithName:name
                firstRelativeToName:firstRelativeToName
               secondRelativeToName:secondRelativeToName];
}

- (instancetype)initWithName:(NSString *)name
         firstRelativeToName:(NSString *)firstRelativeToName
        secondRelativeToName:(NSString *)secondRelativeToName {
  if (self = [super initWithName:name]) {
    _firstRelativeToName = [firstRelativeToName copy];
    _secondRelativeToName = [secondRelativeToName copy];
  }
  return self;
}

- (BOOL)isEqual:(id)object {
  if (self == object) {
    return YES;
  }
  if (![object isKindOfClass:[BetweenLocationDescriptor class]]) {
    return NO;
  }
  BetweenLocationDescriptor *other = (BetweenLocationDescriptor *)object;
  return [self.name isEqualToString:other.name] &&
         [self.firstRelativeToName isEqualToString:other.firstRelativeToName] &&
         [self.secondRelativeToName isEqualToString:other.secondRelativeToName];
}

- (NSUInteger)hash {
  return self.name.hash ^ (self.firstRelativeToName.hash * 31) ^
         (self.secondRelativeToName.hash * 961);
}

- (NSString *)description {
  return [NSString stringWithFormat:@"%@ is between %@ and %@", self.name,
                                    self.firstRelativeToName,
                                    self.secondRelativeToName];
}

@end

@implementation Day07

- (NSArray *)parseInput:(NSString *)input {
  NSError *error = nil;
  NSRegularExpression *directLocationRegex = [NSRegularExpression
      regularExpressionWithPattern:@"\\b(\\w+) is at (\\d+),(\\d+)\\b"
                           options:NSRegularExpressionCaseInsensitive
                             error:&error];
  if (error) {
    NSLog(@"failed to parse directLocationRegex");
    exit(-1);
  }

  NSRegularExpression *relativeLocationRegex = [NSRegularExpression
      regularExpressionWithPattern:
          @"\\b(\\w+) is ([+-]\\d+),([+-]\\d+) from (\\w+)\\b"
                           options:NSRegularExpressionCaseInsensitive
                             error:&error];
  if (error) {
    NSLog(@"failed to parse relativeLocationRegex");
    exit(-1);
  }

  NSRegularExpression *betweenRegex = [NSRegularExpression
      regularExpressionWithPattern:@"\\b(\\w+) is between (\\w+) and (\\w+)\\b"
                           options:NSRegularExpressionCaseInsensitive
                             error:&error];
  if (error) {
    NSLog(@"failed to parse betweenRegex");
    exit(-1);
  }

  NSMutableArray *ret = [[NSMutableArray alloc] init];
  for (NSString *line in [input lines]) {
    NSTextCheckingResult *match = nil;
    match = [directLocationRegex firstMatchInString:line
                                            options:0
                                              range:[line rangeOfString:line]];
    if (match) {
      NSString *name = [line substringWithRange:[match rangeAtIndex:1]];
      NSString *xStr = [line substringWithRange:[match rangeAtIndex:2]];
      NSString *yStr = [line substringWithRange:[match rangeAtIndex:3]];
      DirectLocationDescriptor *d = [DirectLocationDescriptor
              name:name
          location:[Coordinate x:xStr.intValue y:yStr.intValue]];
      [ret addObject:d];
      continue;
    }

    match =
        [relativeLocationRegex firstMatchInString:line
                                          options:0
                                            range:[line rangeOfString:line]];
    if (match) {
      NSString *name = [line substringWithRange:[match rangeAtIndex:1]];
      NSString *xStr = [line substringWithRange:[match rangeAtIndex:2]];
      NSString *yStr = [line substringWithRange:[match rangeAtIndex:3]];
      NSString *otherName = [line substringWithRange:[match rangeAtIndex:4]];
      RelativeLocationDescriptor *d = [RelativeLocationDescriptor
                    name:name
          relativeToName:otherName
                  offset:[Coordinate x:xStr.intValue y:yStr.intValue]];
      [ret addObject:d];
      continue;
    }

    match = [betweenRegex firstMatchInString:line
                                     options:0
                                       range:[line rangeOfString:line]];
    if (match) {
      NSString *name = [line substringWithRange:[match rangeAtIndex:1]];
      NSString *otherName1 = [line substringWithRange:[match rangeAtIndex:2]];
      NSString *otherName2 = [line substringWithRange:[match rangeAtIndex:3]];
      BetweenLocationDescriptor *d =
          [BetweenLocationDescriptor name:name
                      firstRelativeToName:otherName1
                     secondRelativeToName:otherName2];
      [ret addObject:d];
      continue;
    }
  }

  return ret;
}

- (Coordinate *)findCoordsOf:(NSString *)name in:(NSArray *)descriptors {
  NSMutableDictionary<NSString *, NSNumber *> *colForName =
      [NSMutableDictionary dictionary];
  void (^registerName)(NSString *) = ^(NSString *n) {
    if (!colForName[n]) {
      colForName[n] = @(colForName.count);
    }
  };

  for (LocationDescriptor *d in descriptors) {
    registerName(d.name);
    if ([d isKindOfClass:[RelativeLocationDescriptor class]]) {
      registerName(((RelativeLocationDescriptor *)d).relativeToName);
    } else if ([d isKindOfClass:[BetweenLocationDescriptor class]]) {
      BetweenLocationDescriptor *b = (BetweenLocationDescriptor *)d;
      registerName(b.firstRelativeToName);
      registerName(b.secondRelativeToName);
    }
  }

  NSUInteger numRows = descriptors.count;
  NSUInteger numVars = colForName.count;
  NSUInteger numCols = numVars + 2; // col numVars = rhsX, col numVars+1 = rhsY
  double *m = calloc(numRows * numCols, sizeof(double)); // zero-initialized

  for (int i = 0; i < descriptors.count; i++) {
    LocationDescriptor *d = descriptors[i];
    if ([d isKindOfClass:[DirectLocationDescriptor class]]) {
      DirectLocationDescriptor *directDesc = (DirectLocationDescriptor *)d;
      m[i * numCols + colForName[d.name].unsignedIntegerValue] = 1.0;
      m[i * numCols + numVars] = directDesc.location.x;
      m[i * numCols + numVars + 1] = directDesc.location.y;
    } else if ([d isKindOfClass:[RelativeLocationDescriptor class]]) {
      RelativeLocationDescriptor *relDesc = (RelativeLocationDescriptor *)d;
      m[i * numCols + colForName[relDesc.name].unsignedIntegerValue] += 1.0;
      m[i * numCols +
        colForName[relDesc.relativeToName].unsignedIntegerValue] -= 1.0;
      m[i * numCols + numVars] = relDesc.offset.x;
      m[i * numCols + numVars + 1] = relDesc.offset.y;
    } else if ([d isKindOfClass:[BetweenLocationDescriptor class]]) {
      BetweenLocationDescriptor *betweenDesc = (BetweenLocationDescriptor *)d;
      m[i * numCols + colForName[betweenDesc.name].unsignedIntegerValue] += 2.0;
      m[i * numCols +
        colForName[betweenDesc.firstRelativeToName].unsignedIntegerValue] -=
          1.0;
      m[i * numCols +
        colForName[betweenDesc.secondRelativeToName].unsignedIntegerValue] -=
          1.0;
    }
  }

  const double eps = 1e-9;
  NSUInteger pivotRow = 0;

  for (NSUInteger col = 0; col < numVars && pivotRow < numRows; col++) {
    // 1. Find the largest-magnitude entry in this column at or below pivotRow
    NSUInteger bestRow = pivotRow;
    double bestVal = fabs(m[pivotRow * numCols + col]);
    for (NSUInteger r = pivotRow + 1; r < numRows; r++) {
      double val = fabs(m[r * numCols + col]);
      if (val > bestVal) {
        bestVal = val;
        bestRow = r;
      }
    }

    // Free variable column — skip without advancing pivotRow
    if (bestVal < eps) {
      continue;
    }

    // 2. Swap bestRow into pivotRow
    if (bestRow != pivotRow) {
      for (NSUInteger c = col; c < numCols; c++) {
        double tmp = m[pivotRow * numCols + c];
        m[pivotRow * numCols + c] = m[bestRow * numCols + c];
        m[bestRow * numCols + c] = tmp;
      }
    }

    // 3. Normalize pivotRow so the pivot entry becomes 1.0
    double pivotVal = m[pivotRow * numCols + col];
    for (NSUInteger c = col; c < numCols; c++) {
      m[pivotRow * numCols + c] /= pivotVal;
    }

    // 4. Eliminate this column from every other row
    for (NSUInteger r = 0; r < numRows; r++) {
      if (r == pivotRow) {
        continue;
      }
      double factor = m[r * numCols + col];
      if (fabs(factor) < eps) {
        continue;
      }
      for (NSUInteger c = col; c < numCols; c++) {
        m[r * numCols + c] -= factor * m[pivotRow * numCols + c];
      }
    }

    pivotRow++;
  }

  // Read out the solved coordinate for `name`
  Coordinate *result = nil;
  NSNumber *targetColNum = colForName[name];
  if (targetColNum) {
    NSUInteger targetCol = targetColNum.unsignedIntegerValue;
    for (NSUInteger r = 0; r < pivotRow; r++) {
      if (fabs(m[r * numCols + targetCol] - 1.0) < eps) {
        BOOL isIsolated = YES;
        for (NSUInteger c = 0; c < numVars; c++) {
          if (c != targetCol && fabs(m[r * numCols + c]) > eps) {
            isIsolated = NO;
            break;
          }
        }
        if (isIsolated) {
          NSInteger x = llround(m[r * numCols + numVars]);
          NSInteger y = llround(m[r * numCols + numVars + 1]);
          result = [Coordinate x:x y:y];
        }
        break;
      }
    }
  }

  free(m);
  return result;
}

- (Coordinate *)part1:(NSArray<LocationDescriptor *> *)input {
  return [self findCoordsOf:@"SHOVEL" in:input];
}

- (Coordinate *)part2ForTest:(NSArray<LocationDescriptor *> *)input {
  return [self findCoordsOf:@"G" in:input];
}

- (Coordinate *)part2:(NSArray<LocationDescriptor *> *)input {
  return [self findCoordsOf:@"X" in:input];
}

@end
