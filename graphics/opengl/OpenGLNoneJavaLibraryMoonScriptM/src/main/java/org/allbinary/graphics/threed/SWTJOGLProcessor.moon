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
-- package org.allbinary.graphics.threed
SWTJOGLProcessor = {}
package.loaded['org.allbinary.graphics.threed.SWTJOGLProcessor'] = SWTJOGLProcessor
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
Font = java_lazy('javax.microedition.lcdui.Font')
MIDlet = java_lazy('javax.microedition.midlet.MIDlet')
Runnable = require('java.lang.Runnable')
RatioProcessor = java_lazy('org.allbinary.graphics.threed.RatioProcessor')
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
SWTJOGLProcessor.__index = SWTJOGLProcessor
SWTJOGLProcessor.className = 'SWTJOGLProcessor'
SWTJOGLProcessor.javaClassName = 'org.allbinary.graphics.threed.SWTJOGLProcessor'
SWTJOGLProcessor.java_implements = ' Runnable '
SWTJOGLProcessor.java_interfaces = ->
  return {Runnable}
SWTJOGLProcessor._jinit = (self) ->
  return self
SWTJOGLProcessor.new = ->
  return SWTJOGLProcessor._jinit(setmetatable({}, SWTJOGLProcessor))
SWTJOGLProcessor.getInstance = ->
  return SWTJOGLProcessor.instance_f
SWTJOGLProcessor.init = (display, comp) =>
  return
SWTJOGLProcessor.isHolderCreated = =>
  return true
SWTJOGLProcessor.setRenderer = (renderer) =>
  return
SWTJOGLProcessor.isJOGL = =>
  return false
SWTJOGLProcessor.createSurface = =>
  return
SWTJOGLProcessor.onSurfaceCreated = =>
  return
SWTJOGLProcessor.onSurfaceChangedForEvent = (event) =>
  return
SWTJOGLProcessor.onSurfaceChanged = =>
  return
SWTJOGLProcessor.onSurfaceChangedWH = (width, height) =>
  return
SWTJOGLProcessor.addListener = =>
  return
SWTJOGLProcessor.addListeners = (midlet) =>
  return
SWTJOGLProcessor.run = =>
  return
SWTJOGLProcessor.clear = =>
  return
SWTJOGLProcessor.setCustom = (width, height, ratio) =>
  return
SWTJOGLProcessor.setRatioProcessor = (ratioProcessor) =>
  return
SWTJOGLProcessor.isPortraitRatioProcessor = =>
  return true
SWTJOGLProcessor.charWidth = (font, ch) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
SWTJOGLProcessor.charsWidth = (font, ch, offset, length) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
SWTJOGLProcessor.stringWidth = (font, str) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
SWTJOGLProcessor.substringWidth = (font, str, offset, len) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
SWTJOGLProcessor.instance_f = SWTJOGLProcessor.new()
return SWTJOGLProcessor

