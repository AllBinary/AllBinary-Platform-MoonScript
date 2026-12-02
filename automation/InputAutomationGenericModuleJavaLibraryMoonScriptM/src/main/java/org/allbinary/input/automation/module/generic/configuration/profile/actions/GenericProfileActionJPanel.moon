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
GenericProfileActionJPanel = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel'] = GenericProfileActionJPanel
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
JTreeInterfaceFactory = java_lazy('org.allbinary.input.automation.actions.script.JTreeInterfaceFactory')
AlwaysActionScriptCondition = java_lazy('org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition')
ColorAtActionScriptCondition = java_lazy('org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition')
ProfileActionScriptConditionInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface')
TimeIntervalActionScriptCondition = java_lazy('org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition')
GenericProfileActionScriptJPanel = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Dimension = java_lazy('java.awt.Dimension')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JScrollPane = java_lazy('javax.swing.JScrollPane')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
GenericProfileAction = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction')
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
GenericProfileActionJPanel.__index = GenericProfileActionJPanel
GenericProfileActionJPanel.className = 'GenericProfileActionJPanel'
GenericProfileActionJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel'
setmetatable(GenericProfileActionJPanel, {__index: JPanel})
GenericProfileActionJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.genericProfileAction == nil
    self.genericProfileAction = nil
  if self.genericProfileActionScriptJPanel == nil
    self.genericProfileActionScriptJPanel = nil
  if self.blankProfileActionScriptJPanel == nil
    self.blankProfileActionScriptJPanel = nil
  if self.genericProfileActionScriptJScrollPane == nil
    self.genericProfileActionScriptJScrollPane = nil
  if self.ifJLabel == nil
    self.ifJLabel = nil
  if self.newAlwaysJButton == nil
    self.newAlwaysJButton = nil
  if self.newColorAtJButton == nil
    self.newColorAtJButton = nil
  if self.newTimeIntervalJButton == nil
    self.newTimeIntervalJButton = nil
  return
GenericProfileActionJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  GenericProfileActionJPanel._init_fields(self)
  self\initComponents()
  return self
GenericProfileActionJPanel.new = (...) ->
  self = setmetatable({}, GenericProfileActionJPanel)
  GenericProfileActionJPanel._jinit(self, ...)
  return self
GenericProfileActionJPanel.updateProfileActionUI = =>
  self.blankProfileActionScriptJPanel\removeAll()
  genericProfileActionScriptJPanel = GenericProfileActionScriptJPanel.new()
  JTreeInterfaceFactory.getInstance()\set(genericProfileActionScriptJPanel)
  self\setGenericProfileActionScriptJPanel(genericProfileActionScriptJPanel)
  self\getGenericProfileActionScriptJPanel()\setGenericProfileActionScript(self\getGenericProfileAction()\getGenericProfileActionScript())
  self\getGenericProfileActionScriptJPanel()\updateJTree()
  layout = self.blankProfileActionScriptJPanel\getLayout()
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE)\addComponent(self\getGenericProfileActionScriptJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 256, require('java.lang.Short').MAX_VALUE)\addComponent(self\getGenericProfileActionScriptJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
  self.logUtil\putF('Updated UI', self, 'updateUI')
  return
java_overload(GenericProfileActionJPanel, 'updateProfileActionUI', 0)
GenericProfileActionJPanel.getGenericProfileAction = =>
  return self.genericProfileAction
java_overload(GenericProfileActionJPanel, 'getGenericProfileAction', 0)
GenericProfileActionJPanel.setGenericProfileAction = (genericProfileAction) =>
  self.genericProfileAction = genericProfileAction
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileAction'))
  java_overload(GenericProfileActionJPanel, 'setGenericProfileAction', 1, jm_fn_3)
GenericProfileActionJPanel.getGenericProfileActionScriptJPanel = =>
  return self.genericProfileActionScriptJPanel
java_overload(GenericProfileActionJPanel, 'getGenericProfileActionScriptJPanel', 0)
GenericProfileActionJPanel.setGenericProfileActionScriptJPanel = (genericProfileActionScriptJPanel) =>
  self.genericProfileActionScriptJPanel = genericProfileActionScriptJPanel
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActionScriptJPanel'))
  java_overload(GenericProfileActionJPanel, 'setGenericProfileActionScriptJPanel', 1, jm_fn_4)
GenericProfileActionJPanel.initComponents = =>
  self.genericProfileActionScriptJScrollPane = JScrollPane.new()
  self.blankProfileActionScriptJPanel = JPanel.new()
  self.ifJLabel = JLabel.new()
  self.newColorAtJButton = JButton.new()
  self.newTimeIntervalJButton = JButton.new()
  self.newAlwaysJButton = JButton.new()
  self\setMinimumSize(Dimension.new(440, 275))
  self\setPreferredSize(Dimension.new(440, 275))
  self.genericProfileActionScriptJScrollPane\setPreferredSize(Dimension.new(474, 270))
  self.blankProfileActionScriptJPanel\setMinimumSize(Dimension.new(400, 200))
  blankProfileActionScriptJPanelLayout = GroupLayout.new(self.blankProfileActionScriptJPanel)
  self.blankProfileActionScriptJPanel\setLayout(blankProfileActionScriptJPanelLayout)
  blankProfileActionScriptJPanelLayout\setHorizontalGroup(blankProfileActionScriptJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 9996, require('java.lang.Short').MAX_VALUE))
  blankProfileActionScriptJPanelLayout\setVerticalGroup(blankProfileActionScriptJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 9967, require('java.lang.Short').MAX_VALUE))
  self.genericProfileActionScriptJScrollPane\setViewportView(self.blankProfileActionScriptJPanel)
  self.ifJLabel\setText('Conditions:')
  self.newColorAtJButton\setText('Color Range At')
  jm_fn_5 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newColorAtJButtonActionPerformed and self or java_outer_self)\newColorAtJButtonActionPerformed(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_6)
    return o
  self.newColorAtJButton\addActionListener((jm_fn_5)())
  self.newTimeIntervalJButton\setText('Time Interval')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newTimeIntervalJButtonActionPerformed and self or java_outer_self)\newTimeIntervalJButtonActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8)
    return o
  self.newTimeIntervalJButton\addActionListener((jm_fn_7)())
  self.newAlwaysJButton\setText('Always On/Off')
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newAlwaysJButtonActionPerformed and self or java_outer_self)\newAlwaysJButtonActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10)
    return o
  self.newAlwaysJButton\addActionListener((jm_fn_9)())
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.ifJLabel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newColorAtJButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newTimeIntervalJButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.newAlwaysJButton)\addContainerGap(61, require('java.lang.Short').MAX_VALUE))\addComponent(self.genericProfileActionScriptJScrollPane, GroupLayout.DEFAULT_SIZE, 440, require('java.lang.Short').MAX_VALUE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.ifJLabel, GroupLayout.PREFERRED_SIZE, 14, GroupLayout.PREFERRED_SIZE)\addComponent(self.newColorAtJButton)\addComponent(self.newTimeIntervalJButton)\addComponent(self.newAlwaysJButton))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.genericProfileActionScriptJScrollPane, GroupLayout.DEFAULT_SIZE, 246, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(GenericProfileActionJPanel, 'initComponents', 0)
GenericProfileActionJPanel.newTimeIntervalJButtonActionPerformed = (evt) =>
  self.logUtil\putF('New Time Interval Action Condition', self, 'newTimeIntervalJButtonActionPerformed')
  self\getGenericProfileAction()\getGenericProfileActionScript()\addCondition(TimeIntervalActionScriptCondition.new())
  self\updateProfileActionUI()
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionJPanel, 'newTimeIntervalJButtonActionPerformed', 1, jm_fn_11)
GenericProfileActionJPanel.newAlwaysJButtonActionPerformed = (evt) =>
  self.logUtil\putF('New EveryTime Action Condition', self, 'newEveryTimeJButtonActionPerformed')
  self\getGenericProfileAction()\getGenericProfileActionScript()\addCondition(AlwaysActionScriptCondition.new())
  self\updateProfileActionUI()
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionJPanel, 'newAlwaysJButtonActionPerformed', 1, jm_fn_12)
GenericProfileActionJPanel.newColorAtJButtonActionPerformed = (evt) =>
  self.logUtil\putF('New Color At Action Condition', self, 'newColorAtJButtonActionPerformed')
  self\getGenericProfileAction()\getGenericProfileActionScript()\addCondition(ColorAtActionScriptCondition.new())
  self\updateProfileActionUI()
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionJPanel, 'newColorAtJButtonActionPerformed', 1, jm_fn_13)
return GenericProfileActionJPanel

