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
HttpData = {}
package.loaded['org.allbinary.logic.communication.http.HttpData'] = HttpData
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
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
HttpData.__index = HttpData
HttpData.className = 'HttpData'
HttpData.javaClassName = 'org.allbinary.logic.communication.http.HttpData'
HttpData._init_fields = =>
  if self.EQUALS == nil
    self.EQUALS = nil
  if self.PARAM_SEP == nil
    self.PARAM_SEP = nil
  if self.URL_PARAM_SEP == nil
    self.URL_PARAM_SEP = nil
  self.URL_LABEL = 'Url: '
  return
HttpData.getInstance = ->
  return HttpData.instance_f
HttpData._jinit = (self) ->
  HttpData._init_fields(self)
  commonSeps = CommonSeps.getInstance()
  self.EQUALS = commonSeps.EQUALS
  self.PARAM_SEP = commonSeps.AMPERSAND
  self.URL_PARAM_SEP = commonSeps.QUESTION
  return self
HttpData.new = (...) ->
  self = setmetatable({}, HttpData)
  HttpData._jinit(self, ...)
  return self
HttpData.instance_f = HttpData.new()
return HttpData

