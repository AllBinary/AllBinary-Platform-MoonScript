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
-- package org.allbinary.graphics.color
ColorTemperatureUtil = {}
package.loaded['org.allbinary.graphics.color.ColorTemperatureUtil'] = ColorTemperatureUtil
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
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
ColorTemperatureUtil.__index = ColorTemperatureUtil
ColorTemperatureUtil.className = 'ColorTemperatureUtil'
ColorTemperatureUtil.javaClassName = 'org.allbinary.graphics.color.ColorTemperatureUtil'
ColorTemperatureUtil._init_fields = =>
  self.basicColorFactory = BasicColorFactory.getInstance()
  return
ColorTemperatureUtil._jinit = (self) ->
  ColorTemperatureUtil._init_fields(self)
  return self
ColorTemperatureUtil.new = ->
  return ColorTemperatureUtil._jinit(setmetatable({}, ColorTemperatureUtil))
ColorTemperatureUtil.getInstance = ->
  return ColorTemperatureUtil.instance_f
ColorTemperatureUtil.getBasicColor = (thirdTemp) =>
  basicColor = self.basicColorFactory.RED
  if thirdTemp > 3700
    basicColor = self.basicColorFactory.PURPLE
  elseif thirdTemp > 3200
    basicColor = self.basicColorFactory.BLUE
  elseif thirdTemp > 2700
    basicColor = self.basicColorFactory.PUCE
  elseif thirdTemp > 2200
    basicColor = self.basicColorFactory.WHITE
  elseif thirdTemp > 1700
    basicColor = self.basicColorFactory.GREEN
  elseif thirdTemp > 1200
    basicColor = self.basicColorFactory.YELLOW
  elseif thirdTemp > 700
    basicColor = self.basicColorFactory.ORANGE
  return basicColor
ColorTemperatureUtil.instance_f = ColorTemperatureUtil.new()
return ColorTemperatureUtil

