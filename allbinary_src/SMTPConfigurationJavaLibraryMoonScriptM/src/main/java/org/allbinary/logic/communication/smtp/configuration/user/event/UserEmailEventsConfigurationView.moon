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
-- package org.allbinary.logic.communication.smtp.configuration.user.event
UserEmailEventsConfigurationView = {}
package.loaded['org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView'] = UserEmailEventsConfigurationView
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
UserEmailEventConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData')
UserEmailEventConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationInterface')
UserEmailEventConfigurationView = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView')
UserEmailEventsConfiguration = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration')
UserEmailEventsConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData')
UserEmailEventsConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface')
UserEmailEventsConfigurationMapping = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping')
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
UserEmailEventsConfigurationView.__index = UserEmailEventsConfigurationView
UserEmailEventsConfigurationView.className = 'UserEmailEventsConfigurationView'
UserEmailEventsConfigurationView.javaClassName = 'org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView'
UserEmailEventsConfigurationView.java_implements = ' DomNodeInterface '
UserEmailEventsConfigurationView.java_interfaces = ->
  return {DomNodeInterface}
UserEmailEventsConfigurationView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.userEmailEventsConfigurationInterface_pUserEmailEventsConfigurationView == nil
    self.userEmailEventsConfigurationInterface_pUserEmailEventsConfigurationView = nil
  return
UserEmailEventsConfigurationView._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return UserEmailEventsConfigurationView._new1(self, ...)
  error('No constructor of UserEmailEventsConfigurationView takes ' .. count .. ' arguments')
  return
UserEmailEventsConfigurationView.new = (...) ->
  self = setmetatable({}, UserEmailEventsConfigurationView)
  UserEmailEventsConfigurationView._jinit(self, ...)
  return self
UserEmailEventsConfigurationView._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return UserEmailEventsConfigurationView._new1_1(self, ...)
  return UserEmailEventsConfigurationView._new1_2(self, ...)
UserEmailEventsConfigurationView._new1_1 = (self, node) ->
  UserEmailEventsConfigurationView._init_fields(self)
  self.userEmailEventsConfigurationInterface_pUserEmailEventsConfigurationView = UserEmailEventsConfiguration.new()
  childNodeList = node\getChildNodes()
  emailEventConfigurationNodeVector = DomSearchHelper.getAllNodesNoThrow(UserEmailEventConfigurationData.NAME, childNodeList)
  size = emailEventConfigurationNodeVector\size()
  for index = 0, size - 1
    userEmailConfigurationNode = emailEventConfigurationNodeVector\get(index)
    userEmailEventConfigurationView = UserEmailEventConfigurationView.new(userEmailConfigurationNode)
    self.userEmailEventsConfigurationInterface_pUserEmailEventsConfigurationView\addUserEmailEventConfiguration(userEmailEventConfigurationView\getUserEmailEventConfigurationInterface())
  return self
UserEmailEventsConfigurationView._new1_2 = (self, userEmailEventsConfigurationInterface) ->
  UserEmailEventsConfigurationView._init_fields(self)
  self.userEmailEventsConfigurationInterface_pUserEmailEventsConfigurationView = userEmailEventsConfigurationInterface
  return self
UserEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface = =>
  return self.userEmailEventsConfigurationInterface_pUserEmailEventsConfigurationView
UserEmailEventsConfigurationView.toXmlNode = (document) =>
  userEmailConfigurationMapping = UserEmailEventsConfigurationMapping.new(self.userEmailEventsConfigurationInterface_pUserEmailEventsConfigurationView)
  node = document\createElement(UserEmailEventsConfigurationData.NAME)
  emailEventHashMap = self\getUserEmailEventsConfigurationInterface()\getEventConfigurationHashMap()
  set = emailEventHashMap\keySet()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    self.logUtil\putF('Number Of Email Events Specified in file: ' .. require('allbinary_java').to_string(set\size()), self, self.commonStrings.CONSTRUCTOR)
  eventNameArray = set\toArray()
  size = (eventNameArray.n or (#eventNameArray))
  for index = 0, size - 1
    eventName = eventNameArray[index + 1]
    userEmailEventsConfigurationInterface = emailEventHashMap\get(eventName)
    userEmailEventConfigurationView = UserEmailEventConfigurationView.new(userEmailEventsConfigurationInterface)
    node\appendChild(userEmailEventConfigurationView\toXmlNode(document))
  return node
return UserEmailEventsConfigurationView

