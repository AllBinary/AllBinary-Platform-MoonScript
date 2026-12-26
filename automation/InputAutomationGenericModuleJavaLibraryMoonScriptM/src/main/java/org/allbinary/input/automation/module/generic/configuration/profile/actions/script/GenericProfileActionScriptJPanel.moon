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
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
GenericProfileActionScriptJPanel = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel'] = GenericProfileActionScriptJPanel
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
MouseEvent = java_lazy('java.awt.event.MouseEvent')
JPopupMenu = java_lazy('javax.swing.JPopupMenu')
JComponent = java_lazy('javax.swing.JComponent')
DefaultMutableTreeNode = java_lazy('javax.swing.tree.DefaultMutableTreeNode')
DefaultTreeModel = java_lazy('javax.swing.tree.DefaultTreeModel')
TreePath = java_lazy('javax.swing.tree.TreePath')
JTreeInterface = java_lazy('org.allbinary.input.automation.actions.script.JTreeInterface')
CustomTreeNodeInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
GridLayout = java_lazy('java.awt.GridLayout')
MouseAdapter = java_lazy('java.awt.event.MouseAdapter')
JPanel = java_lazy('javax.swing.JPanel')
JScrollPane = java_lazy('javax.swing.JScrollPane')
JTree = java_lazy('javax.swing.JTree')
GenericProfileActionScript = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript')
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
GenericProfileActionScriptJPanel.__index = GenericProfileActionScriptJPanel
GenericProfileActionScriptJPanel.className = 'GenericProfileActionScriptJPanel'
GenericProfileActionScriptJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel'
setmetatable(GenericProfileActionScriptJPanel, {__index: JPanel})
GenericProfileActionScriptJPanel.java_implements = ' JTreeInterface '
GenericProfileActionScriptJPanel.java_interfaces = ->
  return {JTreeInterface}
GenericProfileActionScriptJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pGenericProfileActionScriptJPanel = CommonStrings.getInstance()
  self.defaultMutableTreeNode_pGenericProfileActionScriptJPanel = DefaultMutableTreeNode.new('Root')
  if self.genericProfileActionScript_pGenericProfileActionScriptJPanel == nil
    self.genericProfileActionScript_pGenericProfileActionScriptJPanel = nil
  if self.actionScriptJTree_pGenericProfileActionScriptJPanel == nil
    self.actionScriptJTree_pGenericProfileActionScriptJPanel = nil
  if self.jScrollPane1_pGenericProfileActionScriptJPanel == nil
    self.jScrollPane1_pGenericProfileActionScriptJPanel = nil
  return
GenericProfileActionScriptJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  GenericProfileActionScriptJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings_pGenericProfileActionScriptJPanel.START, self, self.commonStrings_pGenericProfileActionScriptJPanel.CONSTRUCTOR)
  self\initComponents()
  return self
GenericProfileActionScriptJPanel.new = (...) ->
  self = setmetatable({}, GenericProfileActionScriptJPanel)
  GenericProfileActionScriptJPanel._jinit(self, ...)
  return self
GenericProfileActionScriptJPanel.updateJTree = =>
  defaultTreeModel = DefaultTreeModel.new(self\getGenericProfileActionScript())
  self\getActionScriptJTree()\setModel(defaultTreeModel)
  self\repaint()
  self.logUtil\putF('Updated UI', self, 'updateJTree')
  return
java_overload(GenericProfileActionScriptJPanel, 'updateJTree', 0, nil, '')
GenericProfileActionScriptJPanel.getGenericProfileActionScript = =>
  return self.genericProfileActionScript_pGenericProfileActionScriptJPanel
java_overload(GenericProfileActionScriptJPanel, 'getGenericProfileActionScript', 0, nil, '')
GenericProfileActionScriptJPanel.setGenericProfileActionScript = (genericProfileActionScript) =>
  self.genericProfileActionScript_pGenericProfileActionScriptJPanel = genericProfileActionScript
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActionScript'))
  java_overload(GenericProfileActionScriptJPanel, 'setGenericProfileActionScript', 1, jm_fn_3, 'ClassOrInterfaceType:GenericProfileActionScript')
GenericProfileActionScriptJPanel.getActionScriptJTree = =>
  return self.actionScriptJTree_pGenericProfileActionScriptJPanel
java_overload(GenericProfileActionScriptJPanel, 'getActionScriptJTree', 0, nil, '')
GenericProfileActionScriptJPanel.setActionScriptJTree = (actionScriptJTree) =>
  self.actionScriptJTree_pGenericProfileActionScriptJPanel = actionScriptJTree
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTree'))
  java_overload(GenericProfileActionScriptJPanel, 'setActionScriptJTree', 1, jm_fn_4, 'ClassOrInterfaceType:JTree')
GenericProfileActionScriptJPanel.initComponents = =>
  self.jScrollPane1_pGenericProfileActionScriptJPanel = JScrollPane.new()
  self.actionScriptJTree_pGenericProfileActionScriptJPanel = JTree.new()
  self\setLayout(GridLayout.new(1, 0))
  self.actionScriptJTree_pGenericProfileActionScriptJPanel\setPreferredSize(Dimension.new(500, 500))
  jm_fn_5 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mouseClicked = (evt) =>
      (self.actionScriptJTreeMouseClicked and self or java_outer_self)\actionScriptJTreeMouseClicked(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mouseClicked', 1, jm_fn_6, 'ClassOrInterfaceType:MouseEvent')
    o.mouseReleased = (evt) =>
      (self.actionScriptJTreeMouseReleased and self or java_outer_self)\actionScriptJTreeMouseReleased(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mouseReleased', 1, jm_fn_7, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.actionScriptJTree_pGenericProfileActionScriptJPanel\addMouseListener((jm_fn_5)())
  self.jScrollPane1_pGenericProfileActionScriptJPanel\setViewportView(self.actionScriptJTree_pGenericProfileActionScriptJPanel)
  self\add(self.jScrollPane1_pGenericProfileActionScriptJPanel)
  return
java_overload(GenericProfileActionScriptJPanel, 'initComponents', 0, nil, '')
GenericProfileActionScriptJPanel.actionScriptJTreeMouseReleased = (evt) =>
  button = evt\getButton()
  if rawequal(button, MouseEvent.BUTTON3)
    treePath = self\getActionScriptJTree()\getSelectionPath()
    if not rawequal(treePath, nil)
      anyType = treePath\getLastPathComponent()
      if java_instanceof(anyType, CustomTreeNodeInterface)
        customTreeNodeInterface = anyType
        jPopupMenu = customTreeNodeInterface\getJPopupMenu()
        jPopupMenu\show(evt\getSource(), evt\getX(), evt\getY())
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(GenericProfileActionScriptJPanel, 'actionScriptJTreeMouseReleased', 1, jm_fn_8, 'ClassOrInterfaceType:MouseEvent')
GenericProfileActionScriptJPanel.actionScriptJTreeMouseClicked = (evt) =>
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(GenericProfileActionScriptJPanel, 'actionScriptJTreeMouseClicked', 1, jm_fn_9, 'ClassOrInterfaceType:MouseEvent')
return GenericProfileActionScriptJPanel

