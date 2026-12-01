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
-- package views
ValidationOnlyTempUtil = {}
package.loaded['views.ValidationOnlyTempUtil'] = ValidationOnlyTempUtil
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
ValidationComponentInterface = java_lazy('org.allbinary.logic.control.validate.ValidationComponentInterface')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
ValidationOnlyTempUtil.__index = ValidationOnlyTempUtil
ValidationOnlyTempUtil.className = 'ValidationOnlyTempUtil'
ValidationOnlyTempUtil.javaClassName = 'views.ValidationOnlyTempUtil'
ValidationOnlyTempUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
ValidationOnlyTempUtil.getInstance = ->
  return ValidationOnlyTempUtil.instance_f
ValidationOnlyTempUtil._jinit = (self) ->
  ValidationOnlyTempUtil._init_fields(self)
  return self
ValidationOnlyTempUtil.new = (...) ->
  self = setmetatable({}, ValidationOnlyTempUtil)
  ValidationOnlyTempUtil._jinit(self, ...)
  return self
ValidationOnlyTempUtil.view = (validationComponentInterface) =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('View Name: ') .. require('allbinary_java').to_string(validationComponentInterface\getTransformInfoInterface()\getName()), self, 'view()')
    do
      return '__jreturn', StringUtil.getInstance().EMPTY_STRING
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put(commonStrings.EXCEPTION, self, 'view()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ValidationOnlyTempUtil.instance_f = ValidationOnlyTempUtil.new()
return ValidationOnlyTempUtil

