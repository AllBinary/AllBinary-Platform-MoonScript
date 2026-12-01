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
VectorAnimationUtil = {}
package.loaded['org.allbinary.animation.VectorAnimationUtil'] = VectorAnimationUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
VectorAnimationUtil.__index = VectorAnimationUtil
VectorAnimationUtil.className = 'VectorAnimationUtil'
VectorAnimationUtil.javaClassName = 'org.allbinary.animation.VectorAnimationUtil'
VectorAnimationUtil.getInstance = ->
  return VectorAnimationUtil.instance_f
VectorAnimationUtil._jinit = (self) ->
  return self
VectorAnimationUtil.new = (...) ->
  self = setmetatable({}, VectorAnimationUtil)
  VectorAnimationUtil._jinit(self, ...)
  return self
VectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame = (vector, pointsPerFrame) =>
  size = vector\size()
  points = java_new_array(0, size, pointsPerFrame, 2)
  nextBasicArrayList = nil
  framePoints = nil
  for index = 0, size - 1
    nextBasicArrayList = vector.objectArray[index + 1]
    framePoints = self\toFrameArrayFromPointBasicArrayList(nextBasicArrayList)
    for pointIndex = 0, (framePoints.n or (#framePoints)) - 1
      points[index + 1][pointIndex + 1][1] = framePoints[pointIndex + 1][1]
      points[index + 1][pointIndex + 1][2] = framePoints[pointIndex + 1][2]
  return points
VectorAnimationUtil.toAnimationArrayFromListOfPointList = (vector) =>
  size = vector\size()
  points = java_new_array(0, size, 0, 0)
  nextBasicArrayList = nil
  framePoints = nil
  for index = 0, size - 1
    nextBasicArrayList = vector.objectArray[index + 1]
    framePoints = self\toFrameArrayFromPointBasicArrayList(nextBasicArrayList)
    points[index + 1] = java_new_array(0, (framePoints.n or (#framePoints)), 2)
    for pointIndex = 0, (framePoints.n or (#framePoints)) - 1
      points[index + 1][pointIndex + 1][1] = framePoints[pointIndex + 1][1]
      points[index + 1][pointIndex + 1][2] = framePoints[pointIndex + 1][2]
  return points
VectorAnimationUtil.toFrameArrayFromPointBasicArrayList = (list) =>
  points = java_new_array(0, list\size(), 2)
  size = list\size()
  for index = 0, size - 1
    nextPoint = list.objectArray[index + 1]
    points[index + 1][1] = nextPoint\getX()
    points[index + 1][2] = nextPoint\getY()
  return points
VectorAnimationUtil.instance_f = VectorAnimationUtil.new()
return VectorAnimationUtil

