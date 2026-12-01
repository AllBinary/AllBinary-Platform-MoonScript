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
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
ImageActionScriptOutputProcessor = {}
package.loaded['org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor'] = ImageActionScriptOutputProcessor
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
InputImageIOInterfaceFactory = java_lazy('org.allbinary.input.media.image.InputImageIOInterfaceFactory')
InputImageType = java_lazy('org.allbinary.input.media.image.InputImageType')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ImageIOInterface = java_lazy('org.allbinary.media.image.io.ImageIOInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ImageActionScriptOutputInterface = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface')
ImageTypes = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes')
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
ImageActionScriptOutputProcessor.__index = ImageActionScriptOutputProcessor
ImageActionScriptOutputProcessor.className = 'ImageActionScriptOutputProcessor'
ImageActionScriptOutputProcessor.javaClassName = 'org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor'
ImageActionScriptOutputProcessor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
ImageActionScriptOutputProcessor._jinit = (self) ->
  ImageActionScriptOutputProcessor._init_fields(self)
  return self
ImageActionScriptOutputProcessor.new = (...) ->
  self = setmetatable({}, ImageActionScriptOutputProcessor)
  ImageActionScriptOutputProcessor._jinit(self, ...)
  return self
ImageActionScriptOutputProcessor.process = (imageActionScriptOutputInterface, frame) ->
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  logUtil\putF(require('allbinary_java').to_string('Start - Processing at: ') .. require('allbinary_java').to_string(tostring(imageActionScriptOutputInterface)), 'ImageActionScriptOutputProcessor', commonStrings.PROCESS)
  imageTypes = imageActionScriptOutputInterface\getImageTypes()
  vector = imageTypes\getVector()
  size = vector\size()
  for index = 0, size - 1
    imageType = vector\get(index)
    imageIOInterface = InputImageIOInterfaceFactory.getInstance(imageType)
    imageIOInterface\save(frame)
  return
return ImageActionScriptOutputProcessor

