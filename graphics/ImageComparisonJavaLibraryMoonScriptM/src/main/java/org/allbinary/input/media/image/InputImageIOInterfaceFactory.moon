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
-- package org.allbinary.input.media.image
InputImageIOInterfaceFactory = {}
package.loaded['org.allbinary.input.media.image.InputImageIOInterfaceFactory'] = InputImageIOInterfaceFactory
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
CapturedImageInputOutput = java_lazy('org.allbinary.input.media.image.capture.CapturedImageInputOutput')
ComparisonImageInputOutput = java_lazy('org.allbinary.media.image.comparison.ComparisonImageInputOutput')
MotionRectanglesImageInputOutput = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput')
ImageIOInterface = java_lazy('org.allbinary.media.image.io.ImageIOInterface')
InputImageType = java_lazy('org.allbinary.input.media.image.InputImageType')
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
InputImageIOInterfaceFactory.__index = InputImageIOInterfaceFactory
InputImageIOInterfaceFactory.className = 'InputImageIOInterfaceFactory'
InputImageIOInterfaceFactory.javaClassName = 'org.allbinary.input.media.image.InputImageIOInterfaceFactory'
InputImageIOInterfaceFactory._jinit = (self) ->
  return self
InputImageIOInterfaceFactory.new = (...) ->
  self = setmetatable({}, InputImageIOInterfaceFactory)
  InputImageIOInterfaceFactory._jinit(self, ...)
  return self
InputImageIOInterfaceFactory.getInstance = (imageType) ->
  if rawequal(imageType, InputImageType.CAPTURE)
    return CapturedImageInputOutput.new()
  elseif rawequal(imageType, InputImageType.COMPARISON)
    return ComparisonImageInputOutput.new()
  elseif rawequal(imageType, InputImageType.MOTION)
    return MotionRectanglesImageInputOutput.new()
  else
    error(require('java.lang.Exception').new(require('allbinary_java').to_string('No ImageIOInterface for: ') .. require('allbinary_java').to_string(tostring(imageType))), 0)
  return
return InputImageIOInterfaceFactory

