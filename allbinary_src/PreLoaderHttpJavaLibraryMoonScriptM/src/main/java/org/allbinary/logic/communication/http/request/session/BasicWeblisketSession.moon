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
BasicWeblisketSession = {}
package.loaded['org.allbinary.logic.communication.http.request.session.BasicWeblisketSession'] = BasicWeblisketSession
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
HttpSession = java_lazy('javax.servlet.http.HttpSession')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
UserData = java_lazy('org.allbinary.business.user.UserData')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
BasicUserRole = java_lazy('org.allbinary.business.user.role.BasicUserRole')
BasicUserRoleData = java_lazy('org.allbinary.business.user.role.BasicUserRoleData')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
WeblisketSessionData = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionData')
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
BasicWeblisketSession.__index = BasicWeblisketSession
BasicWeblisketSession.className = 'BasicWeblisketSession'
BasicWeblisketSession.javaClassName = 'org.allbinary.logic.communication.http.request.session.BasicWeblisketSession'
BasicWeblisketSession._init_fields = =>
  if self.session == nil
    self.session = nil
  if self.pageContext == nil
    self.pageContext = nil
  return
BasicWeblisketSession._jinit = (self, pageContext) ->
  BasicWeblisketSession._init_fields(self)
  self.pageContext = pageContext
  request = pageContext\getRequest()
  self.session = request\getSession(true)
  return self
BasicWeblisketSession.new = (...) ->
  self = setmetatable({}, BasicWeblisketSession)
  BasicWeblisketSession._jinit(self, ...)
  return self
BasicWeblisketSession.setRole = (aRole) =>
  self.session\setAttribute(tostring(BasicUserRoleData.NAME), aRole)
  return
BasicWeblisketSession.getRole = =>
  return self.session\getAttribute(tostring(BasicUserRoleData.NAME))
BasicWeblisketSession.setPassword = (password) =>
  self.session\setAttribute(UserData.PASSWORD, password)
  return
BasicWeblisketSession.setUserName = (userName) =>
  self.session\setAttribute(UserData.USERNAME, userName)
  return
BasicWeblisketSession.setPaymentMethod = (value) =>
  self.session\setAttribute(tostring(PaymentGatewayData.NAME), value)
  return
BasicWeblisketSession.setAuthenticated_j0 = =>
  self.session\setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().TRUE_STRING)
  return
BasicWeblisketSession.setAttempts = (value) =>
  self.session\setAttribute(WeblisketSessionData.ATTEMPTS, value)
  return
BasicWeblisketSession.setTimeout = (value) =>
  self.session\setAttribute(WeblisketSessionData.TIMEOUT, value)
  return
BasicWeblisketSession.setStoreName = (value) =>
  self.session\setAttribute(StoreFrontData.getInstance().NAME, value)
  return
BasicWeblisketSession.getWebAppPath = =>
  return self.session\getAttribute(GLOBALS2.WEBAPPPATH)
BasicWeblisketSession.getUserName = =>
  return self.session\getAttribute(UserData.USERNAME)
BasicWeblisketSession.getPassword = =>
  return self.session\getAttribute(UserData.PASSWORD)
BasicWeblisketSession.getPaymentMethod = =>
  return self.session\getAttribute(tostring(PaymentGatewayData.NAME))
BasicWeblisketSession.getAuthentication = =>
  return self.session\getAttribute(WeblisketSessionData.AUTHENTICATED)
BasicWeblisketSession.getAttempts = =>
  return self.session\getAttribute(WeblisketSessionData.ATTEMPTS)
BasicWeblisketSession.getTimeout = =>
  return self.session\getAttribute(WeblisketSessionData.TIMEOUT)
BasicWeblisketSession.getStoreName = =>
  return self.session\getAttribute(StoreFrontData.getInstance().NAME)
BasicWeblisketSession.setAuthenticated_j1 = (value) =>
  self.session\setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().FALSE_STRING)
  return
BasicWeblisketSession.setAuthenticated = (...) =>
  count = select('#', ...)
  if count == 0
    return self\setAuthenticated_j0(...)
  if count == 1
    return self\setAuthenticated_j1(...)
  error('No method setAuthenticated takes ' .. count .. ' arguments')
  return
BasicWeblisketSession.setAuthenticated__jdispatcher = BasicWeblisketSession.setAuthenticated
BasicWeblisketSession.clear = =>
  self.session\removeAttribute(WeblisketSessionData.AUTHENTICATED)
  self.session\removeAttribute(WeblisketSessionData.TIMEOUT)
  self.session\removeAttribute(tostring(BasicUserRoleData.NAME))
  self.session\removeAttribute(UserData.USERNAME)
  return
BasicWeblisketSession.getCreationTime = =>
  return self.session\getCreationTime()
BasicWeblisketSession.getLastAccessedTime = =>
  lastAccessedTime = self.session\getLastAccessedTime()
  return lastAccessedTime
return BasicWeblisketSession

