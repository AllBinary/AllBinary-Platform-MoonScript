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
GenericProfileActionsJPanel.__index = GenericProfileActionsJPanel
GenericProfileActionsJPanel.className = 'GenericProfileActionsJPanel'
GenericProfileActionsJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel'
setmetatable(GenericProfileActionsJPanel, {__index: JPanel})
GenericProfileActionsJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pGenericProfileActionsJPanel = CommonStrings.getInstance()
  if self.genericProfileActions_pGenericProfileActionsJPanel == nil
    self.genericProfileActions_pGenericProfileActionsJPanel = nil
  if self.genericProfileActionJPanel_pGenericProfileActionsJPanel == nil
    self.genericProfileActionJPanel_pGenericProfileActionsJPanel = nil
  if self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel == nil
    self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel = nil
  if self.deleteActionJButton_pGenericProfileActionsJPanel == nil
    self.deleteActionJButton_pGenericProfileActionsJPanel = nil
  if self.genericProfileActionsJList_pGenericProfileActionsJPanel == nil
    self.genericProfileActionsJList_pGenericProfileActionsJPanel = nil
  if self.genericProfileActionsJPanel_pGenericProfileActionsJPanel == nil
    self.genericProfileActionsJPanel_pGenericProfileActionsJPanel = nil
  if self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel == nil
    self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel = nil
  if self.newActionJButton_pGenericProfileActionsJPanel == nil
    self.newActionJButton_pGenericProfileActionsJPanel = nil
  if self.newProfileActionJDialog_pGenericProfileActionsJPanel == nil
    self.newProfileActionJDialog_pGenericProfileActionsJPanel = nil
  if self.newProfileActionJLabel_pGenericProfileActionsJPanel == nil
    self.newProfileActionJLabel_pGenericProfileActionsJPanel = nil
  if self.newProfileActionJTextField_pGenericProfileActionsJPanel == nil
    self.newProfileActionJTextField_pGenericProfileActionsJPanel = nil
  if self.okNewProfileActionJButton_pGenericProfileActionsJPanel == nil
    self.okNewProfileActionJButton_pGenericProfileActionsJPanel = nil
  if self.saveJButton_pGenericProfileActionsJPanel == nil
    self.saveJButton_pGenericProfileActionsJPanel = nil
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
  self.newProfileActionJDialog_pGenericProfileActionsJPanel = JDialog.new()
  self.newProfileActionJLabel_pGenericProfileActionsJPanel = JLabel.new()
  self.okNewProfileActionJButton_pGenericProfileActionsJPanel = JButton.new()
  self.newProfileActionJTextField_pGenericProfileActionsJPanel = JTextField.new()
  self.genericProfileActionsJPanel_pGenericProfileActionsJPanel = JPanel.new()
  self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel = JScrollPane.new()
  self.genericProfileActionsJList_pGenericProfileActionsJPanel = JList.new()
  self.newActionJButton_pGenericProfileActionsJPanel = JButton.new()
  self.deleteActionJButton_pGenericProfileActionsJPanel = JButton.new()
  self.saveJButton_pGenericProfileActionsJPanel = JButton.new()
  self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel = JPanel.new()
  self.newProfileActionJDialog_pGenericProfileActionsJPanel\setMinimumSize(Dimension.new(250, 150))
  self.newProfileActionJDialog_pGenericProfileActionsJPanel\setResizable(false)
  self.newProfileActionJLabel_pGenericProfileActionsJPanel\setText('New Action Name')
  self.okNewProfileActionJButton_pGenericProfileActionsJPanel\setText('Ok')
  jm_fn_3 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okNewProfileActionJButtonActionPerformed and self or java_outer_self)\okNewProfileActionJButtonActionPerformed(evt)
      return
    jm_fn_4 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_4, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.okNewProfileActionJButton_pGenericProfileActionsJPanel\addActionListener((jm_fn_3)())
  newProfileActionJDialogLayout = GroupLayout.new(self.newProfileActionJDialog_pGenericProfileActionsJPanel\getContentPane())
  self.newProfileActionJDialog_pGenericProfileActionsJPanel\getContentPane()\setLayout(newProfileActionJDialogLayout)
  newProfileActionJDialogLayout\setHorizontalGroup(newProfileActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileActionJDialogLayout\createSequentialGroup()\addGroup(newProfileActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileActionJDialogLayout\createSequentialGroup()\addGap(93, 93, 93)\addComponent(self.okNewProfileActionJButton_pGenericProfileActionsJPanel))\addGroup(newProfileActionJDialogLayout\createSequentialGroup()\addGap(75, 75, 75)\addComponent(self.newProfileActionJLabel_pGenericProfileActionsJPanel))\addGroup(newProfileActionJDialogLayout\createSequentialGroup()\addGap(29, 29, 29)\addComponent(self.newProfileActionJTextField_pGenericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 178, GroupLayout.PREFERRED_SIZE)))\addContainerGap(34, require('java.lang.Short').MAX_VALUE)))
  newProfileActionJDialogLayout\setVerticalGroup(newProfileActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, newProfileActionJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.newProfileActionJLabel_pGenericProfileActionsJPanel)\addGap(21, 21, 21)\addComponent(self.newProfileActionJTextField_pGenericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 20, require('java.lang.Short').MAX_VALUE)\addComponent(self.okNewProfileActionJButton_pGenericProfileActionsJPanel)\addContainerGap()))
  self.genericProfileActionsJPanel_pGenericProfileActionsJPanel\setPreferredSize(Dimension.new(10000, 10000))
  jm_fn_5 = ->
    java_outer_self = self
    o = ListSelectionListener.new and ListSelectionListener.new() or setmetatable({}, {__index: ListSelectionListener})
    o.valueChanged = (evt) =>
      (self.genericProfileActionsJListValueChanged and self or java_outer_self)\genericProfileActionsJListValueChanged(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
    java_overload(o, 'valueChanged', 1, jm_fn_6, 'ClassOrInterfaceType:ListSelectionEvent')
    return o
  self.genericProfileActionsJList_pGenericProfileActionsJPanel\addListSelectionListener((jm_fn_5)())
  self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel\setViewportView(self.genericProfileActionsJList_pGenericProfileActionsJPanel)
  self.newActionJButton_pGenericProfileActionsJPanel\setText('New')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newActionJButtonActionPerformed and self or java_outer_self)\newActionJButtonActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.newActionJButton_pGenericProfileActionsJPanel\addActionListener((jm_fn_7)())
  self.deleteActionJButton_pGenericProfileActionsJPanel\setText('Delete')
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.deleteActionJButtonActionPerformed and self or java_outer_self)\deleteActionJButtonActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.deleteActionJButton_pGenericProfileActionsJPanel\addActionListener((jm_fn_9)())
  self.saveJButton_pGenericProfileActionsJPanel\setText('Save')
  jm_fn_11 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.saveJButtonActionPerformed and self or java_outer_self)\saveJButtonActionPerformed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_12, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.saveJButton_pGenericProfileActionsJPanel\addActionListener((jm_fn_11)())
  self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel\setMinimumSize(Dimension.new(500, 300))
  blankGenericProfileActionJPanelLayout = GroupLayout.new(self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel)
  self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel\setLayout(blankGenericProfileActionJPanelLayout)
  blankGenericProfileActionJPanelLayout\setHorizontalGroup(blankGenericProfileActionJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 500, require('java.lang.Short').MAX_VALUE))
  blankGenericProfileActionJPanelLayout\setVerticalGroup(blankGenericProfileActionJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 296, require('java.lang.Short').MAX_VALUE))
  genericProfileActionsJPanelLayout = GroupLayout.new(self.genericProfileActionsJPanel_pGenericProfileActionsJPanel)
  self.genericProfileActionsJPanel_pGenericProfileActionsJPanel\setLayout(genericProfileActionsJPanelLayout)
  genericProfileActionsJPanelLayout\setHorizontalGroup(genericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfileActionsJPanelLayout\createSequentialGroup()\addComponent(self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 95, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))\addGroup(genericProfileActionsJPanelLayout\createSequentialGroup()\addComponent(self.newActionJButton_pGenericProfileActionsJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.deleteActionJButton_pGenericProfileActionsJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.saveJButton_pGenericProfileActionsJPanel)\addContainerGap()))
  genericProfileActionsJPanelLayout\setVerticalGroup(genericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfileActionsJPanelLayout\createSequentialGroup()\addGroup(genericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.newActionJButton_pGenericProfileActionsJPanel)\addComponent(self.deleteActionJButton_pGenericProfileActionsJPanel)\addComponent(self.saveJButton_pGenericProfileActionsJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(genericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addComponent(self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel, 0, 296, require('java.lang.Short').MAX_VALUE)\addComponent(self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel, GroupLayout.DEFAULT_SIZE, 296, require('java.lang.Short').MAX_VALUE))\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.genericProfileActionsJPanel_pGenericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 596, GroupLayout.PREFERRED_SIZE)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.genericProfileActionsJPanel_pGenericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 336, GroupLayout.PREFERRED_SIZE))
  return
java_overload(GenericProfileActionsJPanel, 'initComponents', 0, nil, '')
GenericProfileActionsJPanel.setModel = =>
  defaultListModelHelper = self\getGenericProfileActions()\getDefaultListModelHelper()
  if defaultListModelHelper\getListModel()\getSize() > 0
    self.genericProfileActionsJList_pGenericProfileActionsJPanel\setModel(defaultListModelHelper\getListModel())
  return
java_overload(GenericProfileActionsJPanel, 'setModel', 0, nil, '')
GenericProfileActionsJPanel.saveJButtonActionPerformed = (evt) =>
  jm_fn_13 = ->
    self\getGenericProfileActions()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericProfileActionsJPanel.EXCEPTION, self, 'saveJButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionsJPanel, 'saveJButtonActionPerformed', 1, jm_fn_14, 'ClassOrInterfaceType:ActionEvent')
GenericProfileActionsJPanel.updateProfileActionUI = (profileActionNameString) =>
  self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel\removeAll()
  if not rawequal(profileActionNameString, nil)
    genericProfileAction = self\getGenericProfileActions()\getAction(profileActionNameString)
    self\setGenericProfileActionJPanel(GenericProfileActionJPanel.new())
    self\getGenericProfileActionJPanel()\setGenericProfileAction(genericProfileAction)
    self\getGenericProfileActionJPanel()\updateProfileActionUI()
    layout = self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel\getLayout()
    layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE)\addComponent(self\getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 256, require('java.lang.Short').MAX_VALUE)\addComponent(self\getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    self.logUtil\putF('Setting Configuration Profile Actions JPanel', self, 'genericProfileActionsJListValueChanged')
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(GenericProfileActionsJPanel, 'updateProfileActionUI', 1, jm_fn_15, 'ClassOrInterfaceType:String')
GenericProfileActionsJPanel.genericProfileActionsJListValueChanged = (evt) =>
  jm_fn_16 = ->
    profileActionNameString = self.genericProfileActionsJList_pGenericProfileActionsJPanel\getSelectedValue()
    self\updateProfileActionUI(profileActionNameString)
    return
  try_ok, try_error, try_value = pcall(jm_fn_16)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericProfileActionsJPanel.EXCEPTION, self, 'genericProfileActionsJListValueChanged', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
  java_overload(GenericProfileActionsJPanel, 'genericProfileActionsJListValueChanged', 1, jm_fn_17, 'ClassOrInterfaceType:ListSelectionEvent')
GenericProfileActionsJPanel.okNewProfileActionJButtonActionPerformed = (evt) =>
  jm_fn_18 = ->
    newActionName = self.newProfileActionJTextField_pGenericProfileActionsJPanel\getText()
    self\getGenericProfileActions()\add(newActionName)
    self\setModel()
    self.genericProfileActionsJList_pGenericProfileActionsJPanel\setSelectedValue(newActionName, true)
    self.newProfileActionJDialog_pGenericProfileActionsJPanel\setVisible(false)
    self\updateProfileActionUI(newActionName)
    return
  try_ok, try_error, try_value = pcall(jm_fn_18)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericProfileActionsJPanel.EXCEPTION, self, 'okNewProfileActionJButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionsJPanel, 'okNewProfileActionJButtonActionPerformed', 1, jm_fn_19, 'ClassOrInterfaceType:ActionEvent')
GenericProfileActionsJPanel.deleteActionJButtonActionPerformed = (evt) =>
  jm_fn_20 = ->
    anyType = self.genericProfileActionsJList_pGenericProfileActionsJPanel\getSelectedValues()
    for index = 0, (anyType.n or (#anyType)) - 1
      nextSelectedValueString = anyType[index + 1]
      self\getGenericProfileActions()\remove(nextSelectedValueString)
    self\selectFirstElement()
    return
  try_ok, try_error, try_value = pcall(jm_fn_20)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericProfileActionsJPanel.EXCEPTION, self, 'deleteActionJButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionsJPanel, 'deleteActionJButtonActionPerformed', 1, jm_fn_21, 'ClassOrInterfaceType:ActionEvent')
GenericProfileActionsJPanel.selectFirstElement = =>
  self\setModel()
  if self.genericProfileActionsJList_pGenericProfileActionsJPanel\getModel()\getSize() > 0
    self.genericProfileActionsJList_pGenericProfileActionsJPanel\setSelectedValue(self.genericProfileActionsJList_pGenericProfileActionsJPanel\getModel()\getElementAt(0), true)
    self\updateProfileActionUI(self.genericProfileActionsJList_pGenericProfileActionsJPanel\getModel()\getElementAt(0))
  else
    self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel\removeAll()
    self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel\repaint()
  return
java_overload(GenericProfileActionsJPanel, 'selectFirstElement', 0, nil, '')
GenericProfileActionsJPanel.getGenericProfileActionJPanel = =>
  return self.genericProfileActionJPanel_pGenericProfileActionsJPanel
java_overload(GenericProfileActionsJPanel, 'getGenericProfileActionJPanel', 0, nil, '')
GenericProfileActionsJPanel.setGenericProfileActionJPanel = (genericProfileActionJPanel) =>
  self.genericProfileActionJPanel_pGenericProfileActionsJPanel = genericProfileActionJPanel
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActionJPanel'))
  java_overload(GenericProfileActionsJPanel, 'setGenericProfileActionJPanel', 1, jm_fn_22, 'ClassOrInterfaceType:GenericProfileActionJPanel')
GenericProfileActionsJPanel.getGenericProfileActions = =>
  return self.genericProfileActions_pGenericProfileActionsJPanel
java_overload(GenericProfileActionsJPanel, 'getGenericProfileActions', 0, nil, '')
GenericProfileActionsJPanel.setGenericProfileActions = (genericProfileActions) =>
  self.genericProfileActions_pGenericProfileActionsJPanel = genericProfileActions
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActions'))
  java_overload(GenericProfileActionsJPanel, 'setGenericProfileActions', 1, jm_fn_23, 'ClassOrInterfaceType:GenericProfileActions')
GenericProfileActionsJPanel.newActionJButtonActionPerformed = (evt) =>
  self.newProfileActionJDialog_pGenericProfileActionsJPanel\setVisible(true)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericProfileActionsJPanel, 'newActionJButtonActionPerformed', 1, jm_fn_24, 'ClassOrInterfaceType:ActionEvent')
return GenericProfileActionsJPanel

