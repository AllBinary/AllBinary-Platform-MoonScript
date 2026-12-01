-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison
ImageComparator = {}
package.loaded['org.allbinary.media.image.comparison.ImageComparator'] = ImageComparator
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
Color = java_lazy('java.awt.Color')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
ColorCacheFactory = java_lazy('org.allbinary.graphics.color.ColorCacheFactory')
ColorCacheable = java_lazy('org.allbinary.graphics.color.ColorCacheable')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AutomaticCacheInterface = java_lazy('org.allbinary.logic.util.cache.AutomaticCacheInterface')
PixelDeltaFactory = java_lazy('org.allbinary.media.image.comparison.pixel.PixelDeltaFactory')
ImageComparatorConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface')
ImageComparisonResult = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResult')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
ImageComparator.__index = ImageComparator
ImageComparator.className = 'ImageComparator'
ImageComparator.javaClassName = 'org.allbinary.media.image.comparison.ImageComparator'
ImageComparator._init_fields = =>
  if self.imageComparatorConstraintsInterface == nil
    self.imageComparatorConstraintsInterface = nil
  return
ImageComparator._jinit = (self, imageComparatorConstraintsInterface) ->
  ImageComparator._init_fields(self)
  self.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface
  return self
ImageComparator.new = (...) ->
  self = setmetatable({}, ImageComparator)
  ImageComparator._jinit(self, ...)
  return self
ImageComparator.process = (imageComparisonInfo, point) =>
  isCollsionWithAvoidRectangles = self.imageComparatorConstraintsInterface\isCollisionWithAvoidRectangles(point)
  if not (isCollsionWithAvoidRectangles)
    rgb1 = imageComparisonInfo\getBufferedImages()[1]\getRGB(point\getX(), point\getY())
    rgb2 = imageComparisonInfo\getBufferedImages()[2]\getRGB(point\getX(), point\getY())
    automaticCacheInterface = ColorCacheFactory.getInstance()
    colorInteger = tostring(rgb1)
    colorCacheable = automaticCacheInterface\get(colorInteger)
    color = colorCacheable\getColor()
    colorInteger2 = tostring(rgb2)
    colorCacheable2 = automaticCacheInterface\get(colorInteger)
    color2 = colorCacheable\getColor()
    if self.imageComparatorConstraintsInterface\isColorAllowed(0, point, color) or self.imageComparatorConstraintsInterface\isColorAllowed(1, point, color2)
      if math.abs(rgb1 - rgb2) <= imageComparisonInfo\getTolerance()
        imageComparisonInfo.pixelsThatMatch = imageComparisonInfo.pixelsThatMatch + 1
      else
        imageComparisonInfo\add(PixelDeltaFactory.getInstance(point\getX(), point\getY(), rgb1, rgb2))
  else
    imageComparisonInfo.pixelsIgnored = imageComparisonInfo.pixelsIgnored + 1
  return
ImageComparator.compare_j5 = (bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance) =>
  return self\compare(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, StringUtil.getInstance().EMPTY_STRING)
ImageComparator.compare_j6 = (bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, name) =>
  if rawequal(bufferedImage1, nil) or rawequal(bufferedImage2, nil)
    error(require('java.lang.Exception').new('Input images must not be null.'), 0)
  imageComparisonInfo = ImageComparisonResult.new(name, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance)
  for indexY = 0, imageComparisonInfo.imageHeight - 1
    for indexX = 0, imageComparisonInfo.imageWidth - 1
      self\process(imageComparisonInfo, PointFactory.getInstance()\createXY(indexX, indexY))
      if imageComparisonInfo\getNonMatchingPixelVector()\size() > self.imageComparatorConstraintsInterface\getMaxNonMatchingPixelDeltas()
        break
  return imageComparisonInfo
ImageComparator.compare = (...) =>
  count = select('#', ...)
  if count == 5
    return self\compare_j5(...)
  if count == 6
    return self\compare_j6(...)
  error('No method compare takes ' .. count .. ' arguments')
  return
ImageComparator.compare__jdispatcher = ImageComparator.compare
return ImageComparator

