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
-- package org.allbinary.logic.communication.http.request.session
WeblisketSessionInterface = {}
package.loaded['org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface'] = WeblisketSessionInterface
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
OrderInterface = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderInterface')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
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
WeblisketSessionInterface.__index = WeblisketSessionInterface
WeblisketSessionInterface.className = 'WeblisketSessionInterface'
WeblisketSessionInterface.javaClassName = 'org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface'
WeblisketSessionInterface.clear = =>
  error('abstract method clear')
  return
WeblisketSessionInterface.getAttempts = =>
  error('abstract method getAttempts')
  return
WeblisketSessionInterface.getAuthentication = =>
  error('abstract method getAuthentication')
  return
WeblisketSessionInterface.getCreationTime = =>
  error('abstract method getCreationTime')
  return
WeblisketSessionInterface.getId = =>
  error('abstract method getId')
  return
WeblisketSessionInterface.getLastAccessedTime = =>
  error('abstract method getLastAccessedTime')
  return
WeblisketSessionInterface.getOrder = =>
  error('abstract method getOrder')
  return
WeblisketSessionInterface.getPassword = =>
  error('abstract method getPassword')
  return
WeblisketSessionInterface.getPaymentMethod = =>
  error('abstract method getPaymentMethod')
  return
WeblisketSessionInterface.getRole = =>
  error('abstract method getRole')
  return
WeblisketSessionInterface.getStoreName = =>
  error('abstract method getStoreName')
  return
WeblisketSessionInterface.getTimeout = =>
  error('abstract method getTimeout')
  return
WeblisketSessionInterface.getUserName = =>
  error('abstract method getUserName')
  return
WeblisketSessionInterface.getWebAppPath = =>
  error('abstract method getWebAppPath')
  return
WeblisketSessionInterface.removeBasket = =>
  error('abstract method removeBasket')
  return
WeblisketSessionInterface.setAttempts = (value) =>
  error('abstract method setAttempts')
  return
WeblisketSessionInterface.setAuthenticated_j0 = =>
  error('abstract method setAuthenticated')
  return
WeblisketSessionInterface.setAuthenticated_j1 = (value) =>
  error('abstract method setAuthenticated')
  return
WeblisketSessionInterface.setAuthenticated = (...) =>
  count = select('#', ...)
  if count == 0
    return self\setAuthenticated_j0(...)
  if count == 1
    return self\setAuthenticated_j1(...)
  error('No method setAuthenticated takes ' .. count .. ' arguments')
  return
WeblisketSessionInterface.setAuthenticated__jdispatcher = WeblisketSessionInterface.setAuthenticated
WeblisketSessionInterface.setPassword = (password) =>
  error('abstract method setPassword')
  return
WeblisketSessionInterface.setPaymentMethod = (value) =>
  error('abstract method setPaymentMethod')
  return
WeblisketSessionInterface.setRole = (aRole) =>
  error('abstract method setRole')
  return
WeblisketSessionInterface.setStoreName = (value) =>
  error('abstract method setStoreName')
  return
WeblisketSessionInterface.setTimeout = (value) =>
  error('abstract method setTimeout')
  return
WeblisketSessionInterface.setUserName = (userName) =>
  error('abstract method setUserName')
  return
return WeblisketSessionInterface

