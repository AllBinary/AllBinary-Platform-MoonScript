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
VectorMirrorGenerator = {}
package.loaded['org.allbinary.animation.VectorMirrorGenerator'] = VectorMirrorGenerator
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
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
BasicGraphicsPipeline = java_lazy('org.allbinary.graphics.pipeline.BasicGraphicsPipeline')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
VectorAnimationUtil = java_lazy('org.allbinary.animation.VectorAnimationUtil')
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
VectorMirrorGenerator.__index = VectorMirrorGenerator
VectorMirrorGenerator.className = 'VectorMirrorGenerator'
VectorMirrorGenerator.javaClassName = 'org.allbinary.animation.VectorMirrorGenerator'
VectorMirrorGenerator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.vectorAnimationUtil = VectorAnimationUtil.getInstance()
  return
VectorMirrorGenerator.getInstance = ->
  return VectorMirrorGenerator.instance_f
VectorMirrorGenerator.getInstance__static = VectorMirrorGenerator.getInstance
VectorMirrorGenerator._jinit = (self) ->
  VectorMirrorGenerator._init_fields(self)
  return self
VectorMirrorGenerator.new = (...) ->
  self = setmetatable({}, VectorMirrorGenerator)
  VectorMirrorGenerator._jinit(self, ...)
  return self
VectorMirrorGenerator.getInstance_j2_1 = (points, width) =>
  jm_fn_3 = ->
    pointFactory = PointFactory.getInstance()
    pointBasicArrayList = nil
    nextPoints = nil
    size2 = 0
    size = (points.n or (#points))
    pointsBasicArrayList = BasicArrayListS.new(size)
    for frame = 0, size - 1
      nextPoints = points[frame + 1]
      size2 = (nextPoints.n or (#nextPoints))
      pointBasicArrayList = BasicArrayListS.new(size2)
      for index = 0, size2 - 1
        pointBasicArrayList\add(pointFactory\createXY(nextPoints[index + 1][1], nextPoints[index + 1][2]))
      pointsBasicArrayList\add(pointBasicArrayList)
    for index = 0, (points.n or (#points)) - 1
      pointsBasicArrayList\add(self\getInstance(pointsBasicArrayList.objectArray[index + 1], width))
    newPoints = self.vectorAnimationUtil\toAnimationArrayFromListOfPointList(pointsBasicArrayList)
    do
      return '__jreturn', newPoints
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
    return NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
VectorMirrorGenerator.getInstance_j2_2 = (pointBasicArrayList, width) =>
  graphicsPipe = BasicGraphicsPipeline.new(pointBasicArrayList)
  graphicsPipe\createMatrix()
  graphicsPipe\mirror(width)
  return graphicsPipe\getMatrix()
VectorMirrorGenerator.getInstance = (...) =>
  count = select('#', ...)
  if count == 2
    return self\getInstance_j2(...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
VectorMirrorGenerator.getInstance__jdispatcher = VectorMirrorGenerator.getInstance
VectorMirrorGenerator.getInstance_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table'))) and math.type(java_a2) == 'integer'
    return VectorMirrorGenerator.getInstance_j2_1(self, ...)
  return VectorMirrorGenerator.getInstance_j2_2(self, ...)
VectorMirrorGenerator.getInstance__instance = VectorMirrorGenerator.getInstance
VectorMirrorGenerator.getInstance = (...) ->
  if select('#', ...) == 0
    return VectorMirrorGenerator.getInstance__static()
  return VectorMirrorGenerator.getInstance__instance(...)
VectorMirrorGenerator.instance_f = VectorMirrorGenerator.new()
return VectorMirrorGenerator

