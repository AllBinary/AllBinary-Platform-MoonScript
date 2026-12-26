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
-- package org.allbinary.animation
VectorExplosionGenerator = {}
package.loaded['org.allbinary.animation.VectorExplosionGenerator'] = VectorExplosionGenerator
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
RandomRotationFactory = java_lazy('org.allbinary.graphics.pipeline.RandomRotationFactory')
RandomTranslation = java_lazy('org.allbinary.graphics.pipeline.RandomTranslation')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
VectorAnimationUtil = java_lazy('org.allbinary.animation.VectorAnimationUtil')
VectorExplosionType = java_lazy('org.allbinary.animation.VectorExplosionType')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
VectorExplosionGenerator.__index = VectorExplosionGenerator
VectorExplosionGenerator.className = 'VectorExplosionGenerator'
VectorExplosionGenerator.javaClassName = 'org.allbinary.animation.VectorExplosionGenerator'
VectorExplosionGenerator._init_fields = =>
  self.RANDOM = VectorExplosionType.new()
  self.ROTATION = VectorExplosionType.new()
  self.vectorAnimationUtil_pVectorExplosionGenerator = VectorAnimationUtil.getInstance()
  self.randomRotationFactory_pVectorExplosionGenerator = RandomRotationFactory.getInstance()
  return
VectorExplosionGenerator.getInstance = ->
  return VectorExplosionGenerator.instance_f
VectorExplosionGenerator.getInstance__static = VectorExplosionGenerator.getInstance
VectorExplosionGenerator._jinit = (self) ->
  VectorExplosionGenerator._init_fields(self)
  return self
VectorExplosionGenerator.new = (...) ->
  self = setmetatable({}, VectorExplosionGenerator)
  VectorExplosionGenerator._jinit(self, ...)
  return self
VectorExplosionGenerator.createList = (list, howMuch, type) =>
  point = nil
  size = list\size()
  points = java_new_array(0, size, 2)
  for index = 0, size - 1
    point = list.objectArray[index + 1]
    points[index + 1][1] = point\getX()
    points[index + 1][2] = point\getY()
  return self\createListFromPoints(list, points, howMuch, type)
VectorExplosionGenerator.getInstance = (points, howMuch, type) =>
  pointsBasicArrayList = self\getInstanceStartFrame(points, howMuch, type, true)
  tempBasicArrayList = pointsBasicArrayList.objectArray[1]
  newPoints = self.vectorAnimationUtil_pVectorExplosionGenerator\toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, tempBasicArrayList\size())
  return newPoints
VectorExplosionGenerator.getInstance__instance = VectorExplosionGenerator.getInstance
VectorExplosionGenerator.getInstance = (...) ->
  if select('#', ...) == 0
    return VectorExplosionGenerator.getInstance__static()
  return VectorExplosionGenerator.getInstance__instance(...)
VectorExplosionGenerator.getInstanceStartFrame = (points, howMuch, type, startFrame) =>
  jm_fn_4 = ->
    pointsBasicArrayList = BasicArrayListS.new(howMuch)
    pointsBasicArrayList\add(self\createPointsBasicArrayList(points))
    frameIndex = 0
    tempBasicArrayList = nil
    pointBasicArrayList = nil
    while frameIndex < howMuch
      tempBasicArrayList = pointsBasicArrayList.objectArray[frameIndex + 1]
      pointBasicArrayList = self\createListFromPoints(tempBasicArrayList, points, howMuch, type)
      pointsBasicArrayList\add(pointBasicArrayList)
      frameIndex = (((frameIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if not (startFrame)
      pointsBasicArrayList\removeAt(0)
    do
      return '__jreturn', pointsBasicArrayList
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
VectorExplosionGenerator.createListFromPoints = (tempBasicArrayList, points, howMuch, type) =>
  index = 0
  pointBasicArrayList = BasicArrayListD.new()
  sectionBasicArrayList = nil
  while index < (points.n or (#points))
    sectionBasicArrayList = BasicArrayListD.new()
    while not rawequal(points[index + 1][1], 1000)
      sectionBasicArrayList\add(tempBasicArrayList.objectArray[index + 1])
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if index >= (points.n or (#points))
        break
    sectionBasicArrayList = RandomTranslation.getInstance(sectionBasicArrayList, howMuch)
    if rawequal(type, self.ROTATION)
      sectionBasicArrayList = self.randomRotationFactory_pVectorExplosionGenerator\getInstanceList(sectionBasicArrayList, howMuch)
    size = sectionBasicArrayList\size()
    for index2 = 0, size - 1
      pointBasicArrayList\add(sectionBasicArrayList.objectArray[index2 + 1])
    if index >= (points.n or (#points))
      break
    elseif rawequal(points[index + 1][1], 1000)
      pointBasicArrayList\add(tempBasicArrayList.objectArray[index + 1])
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return pointBasicArrayList
VectorExplosionGenerator.createPointsBasicArrayList = (points) =>
  if rawequal((points.n or (#points)), 0)
    error(require('java.lang.Exception').new('Not Points Provided'), 0)
  firstPointBasicArrayList = BasicArrayListS.new((points.n or (#points)))
  pointFactory = PointFactory.getInstance()
  for index = 0, (points.n or (#points)) - 1
    firstPointBasicArrayList\add(pointFactory\createXY(points[index + 1][1], points[index + 1][2]))
  return firstPointBasicArrayList
VectorExplosionGenerator.instance_f = VectorExplosionGenerator.new()
return VectorExplosionGenerator

