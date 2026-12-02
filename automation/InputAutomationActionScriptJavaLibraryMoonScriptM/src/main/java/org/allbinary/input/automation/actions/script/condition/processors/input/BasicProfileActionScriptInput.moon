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
-- package org.allbinary.input.automation.actions.script.condition.processors.input
BasicProfileActionScriptInput = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput'] = BasicProfileActionScriptInput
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
Iterator = java_lazy('java.util.Iterator')
Set = java_lazy('java.util.Set')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
BasicProfileActionScriptProcessor = require('org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor')
InputRobotFactory = java_lazy('org.allbinary.input.automation.robot.InputRobotFactory')
InputRobotInterface = java_lazy('org.allbinary.input.automation.robot.InputRobotInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
ProfileActionScriptInputInterface = require('org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface')
GenericProfileActionScriptInputData = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData')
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
BasicProfileActionScriptInput.__index = BasicProfileActionScriptInput
BasicProfileActionScriptInput.className = 'BasicProfileActionScriptInput'
BasicProfileActionScriptInput.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput'
setmetatable(BasicProfileActionScriptInput, {__index: BasicProfileActionScriptProcessor})
BasicProfileActionScriptInput.java_implements = ' ProfileActionScriptInputInterface '
BasicProfileActionScriptInput.java_interfaces = ->
  return {ProfileActionScriptInputInterface}
BasicProfileActionScriptInput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.inputRobotInterface == nil
    self.inputRobotInterface = nil
  if self.time == nil
    self.time = 0
  return
BasicProfileActionScriptInput._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return BasicProfileActionScriptInput._new2(self, ...)
  elseif count == 1
    return BasicProfileActionScriptInput._new1(self, ...)
  error('No constructor of BasicProfileActionScriptInput takes ' .. count .. ' arguments')
  return
BasicProfileActionScriptInput.new = (...) ->
  self = setmetatable({}, BasicProfileActionScriptInput)
  BasicProfileActionScriptInput._jinit(self, ...)
  return self
BasicProfileActionScriptInput._new2 = (self, label, node) ->
  java_super_init(BasicProfileActionScriptProcessor, self, label, node)
  BasicProfileActionScriptInput._init_fields(self)
  self.logUtil\putF(require('allbinary_java').to_string(self.commonStrings.START) .. require('allbinary_java').to_string(label), self, self.commonStrings.CONSTRUCTOR)
  actionNode = DomSearchHelper.getNode(GenericProfileActionScriptInputData.TYPE, node\getChildNodes())
  inputTypeString = DomNodeHelper.getTextNodeValue(actionNode)
  timeNode = DomSearchHelper.getNodeNoThrow(GenericProfileActionScriptInputData.DELAY, node\getChildNodes())
  if not rawequal(timeNode, nil)
    delayString = DomNodeHelper.getTextNodeValue(timeNode)
    self\setTime(require('allbinary_java').number_value(tostring(delayString), 'intValue'))
  else
    self\setTime(0)
  self\setInputRobotInterface(InputRobotFactory.getInstance()\get(inputTypeString))
  return self
BasicProfileActionScriptInput._new1 = (self, label) ->
  java_super_init(BasicProfileActionScriptProcessor, self, label)
  BasicProfileActionScriptInput._init_fields(self)
  self.logUtil\putF(require('allbinary_java').to_string(self.commonStrings.START) .. require('allbinary_java').to_string(label), self, self.commonStrings.CONSTRUCTOR)
  inputRobotFactory = InputRobotFactory.getInstance()
  hashtable = inputRobotFactory\get()
  set = hashtable\keySet()
  iterator = set\iterator()
  self\setInputRobotInterface(inputRobotFactory\get(iterator\next()))
  self\setTime(0)
  return self
BasicProfileActionScriptInput.getTime = =>
  return self.time
java_overload(BasicProfileActionScriptInput, 'getTime', 0)
BasicProfileActionScriptInput.setTime = (time) =>
  self.time = time
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BasicProfileActionScriptInput, 'setTime', 1, jm_fn_3)
BasicProfileActionScriptInput.BasicProfileActionScriptInput_toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(GenericProfileActionScriptInputData.TYPE, self\getInputRobotInterface()\getName())
  hashMap\put(GenericProfileActionScriptInputData.DELAY, tostring(self\getTime()))
  self.logUtil\putF(require('allbinary_java').to_string('HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'toHashMap()')
  return hashMap
java_overload(BasicProfileActionScriptInput, 'BasicProfileActionScriptInput_toHashMap', 0)
BasicProfileActionScriptInput.toXmlNode = (document) =>
  node = ModDomHelper.createNodeWithValueNodes(document, GenericProfileActionScriptInputData.NAME, self\BasicProfileActionScriptInput_toHashMap())
  return node
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(BasicProfileActionScriptInput, 'toXmlNode', 1, jm_fn_4)
BasicProfileActionScriptInput.setInputRobotInterface = (inputRobotInterface) =>
  self.inputRobotInterface = inputRobotInterface
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'InputRobotInterface'))
  java_overload(BasicProfileActionScriptInput, 'setInputRobotInterface', 1, jm_fn_5)
BasicProfileActionScriptInput.getInputRobotInterface = =>
  return self.inputRobotInterface
java_overload(BasicProfileActionScriptInput, 'getInputRobotInterface', 0)
BasicProfileActionScriptInput.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(BasicProfileActionScriptProcessor))
  stringBuffer\append(' Input Type: ')
  if not rawequal(self\getInputRobotInterface(), nil)
    stringBuffer\append(self\getInputRobotInterface()\getName())
  else
    stringBuffer\append(StringUtil.getInstance().NULL_STRING)
  stringBuffer\append(' Time: ')
  stringBuffer\appendlong(self\getTime())
  return tostring(stringBuffer)
java_overload(BasicProfileActionScriptInput, 'toString', 0)
BasicProfileActionScriptInput.__tostring = (self) ->
  return self\toString()
return BasicProfileActionScriptInput

