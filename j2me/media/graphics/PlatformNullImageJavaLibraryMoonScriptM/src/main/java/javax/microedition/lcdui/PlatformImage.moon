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
-- package javax.microedition.lcdui
PlatformImage = {}
package.loaded['javax.microedition.lcdui.PlatformImage'] = PlatformImage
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
PlatformImage.__index = PlatformImage
PlatformImage.className = 'PlatformImage'
PlatformImage.javaClassName = 'javax.microedition.lcdui.PlatformImage'
PlatformImage._jinit = (self) ->
  return self
PlatformImage.new = ->
  return PlatformImage._jinit(setmetatable({}, PlatformImage))
PlatformImage.getImage = (graphicsSurface2) =>
  return NullImage.NULL_IMAGE
PlatformImage.getSurfaceWidth = (graphicsSurface2, width) =>
  return width
PlatformImage.getSurfaceHeight = (graphicsSurface2, height) =>
  return height
PlatformImage.getWidth = (image, width) =>
  return width
PlatformImage.getHeight = (image, height) =>
  return height
PlatformImage.getGraphics = (graphicsSurface, width, height, image) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
PlatformImage.drawImage = (image, x, y, anchor, g2, g) =>
  return
PlatformImage.drawRegion = (image, x_src, y_src, width, height, transform, x_dst, y_dst, anchor, g) =>
  return
PlatformImage.getRGB = (argb, offset, scanlength, x, y, width, height, image) =>
  return
PlatformImage.setRGB = (argb, offset, scanlength, x, y, width, height, image) =>
  return
PlatformImage.getData = (image) =>
  return NullUtil.getInstance().NULL_INT_ARRAY
return PlatformImage

