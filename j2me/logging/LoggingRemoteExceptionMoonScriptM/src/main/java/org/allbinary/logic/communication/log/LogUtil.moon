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
LogUtil = {}
package.loaded['org.allbinary.logic.communication.log.LogUtil'] = LogUtil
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
IOException = java_lazy('java.io.IOException')
XmlRpcException = java_lazy('org.apache.xmlrpc.XmlRpcException')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
SpecialMessageUtil = java_lazy('org.allbinary.canvas.SpecialMessageUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
Log = java_lazy('org.allbinary.logic.communication.log.Log')
LogFormatUtil = java_lazy('org.allbinary.logic.communication.log.LogFormatUtil')
XmlRpcRemoteLogClient = java_lazy('org.allbinary.logic.communication.log.XmlRpcRemoteLogClient')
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
LogUtil.__index = LogUtil
LogUtil.className = 'LogUtil'
LogUtil.javaClassName = 'org.allbinary.logic.communication.log.LogUtil'
LogUtil._init_fields = =>
  self.MESSAGE = 'message'
  self.isFirstException = true
  self.timeDelayHelper = TimeDelayHelper.new(200000)
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  self.stringBuffer = StringMaker.new()
  return
LogUtil.getInstance = ->
  return LogUtil.instance_f
LogUtil._jinit = (self) ->
  LogUtil._init_fields(self)
  return self
LogUtil.new = (...) ->
  self = setmetatable({}, LogUtil)
  LogUtil._jinit(self, ...)
  return self
LogUtil.putL = (log) =>
  if rawequal(log, nil)
    return
  specialMessage = log\getSpecialMessage()
  anyType = log\getObject()
  functionName = log\getFunctionName()
  exception = log\getThrowable()
  self\put(specialMessage, anyType, functionName, exception)
  return
LogUtil.putF = (specialMessage, anyType, functionName) =>
  return
LogUtil.putFS = (specialMessage, className, functionName) =>
  return
LogUtil.put = (specialMessage, anyType, functionName, exception) =>
  if not rawequal(exception, nil)
    if rawequal((getmetatable(exception).javaClassName or getmetatable(exception).className)\compareTo(XmlRpcException.javaClassName), 0)
      return
    if rawequal((getmetatable(exception).javaClassName or getmetatable(exception).className)\compareTo(IOException.javaClassName), 0)
      return
    if self.isFirstException or self.timeDelayHelper\isTimeTNT()
      className = CommonStrings.getInstance().EMPTY
      self.isFirstException = false
      if (not rawequal(anyType, nil)) and (not rawequal((getmetatable(anyType).javaClassName or getmetatable(anyType).className), nil))
        className = tostring((getmetatable(anyType).javaClassName or getmetatable(anyType).className))
      message = LogFormatUtil.getInstance()\get(className, functionName, specialMessage, exception)
      jm_fn_4 = ->
        print('Eeeek')
        if rawequal(self.abeClientInformation, nil)
          error(require('java.lang.RuntimeException').new(), 0)
        hashtable = self.abeClientInformation\toHashtable()
        self.stringBuffer\delete(0, self.stringBuffer\length())
        self.stringBuffer\append(message)
        self.stringBuffer\append(CommonSeps.getInstance().SPACE)
        self.stringBuffer\append(SpecialMessageUtil.getInstance()\get())
        hashtable\put(self.MESSAGE, tostring(self.stringBuffer))
        XmlRpcRemoteLogClient.new(self.abeClientInformation)\get(hashtable)
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        print('Exception')
        print(debug.traceback(tostring(e)))
  return
LogUtil.instance_f = LogUtil.new()
return LogUtil

