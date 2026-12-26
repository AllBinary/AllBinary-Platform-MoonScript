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
-- package org.allbinary.media.image.comparison.motion
AllMotionRectangles = {}
package.loaded['org.allbinary.media.image.comparison.motion.AllMotionRectangles'] = AllMotionRectangles
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
Rectangle = java_lazy('java.awt.Rectangle')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ImageComparisonResult = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResult')
PixelDelta = java_lazy('org.allbinary.media.image.comparison.pixel.PixelDelta')
MotionRectangles = require('org.allbinary.media.image.comparison.motion.MotionRectangles')
MotionRectangle = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangle')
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
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
AllMotionRectangles.__index = AllMotionRectangles
AllMotionRectangles.className = 'AllMotionRectangles'
AllMotionRectangles.javaClassName = 'org.allbinary.media.image.comparison.motion.AllMotionRectangles'
setmetatable(AllMotionRectangles, {__index: MotionRectangles})
AllMotionRectangles._jinit = (self, imageComparisonResult) ->
  java_super_init(MotionRectangles, self, AllMotionRectangles.NAME, imageComparisonResult)
  self\createMotionRectangles(imageComparisonResult)
  return self
AllMotionRectangles.new = (...) ->
  self = setmetatable({}, AllMotionRectangles)
  AllMotionRectangles._jinit(self, ...)
  return self
AllMotionRectangles.createMotionRectangles = (imageComparisonInfo) =>
  vector = imageComparisonInfo\getNonMatchingPixelVector()
  size = vector\size()
  for index = 0, size - 1
    pixelDelta = vector\get(index)
    self\addPixelDeltaToAMotionRectangle(pixelDelta)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageComparisonResult'))
  java_overload(AllMotionRectangles, 'createMotionRectangles', 1, jm_fn_4, 'ClassOrInterfaceType:ImageComparisonResult')
AllMotionRectangles.addPixelDeltaToExistingMotionRectangle = (pixelDelta) =>
  vector = self\getVector()
  size = vector\size()
  for index = 0, size - 1
    motionRectangle = vector\get(index)
    if self\shouldPixelDeltaPartOfMotionRectangle(motionRectangle, pixelDelta)
      newWidth = (((pixelDelta\getPoint()\getX() - motionRectangle\getRectangle().x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      newHeight = (((pixelDelta\getPoint()\getY() - motionRectangle\getRectangle().y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if newWidth < motionRectangle\getRectangle().width
        newWidth = motionRectangle\getRectangle().width
      if newHeight < motionRectangle\getRectangle().height
        newHeight = motionRectangle\getRectangle().height
      motionRectangle\getRectangle()\setSize(newWidth, newHeight)
      return true
  return false
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PixelDelta'))
  java_overload(AllMotionRectangles, 'addPixelDeltaToExistingMotionRectangle', 1, jm_fn_5, 'ClassOrInterfaceType:PixelDelta')
AllMotionRectangles.addPixelDeltaToAMotionRectangle = (pixelDelta) =>
  if not (self\addPixelDeltaToExistingMotionRectangle(pixelDelta))
    newRectangle = Rectangle.new(pixelDelta\getPoint()\getX(), pixelDelta\getPoint()\getY(), 1, 1)
    motionRectangle = MotionRectangle.new(newRectangle)
    motionRectangle\getPixelDeltaVector()\add(pixelDelta)
    self\getVector()\add(motionRectangle)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PixelDelta'))
  java_overload(AllMotionRectangles, 'addPixelDeltaToAMotionRectangle', 1, jm_fn_6, 'ClassOrInterfaceType:PixelDelta')
AllMotionRectangles.shouldPixelDeltaPartOfMotionRectangle = (motionRectangle, pixelDelta) =>
  isPixelLeftOfTheRectangle = false
  if motionRectangle\getRectangle().y > pixelDelta\getPoint()\getY()
    error(require('java.lang.Exception').new('PixelAboveTheRectangle'), 0)
  if motionRectangle\getRectangle().x > pixelDelta\getPoint()\getX()
    isPixelLeftOfTheRectangle = true
  if not (isPixelLeftOfTheRectangle)
    return self\isPixelDeltaLikelyPartOfMotionRectangle(motionRectangle, pixelDelta)
  return false
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionRectangle')) and (java_a2 == nil or java_is(java_a2, 'PixelDelta'))
  java_overload(AllMotionRectangles, 'shouldPixelDeltaPartOfMotionRectangle', 2, jm_fn_7, 'ClassOrInterfaceType:MotionRectangle,ClassOrInterfaceType:PixelDelta')
AllMotionRectangles.isPixelDeltaLikelyPartOfMotionRectangle = (motionRectangle, pixelDelta) =>
  maxX = (((motionRectangle\getRectangle().x + motionRectangle\getRectangle().width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  maxY = (((motionRectangle\getRectangle().y + motionRectangle\getRectangle().height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  horizontalDistance = (((pixelDelta\getPoint()\getX() - maxX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  verticalDistance = (((pixelDelta\getPoint()\getY() - maxY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if horizontalDistance < self.MAX_PIXEL_DISTANCE_THRESHOLD and verticalDistance < self.MAX_PIXEL_DISTANCE_THRESHOLD
    return true
  return false
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionRectangle')) and (java_a2 == nil or java_is(java_a2, 'PixelDelta'))
  java_overload(AllMotionRectangles, 'isPixelDeltaLikelyPartOfMotionRectangle', 2, jm_fn_8, 'ClassOrInterfaceType:MotionRectangle,ClassOrInterfaceType:PixelDelta')
AllMotionRectangles.NAME = 'allMotionRectangles_'
return AllMotionRectangles

