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
-- package org.allbinary.media.image.analysis
ColorRangeInterface = {}
package.loaded['org.allbinary.media.image.analysis.ColorRangeInterface'] = ColorRangeInterface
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
ColorRangeInterface.__index = ColorRangeInterface
ColorRangeInterface.className = 'ColorRangeInterface'
ColorRangeInterface.javaClassName = 'org.allbinary.media.image.analysis.ColorRangeInterface'
ColorRangeInterface.getMinRed = =>
  error('abstract method getMinRed')
  return
ColorRangeInterface.setMinRed = (minRed) =>
  error('abstract method setMinRed')
  return
ColorRangeInterface.getMaxRed = =>
  error('abstract method getMaxRed')
  return
ColorRangeInterface.setMaxRed = (maxRed) =>
  error('abstract method setMaxRed')
  return
ColorRangeInterface.getMinGreen = =>
  error('abstract method getMinGreen')
  return
ColorRangeInterface.setMinGreen = (minGreen) =>
  error('abstract method setMinGreen')
  return
ColorRangeInterface.getMaxGreen = =>
  error('abstract method getMaxGreen')
  return
ColorRangeInterface.setMaxGreen = (maxGreen) =>
  error('abstract method setMaxGreen')
  return
ColorRangeInterface.getMinBlue = =>
  error('abstract method getMinBlue')
  return
ColorRangeInterface.setMinBlue = (minBlue) =>
  error('abstract method setMinBlue')
  return
ColorRangeInterface.getMaxBlue = =>
  error('abstract method getMaxBlue')
  return
ColorRangeInterface.setMaxBlue = (maxBlue) =>
  error('abstract method setMaxBlue')
  return
ColorRangeInterface.isInRange = (color) =>
  error('abstract method isInRange')
  return
return ColorRangeInterface

