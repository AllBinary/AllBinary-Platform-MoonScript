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
AlwaysActionScriptConditionJPanel = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel'] = AlwaysActionScriptConditionJPanel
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JComboBox = java_lazy('javax.swing.JComboBox')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
AlwaysActionScriptConditionInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionInterface')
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
AlwaysActionScriptConditionJPanel.__index = AlwaysActionScriptConditionJPanel
AlwaysActionScriptConditionJPanel.className = 'AlwaysActionScriptConditionJPanel'
AlwaysActionScriptConditionJPanel.javaClassName = 'org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel'
setmetatable(AlwaysActionScriptConditionJPanel, {__index: JPanel})
AlwaysActionScriptConditionJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.alwaysActionScriptConditionInterface == nil
    self.alwaysActionScriptConditionInterface = nil
  if self.alwaysActionJButton == nil
    self.alwaysActionJButton = nil
  if self.alwaysActionJDialog == nil
    self.alwaysActionJDialog = nil
  if self.alwaysJComboBox == nil
    self.alwaysJComboBox = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jLabel2 == nil
    self.jLabel2 = nil
  if self.okJButton == nil
    self.okJButton = nil
  if self.titleJLabel == nil
    self.titleJLabel = nil
  return
AlwaysActionScriptConditionJPanel._jinit = (self, alwaysActionScriptConditionInterface) ->
  java_super_init(JPanel, self)
  AlwaysActionScriptConditionJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.alwaysActionScriptConditionInterface = alwaysActionScriptConditionInterface
  self\set()
  return self
AlwaysActionScriptConditionJPanel.new = (...) ->
  self = setmetatable({}, AlwaysActionScriptConditionJPanel)
  AlwaysActionScriptConditionJPanel._jinit(self, ...)
  return self
AlwaysActionScriptConditionJPanel.set = =>
  if self.alwaysActionScriptConditionInterface\isIsOn()
    self.alwaysJComboBox\setSelectedIndex(0)
  else
    self.alwaysJComboBox\setSelectedIndex(1)
  self.alwaysActionScriptConditionInterface\log()
  return
java_overload(AlwaysActionScriptConditionJPanel, 'set', 0)
AlwaysActionScriptConditionJPanel.update = =>
  if rawequal(self.alwaysJComboBox\getSelectedIndex(), 0)
    self.alwaysActionScriptConditionInterface\setIsOn(true)
  else
    self.alwaysActionScriptConditionInterface\setIsOn(false)
  self.alwaysActionScriptConditionInterface\log()
  return
java_overload(AlwaysActionScriptConditionJPanel, 'update', 0)
AlwaysActionScriptConditionJPanel.getAlwaysActionJDialog = =>
  return self.alwaysActionJDialog
java_overload(AlwaysActionScriptConditionJPanel, 'getAlwaysActionJDialog', 0)
AlwaysActionScriptConditionJPanel.setAlwaysActionJDialog = (alwaysActionJDialog) =>
  self.alwaysActionJDialog = alwaysActionJDialog
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(AlwaysActionScriptConditionJPanel, 'setAlwaysActionJDialog', 1, jm_fn_3)
AlwaysActionScriptConditionJPanel.initComponents = =>
  self.alwaysActionJDialog = JDialog.new()
  self.titleJLabel = JLabel.new()
  self.okJButton = JButton.new()
  self.jLabel2 = JLabel.new()
  self.alwaysJComboBox = JComboBox.new()
  self.alwaysActionJButton = JButton.new()
  self.jLabel1 = JLabel.new()
  self.alwaysActionJDialog\setMinimumSize(Dimension.new(250, 150))
  self.titleJLabel\setText('Always Condition Options')
  self.okJButton\setText('OK')
  jm_fn_4 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_5)
    return o
  self.okJButton\addActionListener((jm_fn_4)())
  self.jLabel2\setText('On:')
  self.alwaysJComboBox\setModel(DefaultComboBoxModel.new({'true', 'false'}))
  alwaysActionJDialogLayout = GroupLayout.new(self.alwaysActionJDialog\getContentPane())
  self.alwaysActionJDialog\getContentPane()\setLayout(alwaysActionJDialogLayout)
  alwaysActionJDialogLayout\setHorizontalGroup(alwaysActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(alwaysActionJDialogLayout\createSequentialGroup()\addGroup(alwaysActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(alwaysActionJDialogLayout\createSequentialGroup()\addGap(47, 47, 47)\addGroup(alwaysActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addGroup(GroupLayout.Alignment.TRAILING, alwaysActionJDialogLayout\createSequentialGroup()\addComponent(self.jLabel2)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addComponent(self.titleJLabel)))\addGroup(alwaysActionJDialogLayout\createSequentialGroup()\addGap(79, 79, 79)\addComponent(self.okJButton)))\addContainerGap(45, require('java.lang.Short').MAX_VALUE)))
  alwaysActionJDialogLayout\setVerticalGroup(alwaysActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(alwaysActionJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.titleJLabel)\addGap(20, 20, 20)\addGroup(alwaysActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel2))\addGap(15, 15, 15)\addComponent(self.okJButton)\addContainerGap()))
  self\setMinimumSize(Dimension.new(100, 0))
  self.alwaysActionJButton\setText('Edit')
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.alwaysActionJButtonActionPerformed and self or java_outer_self)\alwaysActionJButtonActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7)
    return o
  self.alwaysActionJButton\addActionListener((jm_fn_6)())
  self.jLabel1\setText('Always:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 33, require('java.lang.Short').MAX_VALUE)\addComponent(self.alwaysActionJButton)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1)\addComponent(self.alwaysActionJButton)))
  return
java_overload(AlwaysActionScriptConditionJPanel, 'initComponents', 0)
AlwaysActionScriptConditionJPanel.okJButtonActionPerformed = (evt) =>
  self\update()
  self\getAlwaysActionJDialog()\setVisible(false)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(AlwaysActionScriptConditionJPanel, 'okJButtonActionPerformed', 1, jm_fn_8)
AlwaysActionScriptConditionJPanel.alwaysActionJButtonActionPerformed = (evt) =>
  self\getAlwaysActionJDialog()\setVisible(true)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(AlwaysActionScriptConditionJPanel, 'alwaysActionJButtonActionPerformed', 1, jm_fn_9)
return AlwaysActionScriptConditionJPanel

