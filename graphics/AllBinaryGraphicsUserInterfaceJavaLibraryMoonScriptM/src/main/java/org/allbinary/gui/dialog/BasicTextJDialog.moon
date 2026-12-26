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
-- package org.allbinary.gui.dialog
BasicTextJDialog = {}
package.loaded['org.allbinary.gui.dialog.BasicTextJDialog'] = BasicTextJDialog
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
ARunnable = java_lazy('org.allbinary.thread.ARunnable')
EventQueue = java_lazy('java.awt.EventQueue')
Frame = java_lazy('java.awt.Frame')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JDialog = java_lazy('javax.swing.JDialog')
JFrame = java_lazy('javax.swing.JFrame')
JLabel = java_lazy('javax.swing.JLabel')
WindowConstants = java_lazy('javax.swing.WindowConstants')
CloseJDialogListenerInterface = java_lazy('org.allbinary.gui.dialog.CloseJDialogListenerInterface')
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
BasicTextJDialog.__index = BasicTextJDialog
BasicTextJDialog.className = 'BasicTextJDialog'
BasicTextJDialog.javaClassName = 'org.allbinary.gui.dialog.BasicTextJDialog'
setmetatable(BasicTextJDialog, {__index: JDialog})
BasicTextJDialog._init_fields = =>
  if self.closeListenerInterface_pBasicTextJDialog == nil
    self.closeListenerInterface_pBasicTextJDialog = nil
  if self.jButton1_pBasicTextJDialog == nil
    self.jButton1_pBasicTextJDialog = nil
  if self.textJLabel_pBasicTextJDialog == nil
    self.textJLabel_pBasicTextJDialog = nil
  return
BasicTextJDialog._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 3
    return BasicTextJDialog._new3(self, ...)
  elseif count == 1
    return BasicTextJDialog._new1(self, ...)
  error('No constructor of BasicTextJDialog takes ' .. count .. ' arguments')
  return
BasicTextJDialog.new = (...) ->
  self = setmetatable({}, BasicTextJDialog)
  BasicTextJDialog._jinit(self, ...)
  return self
BasicTextJDialog._new3 = (self, parent, modal, text) ->
  java_super_init(JDialog, self, parent, modal)
  BasicTextJDialog._init_fields(self)
  self\initComponents()
  self\setText(text)
  return self
BasicTextJDialog.setText = (text) =>
  self.textJLabel_pBasicTextJDialog\setText(text)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(BasicTextJDialog, 'setText', 1, jm_fn_3, 'ClassOrInterfaceType:String')
BasicTextJDialog.addCloseListener = (closeListenerInterface) =>
  self.closeListenerInterface_pBasicTextJDialog = closeListenerInterface
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CloseJDialogListenerInterface'))
  java_overload(BasicTextJDialog, 'addCloseListener', 1, jm_fn_4, 'ClassOrInterfaceType:CloseJDialogListenerInterface')
BasicTextJDialog._new1 = (self, text) ->
  java_super_init(JDialog, self)
  BasicTextJDialog._init_fields(self)
  self\initComponents()
  self.textJLabel_pBasicTextJDialog\setText(text)
  return self
BasicTextJDialog.initComponents = =>
  self.jButton1_pBasicTextJDialog = JButton.new()
  self.textJLabel_pBasicTextJDialog = JLabel.new()
  self\setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE)
  self.jButton1_pBasicTextJDialog\setText('OK')
  jm_fn_5 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton1ActionPerformed and self or java_outer_self)\jButton1ActionPerformed(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_6, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.jButton1_pBasicTextJDialog\addActionListener((jm_fn_5)())
  self.textJLabel_pBasicTextJDialog\setText('No Text Set')
  layout = GroupLayout.new(self\getContentPane())
  self\getContentPane()\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGap(80, 80, 80)\addComponent(self.jButton1_pBasicTextJDialog))\addGroup(layout\createSequentialGroup()\addContainerGap()\addComponent(self.textJLabel_pBasicTextJDialog, GroupLayout.DEFAULT_SIZE, 184, require('java.lang.Short').MAX_VALUE)))\addContainerGap()))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGap(20, 20, 20)\addComponent(self.textJLabel_pBasicTextJDialog, GroupLayout.PREFERRED_SIZE, 20, GroupLayout.PREFERRED_SIZE)\addGap(30, 30, 30)\addComponent(self.jButton1_pBasicTextJDialog)))
  self\pack()
  return
java_overload(BasicTextJDialog, 'initComponents', 0, nil, '')
BasicTextJDialog.jButton1ActionPerformed = (evt) =>
  self\setVisible(false)
  if not rawequal(self.closeListenerInterface_pBasicTextJDialog, nil)
    self.closeListenerInterface_pBasicTextJDialog\onClose()
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(BasicTextJDialog, 'jButton1ActionPerformed', 1, jm_fn_7, 'ClassOrInterfaceType:ActionEvent')
BasicTextJDialog.main = (args) ->
  jm_fn_8 = ->
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      BasicTextJDialog.new(JFrame.new(), true, 'Test')\setVisible(true)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  EventQueue.invokeLater((jm_fn_8)())
  return
return BasicTextJDialog

