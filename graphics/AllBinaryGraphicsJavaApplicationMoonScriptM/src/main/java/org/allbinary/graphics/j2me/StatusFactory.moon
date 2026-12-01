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
-- package org.allbinary.graphics.j2me
StatusFactory = {}
package.loaded['org.allbinary.graphics.j2me.StatusFactory'] = StatusFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
MyFrame = java_lazy('org.allbinary.graphics.j2me.MyFrame')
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
StatusFactory.__index = StatusFactory
StatusFactory.className = 'StatusFactory'
StatusFactory.javaClassName = 'org.allbinary.graphics.j2me.StatusFactory'
StatusFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.SETSTATUS = 'setStatus'
  self.STATUS_LABEL = 'Status: '
  return
StatusFactory._jinit = (self) ->
  StatusFactory._init_fields(self)
  return self
StatusFactory.new = ->
  return StatusFactory._jinit(setmetatable({}, StatusFactory))
StatusFactory.getInstance = ->
  return StatusFactory.instance_f
StatusFactory.setStatusNoLog = (status) =>
  MyFrame.statusJLabel\setText(status)
  return
StatusFactory.setStatus = (status) =>
  self\setStatusNoLog(status)
  self.logUtil\putF(require('allbinary_java').to_string(self.STATUS_LABEL) .. require('allbinary_java').to_string(status), self, self.SETSTATUS)
  return
StatusFactory.instance_f = StatusFactory.new()
return StatusFactory

