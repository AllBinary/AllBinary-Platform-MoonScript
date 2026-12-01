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
-- package org.allbinary.math
LayerDistanceUtil = {}
package.loaded['org.allbinary.math.LayerDistanceUtil'] = LayerDistanceUtil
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
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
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
LayerDistanceUtil.__index = LayerDistanceUtil
LayerDistanceUtil.className = 'LayerDistanceUtil'
LayerDistanceUtil.javaClassName = 'org.allbinary.math.LayerDistanceUtil'
LayerDistanceUtil._init_fields = =>
  self.mathUtil = MathUtil.getInstance()
  return
LayerDistanceUtil._jinit = (self) ->
  LayerDistanceUtil._init_fields(self)
  return self
LayerDistanceUtil.new = ->
  return LayerDistanceUtil._jinit(setmetatable({}, LayerDistanceUtil))
LayerDistanceUtil.getInstance = ->
  return LayerDistanceUtil.instance_f
LayerDistanceUtil.getDistance = (layerInterface, layerInterface2) =>
  dx = (layerInterface\getXP() + layerInterface\getHalfWidth()) - (layerInterface2\getXP() + layerInterface2\getHalfWidth())
  dy = (layerInterface\getYP() + layerInterface\getHalfHeight()) - (layerInterface2\getYP() + layerInterface2\getHalfHeight())
  return java_int(self.mathUtil\sqrt((dx * dx) + (dy * dy)))
LayerDistanceUtil.getDistance3D = (layerInterface, layerInterface2) =>
  dx = (layerInterface\getXP() + layerInterface\getHalfWidth()) - (layerInterface2\getXP() + layerInterface2\getHalfWidth())
  dy = (layerInterface\getYP() + layerInterface\getHalfHeight()) - (layerInterface2\getYP() + layerInterface2\getHalfHeight())
  dz = (layerInterface\getZP() + layerInterface\getHalfDepth()) - (layerInterface2\getZP() + layerInterface2\getHalfDepth())
  return java_int(self.mathUtil\sqrt((dx * dx) + (dy * dy) + (dz * dz)))
LayerDistanceUtil.getDistanceAt = (layerInterface, point) =>
  dx = layerInterface\getXP() - point\getX()
  dy = layerInterface\getYP() - point\getY()
  return java_int(self.mathUtil\sqrt((dx * dx) + (dy * dy)))
LayerDistanceUtil.instance_f = LayerDistanceUtil.new()
return LayerDistanceUtil

