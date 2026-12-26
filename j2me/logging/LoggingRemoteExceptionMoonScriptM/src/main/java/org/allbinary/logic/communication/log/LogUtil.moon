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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
LogUtil.__index = LogUtil
LogUtil.className = 'LogUtil'
LogUtil.javaClassName = 'org.allbinary.logic.communication.log.LogUtil'
LogUtil._init_fields = =>
  self.MESSAGE_pLogUtil = 'message'
  self.isFirstException_pLogUtil = true
  self.timeDelayHelper_pLogUtil = TimeDelayHelper.new(200000)
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  self.stringBuffer_pLogUtil = StringMaker.new()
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
    if rawequal((require('allbinary_java').get_class(exception).javaClassName or require('allbinary_java').get_class(exception).className)\compareTo(XmlRpcException.javaClassName), 0)
      return
    if rawequal((require('allbinary_java').get_class(exception).javaClassName or require('allbinary_java').get_class(exception).className)\compareTo(IOException.javaClassName), 0)
      return
    if self.isFirstException_pLogUtil or self.timeDelayHelper_pLogUtil\isTimeTNT()
      className = CommonStrings.getInstance().EMPTY
      self.isFirstException_pLogUtil = false
      if (not rawequal(anyType, nil)) and (not rawequal((require('allbinary_java').get_class(anyType).javaClassName or require('allbinary_java').get_class(anyType).className), nil))
        className = tostring((require('allbinary_java').get_class(anyType).javaClassName or require('allbinary_java').get_class(anyType).className))
      message = LogFormatUtil.getInstance()\get(className, functionName, specialMessage, exception)
      jm_fn_4 = ->
        print('Eeeek')
        if rawequal(self.abeClientInformation, nil)
          error(require('java.lang.RuntimeException').new(), 0)
        hashtable = self.abeClientInformation\toHashtable()
        self.stringBuffer_pLogUtil\delete(0, self.stringBuffer_pLogUtil\length())
        self.stringBuffer_pLogUtil\append(message)
        self.stringBuffer_pLogUtil\append(CommonSeps.getInstance().SPACE)
        self.stringBuffer_pLogUtil\append(SpecialMessageUtil.getInstance()\get())
        hashtable\put(self.MESSAGE_pLogUtil, require('allbinary_java').to_string(self.stringBuffer_pLogUtil))
        XmlRpcRemoteLogClient.new(self.abeClientInformation)\get(hashtable)
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Throwable')
          try_ok = true
          e = try_error
          print('Exception')
          print(debug.traceback(tostring(e)))
      if not try_ok
        error(try_error, 0)
  return
LogUtil.instance_f = LogUtil.new()
return LogUtil

