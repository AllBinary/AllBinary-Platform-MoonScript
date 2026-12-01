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
-- package org.allbinary.input.automation.module.game
GraphicsAnalysisUtil = {}
package.loaded['org.allbinary.input.automation.module.game.GraphicsAnalysisUtil'] = GraphicsAnalysisUtil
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
ColorCacheFactory = java_lazy('org.allbinary.graphics.color.ColorCacheFactory')
ColorCacheable = java_lazy('org.allbinary.graphics.color.ColorCacheable')
AutomaticCacheInterface = java_lazy('org.allbinary.logic.util.cache.AutomaticCacheInterface')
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
GraphicsAnalysisUtil.__index = GraphicsAnalysisUtil
GraphicsAnalysisUtil.className = 'GraphicsAnalysisUtil'
GraphicsAnalysisUtil.javaClassName = 'org.allbinary.input.automation.module.game.GraphicsAnalysisUtil'
GraphicsAnalysisUtil._jinit = (self) ->
  return self
GraphicsAnalysisUtil.new = (...) ->
  self = setmetatable({}, GraphicsAnalysisUtil)
  GraphicsAnalysisUtil._jinit(self, ...)
  return self
GraphicsAnalysisUtil.getNominator = (bufferedImage, min_x, max_x, y) ->
  for index = require('allbinary_java').number_value(max_x, 'intValue'), require('allbinary_java').number_value(min_x, 'intValue') + 1, -1
    colorInteger = tostring(bufferedImage\getRGB(index, require('allbinary_java').number_value(y, 'intValue')))
    automaticCacheInterface = ColorCacheFactory.getInstance()
    colorCacheable = automaticCacheInterface\get(colorInteger)
    color = colorCacheable\getColor()
    if color\getRed() < GraphicsAnalysisUtil.MAX and color\getGreen() < GraphicsAnalysisUtil.MAX and color\getBlue() < GraphicsAnalysisUtil.MAX
      nil
    else
      return index - require('allbinary_java').number_value(min_x, 'intValue')
  return 0.0
GraphicsAnalysisUtil.MAX = 122
return GraphicsAnalysisUtil

