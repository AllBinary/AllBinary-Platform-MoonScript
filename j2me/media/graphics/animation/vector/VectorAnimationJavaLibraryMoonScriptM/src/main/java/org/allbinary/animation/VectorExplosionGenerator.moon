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
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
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
VectorExplosionGenerator.__index = VectorExplosionGenerator
VectorExplosionGenerator.className = 'VectorExplosionGenerator'
VectorExplosionGenerator.javaClassName = 'org.allbinary.animation.VectorExplosionGenerator'
VectorExplosionGenerator._init_fields = =>
  self.RANDOM = VectorExplosionType.new()
  self.ROTATION = VectorExplosionType.new()
  self.vectorAnimationUtil = VectorAnimationUtil.getInstance()
  self.randomRotationFactory = RandomRotationFactory.getInstance()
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
  newPoints = self.vectorAnimationUtil\toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, tempBasicArrayList\size())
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
      frameIndex = frameIndex + 1
    if not (startFrame)
      pointsBasicArrayList\removeAt(0)
    do
      return '__jreturn', pointsBasicArrayList
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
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
      index = index + 1
      if index >= (points.n or (#points))
        break
    sectionBasicArrayList = RandomTranslation.getInstance(sectionBasicArrayList, howMuch)
    if rawequal(type, self.ROTATION)
      sectionBasicArrayList = self.randomRotationFactory\getInstanceList(sectionBasicArrayList, howMuch)
    size = sectionBasicArrayList\size()
    for index2 = 0, size - 1
      pointBasicArrayList\add(sectionBasicArrayList.objectArray[index2 + 1])
    if index >= (points.n or (#points))
      break
    elseif rawequal(points[index + 1][1], 1000)
      pointBasicArrayList\add(tempBasicArrayList.objectArray[index + 1])
      index = index + 1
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

