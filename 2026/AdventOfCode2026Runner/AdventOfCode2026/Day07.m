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

- (Coordinate *)part1:(NSArray<LocationDescriptor *> *)input {
  NSMutableSet *unmatchedDescriptors = [NSMutableSet setWithArray:input];
  NSMutableDictionary *locations = [[NSMutableDictionary alloc] init];
  int iterations = 0;
  while (unmatchedDescriptors.count > 0) {
    NSLog(@"Starting iteration %d with %lu unmatched", iterations++,
          (unsigned long)unmatchedDescriptors.count);
    NSMutableSet *nextUnmatchedDescriptors = [[NSMutableSet alloc] init];
    for (LocationDescriptor *d in unmatchedDescriptors) {
      // First fill in exact matches
      if ([d isKindOfClass:[DirectLocationDescriptor class]]) {
        DirectLocationDescriptor *directDesc = (DirectLocationDescriptor *)d;
        locations[directDesc.name] = directDesc.location;
        continue;
      }

      // Next do relatives
      if ([d isKindOfClass:[RelativeLocationDescriptor class]]) {
        RelativeLocationDescriptor *relativeDesc =
            (RelativeLocationDescriptor *)d;
        if ([locations objectForKey:relativeDesc.relativeToName]) {
          Coordinate *otherCoord = locations[relativeDesc.relativeToName];
          Coordinate *newCoord = [otherCoord adding:relativeDesc.offset];
          locations[relativeDesc.name] = newCoord;
          continue;
        }
      }

      if ([d isKindOfClass:[BetweenLocationDescriptor class]]) {
        BetweenLocationDescriptor *betweenDesc = (BetweenLocationDescriptor *)d;
        Coordinate *otherCoordA = locations[betweenDesc.firstRelativeToName];
        Coordinate *otherCoordB = locations[betweenDesc.secondRelativeToName];
        if (otherCoordA && otherCoordB) {
          NSInteger middleX = MIN(otherCoordA.x, otherCoordB.x) +
                              (ABS(otherCoordA.x - otherCoordB.x) / 2);
          NSInteger middleY = MIN(otherCoordA.y, otherCoordB.y) +
                              (ABS(otherCoordA.y - otherCoordB.y) / 2);
          locations[betweenDesc.name] = [Coordinate x:middleX y:middleY];
          continue;
        }
      }

      [nextUnmatchedDescriptors addObject:d];
    }

    if (locations[@"SHOVEL"]) {
      break;
    }

    unmatchedDescriptors = nextUnmatchedDescriptors;
  }

  NSLog(@"%@", locations);
  return locations[@"SHOVEL"];
}

- (Coordinate *)part2:(NSString *)input {
  return [Coordinate x:0 y:0];
}

@end
