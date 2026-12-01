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
-- package org.allbinary.logic.communication.smtp.configuration.user
UserEmailConfigurationView = {}
package.loaded['org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView'] = UserEmailConfigurationView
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
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
UserEmailEventsConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData')
UserEmailEventsConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface')
UserEmailEventsConfigurationView = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
UserEmailConfiguration = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration')
UserEmailConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData')
UserEmailConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface')
UserEmailConfigurationMapping = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping')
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
UserEmailConfigurationView.__index = UserEmailConfigurationView
UserEmailConfigurationView.className = 'UserEmailConfigurationView'
UserEmailConfigurationView.javaClassName = 'org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView'
UserEmailConfigurationView.java_implements = ' DomNodeInterface '
UserEmailConfigurationView.java_interfaces = ->
  return {DomNodeInterface}
UserEmailConfigurationView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.userEmailConfigurationInterface == nil
    self.userEmailConfigurationInterface = nil
  return
UserEmailConfigurationView._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return UserEmailConfigurationView._new1(self, ...)
  error('No constructor of UserEmailConfigurationView takes ' .. count .. ' arguments')
  return
UserEmailConfigurationView.new = (...) ->
  self = setmetatable({}, UserEmailConfigurationView)
  UserEmailConfigurationView._jinit(self, ...)
  return self
UserEmailConfigurationView._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return UserEmailConfigurationView._new1_1(self, ...)
  return UserEmailConfigurationView._new1_2(self, ...)
UserEmailConfigurationView._new1_1 = (self, node) ->
  UserEmailConfigurationView._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    self.logUtil\putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
  self.userEmailConfigurationInterface = UserEmailConfiguration.new()
  childNodeList = node\getChildNodes()
  userEmailEventsConfigurationNode = DomSearchHelper.getNodeNoThrow(UserEmailEventsConfigurationData.NAME, childNodeList)
  userEmailEventsConfigurationView = UserEmailEventsConfigurationView.new(userEmailEventsConfigurationNode)
  self.userEmailConfigurationInterface\setUserEmailEventsConfigurationInterface(userEmailEventsConfigurationView\getUserEmailEventsConfigurationInterface())
  return self
UserEmailConfigurationView._new1_2 = (self, userEmailConfigurationInterface) ->
  UserEmailConfigurationView._init_fields(self)
  self.userEmailConfigurationInterface = userEmailConfigurationInterface
  return self
UserEmailConfigurationView.getEmailConfigurationInterface = =>
  return self.userEmailConfigurationInterface
UserEmailConfigurationView.toXmlNode = (document) =>
  emailConfigurationMapping = UserEmailConfigurationMapping.new(self.userEmailConfigurationInterface)
  hashMap = emailConfigurationMapping\toHashMap()
  node = ModDomHelper.createNameValueNodes(document, UserEmailConfigurationData.NAME, hashMap)
  userEmailConfigurationInterface = self\getEmailConfigurationInterface()
  userEmailEventsConfigurationInterface = userEmailConfigurationInterface\getUserEmailEventsConfigurationInterface()
  userEmailEventsConfigurationView = UserEmailEventsConfigurationView.new(userEmailEventsConfigurationInterface)
  node\appendChild(userEmailEventsConfigurationView\toXmlNode(document))
  return node
return UserEmailConfigurationView

