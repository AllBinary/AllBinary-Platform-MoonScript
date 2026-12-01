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
-- package org.allbinary.platform.graphics
PlatformBitmapBase = {}
package.loaded['org.allbinary.platform.graphics.PlatformBitmapBase'] = PlatformBitmapBase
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
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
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
PlatformBitmapBase.__index = PlatformBitmapBase
PlatformBitmapBase.className = 'PlatformBitmapBase'
PlatformBitmapBase.javaClassName = 'org.allbinary.platform.graphics.PlatformBitmapBase'
PlatformBitmapBase._init_fields = =>
  self.alpha = 255
  self.basicColor = BasicColorFactory.getInstance().NULL_COLOR
  return
PlatformBitmapBase._jinit = (self) ->
  PlatformBitmapBase._init_fields(self)
  return self
PlatformBitmapBase.new = ->
  return PlatformBitmapBase._jinit(setmetatable({}, PlatformBitmapBase))
PlatformBitmapBase.getWidth = =>
  return 0
PlatformBitmapBase.getHeight = =>
  return 0
PlatformBitmapBase.getImage = =>
  return NullImage.NULL_IMAGE
PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE = PlatformBitmapBase.new()
return PlatformBitmapBase

