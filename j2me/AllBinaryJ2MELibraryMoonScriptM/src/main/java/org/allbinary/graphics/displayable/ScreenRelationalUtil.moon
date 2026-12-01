-- Generated Code Do Not Modify
-- package org.allbinary.graphics.displayable
ScreenRelationalUtil = {}
package.loaded['org.allbinary.graphics.displayable.ScreenRelationalUtil'] = ScreenRelationalUtil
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
Image = java_lazy('javax.microedition.lcdui.Image')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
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
ScreenRelationalUtil.__index = ScreenRelationalUtil
ScreenRelationalUtil.className = 'ScreenRelationalUtil'
ScreenRelationalUtil.javaClassName = 'org.allbinary.graphics.displayable.ScreenRelationalUtil'
ScreenRelationalUtil._jinit = (self) ->
  return self
ScreenRelationalUtil.new = ->
  return ScreenRelationalUtil._jinit(setmetatable({}, ScreenRelationalUtil))
ScreenRelationalUtil.getInstance = ->
  return ScreenRelationalUtil.instance_f
ScreenRelationalUtil.getScaleImage = (image) =>
  return self\getScaleWH(image\getWidth(), image\getHeight())
ScreenRelationalUtil.getScaleWH = (aWidth, aHeight) =>
  return self\getScaleWHA(aWidth, aHeight, 20)
ScreenRelationalUtil.getScaleWHA = (aWidth, aHeight, add) =>
  displayInfoSingleton = DisplayInfoSingleton.getInstance()
  last = displayInfoSingleton\getLast()
  width = (last[displayInfoSingleton.WIDTH + 1] + 0.0)
  height = (last[displayInfoSingleton.HEIGHT + 1] + 0.0)
  largestSize = width
  if largestSize < height
    largestSize = height
  scale = (largestSize) / (aWidth + 0.0)
  return scale
ScreenRelationalUtil.getScaledHeight = (aWidth, aHeight) =>
  return java_int((self\getScaleWH(aWidth, aHeight) * (aHeight + 0.0)))
ScreenRelationalUtil.getScaledHeightAdd = (aWidth, aHeight, add) =>
  return java_int((self\getScaleWHA(aWidth, aHeight, add) * (aHeight + 0.0)))
ScreenRelationalUtil.instance_f = ScreenRelationalUtil.new()
return ScreenRelationalUtil

