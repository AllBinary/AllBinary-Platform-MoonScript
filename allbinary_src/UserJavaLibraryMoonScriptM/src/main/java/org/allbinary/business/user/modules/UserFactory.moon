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
-- package org.allbinary.business.user.modules
UserFactory = {}
package.loaded['org.allbinary.business.user.modules.UserFactory'] = UserFactory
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
HashMap = java_lazy('java.util.HashMap')
UserFactoryInterface = java_lazy('org.allbinary.business.user.UserFactoryInterface')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
User = java_lazy('org.allbinary.business.user.modules.User')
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
UserFactory.__index = UserFactory
UserFactory.className = 'UserFactory'
UserFactory.javaClassName = 'org.allbinary.business.user.modules.UserFactory'
UserFactory.java_implements = ' UserFactoryInterface '
UserFactory.java_interfaces = ->
  return {UserFactoryInterface}
UserFactory._jinit = (self) ->
  return self
UserFactory.new = (...) ->
  self = setmetatable({}, UserFactory)
  UserFactory._jinit(self, ...)
  return self
UserFactory.getInstance = (hashMap) =>
  return User.new(hashMap)
return UserFactory

