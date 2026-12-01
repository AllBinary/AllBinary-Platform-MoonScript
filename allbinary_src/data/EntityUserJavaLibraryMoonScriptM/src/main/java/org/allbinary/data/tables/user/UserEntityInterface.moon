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
-- package org.allbinary.data.tables.user
UserEntityInterface = {}
package.loaded['org.allbinary.data.tables.user.UserEntityInterface'] = UserEntityInterface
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
BasicDataTableInterface = require('org.allbinary.data.tables.BasicDataTableInterface')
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
UserEntityInterface.__index = UserEntityInterface
UserEntityInterface.className = 'UserEntityInterface'
UserEntityInterface.javaClassName = 'org.allbinary.data.tables.user.UserEntityInterface'
setmetatable(UserEntityInterface, {__index: BasicDataTableInterface})
UserEntityInterface.java_interfaces = ->
  return {BasicDataTableInterface}
UserEntityInterface.getAdministrators = =>
  error('abstract method getAdministrators')
  return
UserEntityInterface.getStoreManagers = (storeFrontInterface) =>
  error('abstract method getStoreManagers')
  return
UserEntityInterface.getCustomers = =>
  error('abstract method getCustomers')
  return
UserEntityInterface.getUsersWithRole = (userRole) =>
  error('abstract method getUsersWithRole')
  return
UserEntityInterface.getUsers = (storeFrontInterface) =>
  error('abstract method getUsers')
  return
UserEntityInterface.getUser = (userName) =>
  error('abstract method getUser')
  return
UserEntityInterface.login = (userName, password) =>
  error('abstract method login')
  return
UserEntityInterface.deleteWhere = (key, value) =>
  error('abstract method deleteWhere')
  return
UserEntityInterface.insert = (values) =>
  error('abstract method insert')
  return
UserEntityInterface.update = (userName, updatedValues) =>
  error('abstract method update')
  return
return UserEntityInterface

