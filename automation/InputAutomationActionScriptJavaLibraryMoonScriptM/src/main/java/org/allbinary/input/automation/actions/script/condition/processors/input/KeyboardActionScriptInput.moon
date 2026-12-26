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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
KeyboardActionScriptInput.__index = KeyboardActionScriptInput
KeyboardActionScriptInput.className = 'KeyboardActionScriptInput'
KeyboardActionScriptInput.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput'
setmetatable(KeyboardActionScriptInput, {__index: BasicProfileActionScriptInput})
KeyboardActionScriptInput.java_implements = ' KeyboardActionScriptInputInterface '
KeyboardActionScriptInput.java_interfaces = ->
  return {KeyboardActionScriptInputInterface}
KeyboardActionScriptInput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.keyArray_pKeyboardActionScriptInput = {KeySingletonFactory.getInstance(48)}
  if self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput == nil
    self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput = nil
  if self.press_pKeyboardActionScriptInput == nil
    self.press_pKeyboardActionScriptInput = false
  if self.release_pKeyboardActionScriptInput == nil
    self.release_pKeyboardActionScriptInput = false
  if self.delayBetweenKeys_pKeyboardActionScriptInput == nil
    self.delayBetweenKeys_pKeyboardActionScriptInput = 0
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
    do
      index = 0
      while index < nodeList\getLength()
        childNode = nodeList\item(index)
        if (string.sub(childNode\getNodeName(), 1, #KeyboardActionScriptInputData.KEY) == KeyboardActionScriptInputData.KEY)
          keyString = DomNodeHelper.getTextNodeValue(childNode)
          vector\add(require('java.lang.Integer').valueOf(keyString))
        elseif rawequal(((childNode\getNodeName() < KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS and (-1)) or (childNode\getNodeName() > KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS and 1) or 0), 0)
          time = DomNodeHelper.getTextNodeValue(childNode)
          self\setDelayBetweenKeys(require('allbinary_java').number_value(require('java.lang.Integer').valueOf(time), 'intValue'))
        elseif rawequal(((childNode\getNodeName() < KeyboardActionScriptInputData.PRESS and (-1)) or (childNode\getNodeName() > KeyboardActionScriptInputData.PRESS and 1) or 0), 0)
          value = DomNodeHelper.getTextNodeValue(childNode)
          self\setPress(tostring(value))
        elseif rawequal(((childNode\getNodeName() < KeyboardActionScriptInputData.RELEASE and (-1)) or (childNode\getNodeName() > KeyboardActionScriptInputData.RELEASE and 1) or 0), 0)
          value = DomNodeHelper.getTextNodeValue(childNode)
          self\setRelease(tostring(value))
        else
          error(require('java.lang.Exception').new('Action Script Input Unknown Node'), 0)
        index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self\setKeyArray(vector\toArrayType(java_new_array(nil, vector\size())))
  else
    error(require('java.lang.Exception').new('Action Script Input Node Null'), 0)
  self\setAllowsChildren(false)
  if (not (self\isPress())) and (not (self\isRelease()))
    self\setNormal()
  self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput = KeyboardActionScriptInputJPanel.new(self)
  return self
KeyboardActionScriptInput._new0 = (self) ->
  java_super_init(BasicProfileActionScriptInput, self, KeyboardActionScriptInput.NAME)
  KeyboardActionScriptInput._init_fields(self)
  if (not (self\isPress())) and (not (self\isRelease()))
    self\setNormal()
  self\setAllowsChildren(false)
  self\setTime(120)
  self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput = KeyboardActionScriptInputJPanel.new(self)
  return self
KeyboardActionScriptInput.getDelayBetweenKeys = =>
  return self.delayBetweenKeys_pKeyboardActionScriptInput
java_overload(KeyboardActionScriptInput, 'getDelayBetweenKeys', 0, nil, '')
KeyboardActionScriptInput.setDelayBetweenKeys = (delayBetweenKeys) =>
  self.delayBetweenKeys_pKeyboardActionScriptInput = delayBetweenKeys
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(KeyboardActionScriptInput, 'setDelayBetweenKeys', 1, jm_fn_4, 'INT:')
KeyboardActionScriptInput.isPress = =>
  return self.press_pKeyboardActionScriptInput
java_overload(KeyboardActionScriptInput, 'isPress', 0, nil, '')
KeyboardActionScriptInput.setPress = (press) =>
  self.press_pKeyboardActionScriptInput = press
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(KeyboardActionScriptInput, 'setPress', 1, jm_fn_5, 'BOOLEAN:')
KeyboardActionScriptInput.isRelease = =>
  return self.release_pKeyboardActionScriptInput
java_overload(KeyboardActionScriptInput, 'isRelease', 0, nil, '')
KeyboardActionScriptInput.setRelease = (release) =>
  self.release_pKeyboardActionScriptInput = release
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(KeyboardActionScriptInput, 'setRelease', 1, jm_fn_6, 'BOOLEAN:')
KeyboardActionScriptInput.isNormal = =>
  return self\isRelease() and self\isPress()
java_overload(KeyboardActionScriptInput, 'isNormal', 0, nil, '')
KeyboardActionScriptInput.setNormal = =>
  self\setPress(true)
  self\setRelease(true)
  return
java_overload(KeyboardActionScriptInput, 'setNormal', 0, nil, '')
KeyboardActionScriptInput.getKeyArray = =>
  return self.keyArray_pKeyboardActionScriptInput
java_overload(KeyboardActionScriptInput, 'getKeyArray', 0, nil, '')
KeyboardActionScriptInput.setKeyArray = (keyArray) =>
  if not rawequal(keyArray, nil)
    self.logUtil\putF(CommonLabels.getInstance().START + (keyArray.n or (#keyArray)), self, 'setKeyArray')
  self.keyArray_pKeyboardActionScriptInput = keyArray
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(KeyboardActionScriptInput, 'setKeyArray', 1, jm_fn_7, 'ArrayType:[ClassOrInterfaceType:Integer')
KeyboardActionScriptInput.showDialog = =>
  self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput\getKeyActionJDialog()\setVisible(true)
  return
java_overload(KeyboardActionScriptInput, 'showDialog', 0, nil, '')
KeyboardActionScriptInput.getText = =>
  return self\getText(self\getKeyArray())
java_overload(KeyboardActionScriptInput, 'getText', 0, nil, '')
KeyboardActionScriptInput.setText = (text) =>
  self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START) .. require('allbinary_java').to_string(text), self, 'setText')
  integerArray = self\integerArrayValue(text)
  self\setKeyArray(integerArray)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(KeyboardActionScriptInput, 'setText', 1, jm_fn_8, 'ClassOrInterfaceType:String')
KeyboardActionScriptInput.getText = (integerArray) ->
  index = 0
  stringBuffer = StringMaker.new()
  while index < (integerArray.n or (#integerArray))
    nextInteger = integerArray[index + 1]
    if KeyUtil.isNormallyDisplayed(nextInteger)
      stringBuffer\append(KeyEvent.getKeyText(nextInteger))
    else
      stringBuffer\append('&#' .. require('allbinary_java').to_string(nextInteger) .. ';')
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return require('allbinary_java').to_string(stringBuffer)
KeyboardActionScriptInput.integerArrayValue = (text) =>
  self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START) .. require('allbinary_java').to_string(text), self, 'integerArrayValue')
  vector = BasicArrayListD.new()
  index = 0
  while index < (#text)
    while true
      aChar = string.sub(text, (index) + 1, (index) + 1)
      if rawequal(aChar, '&')
        if rawequal(string.sub(text, ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), '#')
          endIndex = ((string.find(text, ';', ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, true) or 0) - 1)
          if not rawequal(endIndex, -(1))
            nextCharString = string.sub(text, ((((index + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, endIndex)
            self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().NEXT) .. ' Char String: ' .. require('allbinary_java').to_string(nextCharString), self, 'integerArrayValue')
            vector\add(require('java.lang.Integer').valueOf(string.sub(nextCharString, (index) + 1, #nextCharString)))
            index = (((index + (#nextCharString) + 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            break
      vector\add(KeySingletonFactory.getHashtable()\get(require('allbinary_java').to_string(aChar)))
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      break
  integerArray = vector\toArrayType(java_new_array(nil, vector\size()))
  return integerArray
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(KeyboardActionScriptInput, 'integerArrayValue', 1, jm_fn_9, 'ClassOrInterfaceType:String')
KeyboardActionScriptInput.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  for index = 0, (self\getKeyArray().n or (#self\getKeyArray())) - 1
    hashMap\put(KeyboardActionScriptInputData.KEY + index, require('java.lang.Integer').toString(self\getKeyArray()[index + 1]))
  hashMap\put(KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS, require('java.lang.Integer').toString(self\getDelayBetweenKeys()))
  hashMap\put(KeyboardActionScriptInputData.PRESS, tostring(self\isPress()))
  hashMap\put(KeyboardActionScriptInputData.RELEASE, tostring(self\isRelease()))
  self.logUtil\putF('HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(hashMap)), self, 'toHashMap()')
  return hashMap
java_overload(KeyboardActionScriptInput, 'toHashMap', 0, nil, '')
KeyboardActionScriptInput.toXmlNode = (document) =>
  node = java_super(BasicProfileActionScriptInput, 'toXmlNode', 1)(self, document)
  node\appendChild(ModDomHelper.createNodeWithValueNodes(document, KeyboardActionScriptInputData.NAME, self\toHashMap()))
  return node
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(KeyboardActionScriptInput, 'toXmlNode', 1, jm_fn_10, 'ClassOrInterfaceType:Document')
KeyboardActionScriptInput.process = (frame) =>
  KeyboardInputAutomationProcessor.process(self)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(KeyboardActionScriptInput, 'process', 1, jm_fn_11, 'ClassOrInterfaceType:Long')
KeyboardActionScriptInput.log = =>
  self.logUtil\putF(require('allbinary_java').to_string(self), self, 'log')
  return
java_overload(KeyboardActionScriptInput, 'log', 0, nil, '')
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
  return require('allbinary_java').to_string(stringBuffer)
java_overload(KeyboardActionScriptInput, 'toString', 0, nil, '')
KeyboardActionScriptInput.__tostring = (self) ->
  return self\toString()
KeyboardActionScriptInput.NAME = 'Keyboard'
return KeyboardActionScriptInput

