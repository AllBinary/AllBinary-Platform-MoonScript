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
-- package org.allbinary.business.context.modules.storefronts
BasicStoreFrontFactory = {}
package.loaded['org.allbinary.business.context.modules.storefronts.BasicStoreFrontFactory'] = BasicStoreFrontFactory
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
BasicStoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface')
BasicStoreFrontsEntity = java_lazy('org.allbinary.business.context.modules.storefronts.BasicStoreFrontsEntity')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
BasicStoreFrontFactory.__index = BasicStoreFrontFactory
BasicStoreFrontFactory.className = 'BasicStoreFrontFactory'
BasicStoreFrontFactory.javaClassName = 'org.allbinary.business.context.modules.storefronts.BasicStoreFrontFactory'
BasicStoreFrontFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
BasicStoreFrontFactory.getInstance = ->
  return BasicStoreFrontFactory.instance_f
BasicStoreFrontFactory.getInstance__static = BasicStoreFrontFactory.getInstance
BasicStoreFrontFactory._jinit = (self) ->
  BasicStoreFrontFactory._init_fields(self)
  return self
BasicStoreFrontFactory.new = (...) ->
  self = setmetatable({}, BasicStoreFrontFactory)
  BasicStoreFrontFactory._jinit(self, ...)
  return self
BasicStoreFrontFactory.getInstance = (storeName) =>
  jm_fn_3 = ->
    storeFronts = BasicStoreFrontsEntity.new()
    do
      return '__jreturn', storeFronts\getStoreFrontInterface(storeName)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().FACTORYERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicStoreFrontFactory.getInstance__instance = BasicStoreFrontFactory.getInstance
BasicStoreFrontFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return BasicStoreFrontFactory.getInstance__static()
  return BasicStoreFrontFactory.getInstance__instance(...)
BasicStoreFrontFactory.instance_f = BasicStoreFrontFactory.new()
return BasicStoreFrontFactory

