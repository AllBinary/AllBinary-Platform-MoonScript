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
-- package org.allbinary.logic.communication.log
PreLogUtil = {}
package.loaded['org.allbinary.logic.communication.log.PreLogUtil'] = PreLogUtil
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
JsType = java_lazy('jsinterop.annotations.JsType')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
PlayN = java_lazy('playn.core.PlayN')
LogFormatUtil = java_lazy('org.allbinary.logic.communication.log.LogFormatUtil')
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
PreLogUtil.__index = PreLogUtil
PreLogUtil.className = 'PreLogUtil'
PreLogUtil.javaClassName = 'org.allbinary.logic.communication.log.PreLogUtil'
PreLogUtil._jinit = (self) ->
  return self
PreLogUtil.new = (...) ->
  self = setmetatable({}, PreLogUtil)
  PreLogUtil._jinit(self, ...)
  return self
PreLogUtil.put = (specialMessage, anyType, functionName) ->
  className = PreLogUtil.getClassName(anyType)
  if rawequal(className, nil)
    className = CommonStrings.getInstance().EMPTY
  className = tostring(StringMaker.new()\append(className)\append(CommonSeps.getInstance().FORWARD_SLASH)\append(StringUtil.getInstance()\toString(anyType)))
  message = LogFormatUtil.getInstance()\getS(className, functionName, specialMessage)
  PlayN.getInstance()\log()\debug(require('allbinary_java').to_string(PreLogUtil.LOG_SUCCESS) .. require('allbinary_java').to_string(message))
  return
PreLogUtil.putOE = (specialMessage, anyType, functionName, exception) ->
  className = PreLogUtil.getClassName(anyType)
  if rawequal(className, nil)
    className = CommonStrings.getInstance().EMPTY
  className = tostring(StringMaker.new()\append(className)\append(CommonSeps.getInstance().FORWARD_SLASH)\append(StringUtil.getInstance()\toString(anyType)))
  message = LogFormatUtil.getInstance()\get(className, functionName, specialMessage, exception)
  PlayN.getInstance()\log()\error(require('allbinary_java').to_string(PreLogUtil.LOG_SUCCESS) .. require('allbinary_java').to_string(message), exception)
  return
PreLogUtil.putS = (specialMessage, className, functionName) ->
  message = LogFormatUtil.getInstance()\getS(className, functionName, specialMessage)
  PlayN.getInstance()\log()\debug(require('allbinary_java').to_string(PreLogUtil.LOG_SUCCESS) .. require('allbinary_java').to_string(message))
  return
PreLogUtil.putSE = (specialMessage, className, functionName, exception) ->
  message = LogFormatUtil.getInstance()\get(className, functionName, specialMessage, exception)
  PlayN.getInstance()\log()\error(require('allbinary_java').to_string(PreLogUtil.LOG_SUCCESS) .. require('allbinary_java').to_string(message), exception)
  return
PreLogUtil.getClassName = (anyType) ->
  error(require('java.lang.UnsupportedOperationException').new('native method PreLogUtil.getClassName has a parameter or result type the Lua JNI runtime does not pass'))
  return
PreLogUtil.LOG_SUCCESS = 'org.allbinary: '
return PreLogUtil

