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
ImageActionScriptOutputInterface = {}
package.loaded['org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface'] = ImageActionScriptOutputInterface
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
ProfileActionScriptOutputInterface = require('org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputInterface')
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
ImageActionScriptOutputInterface.__index = ImageActionScriptOutputInterface
ImageActionScriptOutputInterface.className = 'ImageActionScriptOutputInterface'
ImageActionScriptOutputInterface.javaClassName = 'org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface'
setmetatable(ImageActionScriptOutputInterface, {__index: ProfileActionScriptOutputInterface})
ImageActionScriptOutputInterface.java_interfaces = ->
  return {ProfileActionScriptOutputInterface}
ImageActionScriptOutputInterface.getImageTypes = =>
  error('abstract method getImageTypes')
  return
ImageActionScriptOutputInterface.setImageTypes = (imageTypes) =>
  error('abstract method setImageTypes')
  return
ImageActionScriptOutputInterface.isSaved = =>
  error('abstract method isSaved')
  return
ImageActionScriptOutputInterface.setSaved = (saved) =>
  error('abstract method setSaved')
  return
ImageActionScriptOutputInterface.isDisplay = =>
  error('abstract method isDisplay')
  return
ImageActionScriptOutputInterface.setDisplay = (display) =>
  error('abstract method setDisplay')
  return
ImageActionScriptOutputInterface.log = =>
  error('abstract method log')
  return
return ImageActionScriptOutputInterface

