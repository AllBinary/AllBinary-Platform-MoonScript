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
-- package org.allbinary.logic.communication.smtp.event.handler.factory
StoreAdminUserEmailEventHandlerSingletons = {}
package.loaded['org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons'] = StoreAdminUserEmailEventHandlerSingletons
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
UserEntityFactory = java_lazy('org.allbinary.data.tables.user.UserEntityFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
UserEmailEventNameData = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventNameData')
EmailEventHandlerUtil = java_lazy('org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil')
UserEmailEventHandler = java_lazy('org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
StoreAdminUserEmailEventHandlerSingletons.__index = StoreAdminUserEmailEventHandlerSingletons
StoreAdminUserEmailEventHandlerSingletons.className = 'StoreAdminUserEmailEventHandlerSingletons'
StoreAdminUserEmailEventHandlerSingletons.javaClassName = 'org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons'
StoreAdminUserEmailEventHandlerSingletons._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.userEmailEventHandlerHashMap = StdUtil.getInstance()\createHashMap()
  return
StoreAdminUserEmailEventHandlerSingletons.getInstance = ->
  return StoreAdminUserEmailEventHandlerSingletons.instance_f
StoreAdminUserEmailEventHandlerSingletons.getInstance__static = StoreAdminUserEmailEventHandlerSingletons.getInstance
StoreAdminUserEmailEventHandlerSingletons._jinit = (self) ->
  StoreAdminUserEmailEventHandlerSingletons._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  return self
StoreAdminUserEmailEventHandlerSingletons.new = (...) ->
  self = setmetatable({}, StoreAdminUserEmailEventHandlerSingletons)
  StoreAdminUserEmailEventHandlerSingletons._jinit(self, ...)
  return self
StoreAdminUserEmailEventHandlerSingletons.getInstance = (userEmailEventNameData, abeClientInformation, storeFrontInterface) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.GET_INSTANCE)
  userEmailEventHandler = self.userEmailEventHandlerHashMap\get(userEmailEventNameData)
  if rawequal(userEmailEventHandler, nil)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
      self.logUtil\putF('Creating New Named UserEmailEventHandler', self, self.commonStrings.GET_INSTANCE)
    userVector = UserEntityFactory.getInstance()\getStoreManagers(storeFrontInterface)
    newUserEmailEventHandler = EmailEventHandlerUtil.getInstance()\getEventHandler(abeClientInformation, userEmailEventNameData, userVector)
    self.userEmailEventHandlerHashMap\put(userEmailEventNameData, newUserEmailEventHandler)
    return newUserEmailEventHandler
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
      self.logUtil\putF('Returning existing UserEmailEventHandler', self, self.commonStrings.GET_INSTANCE)
    return userEmailEventHandler
  return
StoreAdminUserEmailEventHandlerSingletons.getInstance__instance = StoreAdminUserEmailEventHandlerSingletons.getInstance
StoreAdminUserEmailEventHandlerSingletons.getInstance = (...) ->
  if select('#', ...) == 0
    return StoreAdminUserEmailEventHandlerSingletons.getInstance__static()
  return StoreAdminUserEmailEventHandlerSingletons.getInstance__instance(...)
StoreAdminUserEmailEventHandlerSingletons.instance_f = StoreAdminUserEmailEventHandlerSingletons.new()
return StoreAdminUserEmailEventHandlerSingletons

