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
-- package org.allbinary.logic.communication.http
AcceptableResponseGenerator = {}
package.loaded['org.allbinary.logic.communication.http.AcceptableResponseGenerator'] = AcceptableResponseGenerator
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AcceptableResponseUtil = java_lazy('org.allbinary.logic.communication.http.AcceptableResponseUtil')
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
AcceptableResponseGenerator.__index = AcceptableResponseGenerator
AcceptableResponseGenerator.className = 'AcceptableResponseGenerator'
AcceptableResponseGenerator.javaClassName = 'org.allbinary.logic.communication.http.AcceptableResponseGenerator'
AcceptableResponseGenerator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
AcceptableResponseGenerator.getInstance = ->
  return AcceptableResponseGenerator.instance_f
AcceptableResponseGenerator._jinit = (self) ->
  AcceptableResponseGenerator._init_fields(self)
  return self
AcceptableResponseGenerator.new = (...) ->
  self = setmetatable({}, AcceptableResponseGenerator)
  AcceptableResponseGenerator._jinit(self, ...)
  return self
AcceptableResponseGenerator.get = (httpServletRequest) =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    acceptableResponseUtil = AcceptableResponseUtil.getInstance()
    acceptable = httpServletRequest\getHeader('accept')
    result = acceptableResponseUtil\getTagName(0)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTP)
      self.logUtil\putF(require('allbinary_java').to_string('Request Type: ') .. require('allbinary_java').to_string(acceptable), self, commonStrings.GET)
    if not rawequal(acceptable, nil)
      size = acceptableResponseUtil\size()
      for index = 0, size - 1
        if rawequal(((acceptable < acceptableResponseUtil\get(index) and (-1)) or (acceptable > acceptableResponseUtil\get(index) and 1) or 0), 0)
          result = acceptableResponseUtil\getTagName(index)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTP)
      self.logUtil\putF(require('allbinary_java').to_string('Response Type: ') .. require('allbinary_java').to_string(result), self, commonStrings.GET)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPERROR)
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AcceptableResponseGenerator.instance_f = AcceptableResponseGenerator.new()
return AcceptableResponseGenerator

