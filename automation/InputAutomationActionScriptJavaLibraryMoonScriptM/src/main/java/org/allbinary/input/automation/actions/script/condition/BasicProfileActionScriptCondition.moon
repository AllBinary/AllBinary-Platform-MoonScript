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
BasicProfileActionScriptCondition = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition'] = BasicProfileActionScriptCondition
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
ActionEvent = java_lazy('java.awt.event.ActionEvent')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
JMenu = java_lazy('javax.swing.JMenu')
JMenuItem = java_lazy('javax.swing.JMenuItem')
TreePath = java_lazy('javax.swing.tree.TreePath')
JTreeInterfaceFactory = java_lazy('org.allbinary.input.automation.actions.script.JTreeInterfaceFactory')
ProfileActionScriptItem = require('org.allbinary.input.automation.actions.script.ProfileActionScriptItem')
ProfileActionScriptNodeInterface = java_lazy('org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface')
ProfileActionScriptProcessorInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface')
GenericProfileActionScriptInputData = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData')
KeyboardActionScriptInput = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput')
MouseActionScriptInput = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput')
ProfileActionScriptInputFactory = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory')
GenericProfileActionScriptOutputData = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData')
ImageActionScriptOutput = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput')
ProfileActionScriptOutputFactory = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
ProfileActionScriptConditionInterface = require('org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface')
AlwaysActionScriptCondition = java_lazy('org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition')
ColorAtActionScriptCondition = java_lazy('org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition')
GenericProfileActionScriptConditionData = java_lazy('org.allbinary.input.automation.actions.script.condition.GenericProfileActionScriptConditionData')
ProfileActionScriptConditionFactory = java_lazy('org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory')
TimeIntervalActionScriptCondition = java_lazy('org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition')
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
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
BasicProfileActionScriptCondition.__index = BasicProfileActionScriptCondition
BasicProfileActionScriptCondition.className = 'BasicProfileActionScriptCondition'
BasicProfileActionScriptCondition.javaClassName = 'org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition'
setmetatable(BasicProfileActionScriptCondition, {__index: ProfileActionScriptItem})
BasicProfileActionScriptCondition.java_implements = ' ProfileActionScriptConditionInterface '
BasicProfileActionScriptCondition.java_interfaces = ->
  return {ProfileActionScriptConditionInterface}
BasicProfileActionScriptCondition._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.profileActionProcessorInterfaceVector_pBasicProfileActionScriptCondition == nil
    self.profileActionProcessorInterfaceVector_pBasicProfileActionScriptCondition = nil
  if self.profileActionConditionInterfaceVector_pBasicProfileActionScriptCondition == nil
    self.profileActionConditionInterfaceVector_pBasicProfileActionScriptCondition = nil
  return
BasicProfileActionScriptCondition._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return BasicProfileActionScriptCondition._new2(self, ...)
  elseif count == 1
    return BasicProfileActionScriptCondition._new1(self, ...)
  error('No constructor of BasicProfileActionScriptCondition takes ' .. count .. ' arguments')
  return
BasicProfileActionScriptCondition.new = (...) ->
  self = setmetatable({}, BasicProfileActionScriptCondition)
  BasicProfileActionScriptCondition._jinit(self, ...)
  return self
BasicProfileActionScriptCondition._new2 = (self, label, node) ->
  java_super_init(ProfileActionScriptItem, self, label, node)
  BasicProfileActionScriptCondition._init_fields(self)
  self\init()
  nodeList = node\getChildNodes()
  do
    index = 0
    while index < nodeList\getLength()
      actionItemNode = nodeList\item(index)
      if rawequal(actionItemNode\getNodeType(), Node.ELEMENT_NODE)
        if rawequal(((actionItemNode\getNodeName() < GenericProfileActionScriptConditionData.NAME and (-1)) or (actionItemNode\getNodeName() > GenericProfileActionScriptConditionData.NAME and 1) or 0), 0)
          self\addCondition(ProfileActionScriptConditionFactory.getInstance(actionItemNode))
        elseif rawequal(((actionItemNode\getNodeName() < GenericProfileActionScriptInputData.NAME and (-1)) or (actionItemNode\getNodeName() > GenericProfileActionScriptInputData.NAME and 1) or 0), 0)
          self\addProcessor(ProfileActionScriptInputFactory.getInstance(actionItemNode))
        elseif rawequal(((actionItemNode\getNodeName() < GenericProfileActionScriptOutputData.NAME and (-1)) or (actionItemNode\getNodeName() > GenericProfileActionScriptOutputData.NAME and 1) or 0), 0)
          self\addProcessor(ProfileActionScriptOutputFactory.getInstance(actionItemNode))
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return self
BasicProfileActionScriptCondition.addProcessorNodes = (node) =>
  nodeList = node\getChildNodes()
  do
    index = 0
    while index < nodeList\getLength()
      processorActionItemNode = nodeList\item(index)
      if rawequal(((processorActionItemNode\getNodeName() < GenericProfileActionScriptInputData.NAME and (-1)) or (processorActionItemNode\getNodeName() > GenericProfileActionScriptInputData.NAME and 1) or 0), 0)
        self\addProcessor(ProfileActionScriptInputFactory.getInstance(processorActionItemNode))
      elseif rawequal(((processorActionItemNode\getNodeName() < GenericProfileActionScriptOutputData.NAME and (-1)) or (processorActionItemNode\getNodeName() > GenericProfileActionScriptOutputData.NAME and 1) or 0), 0)
        self\addProcessor(ProfileActionScriptOutputFactory.getInstance(processorActionItemNode))
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Node'))
  java_overload(BasicProfileActionScriptCondition, 'addProcessorNodes', 1, jm_fn_3, 'ClassOrInterfaceType:Node')
BasicProfileActionScriptCondition._new1 = (self, label) ->
  java_super_init(ProfileActionScriptItem, self, label)
  BasicProfileActionScriptCondition._init_fields(self)
  self\init()
  return self
BasicProfileActionScriptCondition.init = =>
  self\setProfileActionProcessorInterfaceVector(BasicArrayListD.new())
  self\setProfileActionConditionInterfaceVector(BasicArrayListD.new())
  self\getJPopupMenu()\add(self\getConditionJPopupMenu())
  self\getJPopupMenu()\add(self\getInputJPopupMenu())
  self\getJPopupMenu()\add(self\getOutputJPopupMenu())
  return
java_overload(BasicProfileActionScriptCondition, 'init', 0, nil, '')
BasicProfileActionScriptCondition.getConditionJPopupMenu = =>
  jMenu = JMenu.new(self.NEW_CONDITION)
  jMenuItemColorAt = JMenuItem.new(self.NEW_COLOR_AT)
  jMenuItemAlways = JMenuItem.new(self.NEW_ALWAYS)
  jMenuItemTimeInterval = JMenuItem.new(self.NEW_TIME_INTERVAL)
  jMenuItemColorAt\addActionListener(self)
  jMenuItemAlways\addActionListener(self)
  jMenuItemTimeInterval\addActionListener(self)
  jMenu\add(jMenuItemColorAt)
  jMenu\add(jMenuItemAlways)
  jMenu\add(jMenuItemTimeInterval)
  return jMenu
java_overload(BasicProfileActionScriptCondition, 'getConditionJPopupMenu', 0, nil, '')
BasicProfileActionScriptCondition.getInputJPopupMenu = =>
  jMenu = JMenu.new(self.NEW_INPUT)
  jMenuItemKey = JMenuItem.new(self.NEW_KEY_INPUT)
  jMenuItemMouse = JMenuItem.new(self.NEW_MOUSE_INPUT)
  jMenuItemJoystick = JMenuItem.new(self.NEW_JOYSTICK_INPUT)
  jMenuItemKey\addActionListener(self)
  jMenuItemMouse\addActionListener(self)
  jMenuItemJoystick\addActionListener(self)
  jMenu\add(jMenuItemKey)
  jMenu\add(jMenuItemMouse)
  jMenu\add(jMenuItemJoystick)
  return jMenu
java_overload(BasicProfileActionScriptCondition, 'getInputJPopupMenu', 0, nil, '')
BasicProfileActionScriptCondition.getOutputJPopupMenu = =>
  jMenu = JMenu.new(self.NEW_OUTPUT)
  jMenuItemImage = JMenuItem.new(self.NEW_IMAGE_OUTPUT)
  jMenuItemImage\addActionListener(self)
  jMenu\add(jMenuItemImage)
  return jMenu
java_overload(BasicProfileActionScriptCondition, 'getOutputJPopupMenu', 0, nil, '')
BasicProfileActionScriptCondition.addProcessor = (profileActionProcessorInterface) =>
  self.logUtil\putF(self.commonStrings.START, self, 'addInput')
  self\getProfileActionProcessorInterfaceVector()\add(profileActionProcessorInterface)
  self\add(profileActionProcessorInterface)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ProfileActionScriptProcessorInterface'))
  java_overload(BasicProfileActionScriptCondition, 'addProcessor', 1, jm_fn_4, 'ClassOrInterfaceType:ProfileActionScriptProcessorInterface')
BasicProfileActionScriptCondition.removeProcessor = (profileActionProcessorInterface) =>
  self.logUtil\putF(self.commonStrings.START, self, 'removeInput')
  self\getProfileActionProcessorInterfaceVector()\remove(profileActionProcessorInterface)
  self\remove(profileActionProcessorInterface)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ProfileActionScriptProcessorInterface'))
  java_overload(BasicProfileActionScriptCondition, 'removeProcessor', 1, jm_fn_5, 'ClassOrInterfaceType:ProfileActionScriptProcessorInterface')
BasicProfileActionScriptCondition.removeCondition = (profileActionScriptNodeInterface) =>
  self.logUtil\putF(self.commonStrings.START, self, 'removeCondition')
  self\getProfileActionConditionInterfaceVector()\remove(profileActionScriptNodeInterface)
  self\remove(profileActionScriptNodeInterface)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ProfileActionScriptNodeInterface'))
  java_overload(BasicProfileActionScriptCondition, 'removeCondition', 1, jm_fn_6, 'ClassOrInterfaceType:ProfileActionScriptNodeInterface')
BasicProfileActionScriptCondition.addCondition = (profileActionScriptNodeInterface) =>
  self.logUtil\putF(self.commonStrings.START, self, 'addCondition')
  self\getProfileActionConditionInterfaceVector()\add(profileActionScriptNodeInterface)
  self\add(profileActionScriptNodeInterface)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ProfileActionScriptNodeInterface'))
  java_overload(BasicProfileActionScriptCondition, 'addCondition', 1, jm_fn_7, 'ClassOrInterfaceType:ProfileActionScriptNodeInterface')
BasicProfileActionScriptCondition.toXmlNode = (document) =>
  node = document\createElement(GenericProfileActionScriptConditionData.NAME)
  profileActionConditionInterfaceVector = self\getProfileActionConditionInterfaceVector()
  size = profileActionConditionInterfaceVector\size()
  for index = 0, size - 1
    profileActionConditionInterface = profileActionConditionInterfaceVector\get(index)
    node\appendChild(profileActionConditionInterface\toXmlNode(document))
  profileActionProcessorInterfaceVector = self\getProfileActionProcessorInterfaceVector()
  size2 = profileActionProcessorInterfaceVector\size()
  for index = 0, size2 - 1
    profileActionProcessorInterface = profileActionProcessorInterfaceVector\get(index)
    node\appendChild(profileActionProcessorInterface\toXmlNode(document))
  return node
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(BasicProfileActionScriptCondition, 'toXmlNode', 1, jm_fn_8, 'ClassOrInterfaceType:Document')
BasicProfileActionScriptCondition.getProfileActionConditionInterfaceVector = =>
  return self.profileActionConditionInterfaceVector_pBasicProfileActionScriptCondition
java_overload(BasicProfileActionScriptCondition, 'getProfileActionConditionInterfaceVector', 0, nil, '')
BasicProfileActionScriptCondition.setProfileActionConditionInterfaceVector = (profileActionConditionInterfaceVector) =>
  self.profileActionConditionInterfaceVector_pBasicProfileActionScriptCondition = profileActionConditionInterfaceVector
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(BasicProfileActionScriptCondition, 'setProfileActionConditionInterfaceVector', 1, jm_fn_9, 'ClassOrInterfaceType:BasicArrayList')
BasicProfileActionScriptCondition.actionPerformed = (actionEvent) =>
  jm_fn_10 = ->
    java_super(ProfileActionScriptItem, 'actionPerformed', 1)(self, actionEvent)
    if rawequal(actionEvent\getActionCommand()\compareTo(self.DELETE), 0)
      if java_instanceof(self\getParent(), ProfileActionScriptNodeInterface)
        profileActionScriptNodeInterface = self\getParent()
        profileActionScriptNodeInterface\removeCondition(self)
        JTreeInterfaceFactory.getInstance()\getJTreeInterface()\updateJTree()
    elseif rawequal(actionEvent\getActionCommand()\compareTo(self.NEW_COLOR_AT), 0)
      self\addCondition(ColorAtActionScriptCondition.new())
      self\updateTree()
    elseif rawequal(actionEvent\getActionCommand()\compareTo(self.NEW_ALWAYS), 0)
      self\addCondition(AlwaysActionScriptCondition.new())
      self\updateTree()
    elseif rawequal(actionEvent\getActionCommand()\compareTo(self.NEW_TIME_INTERVAL), 0)
      self\addCondition(TimeIntervalActionScriptCondition.new())
      self\updateTree()
    elseif rawequal(actionEvent\getActionCommand()\compareTo(self.NEW_KEY_INPUT), 0)
      self\addProcessor(KeyboardActionScriptInput.new())
      self\updateTree()
    elseif rawequal(actionEvent\getActionCommand()\compareTo(self.NEW_MOUSE_INPUT), 0)
      self\addProcessor(MouseActionScriptInput.new())
      self\updateTree()
    elseif rawequal(actionEvent\getActionCommand()\compareTo(self.NEW_IMAGE_OUTPUT), 0)
      self\addProcessor(ImageActionScriptOutput.new())
      self\updateTree()
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Error', self, 'actionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(BasicProfileActionScriptCondition, 'actionPerformed', 1, jm_fn_11, 'ClassOrInterfaceType:ActionEvent')
BasicProfileActionScriptCondition.getProfileActionProcessorInterfaceVector = =>
  return self.profileActionProcessorInterfaceVector_pBasicProfileActionScriptCondition
java_overload(BasicProfileActionScriptCondition, 'getProfileActionProcessorInterfaceVector', 0, nil, '')
BasicProfileActionScriptCondition.setProfileActionProcessorInterfaceVector = (profileActionProcessorInterfaceVector) =>
  self.profileActionProcessorInterfaceVector_pBasicProfileActionScriptCondition = profileActionProcessorInterfaceVector
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(BasicProfileActionScriptCondition, 'setProfileActionProcessorInterfaceVector', 1, jm_fn_12, 'ClassOrInterfaceType:BasicArrayList')
BasicProfileActionScriptCondition.updateTree = =>
  JTreeInterfaceFactory.getInstance()\getJTreeInterface()\updateJTree()
  treePath = TreePath.new(self)
  JTreeInterfaceFactory.getInstance()\getJTreeInterface()\getActionScriptJTree()\expandPath(treePath)
  return
java_overload(BasicProfileActionScriptCondition, 'updateTree', 0, nil, '')
BasicProfileActionScriptCondition.shouldProcess = (frame) =>
  profileActionConditionInterfaceVector = self\getProfileActionConditionInterfaceVector()
  size = profileActionConditionInterfaceVector\size()
  for index = 0, size - 1
    profileActionScriptConditionInterface = profileActionConditionInterfaceVector\get(index)
    if not (profileActionScriptConditionInterface\shouldProcess(frame))
      return false
  return true
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(BasicProfileActionScriptCondition, 'shouldProcess', 1, jm_fn_13, 'ClassOrInterfaceType:Long')
BasicProfileActionScriptCondition.process = (frame) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Start - Processing ')\appendint(self\getProfileActionProcessorInterfaceVector()\size())\append(' inputs')), self, self.commonStrings.PROCESS)
  profileActionProcessorInterfaceVector = self\getProfileActionProcessorInterfaceVector()
  size = profileActionProcessorInterfaceVector\size()
  for index = 0, size - 1
    profileActionScriptProcessorInterface = profileActionProcessorInterfaceVector\get(index)
    profileActionScriptProcessorInterface\process(frame)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(BasicProfileActionScriptCondition, 'process', 1, jm_fn_14, 'ClassOrInterfaceType:Long')
return BasicProfileActionScriptCondition

