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
KeyboardActionScriptInput = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput'] = KeyboardActionScriptInput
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
KeyEvent = java_lazy('java.awt.event.KeyEvent')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
KeySingletonFactory = java_lazy('org.allbinary.input.KeySingletonFactory')
KeyUtil = java_lazy('org.allbinary.input.KeyUtil')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
BasicProfileActionScriptInput = require('org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput')
KeyboardActionScriptInputInterface = require('org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface')
KeyboardActionScriptInputData = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData')
KeyboardActionScriptInputJPanel = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel')
KeyboardInputAutomationProcessor = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
KeyboardActionScriptInput.__index = KeyboardActionScriptInput
KeyboardActionScriptInput.className = 'KeyboardActionScriptInput'
KeyboardActionScriptInput.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput'
setmetatable(KeyboardActionScriptInput, {__index: BasicProfileActionScriptInput})
KeyboardActionScriptInput.java_implements = ' KeyboardActionScriptInputInterface '
KeyboardActionScriptInput.java_interfaces = ->
  return {KeyboardActionScriptInputInterface}
KeyboardActionScriptInput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.keyArray = {KeySingletonFactory.getInstance(48)}
  if self.keyboardActionScriptInputJPanel == nil
    self.keyboardActionScriptInputJPanel = nil
  if self.press == nil
    self.press = false
  if self.release == nil
    self.release = false
  if self.delayBetweenKeys == nil
    self.delayBetweenKeys = 0
  return
KeyboardActionScriptInput._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return KeyboardActionScriptInput._new1(self, ...)
  elseif count == 0
    return KeyboardActionScriptInput._new0(self, ...)
  error('No constructor of KeyboardActionScriptInput takes ' .. count .. ' arguments')
  return
KeyboardActionScriptInput.new = (...) ->
  self = setmetatable({}, KeyboardActionScriptInput)
  KeyboardActionScriptInput._jinit(self, ...)
  return self
KeyboardActionScriptInput._new1 = (self, node) ->
  java_super_init(BasicProfileActionScriptInput, self, KeyboardActionScriptInput.NAME, node)
  KeyboardActionScriptInput._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  actionNode = DomSearchHelper.getNode(KeyboardActionScriptInputData.NAME, node\getChildNodes())
  if not rawequal(actionNode, nil)
    nodeList = actionNode\getChildNodes()
    vector = BasicArrayListD.new()
    for index = 0, nodeList\getLength() - 1
      childNode = nodeList\item(index)
      if childNode\getNodeName()\startsWith(KeyboardActionScriptInputData.KEY)
        keyString = DomNodeHelper.getTextNodeValue(childNode)
        vector\add(tostring(keyString))
      elseif rawequal(childNode\getNodeName()\compareTo(KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS), 0)
        time = DomNodeHelper.getTextNodeValue(childNode)
        self\setDelayBetweenKeys(require('allbinary_java').number_value(tostring(time), 'intValue'))
      elseif rawequal(childNode\getNodeName()\compareTo(KeyboardActionScriptInputData.PRESS), 0)
        value = DomNodeHelper.getTextNodeValue(childNode)
        self\setPress(tostring(value))
      elseif rawequal(childNode\getNodeName()\compareTo(KeyboardActionScriptInputData.RELEASE), 0)
        value = DomNodeHelper.getTextNodeValue(childNode)
        self\setRelease(tostring(value))
      else
        error(require('java.lang.Exception').new('Action Script Input Unknown Node'), 0)
    self\setKeyArray(vector\toArrayType(java_new_array(nil, vector\size())))
  else
    error(require('java.lang.Exception').new('Action Script Input Node Null'), 0)
  self\setAllowsChildren(false)
  if (not (self\isPress())) and (not (self\isRelease()))
    self\setNormal()
  self.keyboardActionScriptInputJPanel = KeyboardActionScriptInputJPanel.new(self)
  return self
KeyboardActionScriptInput._new0 = (self) ->
  java_super_init(BasicProfileActionScriptInput, self, KeyboardActionScriptInput.NAME)
  KeyboardActionScriptInput._init_fields(self)
  if (not (self\isPress())) and (not (self\isRelease()))
    self\setNormal()
  self\setAllowsChildren(false)
  self\setTime(120)
  self.keyboardActionScriptInputJPanel = KeyboardActionScriptInputJPanel.new(self)
  return self
KeyboardActionScriptInput.getDelayBetweenKeys = =>
  return self.delayBetweenKeys
java_overload(KeyboardActionScriptInput, 'getDelayBetweenKeys', 0)
KeyboardActionScriptInput.setDelayBetweenKeys = (delayBetweenKeys) =>
  self.delayBetweenKeys = delayBetweenKeys
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(KeyboardActionScriptInput, 'setDelayBetweenKeys', 1, jm_fn_4)
KeyboardActionScriptInput.isPress = =>
  return self.press
java_overload(KeyboardActionScriptInput, 'isPress', 0)
KeyboardActionScriptInput.setPress = (press) =>
  self.press = press
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(KeyboardActionScriptInput, 'setPress', 1, jm_fn_5)
KeyboardActionScriptInput.isRelease = =>
  return self.release
java_overload(KeyboardActionScriptInput, 'isRelease', 0)
KeyboardActionScriptInput.setRelease = (release) =>
  self.release = release
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(KeyboardActionScriptInput, 'setRelease', 1, jm_fn_6)
KeyboardActionScriptInput.isNormal = =>
  return self\isRelease() and self\isPress()
java_overload(KeyboardActionScriptInput, 'isNormal', 0)
KeyboardActionScriptInput.setNormal = =>
  self\setPress(true)
  self\setRelease(true)
  return
java_overload(KeyboardActionScriptInput, 'setNormal', 0)
KeyboardActionScriptInput.getKeyArray = =>
  return self.keyArray
java_overload(KeyboardActionScriptInput, 'getKeyArray', 0)
KeyboardActionScriptInput.setKeyArray = (keyArray) =>
  if not rawequal(keyArray, nil)
    self.logUtil\putF(CommonLabels.getInstance().START + (keyArray.n or (#keyArray)), self, 'setKeyArray')
  self.keyArray = keyArray
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(KeyboardActionScriptInput, 'setKeyArray', 1, jm_fn_7)
KeyboardActionScriptInput.showDialog = =>
  self.keyboardActionScriptInputJPanel\getKeyActionJDialog()\setVisible(true)
  return
java_overload(KeyboardActionScriptInput, 'showDialog', 0)
KeyboardActionScriptInput.getText = =>
  return self\getText(self\getKeyArray())
java_overload(KeyboardActionScriptInput, 'getText', 0)
KeyboardActionScriptInput.setText = (text) =>
  self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START) .. require('allbinary_java').to_string(text), self, 'setText')
  integerArray = self\integerArrayValue(text)
  self\setKeyArray(integerArray)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(KeyboardActionScriptInput, 'setText', 1, jm_fn_8)
KeyboardActionScriptInput.getText = (integerArray) ->
  index = 0
  stringBuffer = StringMaker.new()
  while index < (integerArray.n or (#integerArray))
    nextInteger = integerArray[index + 1]
    if KeyUtil.isNormallyDisplayed(nextInteger)
      stringBuffer\append(KeyEvent.getKeyText(nextInteger))
    else
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('&#') .. require('allbinary_java').to_string(nextInteger)) .. require('allbinary_java').to_string(';'))
    index = index + 1
  return tostring(stringBuffer)
KeyboardActionScriptInput.integerArrayValue = (text) =>
  self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START) .. require('allbinary_java').to_string(text), self, 'integerArrayValue')
  vector = BasicArrayListD.new()
  index = 0
  while index < (#text)
    while true
      aChar = string.sub(text, (index) + 1, (index) + 1)
      if rawequal(aChar, '&')
        if rawequal(string.sub(text, (index + 1) + 1, (index + 1) + 1), '#')
          endIndex = ((string.find(text, ';', (index + 1) + 1, true) or 0) - 1)
          if not rawequal(endIndex, -1)
            nextCharString = string.sub(text, (index + 2) + 1, endIndex)
            self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(CommonLabels.getInstance().NEXT) .. require('allbinary_java').to_string(' Char String: ')) .. require('allbinary_java').to_string(nextCharString), self, 'integerArrayValue')
            vector\add(tostring(string.sub(nextCharString, (index) + 1, #nextCharString)))
            index = index + (#nextCharString) + 3
            break
      vector\add(KeySingletonFactory.getHashtable()\get(tostring(aChar)))
      index = index + 1
      break
  integerArray = vector\toArrayType(java_new_array(nil, vector\size()))
  return integerArray
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(KeyboardActionScriptInput, 'integerArrayValue', 1, jm_fn_9)
KeyboardActionScriptInput.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  for index = 0, (self\getKeyArray().n or (#self\getKeyArray())) - 1
    hashMap\put(KeyboardActionScriptInputData.KEY + index, tostring(self\getKeyArray()[index + 1]))
  hashMap\put(KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS, tostring(self\getDelayBetweenKeys()))
  hashMap\put(KeyboardActionScriptInputData.PRESS, tostring(self\isPress()))
  hashMap\put(KeyboardActionScriptInputData.RELEASE, tostring(self\isRelease()))
  self.logUtil\putF(require('allbinary_java').to_string('HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'toHashMap()')
  return hashMap
java_overload(KeyboardActionScriptInput, 'toHashMap', 0)
KeyboardActionScriptInput.toXmlNode = (document) =>
  node = java_super(BasicProfileActionScriptInput, 'toXmlNode', 1)(self, document)
  node\appendChild(ModDomHelper.createNodeWithValueNodes(document, KeyboardActionScriptInputData.NAME, self\toHashMap()))
  return node
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(KeyboardActionScriptInput, 'toXmlNode', 1, jm_fn_10)
KeyboardActionScriptInput.process = (frame) =>
  KeyboardInputAutomationProcessor.process(self)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(KeyboardActionScriptInput, 'process', 1, jm_fn_11)
KeyboardActionScriptInput.log = =>
  self.logUtil\putF(tostring(self), self, 'log')
  return
java_overload(KeyboardActionScriptInput, 'log', 0)
KeyboardActionScriptInput.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(BasicProfileActionScriptInput))
  stringBuffer\append(' Text: ')
  stringBuffer\append(self\getText())
  stringBuffer\append(' isPress: ')
  stringBuffer\appendboolean(self\isPress())
  stringBuffer\append(' isRelease: ')
  stringBuffer\appendboolean(self\isRelease())
  stringBuffer\append(' Between Key Delay: ')
  stringBuffer\appendint(self\getDelayBetweenKeys())
  return tostring(stringBuffer)
java_overload(KeyboardActionScriptInput, 'toString', 0)
KeyboardActionScriptInput.__tostring = (self) ->
  return self\toString()
KeyboardActionScriptInput.NAME = 'Keyboard'
return KeyboardActionScriptInput

