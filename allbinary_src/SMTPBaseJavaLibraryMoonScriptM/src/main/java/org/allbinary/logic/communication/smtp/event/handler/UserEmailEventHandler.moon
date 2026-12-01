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
-- package org.allbinary.logic.communication.smtp.event.handler
UserEmailEventHandler = {}
package.loaded['org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler'] = UserEmailEventHandler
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
EmailEvent = java_lazy('org.allbinary.logic.communication.smtp.event.EmailEvent')
UserEmailEventListenerInterface = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface')
UserEmailEventNameData = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventNameData')
EmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.EmailInfo')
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
UserEmailEventHandler.__index = UserEmailEventHandler
UserEmailEventHandler.className = 'UserEmailEventHandler'
UserEmailEventHandler.javaClassName = 'org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler'
UserEmailEventHandler._init_fields = =>
  if self.emailVector == nil
    self.emailVector = nil
  if self.emailInfo == nil
    self.emailInfo = nil
  if self.userEmailEventNameData == nil
    self.userEmailEventNameData = nil
  return
UserEmailEventHandler._jinit = (self) ->
  UserEmailEventHandler._init_fields(self)
  self.emailVector = BasicArrayListD.new()
  return self
UserEmailEventHandler.new = (...) ->
  self = setmetatable({}, UserEmailEventHandler)
  UserEmailEventHandler._jinit(self, ...)
  return self
UserEmailEventHandler.receiveEmailInfo = (userEmailEventNameData, emailInfo) =>
  self.userEmailEventNameData = userEmailEventNameData
  self.emailInfo = emailInfo
  self\fireEmailEvent()
  return
UserEmailEventHandler.addListener_j1_1 = (vector) =>
  size = vector\size()
  for index = 0, size - 1
    userEmailEventListenerInterface = vector\get(index)
    self\addListener(userEmailEventListenerInterface)
  return
UserEmailEventHandler.addListener_j1_2 = (emailEventListenerInterface) =>
  self.emailVector\add(emailEventListenerInterface)
  return
UserEmailEventHandler.addListener = (...) =>
  count = select('#', ...)
  if count == 1
    return self\addListener_j1(...)
  error('No method addListener takes ' .. count .. ' arguments')
  return
UserEmailEventHandler.addListener__jdispatcher = UserEmailEventHandler.addListener
UserEmailEventHandler.addListener_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
    return UserEmailEventHandler.addListener_j1_1(self, ...)
  return UserEmailEventHandler.addListener_j1_2(self, ...)
UserEmailEventHandler.removeListener = (emailEventListenerInterface) =>
  self.emailVector\remove(emailEventListenerInterface)
  return
UserEmailEventHandler.fireEmailEvent = =>
  emailEvent = EmailEvent.new(self, self.userEmailEventNameData, self.emailInfo, 0)
  size = self.emailVector\size()
  for index = 0, size - 1
    emailEventListenerInterface = self.emailVector\get(index)
    emailEventListenerInterface\onEmailSendRequest(emailEvent)
  return
return UserEmailEventHandler

