-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.media
DisplaysUtil = {}
package.loaded['org.allbinary.media.DisplaysUtil'] = DisplaysUtil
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
Dimension = java_lazy('java.awt.Dimension')
DisplayMode = java_lazy('java.awt.DisplayMode')
GraphicsDevice = java_lazy('java.awt.GraphicsDevice')
GraphicsEnvironment = java_lazy('java.awt.GraphicsEnvironment')
Toolkit = java_lazy('java.awt.Toolkit')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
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
DisplaysUtil.__index = DisplaysUtil
DisplaysUtil.className = 'DisplaysUtil'
DisplaysUtil.javaClassName = 'org.allbinary.media.DisplaysUtil'
DisplaysUtil._jinit = (self) ->
  return self
DisplaysUtil.new = ->
  return DisplaysUtil._jinit(setmetatable({}, DisplaysUtil))
DisplaysUtil.getInstance = ->
  return DisplaysUtil.instance_f
DisplaysUtil.getPrimaryScreenSize = =>
  dimension = Toolkit.getDefaultToolkit()\getScreenSize()
  return Rectangle.new(PointFactory.getInstance().ZERO_ZERO, dimension.width, dimension.height)
DisplaysUtil.getScreenSizesAsRectangleArray = =>
  graphicsEnvironment = GraphicsEnvironment.getLocalGraphicsEnvironment()
  graphicsDeviceArray = graphicsEnvironment\getScreenDevices()
  graphicsDevice = nil
  displayMode = nil
  rectangle = nil
  size = (graphicsDeviceArray.n or (#graphicsDeviceArray))
  rectangleArray = java_new_array(nil, size)
  for index = 0, size - 1
    graphicsDevice = graphicsDeviceArray[index + 1]
    displayMode = graphicsDevice\getDisplayMode()
    rectangle = Rectangle.new(PointFactory.getInstance().ZERO_ZERO, displayMode\getWidth(), displayMode\getHeight())
    rectangleArray[index + 1] = rectangle
  return rectangleArray
DisplaysUtil.instance_f = DisplaysUtil.new()
return DisplaysUtil

