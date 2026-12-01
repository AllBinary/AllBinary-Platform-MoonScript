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
-- package org.allbinary.media.graphics.geography.map
ColorFromEventUtil = {}
package.loaded['org.allbinary.media.graphics.geography.map.ColorFromEventUtil'] = ColorFromEventUtil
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
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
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
ColorFromEventUtil.__index = ColorFromEventUtil
ColorFromEventUtil.className = 'ColorFromEventUtil'
ColorFromEventUtil.javaClassName = 'org.allbinary.media.graphics.geography.map.ColorFromEventUtil'
ColorFromEventUtil._init_fields = =>
  self.YELLOW = BasicColorFactory.getInstance().YELLOW
  self.COLOR_INT = require('allbinary_java').number_value(self.YELLOW, 'intValue')
  return
ColorFromEventUtil._jinit = (self) ->
  ColorFromEventUtil._init_fields(self)
  return self
ColorFromEventUtil.new = ->
  return ColorFromEventUtil._jinit(setmetatable({}, ColorFromEventUtil))
ColorFromEventUtil.getInstance = ->
  return ColorFromEventUtil.instance_f
ColorFromEventUtil.getForegroundColor = (gameCanvasInterface) =>
  color = self.YELLOW
  geographicMapCompositeInterface = gameCanvasInterface\getLayerManager()
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  if not rawequal(geographicMapInterface, nil)
    foregroundBasicColor = geographicMapInterface\getForegroundBasicColor()
    color = foregroundBasicColor
  return color
ColorFromEventUtil.instance_f = ColorFromEventUtil.new()
return ColorFromEventUtil

