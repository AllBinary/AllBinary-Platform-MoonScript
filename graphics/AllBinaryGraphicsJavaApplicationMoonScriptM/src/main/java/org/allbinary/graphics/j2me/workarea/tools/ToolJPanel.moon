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
-- package org.allbinary.graphics.j2me.workarea.tools
ToolJPanel = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.ToolJPanel'] = ToolJPanel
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
Font = java_lazy('java.awt.Font')
GridLayout = java_lazy('java.awt.GridLayout')
MouseAdapter = java_lazy('java.awt.event.MouseAdapter')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
JButton = java_lazy('javax.swing.JButton')
JList = java_lazy('javax.swing.JList')
JPanel = java_lazy('javax.swing.JPanel')
LinesGraphicItem = java_lazy('org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem')
ToolFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.ToolFactory')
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
ToolJPanel.__index = ToolJPanel
ToolJPanel.className = 'ToolJPanel'
ToolJPanel.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.ToolJPanel'
setmetatable(ToolJPanel, {__index: JPanel})
ToolJPanel._init_fields = =>
  if self.arcJButton == nil
    self.arcJButton = nil
  if self.charJButton == nil
    self.charJButton = nil
  if self.colorJList == nil
    self.colorJList = nil
  if self.colorJPanel == nil
    self.colorJPanel = nil
  if self.dottedArcJButton == nil
    self.dottedArcJButton = nil
  if self.dottedFillArcJButton == nil
    self.dottedFillArcJButton = nil
  if self.dottedFillRectJButton == nil
    self.dottedFillRectJButton = nil
  if self.dottedFillRountRectJButton == nil
    self.dottedFillRountRectJButton = nil
  if self.dottedLineJButton == nil
    self.dottedLineJButton = nil
  if self.dottedRectButton == nil
    self.dottedRectButton = nil
  if self.fillArcJButton == nil
    self.fillArcJButton = nil
  if self.fillRectJButton == nil
    self.fillRectJButton = nil
  if self.fillRoundRectJButton == nil
    self.fillRoundRectJButton = nil
  if self.imageJButton == nil
    self.imageJButton = nil
  if self.lineJButton == nil
    self.lineJButton = nil
  if self.rectJButton == nil
    self.rectJButton = nil
  if self.roundRectJButton == nil
    self.roundRectJButton = nil
  if self.stringJButton == nil
    self.stringJButton = nil
  return
ToolJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  ToolJPanel._init_fields(self)
  self\initComponents()
  return self
ToolJPanel.new = (...) ->
  self = setmetatable({}, ToolJPanel)
  ToolJPanel._jinit(self, ...)
  return self
ToolJPanel.initComponents = =>
  self.lineJButton = JButton.new()
  self.rectJButton = JButton.new()
  self.arcJButton = JButton.new()
  self.stringJButton = JButton.new()
  self.charJButton = JButton.new()
  self.roundRectJButton = JButton.new()
  self.imageJButton = JButton.new()
  self.fillArcJButton = JButton.new()
  self.fillRectJButton = JButton.new()
  self.fillRoundRectJButton = JButton.new()
  self.dottedLineJButton = JButton.new()
  self.dottedRectButton = JButton.new()
  self.dottedArcJButton = JButton.new()
  self.dottedFillRectJButton = JButton.new()
  self.dottedFillArcJButton = JButton.new()
  self.dottedFillRountRectJButton = JButton.new()
  self.colorJPanel = JPanel.new()
  self.colorJList = JList.new()
  self\setLayout(GridLayout.new(17, 1))
  self.lineJButton\setFont(Font.new('Dialog', 0, 10))
  self.lineJButton\setText(LinesGraphicItem.getStaticName())
  jm_fn_3 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mouseClicked = (evt) =>
      (self.lineJButtonMouseClicked and self or java_outer_self)\lineJButtonMouseClicked(evt)
      return
    jm_fn_4 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mouseClicked', 1, jm_fn_4)
    return o
  self.lineJButton\addMouseListener((jm_fn_3)())
  self\add(self.lineJButton)
  self.rectJButton\setFont(Font.new('Dialog', 0, 10))
  self.rectJButton\setText('Rect')
  jm_fn_5 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mouseClicked = (evt) =>
      (self.rectJButtonMouseClicked and self or java_outer_self)\rectJButtonMouseClicked(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mouseClicked', 1, jm_fn_6)
    return o
  self.rectJButton\addMouseListener((jm_fn_5)())
  self\add(self.rectJButton)
  self.arcJButton\setFont(Font.new('Dialog', 0, 10))
  self.arcJButton\setText('Arc')
  jm_fn_7 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.arcJButtonMousePressed and self or java_outer_self)\arcJButtonMousePressed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_8)
    return o
  self.arcJButton\addMouseListener((jm_fn_7)())
  self\add(self.arcJButton)
  self.stringJButton\setFont(Font.new('Dialog', 0, 10))
  self.stringJButton\setText('String')
  jm_fn_9 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.stringJButtonMousePressed and self or java_outer_self)\stringJButtonMousePressed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_10)
    return o
  self.stringJButton\addMouseListener((jm_fn_9)())
  self\add(self.stringJButton)
  self.charJButton\setFont(Font.new('Dialog', 0, 10))
  self.charJButton\setText('Char')
  jm_fn_11 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.charJButtonMousePressed and self or java_outer_self)\charJButtonMousePressed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_12)
    return o
  self.charJButton\addMouseListener((jm_fn_11)())
  self\add(self.charJButton)
  self.roundRectJButton\setFont(Font.new('Dialog', 0, 10))
  self.roundRectJButton\setText('Round Rect')
  jm_fn_13 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.roundRectJButtonMousePressed and self or java_outer_self)\roundRectJButtonMousePressed(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_14)
    return o
  self.roundRectJButton\addMouseListener((jm_fn_13)())
  self\add(self.roundRectJButton)
  self.imageJButton\setFont(Font.new('Dialog', 0, 10))
  self.imageJButton\setText('Image')
  jm_fn_15 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.imageJButtonMousePressed and self or java_outer_self)\imageJButtonMousePressed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_16)
    return o
  self.imageJButton\addMouseListener((jm_fn_15)())
  self\add(self.imageJButton)
  self.fillArcJButton\setFont(Font.new('Dialog', 0, 10))
  self.fillArcJButton\setText('Fill Arc')
  jm_fn_17 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.fillArcJButtonMousePressed and self or java_outer_self)\fillArcJButtonMousePressed(evt)
      return
    jm_fn_18 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_18)
    return o
  self.fillArcJButton\addMouseListener((jm_fn_17)())
  self\add(self.fillArcJButton)
  self.fillRectJButton\setFont(Font.new('Dialog', 0, 10))
  self.fillRectJButton\setText('Fill Rect')
  jm_fn_19 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.fillRectJButtonMousePressed and self or java_outer_self)\fillRectJButtonMousePressed(evt)
      return
    jm_fn_20 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_20)
    return o
  self.fillRectJButton\addMouseListener((jm_fn_19)())
  self\add(self.fillRectJButton)
  self.fillRoundRectJButton\setFont(Font.new('Dialog', 0, 10))
  self.fillRoundRectJButton\setText('Fill Rnd Rect')
  jm_fn_21 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.fillRoundRectJButtonMousePressed and self or java_outer_self)\fillRoundRectJButtonMousePressed(evt)
      return
    jm_fn_22 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_22)
    return o
  self.fillRoundRectJButton\addMouseListener((jm_fn_21)())
  self\add(self.fillRoundRectJButton)
  self.dottedLineJButton\setFont(Font.new('Dialog', 0, 10))
  self.dottedLineJButton\setText('Dot Line')
  jm_fn_23 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedLineJButtonMousePressed and self or java_outer_self)\dottedLineJButtonMousePressed(evt)
      return
    jm_fn_24 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_24)
    return o
  self.dottedLineJButton\addMouseListener((jm_fn_23)())
  self\add(self.dottedLineJButton)
  self.dottedRectButton\setFont(Font.new('Dialog', 0, 10))
  self.dottedRectButton\setText('Dot Rect')
  jm_fn_25 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedRectButtonMousePressed and self or java_outer_self)\dottedRectButtonMousePressed(evt)
      return
    jm_fn_26 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_26)
    return o
  self.dottedRectButton\addMouseListener((jm_fn_25)())
  self\add(self.dottedRectButton)
  self.dottedArcJButton\setFont(Font.new('Dialog', 0, 10))
  self.dottedArcJButton\setText('Dot Arc')
  jm_fn_27 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedArcJButtonMousePressed and self or java_outer_self)\dottedArcJButtonMousePressed(evt)
      return
    jm_fn_28 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_28)
    return o
  self.dottedArcJButton\addMouseListener((jm_fn_27)())
  self\add(self.dottedArcJButton)
  self.dottedFillRectJButton\setFont(Font.new('Dialog', 0, 10))
  self.dottedFillRectJButton\setText('Dot Fill Rect')
  jm_fn_29 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedFillRectJButtonMousePressed and self or java_outer_self)\dottedFillRectJButtonMousePressed(evt)
      return
    jm_fn_30 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_30)
    return o
  self.dottedFillRectJButton\addMouseListener((jm_fn_29)())
  self\add(self.dottedFillRectJButton)
  self.dottedFillArcJButton\setFont(Font.new('Dialog', 0, 10))
  self.dottedFillArcJButton\setText('Dot Fill Arc')
  jm_fn_31 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedFillArcJButtonMousePressed and self or java_outer_self)\dottedFillArcJButtonMousePressed(evt)
      return
    jm_fn_32 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_32)
    return o
  self.dottedFillArcJButton\addMouseListener((jm_fn_31)())
  self\add(self.dottedFillArcJButton)
  self.dottedFillRountRectJButton\setFont(Font.new('Dialog', 0, 10))
  self.dottedFillRountRectJButton\setText('Dot Fill Rnd Rect')
  jm_fn_33 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.dottedFillRountRectJButtonMousePressed and self or java_outer_self)\dottedFillRountRectJButtonMousePressed(evt)
      return
    jm_fn_34 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_34)
    return o
  self.dottedFillRountRectJButton\addMouseListener((jm_fn_33)())
  self\add(self.dottedFillRountRectJButton)
  self.colorJPanel\setLayout(GridLayout.new(1, 1))
  self.colorJPanel\add(self.colorJList)
  self\add(self.colorJPanel)
  return
java_overload(ToolJPanel, 'initComponents', 0)
ToolJPanel.dottedFillRountRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedFillRountRectJButton\getText())
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedFillRountRectJButtonMousePressed', 1, jm_fn_35)
ToolJPanel.dottedFillArcJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedFillArcJButton\getText())
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedFillArcJButtonMousePressed', 1, jm_fn_36)
ToolJPanel.dottedFillRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedFillRectJButton\getText())
  return
do
  jm_fn_37 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedFillRectJButtonMousePressed', 1, jm_fn_37)
ToolJPanel.dottedArcJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedArcJButton\getText())
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedArcJButtonMousePressed', 1, jm_fn_38)
ToolJPanel.dottedRectButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedRectButton\getText())
  return
do
  jm_fn_39 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedRectButtonMousePressed', 1, jm_fn_39)
ToolJPanel.dottedLineJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.dottedLineJButton\getText())
  return
do
  jm_fn_40 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'dottedLineJButtonMousePressed', 1, jm_fn_40)
ToolJPanel.fillRoundRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.fillRoundRectJButton\getText())
  return
do
  jm_fn_41 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'fillRoundRectJButtonMousePressed', 1, jm_fn_41)
ToolJPanel.fillRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.fillRectJButton\getText())
  return
do
  jm_fn_42 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'fillRectJButtonMousePressed', 1, jm_fn_42)
ToolJPanel.fillArcJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.fillArcJButton\getText())
  return
do
  jm_fn_43 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'fillArcJButtonMousePressed', 1, jm_fn_43)
ToolJPanel.imageJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.imageJButton\getText())
  return
do
  jm_fn_44 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'imageJButtonMousePressed', 1, jm_fn_44)
ToolJPanel.roundRectJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.roundRectJButton\getText())
  return
do
  jm_fn_45 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'roundRectJButtonMousePressed', 1, jm_fn_45)
ToolJPanel.charJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.charJButton\getText())
  return
do
  jm_fn_46 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'charJButtonMousePressed', 1, jm_fn_46)
ToolJPanel.stringJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.stringJButton\getText())
  return
do
  jm_fn_47 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'stringJButtonMousePressed', 1, jm_fn_47)
ToolJPanel.arcJButtonMousePressed = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.arcJButton\getText())
  return
do
  jm_fn_48 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'arcJButtonMousePressed', 1, jm_fn_48)
ToolJPanel.rectJButtonMouseClicked = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.rectJButton\getText())
  return
do
  jm_fn_49 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'rectJButtonMouseClicked', 1, jm_fn_49)
ToolJPanel.lineJButtonMouseClicked = (evt) =>
  ToolFactory.getInstance()\setSelectedTool(self.lineJButton\getText())
  return
do
  jm_fn_50 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(ToolJPanel, 'lineJButtonMouseClicked', 1, jm_fn_50)
return ToolJPanel

