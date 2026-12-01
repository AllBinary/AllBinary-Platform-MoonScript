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
-- package org.allbinary.business.user.role
StoreRoleFactory = {}
package.loaded['org.allbinary.business.user.role.StoreRoleFactory'] = StoreRoleFactory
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicUserRoleFactory = java_lazy('org.allbinary.business.user.role.BasicUserRoleFactory')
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
StoreRoleFactory.__index = StoreRoleFactory
StoreRoleFactory.className = 'StoreRoleFactory'
StoreRoleFactory.javaClassName = 'org.allbinary.business.user.role.StoreRoleFactory'
StoreRoleFactory._init_fields = =>
  self.roles = BasicArrayListD.new()
  self.subscriberRoles = BasicArrayListD.new()
  self.wholesaleRoles = BasicArrayListD.new()
  return
StoreRoleFactory.getInstance = ->
  return StoreRoleFactory.instance_f
StoreRoleFactory._jinit = (self) ->
  StoreRoleFactory._init_fields(self)
  basicUserRoleFactory = BasicUserRoleFactory.getInstance()
  self.roles\add(basicUserRoleFactory.CUSTOMER)
  self.roles\add(basicUserRoleFactory.SUBSCRIBERCUSTOMER)
  self.roles\add(basicUserRoleFactory.WHOLESALECUSTOMER)
  self.subscriberRoles\add(basicUserRoleFactory.SUBSCRIBERCUSTOMER)
  self.wholesaleRoles\add(basicUserRoleFactory.WHOLESALECUSTOMER)
  return self
StoreRoleFactory.new = (...) ->
  self = setmetatable({}, StoreRoleFactory)
  StoreRoleFactory._jinit(self, ...)
  return self
StoreRoleFactory.getRoles = =>
  return self.roles
StoreRoleFactory.getSubscriberRoles = =>
  return self.subscriberRoles
StoreRoleFactory.getWholesaleRoles = =>
  return self.wholesaleRoles
StoreRoleFactory.instance_f = StoreRoleFactory.new()
return StoreRoleFactory

