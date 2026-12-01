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
-- package org.allbinary.business.user
CreateUserFactory = {}
package.loaded['org.allbinary.business.user.CreateUserFactory'] = CreateUserFactory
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
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
UserRoleB = java_lazy('org.allbinary.business.user.role.UserRoleB')
UserRoleData = java_lazy('org.allbinary.business.user.role.UserRoleData')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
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
CreateUserFactory.__index = CreateUserFactory
CreateUserFactory.className = 'CreateUserFactory'
CreateUserFactory.javaClassName = 'org.allbinary.business.user.CreateUserFactory'
CreateUserFactory._jinit = (self) ->
  return self
CreateUserFactory.new = (...) ->
  self = setmetatable({}, CreateUserFactory)
  CreateUserFactory._jinit(self, ...)
  return self
CreateUserFactory.getInstance = (hashMap) ->
  if not rawequal(hashMap, nil)
    roleString = hashMap\get(tostring(UserRoleData.NAME))
    if not (StringValidationUtil.getInstance()\isEmpty(roleString))
      role = UserRoleB.getRole(roleString)
      return role\getUserFactory()\getInstance(hashMap)
    else
      error(require('java.lang.Exception').new('No Role Specified'), 0)
  else
    error(require('java.lang.Exception').new('Null HashMap'), 0)
  return
return CreateUserFactory

