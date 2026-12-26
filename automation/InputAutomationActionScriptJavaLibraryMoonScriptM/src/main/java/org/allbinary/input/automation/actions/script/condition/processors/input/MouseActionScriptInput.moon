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
MouseActionScriptInput = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput'] = MouseActionScriptInput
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
Point = java_lazy('java.awt.Point')
InputEvent = java_lazy('java.awt.event.InputEvent')
HashMap = java_lazy('java.util.HashMap')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
BasicProfileActionScriptInput = require('org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput')
MouseActionScriptInputInterface = require('org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface')
MouseActionScriptInputData = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData')
MouseActionScriptInputJPanel = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel')
MouseInputAutomationProcessor = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor')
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
MouseActionScriptInput.__index = MouseActionScriptInput
MouseActionScriptInput.className = 'MouseActionScriptInput'
MouseActionScriptInput.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput'
setmetatable(MouseActionScriptInput, {__index: BasicProfileActionScriptInput})
MouseActionScriptInput.java_implements = ' MouseActionScriptInputInterface '
MouseActionScriptInput.java_interfaces = ->
  return {MouseActionScriptInputInterface}
MouseActionScriptInput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.point_pMouseActionScriptInput == nil
    self.point_pMouseActionScriptInput = nil
  if self.buttons_pMouseActionScriptInput == nil
    self.buttons_pMouseActionScriptInput = 0
  if self.mouseActionScriptInputJPanel_pMouseActionScriptInput == nil
    self.mouseActionScriptInputJPanel_pMouseActionScriptInput = nil
  return
MouseActionScriptInput._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return MouseActionScriptInput._new1(self, ...)
  elseif count == 0
    return MouseActionScriptInput._new0(self, ...)
  error('No constructor of MouseActionScriptInput takes ' .. count .. ' arguments')
  return
MouseActionScriptInput.new = (...) ->
  self = setmetatable({}, MouseActionScriptInput)
  MouseActionScriptInput._jinit(self, ...)
  return self
MouseActionScriptInput._new1 = (self, node) ->
  java_super_init(BasicProfileActionScriptInput, self, MouseActionScriptInput.NAME, node)
  MouseActionScriptInput._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self.point_pMouseActionScriptInput = Point.new()
  actionNode = DomSearchHelper.getNode(MouseActionScriptInputData.NAME, node\getChildNodes())
  if not rawequal(actionNode, nil)
    nodeList = actionNode\getChildNodes()
    for index = 0, nodeList\getLength() - 1
      childNode = nodeList\item(index)
      if rawequal(((childNode\getNodeName() < MouseActionScriptInputData.BUTTONS and (-1)) or (childNode\getNodeName() > MouseActionScriptInputData.BUTTONS and 1) or 0), 0)
        buttons = DomNodeHelper.getTextNodeValue(childNode)
        self\setButtonClicks(require('allbinary_java').number_value(require('java.lang.Integer').valueOf(buttons), 'intValue'))
      elseif rawequal(((childNode\getNodeName() < MouseActionScriptInputData.MOVE and (-1)) or (childNode\getNodeName() > MouseActionScriptInputData.MOVE and 1) or 0), 0)
        mouseXNode = DomSearchHelper.getNode(MouseActionScriptInputData.MOVE_X, childNode\getChildNodes())
        mouseXString = DomNodeHelper.getTextNodeValue(mouseXNode)
        mouseXInteger = require('java.lang.Integer').valueOf(mouseXString)
        mouseYNode = DomSearchHelper.getNode(MouseActionScriptInputData.MOVE_Y, childNode\getChildNodes())
        mouseYString = DomNodeHelper.getTextNodeValue(mouseYNode)
        mouseYInteger = require('java.lang.Integer').valueOf(mouseYString)
        newPoint = Point.new(require('allbinary_java').number_value(mouseXInteger, 'intValue'), require('allbinary_java').number_value(mouseYInteger, 'intValue'))
        self\setPoint(newPoint)
      else
        error(require('java.lang.Exception').new('Action Script Input Unknown Node'), 0)
  else
    error(require('java.lang.Exception').new('Action Script Input Node Null'), 0)
  self\setAllowsChildren(false)
  self.mouseActionScriptInputJPanel_pMouseActionScriptInput = MouseActionScriptInputJPanel.new(self)
  return self
MouseActionScriptInput._new0 = (self) ->
  java_super_init(BasicProfileActionScriptInput, self, MouseActionScriptInput.NAME)
  MouseActionScriptInput._init_fields(self)
  self.point_pMouseActionScriptInput = Point.new()
  self\setAllowsChildren(false)
  self.mouseActionScriptInputJPanel_pMouseActionScriptInput = MouseActionScriptInputJPanel.new(self)
  return self
MouseActionScriptInput.setPoint = (point) =>
  self.point_pMouseActionScriptInput = point
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Point'))
  java_overload(MouseActionScriptInput, 'setPoint', 1, jm_fn_4, 'ClassOrInterfaceType:Point')
MouseActionScriptInput.getPoint = =>
  return self.point_pMouseActionScriptInput
java_overload(MouseActionScriptInput, 'getPoint', 0, nil, '')
MouseActionScriptInput.getButtonClicks = =>
  return self.buttons_pMouseActionScriptInput
java_overload(MouseActionScriptInput, 'getButtonClicks', 0, nil, '')
MouseActionScriptInput.setButtonClicks = (buttons) =>
  self.buttons_pMouseActionScriptInput = buttons
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(MouseActionScriptInput, 'setButtonClicks', 1, jm_fn_5, 'INT:')
MouseActionScriptInput.showDialog = =>
  self.mouseActionScriptInputJPanel_pMouseActionScriptInput\getMouseActionJDialog()\setVisible(true)
  return
java_overload(MouseActionScriptInput, 'showDialog', 0, nil, '')
MouseActionScriptInput.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(MouseActionScriptInputData.BUTTONS, require('java.lang.Integer').toString(self\getButtonClicks()))
  self.logUtil\putF('HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(hashMap)), self, 'toHashMap()')
  return hashMap
java_overload(MouseActionScriptInput, 'toHashMap', 0, nil, '')
MouseActionScriptInput.toXmlNode = (document) =>
  node = java_super(BasicProfileActionScriptInput, 'toXmlNode', 1)(self, document)
  mouseNode = ModDomHelper.createNodeWithValueNodes(document, MouseActionScriptInputData.NAME, self\toHashMap())
  node\appendChild(mouseNode)
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(MouseActionScriptInputData.MOVE_X, require('java.lang.Integer').toString(self\getPoint().x))
  hashMap\put(MouseActionScriptInputData.MOVE_Y, require('java.lang.Integer').toString(self\getPoint().y))
  mouseNode\appendChild(ModDomHelper.createNodeWithValueNodes(document, MouseActionScriptInputData.MOVE, hashMap))
  return node
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(MouseActionScriptInput, 'toXmlNode', 1, jm_fn_6, 'ClassOrInterfaceType:Document')
MouseActionScriptInput.process = (frame) =>
  MouseInputAutomationProcessor.process(self)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(MouseActionScriptInput, 'process', 1, jm_fn_7, 'ClassOrInterfaceType:Long')
MouseActionScriptInput.log = =>
  buttonStringBuffer = StringMaker.new()
  buttonStringBuffer\append('1: ')
  booleanFactory = BooleanFactory.getInstance()
  if not rawequal((self\getButtonClicks() & InputEvent.BUTTON1_MASK), 0)
    buttonStringBuffer\append(booleanFactory.TRUE_STRING)
  else
    buttonStringBuffer\append(booleanFactory.FALSE_STRING)
  buttonStringBuffer\append(' 2: ')
  if not rawequal((self\getButtonClicks() & InputEvent.BUTTON2_MASK), 0)
    buttonStringBuffer\append(booleanFactory.TRUE_STRING)
  else
    buttonStringBuffer\append(booleanFactory.FALSE_STRING)
  buttonStringBuffer\append(' 3: ')
  if not rawequal((self\getButtonClicks() & InputEvent.BUTTON3_MASK), 0)
    buttonStringBuffer\append(booleanFactory.TRUE_STRING)
  else
    buttonStringBuffer\append(booleanFactory.FALSE_STRING)
  self.logUtil\putF('Input Type: ' .. require('allbinary_java').to_string(self\getInputRobotInterface()\getName()) .. ' Point: ' .. require('allbinary_java').to_string(self\getPoint()) .. ' Buttons Clicked: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(buttonStringBuffer)), self, 'log')
  return
java_overload(MouseActionScriptInput, 'log', 0, nil, '')
MouseActionScriptInput.NAME = 'Mouse'
return MouseActionScriptInput

