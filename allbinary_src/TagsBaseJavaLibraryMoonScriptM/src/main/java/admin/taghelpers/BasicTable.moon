-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
-- package admin.taghelpers
BasicTable = {}
package.loaded['admin.taghelpers.BasicTable'] = BasicTable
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicTableInterface = require('admin.taghelpers.BasicTableInterface')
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
BasicTable.__index = BasicTable
BasicTable.className = 'BasicTable'
BasicTable.javaClassName = 'admin.taghelpers.BasicTable'
BasicTable.java_implements = ' BasicTableInterface '
BasicTable.java_interfaces = ->
  return {BasicTableInterface}
BasicTable._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  return
BasicTable._jinit = (self) ->
  BasicTable._init_fields(self)
  return self
BasicTable.new = ->
  return BasicTable._jinit(setmetatable({}, BasicTable))
BasicTable.drop = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
BasicTable.create = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
BasicTable.restore = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
BasicTable.backup = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
return BasicTable

