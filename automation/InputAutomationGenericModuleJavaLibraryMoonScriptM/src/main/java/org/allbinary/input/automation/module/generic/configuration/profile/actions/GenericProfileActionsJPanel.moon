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
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions
GenericProfileActionsJPanel = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel'] = GenericProfileActionsJPanel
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
DefaultListModelHelper = java_lazy('org.allbinary.input.automation.module.DefaultListModelHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JList = java_lazy('javax.swing.JList')
JPanel = java_lazy('javax.swing.JPanel')
JScrollPane = java_lazy('javax.swing.JScrollPane')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
ListSelectionEvent = java_lazy('javax.swing.event.ListSelectionEvent')
ListSelectionListener = java_lazy('javax.swing.event.ListSelectionListener')
GenericProfileAction = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction')
GenericProfileActionJPanel = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel')
GenericProfileActions = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions')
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
GenericProfileActionsJPanel.__index = GenericProfileActionsJPanel
GenericProfileActionsJPanel.className = 'GenericProfileActionsJPanel'
GenericProfileActionsJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel'
setmetatable(GenericProfileActionsJPanel, {__index: JPanel})
GenericProfileActionsJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.genericProfileActions == nil
    self.genericProfileActions = nil
  if self.genericProfileActionJPanel == nil
    self.genericProfileActionJPanel = nil
  if self.blankGenericProfileActionJPanel == nil
    self.blankGenericProfileActionJPanel = nil
  if self.deleteActionJButton == nil
    self.deleteActionJButton = nil
  if self.genericProfileActionsJList == nil
    self.genericProfileActionsJList = nil
  if self.genericProfileActionsJPanel == nil
    self.genericProfileActionsJPanel = nil
  if self.genericProfileActionsJScrollPane == nil
    self.genericProfileActionsJScrollPane = nil
  if self.newActionJButton == nil
    self.newActionJButton = nil
  if self.newProfileActionJDialog == nil
    self.newProfileActionJDialog = nil
  if self.newProfileActionJLabel == nil
    self.newProfileActionJLabel = nil
  if self.newProfileActionJTextField == nil
    self.newProfileActionJTextField = nil
  if self.okNewProfileActionJButton == nil
    self.okNewProfileActionJButton = nil
  if self.saveJButton == nil
    self.saveJButton = nil
  return
GenericProfileActionsJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  GenericProfileActionsJPanel._init_fields(self)
  self\initComponents()
  return self
GenericProfileActionsJPanel.new = (...) ->
  self = setmetatable({}, GenericProfileActionsJPanel)
  GenericProfileActionsJPanel._jinit(self, ...)
  return self
GenericProfileActionsJPanel.initComponents = =>
  self.newProfileActionJDialog = JDialog.new()
  self.newProfileActionJLabel = JLabel.new()
  self.okNewProfileActionJButton = JButton.new()
  self.newProfileActionJTextField = JTextField.new()
  self.genericProfileActionsJPanel = JPanel.new()
  self.genericProfileActionsJScrollPane = JScrollPane.new()
  self.genericProfileActionsJList = JList.new()
  self.newActionJButton = JButton.new()
  self.deleteActionJButton = JButton.new()
  self.saveJButton = JButton.new()
  self.blankGenericProfileActionJPanel = JPanel.new()
  self.newProfileActionJDialog\setMinimumSize(Dimension.new(250, 150))
  self.newProfileActionJDialog\setResizable(false)
  self.newProfileActionJLabel\setText('New Action Name')
  self.okNewProfileActionJButton\setText('Ok')
  jm_fn_3 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okNewProfileActionJButtonActionPerformed and self or java_outer_self)\okNewProfileActionJButtonActionPerformed(evt)
      return
    jm_fn_4 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_4)
    return o
  self.okNewProfileActionJButton\addActionListener((jm_fn_3)())
  newProfileActionJDialogLayout = GroupLayout.new(self.newProfileActionJDialog\getContentPane())
  self.newProfileActionJDialog\getContentPane()\setLayout(newProfileActionJDialogLayout)
  newProfileActionJDialogLayout\setHorizontalGroup(newProfileActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileActionJDialogLayout\createSequentialGroup()\addGroup(newProfileActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileActionJDialogLayout\createSequentialGroup()\addGap(93, 93, 93)\addComponent(self.okNewProfileActionJButton))\addGroup(newProfileActionJDialogLayout\createSequentialGroup()\addGap(75, 75, 75)\addComponent(self.newProfileActionJLabel))\addGroup(newProfileActionJDialogLayout\createSequentialGroup()\addGap(29, 29, 29)\addComponent(self.newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, 178, GroupLayout.PREFERRED_SIZE)))\addContainerGap(34, require('java.lang.Short').MAX_VALUE)))
  newProfileActionJDialogLayout\setVerticalGroup(newProfileActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, newProfileActionJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.newProfileActionJLabel)\addGap(21, 21, 21)\addComponent(self.newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 20, require('java.lang.Short').MAX_VALUE)\addComponent(self.okNewProfileActionJButton)\addContainerGap()))
  self.genericProfileActionsJPanel\setPreferredSize(Dimension.new(10000, 10000))
  jm_fn_5 = ->
    java_outer_self = self
    o = ListSelectionListener.new and ListSelectionListener.new() or setmetatable({}, {__index: ListSelectionListener})
    o.valueChanged = (evt) =>
      (self.genericProfileActionsJListValueChanged and self or java_outer_self)\genericProfileActionsJListValueChanged(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
    java_overload(o, 'valueChanged', 1, jm_fn_6)
    return o
  self.genericProfileActionsJList\addListSelectionListener((jm_fn_5)())
  self.genericProfileActionsJScrollPane\setViewportView(self.genericProfileActionsJList)
  self.newActionJButton\setText('New')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newActionJButtonActionPerformed and self or java_outer_self)\newActionJButtonActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8)
    return o
  self.newActionJButton\addActionListener((jm_fn_7)())
  self.deleteActionJButton\setText('Delete')
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.deleteActionJButtonActionPerformed and self or java_outer_self)\deleteActionJButtonActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10)
    return o
  self.deleteActionJButton\addActionListener((jm_fn_9)())
  self.saveJButton\setText('Save')
  jm_fn_11 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.saveJButtonActionPerformed and self or java_outer_self)\saveJButtonActionPerformed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_12)
    return o
  self.saveJButton\addActionListener((jm_fn_11)())
  self.blankGenericProfileActionJPanel\setMinimumSize(Dimension.new(500, 300))
  blankGenericProfileActionJPanelLayout = GroupLayout.new(self.blankGenericProfileActionJPanel)
  self.blankGenericProfileActionJPanel\setLayout(blankGenericProfileActionJPanelLayout)
  blankGenericProfileActionJPanelLayout\setHorizontalGroup(blankGenericProfileActionJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 500, require('java.lang.Short').MAX_VALUE))
  blankGenericProfileActionJPanelLayout\setVerticalGroup(blankGenericProfileActionJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 296, require('java.lang.Short').MAX_VALUE))
  genericProfileActionsJPanelLayout = GroupLayout.new(self.genericProfileActionsJPanel)
  self.genericProfileActionsJPanel\setLayout(genericProfileActionsJPanelLayout)
  genericProfileActionsJPanelLayout\setHorizontalGroup(genericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfileActionsJPanelLayout\createSequentialGroup()\addComponent(self.genericProfileActionsJScrollPane, GroupLayout.PREFERRED_SIZE, 95, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.blankGenericProfileActionJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))\addGroup(genericProfileActionsJPanelLayout\createSequentialGroup()\addComponent(self.newActionJButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.deleteActionJButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.saveJButton)\addContainerGap()))
  genericProfileActionsJPanelLayout\setVerticalGroup(genericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfileActionsJPanelLayout\createSequentialGroup()\addGroup(genericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.newActionJButton)\addComponent(self.deleteActionJButton)\addComponent(self.saveJButton))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(genericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addComponent(self.blankGenericProfileActionJPanel, 0, 296, require('java.lang.Short').MAX_VALUE)\addComponent(self.genericProfileActionsJScrollPane, GroupLayout.DEFAULT_SIZE, 296, require('java.lang.Short').MAX_VALUE))\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 596, GroupLayout.PREFERRED_SIZE)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 336, GroupLayout.PREFERRED_SIZE))
  return
java_overload(GenericProfileActionsJPanel, 'initComponents', 0)
GenericProfileActionsJPanel.setModel = =>
  defaultListModelHelper = self\getGenericProfileActions()\getDefaultListModelHelper()
  if defaultListModelHelper\getListModel()\getSize() > 0
    self.genericProfileActionsJList\setModel(defaultListModelHelper\getListModel())
  return
java_overload(GenericProfileActionsJPanel, 'setModel', 0)
GenericProfileActionsJPanel.saveJButtonActionPerformed = (evt) =>
  jm_fn_13 = ->
    self\getGenericProfileActions()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'saveJButtonActionPerformed', e)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionsJPanel, 'saveJButtonActionPerformed', 1, jm_fn_14)
GenericProfileActionsJPanel.updateProfileActionUI = (profileActionNameString) =>
  self.blankGenericProfileActionJPanel\removeAll()
  if not rawequal(profileActionNameString, nil)
    genericProfileAction = self\getGenericProfileActions()\getAction(profileActionNameString)
    self\setGenericProfileActionJPanel(GenericProfileActionJPanel.new())
    self\getGenericProfileActionJPanel()\setGenericProfileAction(genericProfileAction)
    self\getGenericProfileActionJPanel()\updateProfileActionUI()
    layout = self.blankGenericProfileActionJPanel\getLayout()
    layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE)\addComponent(self\getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 256, require('java.lang.Short').MAX_VALUE)\addComponent(self\getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    self.logUtil\putF('Setting Configuration Profile Actions JPanel', self, 'genericProfileActionsJListValueChanged')
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(GenericProfileActionsJPanel, 'updateProfileActionUI', 1, jm_fn_15)
GenericProfileActionsJPanel.genericProfileActionsJListValueChanged = (evt) =>
  jm_fn_16 = ->
    profileActionNameString = self.genericProfileActionsJList\getSelectedValue()
    self\updateProfileActionUI(profileActionNameString)
    return
  try_ok, try_error, try_value = pcall(jm_fn_16)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'genericProfileActionsJListValueChanged', e)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
  java_overload(GenericProfileActionsJPanel, 'genericProfileActionsJListValueChanged', 1, jm_fn_17)
GenericProfileActionsJPanel.okNewProfileActionJButtonActionPerformed = (evt) =>
  jm_fn_18 = ->
    newActionName = self.newProfileActionJTextField\getText()
    self\getGenericProfileActions()\add(newActionName)
    self\setModel()
    self.genericProfileActionsJList\setSelectedValue(newActionName, true)
    self.newProfileActionJDialog\setVisible(false)
    self\updateProfileActionUI(newActionName)
    return
  try_ok, try_error, try_value = pcall(jm_fn_18)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'okNewProfileActionJButtonActionPerformed', e)
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionsJPanel, 'okNewProfileActionJButtonActionPerformed', 1, jm_fn_19)
GenericProfileActionsJPanel.deleteActionJButtonActionPerformed = (evt) =>
  jm_fn_20 = ->
    anyType = self.genericProfileActionsJList\getSelectedValues()
    for index = 0, (anyType.n or (#anyType)) - 1
      nextSelectedValueString = anyType[index + 1]
      self\getGenericProfileActions()\remove(nextSelectedValueString)
    self\selectFirstElement()
    return
  try_ok, try_error, try_value = pcall(jm_fn_20)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'deleteActionJButtonActionPerformed', e)
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionsJPanel, 'deleteActionJButtonActionPerformed', 1, jm_fn_21)
GenericProfileActionsJPanel.selectFirstElement = =>
  self\setModel()
  if self.genericProfileActionsJList\getModel()\getSize() > 0
    self.genericProfileActionsJList\setSelectedValue(self.genericProfileActionsJList\getModel()\getElementAt(0), true)
    self\updateProfileActionUI(self.genericProfileActionsJList\getModel()\getElementAt(0))
  else
    self.blankGenericProfileActionJPanel\removeAll()
    self.blankGenericProfileActionJPanel\repaint()
  return
java_overload(GenericProfileActionsJPanel, 'selectFirstElement', 0)
GenericProfileActionsJPanel.getGenericProfileActionJPanel = =>
  return self.genericProfileActionJPanel
java_overload(GenericProfileActionsJPanel, 'getGenericProfileActionJPanel', 0)
GenericProfileActionsJPanel.setGenericProfileActionJPanel = (genericProfileActionJPanel) =>
  self.genericProfileActionJPanel = genericProfileActionJPanel
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActionJPanel'))
  java_overload(GenericProfileActionsJPanel, 'setGenericProfileActionJPanel', 1, jm_fn_22)
GenericProfileActionsJPanel.getGenericProfileActions = =>
  return self.genericProfileActions
java_overload(GenericProfileActionsJPanel, 'getGenericProfileActions', 0)
GenericProfileActionsJPanel.setGenericProfileActions = (genericProfileActions) =>
  self.genericProfileActions = genericProfileActions
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActions'))
  java_overload(GenericProfileActionsJPanel, 'setGenericProfileActions', 1, jm_fn_23)
GenericProfileActionsJPanel.newActionJButtonActionPerformed = (evt) =>
  self.newProfileActionJDialog\setVisible(true)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionsJPanel, 'newActionJButtonActionPerformed', 1, jm_fn_24)
return GenericProfileActionsJPanel

