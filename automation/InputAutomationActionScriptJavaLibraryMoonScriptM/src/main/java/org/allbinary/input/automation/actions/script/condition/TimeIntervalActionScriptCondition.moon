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
-- package org.allbinary.input.automation.actions.script.condition
TimeIntervalActionScriptCondition = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition'] = TimeIntervalActionScriptCondition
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
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
BasicProfileActionScriptCondition = require('org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition')
TimeIntervalActionScriptConditionInterface = require('org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionInterface')
TimeIntervalActionScriptConditionData = java_lazy('org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionData')
TimeIntervalActionScriptConditionJPanel = java_lazy('org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
TimeIntervalActionScriptCondition.__index = TimeIntervalActionScriptCondition
TimeIntervalActionScriptCondition.className = 'TimeIntervalActionScriptCondition'
TimeIntervalActionScriptCondition.javaClassName = 'org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition'
setmetatable(TimeIntervalActionScriptCondition, {__index: BasicProfileActionScriptCondition})
TimeIntervalActionScriptCondition.java_implements = ' TimeIntervalActionScriptConditionInterface '
TimeIntervalActionScriptCondition.java_interfaces = ->
  return {TimeIntervalActionScriptConditionInterface}
TimeIntervalActionScriptCondition._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.timeIntervalActionScriptConditionJPanel == nil
    self.timeIntervalActionScriptConditionJPanel = nil
  if self.timeHelper == nil
    self.timeHelper = nil
  return
TimeIntervalActionScriptCondition._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return TimeIntervalActionScriptCondition._new1(self, ...)
  elseif count == 0
    return TimeIntervalActionScriptCondition._new0(self, ...)
  error('No constructor of TimeIntervalActionScriptCondition takes ' .. count .. ' arguments')
  return
TimeIntervalActionScriptCondition.new = (...) ->
  self = setmetatable({}, TimeIntervalActionScriptCondition)
  TimeIntervalActionScriptCondition._jinit(self, ...)
  return self
TimeIntervalActionScriptCondition._new1 = (self, node) ->
  java_super_init(BasicProfileActionScriptCondition, self, TimeIntervalActionScriptCondition.NAME, node)
  TimeIntervalActionScriptCondition._init_fields(self)
  actionNode = DomSearchHelper.getNode(TimeIntervalActionScriptConditionData.NAME, node\getChildNodes())
  if not rawequal(actionNode, nil)
    nodeList = actionNode\getChildNodes()
    for index = 0, nodeList\getLength() - 1
      childNode = nodeList\item(index)
      if rawequal(childNode\getNodeName()\compareTo(TimeIntervalActionScriptConditionData.TIME), 0)
        interval = DomNodeHelper.getTextNodeValue(childNode)
        self\setTimeDelayHelper(TimeDelayHelper.new(tostring(interval)))
      else
        error(require('java.lang.Exception').new('Time Interval Action Script Condition Unknown Node'), 0)
  else
    error(require('java.lang.Exception').new('Time Interval Action Script Condition Node Null'), 0)
  self\init()
  return self
TimeIntervalActionScriptCondition._new0 = (self) ->
  java_super_init(BasicProfileActionScriptCondition, self, TimeIntervalActionScriptCondition.NAME)
  TimeIntervalActionScriptCondition._init_fields(self)
  self\setTimeDelayHelper(TimeDelayHelper.new(0))
  self\init()
  return self
TimeIntervalActionScriptCondition.init = =>
  self.timeIntervalActionScriptConditionJPanel = TimeIntervalActionScriptConditionJPanel.new(self)
  return
java_overload(TimeIntervalActionScriptCondition, 'init', 0)
TimeIntervalActionScriptCondition.showDialog = =>
  self.timeIntervalActionScriptConditionJPanel\getTimeIntervalActionJDialog()\setVisible(true)
  return
java_overload(TimeIntervalActionScriptCondition, 'showDialog', 0)
TimeIntervalActionScriptCondition.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(TimeIntervalActionScriptConditionData.TIME, tostring(self.timeHelper.delay))
  self.logUtil\putF(require('allbinary_java').to_string('HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'toHashMap()')
  return hashMap
java_overload(TimeIntervalActionScriptCondition, 'toHashMap', 0)
TimeIntervalActionScriptCondition.toXmlNode = (document) =>
  node = java_super(BasicProfileActionScriptCondition, 'toXmlNode', 1)(self, document)
  node\appendChild(ModDomHelper.createNodeWithValueNodes(document, TimeIntervalActionScriptConditionData.NAME, self\toHashMap()))
  return node
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(TimeIntervalActionScriptCondition, 'toXmlNode', 1, jm_fn_4)
TimeIntervalActionScriptCondition.log = =>
  self.logUtil\putF(require('allbinary_java').to_string('Time Interval: ') .. require('allbinary_java').to_string(self.timeHelper.delay), self, 'log')
  return
java_overload(TimeIntervalActionScriptCondition, 'log', 0)
TimeIntervalActionScriptCondition.getTimeDelayHelper = =>
  return self.timeHelper
java_overload(TimeIntervalActionScriptCondition, 'getTimeDelayHelper', 0)
TimeIntervalActionScriptCondition.setTimeDelayHelper = (timeHelper) =>
  self.timeHelper = timeHelper
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TimeDelayHelper'))
  java_overload(TimeIntervalActionScriptCondition, 'setTimeDelayHelper', 1, jm_fn_5)
TimeIntervalActionScriptCondition.shouldProcess = (frame) =>
  timeHelper = self\getTimeDelayHelper()
  if timeHelper\isTimeTNT()
    timeHelper\setStartTimeTNT()
    return java_super(BasicProfileActionScriptCondition, 'shouldProcess', 1)(self, frame)
  return false
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(TimeIntervalActionScriptCondition, 'shouldProcess', 1, jm_fn_6)
TimeIntervalActionScriptCondition.NAME = 'Time Interval'
return TimeIntervalActionScriptCondition

