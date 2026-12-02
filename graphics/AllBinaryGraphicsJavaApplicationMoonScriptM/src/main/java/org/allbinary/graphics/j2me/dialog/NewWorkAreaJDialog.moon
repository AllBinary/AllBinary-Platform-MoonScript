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
-- package org.allbinary.graphics.j2me.dialog
NewWorkAreaJDialog = {}
package.loaded['org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog'] = NewWorkAreaJDialog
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
Dimension = java_lazy('java.awt.Dimension')
GridLayout = java_lazy('java.awt.GridLayout')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
JTextField = java_lazy('javax.swing.JTextField')
JButton = java_lazy('javax.swing.JButton')
JLabel = java_lazy('javax.swing.JLabel')
GraphicsException = java_lazy('org.allbinary.graphics.j2me.GraphicsException')
MyFrame = java_lazy('org.allbinary.graphics.j2me.MyFrame')
WorkAreaJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaJPanel')
WorkAreaJPanelInterface = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface')
Frame = java_lazy('java.awt.Frame')
WindowAdapter = java_lazy('java.awt.event.WindowAdapter')
WindowEvent = java_lazy('java.awt.event.WindowEvent')
JDialog = java_lazy('javax.swing.JDialog')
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
NewWorkAreaJDialog.__index = NewWorkAreaJDialog
NewWorkAreaJDialog.className = 'NewWorkAreaJDialog'
NewWorkAreaJDialog.javaClassName = 'org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog'
setmetatable(NewWorkAreaJDialog, {__index: JDialog})
NewWorkAreaJDialog._init_fields = =>
  if self.parent == nil
    self.parent = nil
  if self.dimension == nil
    self.dimension = nil
  if self.xSizeJTextField == nil
    self.xSizeJTextField = nil
  if self.ySizeJTextField == nil
    self.ySizeJTextField = nil
  if self.nameJTextField == nil
    self.nameJTextField = nil
  return
NewWorkAreaJDialog._jinit = (self, parent, modal, dimension, newName) ->
  java_super_init(JDialog, self, parent, modal)
  NewWorkAreaJDialog._init_fields(self)
  jm_fn_3 = ->
    self\initComponents()
    self.parent = parent
    self.xSizeJTextField = JTextField.new('12')
    self.ySizeJTextField = JTextField.new('12')
    self.nameJTextField = JTextField.new(newName)
    self.dimension = dimension
    submitButton = JButton.new('Ok')
    jm_fn_4 = ->
      java_outer_self = self
      o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
      o.actionPerformed = (evt) =>
        jm_fn_5 = ->
          (self.disposeNewDialog and self or java_outer_self)\disposeNewDialog()
          return
        try_ok, try_error, try_value = pcall(jm_fn_5)
        if not try_ok
          e = try_error
          if type(e) != 'table'
            e = require('java.lang.RuntimeException').new(tostring(e))
        return
      jm_fn_6 = (java_a1) ->
        return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
      java_overload(o, 'actionPerformed', 1, jm_fn_6)
      return o
    submitButton\addActionListener((jm_fn_4)())
    self\setSize(150, 100)
    self\getContentPane()\setLayout(GridLayout.new(5, 2))
    self\getContentPane()\add(JLabel.new('Please enter'))
    self\getContentPane()\add(JLabel.new(' the size.'))
    self\getContentPane()\add(JLabel.new('Name:'))
    self\getContentPane()\add(self.nameJTextField)
    self\getContentPane()\add(JLabel.new('X: '))
    self\getContentPane()\add(self.xSizeJTextField)
    self\getContentPane()\add(JLabel.new('Y: '))
    self\getContentPane()\add(self.ySizeJTextField)
    self\getContentPane()\add(submitButton)
    self\show()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  return self
NewWorkAreaJDialog.new = (...) ->
  self = setmetatable({}, NewWorkAreaJDialog)
  NewWorkAreaJDialog._jinit(self, ...)
  return self
NewWorkAreaJDialog.disposeNewDialog = =>
  jm_fn_7 = ->
    canvasWidth = self.xSizeJTextField\getText()
    canvasHeight = self.ySizeJTextField\getText()
    newName = self.nameJTextField\getText()
    if rawequal(newName, nil)
      error(GraphicsException.new('No Name', self, 'disposeNewDialog'), 0)
    workAreaJPanel = WorkAreaJPanel.new(newName, self.dimension, require('allbinary_java').number_value(canvasWidth, 'intValue'), require('allbinary_java').number_value(canvasHeight, 'intValue'))
    workAreaJPanel\setLayout(GridLayout.new(1, 1))
    self.parent\add(workAreaJPanel)
    self\dispose()
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  return
java_overload(NewWorkAreaJDialog, 'disposeNewDialog', 0)
NewWorkAreaJDialog.initComponents = =>
  jm_fn_8 = ->
    java_outer_self = self
    o = WindowAdapter.new and WindowAdapter.new() or setmetatable({}, {__index: WindowAdapter})
    o.windowClosing = (evt) =>
      (self.closeDialog and self or java_outer_self)\closeDialog(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
    java_overload(o, 'windowClosing', 1, jm_fn_9)
    return o
  self\addWindowListener((jm_fn_8)())
  self\pack()
  return
java_overload(NewWorkAreaJDialog, 'initComponents', 0)
NewWorkAreaJDialog.closeDialog = (evt) =>
  self\setVisible(false)
  self\dispose()
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
  java_overload(NewWorkAreaJDialog, 'closeDialog', 1, jm_fn_10)
NewWorkAreaJDialog.main = (args) ->
  jm_fn_11 = ->
    NewWorkAreaJDialog.new(MyFrame.new(), true, Dimension.new(100, 100), 'testing')\show()
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
  return
return NewWorkAreaJDialog

