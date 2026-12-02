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
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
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
GenericProfileActionScriptJPanel.__index = GenericProfileActionScriptJPanel
GenericProfileActionScriptJPanel.className = 'GenericProfileActionScriptJPanel'
GenericProfileActionScriptJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel'
setmetatable(GenericProfileActionScriptJPanel, {__index: JPanel})
GenericProfileActionScriptJPanel.java_implements = ' JTreeInterface '
GenericProfileActionScriptJPanel.java_interfaces = ->
  return {JTreeInterface}
GenericProfileActionScriptJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.defaultMutableTreeNode = DefaultMutableTreeNode.new('Root')
  if self.genericProfileActionScript == nil
    self.genericProfileActionScript = nil
  if self.actionScriptJTree == nil
    self.actionScriptJTree = nil
  if self.jScrollPane1 == nil
    self.jScrollPane1 = nil
  return
GenericProfileActionScriptJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  GenericProfileActionScriptJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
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
java_overload(GenericProfileActionScriptJPanel, 'updateJTree', 0)
GenericProfileActionScriptJPanel.getGenericProfileActionScript = =>
  return self.genericProfileActionScript
java_overload(GenericProfileActionScriptJPanel, 'getGenericProfileActionScript', 0)
GenericProfileActionScriptJPanel.setGenericProfileActionScript = (genericProfileActionScript) =>
  self.genericProfileActionScript = genericProfileActionScript
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActionScript'))
  java_overload(GenericProfileActionScriptJPanel, 'setGenericProfileActionScript', 1, jm_fn_3)
GenericProfileActionScriptJPanel.getActionScriptJTree = =>
  return self.actionScriptJTree
java_overload(GenericProfileActionScriptJPanel, 'getActionScriptJTree', 0)
GenericProfileActionScriptJPanel.setActionScriptJTree = (actionScriptJTree) =>
  self.actionScriptJTree = actionScriptJTree
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTree'))
  java_overload(GenericProfileActionScriptJPanel, 'setActionScriptJTree', 1, jm_fn_4)
GenericProfileActionScriptJPanel.initComponents = =>
  self.jScrollPane1 = JScrollPane.new()
  self.actionScriptJTree = JTree.new()
  self\setLayout(GridLayout.new(1, 0))
  self.actionScriptJTree\setPreferredSize(Dimension.new(500, 500))
  jm_fn_5 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mouseClicked = (evt) =>
      (self.actionScriptJTreeMouseClicked and self or java_outer_self)\actionScriptJTreeMouseClicked(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mouseClicked', 1, jm_fn_6)
    o.mouseReleased = (evt) =>
      (self.actionScriptJTreeMouseReleased and self or java_outer_self)\actionScriptJTreeMouseReleased(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mouseReleased', 1, jm_fn_7)
    return o
  self.actionScriptJTree\addMouseListener((jm_fn_5)())
  self.jScrollPane1\setViewportView(self.actionScriptJTree)
  self\add(self.jScrollPane1)
  return
java_overload(GenericProfileActionScriptJPanel, 'initComponents', 0)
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
  java_overload(GenericProfileActionScriptJPanel, 'actionScriptJTreeMouseReleased', 1, jm_fn_8)
GenericProfileActionScriptJPanel.actionScriptJTreeMouseClicked = (evt) =>
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(GenericProfileActionScriptJPanel, 'actionScriptJTreeMouseClicked', 1, jm_fn_9)
return GenericProfileActionScriptJPanel

