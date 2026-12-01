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
-- package org.allbinary.game.layer.resources
BasicGameResources = {}
package.loaded['org.allbinary.game.layer.resources.BasicGameResources'] = BasicGameResources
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
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GameGraphicsResourceUtil = java_lazy('org.allbinary.game.layer.resources.GameGraphicsResourceUtil')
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
BasicGameResources.__index = BasicGameResources
BasicGameResources.className = 'BasicGameResources'
BasicGameResources.javaClassName = 'org.allbinary.game.layer.resources.BasicGameResources'
BasicGameResources._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.RESOURCE = StringUtil.getInstance().EMPTY_STRING
  self.RESOURCE_DESTROY = StringUtil.getInstance().EMPTY_STRING
  return
BasicGameResources._jinit = (self) ->
  BasicGameResources._init_fields(self)
  return self
BasicGameResources.new = (...) ->
  self = setmetatable({}, BasicGameResources)
  BasicGameResources._jinit(self, ...)
  return self
BasicGameResources.init = (ROOT, SIZE) =>
  jm_fn_4 = ->
    scale = require('allbinary_java').number_value(GameConfigurationCentral.getInstance().SCALE\getValue(), 'intValue')
    if scale > 1 and scale - 1 < (SIZE.n or (#SIZE))
      self\append(ROOT, SIZE[scale - 1 + 1])
    else
      error(require('java.lang.Exception').new(tostring(StringMaker.new()\append('Invalid Value: ')\appendint(scale))), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.INIT, e)
  return
BasicGameResources.append = (ROOT, sizeString) =>
  DESTROY = '_destroy'
  string_ = self\getString()
  BasicGameResources.stringBuffer\delete(0, BasicGameResources.stringBuffer\length())
  BasicGameResources.stringBuffer\append(ROOT)
  BasicGameResources.stringBuffer\append(string_)
  BasicGameResources.stringBuffer\append(sizeString)
  self.RESOURCE = tostring(BasicGameResources.stringBuffer)
  BasicGameResources.stringBuffer\delete(0, BasicGameResources.stringBuffer\length())
  BasicGameResources.stringBuffer\append(ROOT)
  BasicGameResources.stringBuffer\append(DESTROY)
  BasicGameResources.stringBuffer\append(string_)
  BasicGameResources.stringBuffer\append(sizeString)
  self.RESOURCE_DESTROY = tostring(BasicGameResources.stringBuffer)
  return
BasicGameResources.getString = =>
  return GameGraphicsResourceUtil.getInstance()\getName()
BasicGameResources.stringBuffer = StringMaker.new()
return BasicGameResources

