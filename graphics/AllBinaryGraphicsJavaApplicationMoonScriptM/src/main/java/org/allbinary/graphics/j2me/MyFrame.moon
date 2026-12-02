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
-- package org.allbinary.graphics.j2me
MyFrame = {}
package.loaded['org.allbinary.graphics.j2me.MyFrame'] = MyFrame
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
awt = java_lazy('java.awt')
File = java_lazy('java.io.File')
HashMap = java_lazy('java.util.HashMap')
swing = java_lazy('javax.swing')
XslHelper = java_lazy('org.allbinary.data.tree.dom.XslHelper')
DomHelper = java_lazy('org.allbinary.dom.DomHelper')
NewWorkAreaJDialog = java_lazy('org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog')
RotateJDialog = java_lazy('org.allbinary.graphics.j2me.dialog.RotateJDialog')
WorkAreaDom = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaDom')
WorkAreaJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaJPanel')
WorkAreaJPanelInterface = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface')
MyCanvasEvent = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent')
MyCanvasEventService = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService')
MyCanvasEventSource = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource')
FileJDialog = java_lazy('org.allbinary.gui.dialog.FileJDialog')
FileJDialogListenerInterface = java_lazy('org.allbinary.gui.dialog.FileJDialogListenerInterface')
HashMapJDialogListenerInterface = java_lazy('org.allbinary.gui.dialog.HashMapJDialogListenerInterface')
LOGGING = java_lazy('org.allbinary.log.LOGGING')
GuiLog = java_lazy('org.allbinary.logic.communication.log.GuiLog')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
BorderLayout = java_lazy('java.awt.BorderLayout')
Dimension = java_lazy('java.awt.Dimension')
GridLayout = java_lazy('java.awt.GridLayout')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
KeyListener = java_lazy('java.awt.event.KeyListener')
MouseAdapter = java_lazy('java.awt.event.MouseAdapter')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
WindowAdapter = java_lazy('java.awt.event.WindowAdapter')
WindowEvent = java_lazy('java.awt.event.WindowEvent')
JButton = java_lazy('javax.swing.JButton')
JFrame = java_lazy('javax.swing.JFrame')
JLabel = java_lazy('javax.swing.JLabel')
JMenu = java_lazy('javax.swing.JMenu')
JMenuBar = java_lazy('javax.swing.JMenuBar')
JMenuItem = java_lazy('javax.swing.JMenuItem')
JPanel = java_lazy('javax.swing.JPanel')
JTabbedPane = java_lazy('javax.swing.JTabbedPane')
JToolBar = java_lazy('javax.swing.JToolBar')
ChangeEvent = java_lazy('javax.swing.event.ChangeEvent')
ChangeListener = java_lazy('javax.swing.event.ChangeListener')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
MyFrame.__index = MyFrame
MyFrame.className = 'MyFrame'
MyFrame.javaClassName = 'org.allbinary.graphics.j2me.MyFrame'
setmetatable(MyFrame, {__index: JFrame})
MyFrame.java_implements = ' FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener '
MyFrame.java_interfaces = ->
  return {FileJDialogListenerInterface, HashMapJDialogListenerInterface, KeyListener}
MyFrame._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.guiLog = GuiLog.getInstance()
  self.xslHelper = XslHelper.getInstance()
  self.JAVA_TEMPLATE = 'svgExport.xsl'
  self.SAVEEXTENSION = '.gxml'
  self.JAVAEXTENSION = '.javax'
  if self.fileJDialog == nil
    self.fileJDialog = nil
  if self.rotateJDialog == nil
    self.rotateJDialog = nil
  if self.animateJButton == nil
    self.animateJButton = nil
  if self.autoDamageJMenuItem == nil
    self.autoDamageJMenuItem = nil
  if self.autoExplodeJMenuItem == nil
    self.autoExplodeJMenuItem = nil
  if self.autoGrowJMenuItem == nil
    self.autoGrowJMenuItem = nil
  if self.autoRotateGenerationJMenuItem == nil
    self.autoRotateGenerationJMenuItem = nil
  if self.autoSheildMenuItem == nil
    self.autoSheildMenuItem = nil
  if self.autoShrinkJMenuItem == nil
    self.autoShrinkJMenuItem = nil
  if self.centerJMenuItem == nil
    self.centerJMenuItem = nil
  if self.copyJMenuItem1 == nil
    self.copyJMenuItem1 = nil
  if self.exitJMenuItem == nil
    self.exitJMenuItem = nil
  if self.explodeAllJMenuItem == nil
    self.explodeAllJMenuItem = nil
  if self.exportJMenuItem1 == nil
    self.exportJMenuItem1 = nil
  if self.fileJMenu == nil
    self.fileJMenu = nil
  if self.frameJMenu == nil
    self.frameJMenu = nil
  if self.generateJMenu == nil
    self.generateJMenu = nil
  if self.insertAfterJMenuItem == nil
    self.insertAfterJMenuItem = nil
  if self.insertBeforeJMenuItem == nil
    self.insertBeforeJMenuItem = nil
  if self.jButton1 == nil
    self.jButton1 = nil
  if self.jButton2 == nil
    self.jButton2 = nil
  if self.jButton3 == nil
    self.jButton3 = nil
  if self.jButton4 == nil
    self.jButton4 = nil
  if self.jButton41 == nil
    self.jButton41 = nil
  if self.jButton5 == nil
    self.jButton5 = nil
  if self.jMenu1 == nil
    self.jMenu1 = nil
  if self.jMenuItem1 == nil
    self.jMenuItem1 = nil
  if self.jPanel1 == nil
    self.jPanel1 = nil
  if self.jTabbedPane == nil
    self.jTabbedPane = nil
  if self.jToolBar1 == nil
    self.jToolBar1 = nil
  if self.mainJPanel == nil
    self.mainJPanel = nil
  if self.menuJMenuBar == nil
    self.menuJMenuBar = nil
  if self.newJMenuItem == nil
    self.newJMenuItem = nil
  if self.nextFrameJMenuItem == nil
    self.nextFrameJMenuItem = nil
  if self.objectJMenu == nil
    self.objectJMenu = nil
  if self.openJButton == nil
    self.openJButton = nil
  if self.openJMenuItem == nil
    self.openJMenuItem = nil
  if self.playJButton == nil
    self.playJButton = nil
  if self.previousFrameJMenuItem == nil
    self.previousFrameJMenuItem = nil
  if self.removeJMenuItem == nil
    self.removeJMenuItem = nil
  if self.saveAsJMenuItem == nil
    self.saveAsJMenuItem = nil
  if self.saveJButton == nil
    self.saveJButton = nil
  if self.saveJMenuItem == nil
    self.saveJMenuItem = nil
  if self.statusJPanel == nil
    self.statusJPanel = nil
  if self.stopJjButton == nil
    self.stopJjButton = nil
  if self.viewJMenu == nil
    self.viewJMenu = nil
  if self.zoomInJMenuItem == nil
    self.zoomInJMenuItem = nil
  if self.zoomOutJMenuItem == nil
    self.zoomOutJMenuItem = nil
  return
MyFrame._jinit = (self) ->
  java_super_init(JFrame, self)
  MyFrame._init_fields(self)
  self\initComponents()
  self\setSize(Dimension.new(550, 400))
  self.mainJPanel\setSize(Dimension.new(550, 400))
  self.jTabbedPane\setSize(Dimension.new(550, 400))
  self.fileJDialog = FileJDialog.new()
  self.fileJDialog\addFinishedListener(self)
  self.rotateJDialog = RotateJDialog.new(self, false)
  return self
MyFrame.new = (...) ->
  self = setmetatable({}, MyFrame)
  MyFrame._jinit(self, ...)
  return self
MyFrame.initComponents = =>
  self.jToolBar1 = JToolBar.new()
  self.jButton2 = JButton.new()
  self.saveJButton = JButton.new()
  self.jButton1 = JButton.new()
  self.openJButton = JButton.new()
  self.jButton3 = JButton.new()
  self.jButton4 = JButton.new()
  self.jButton41 = JButton.new()
  self.jButton5 = JButton.new()
  self.animateJButton = JButton.new()
  self.playJButton = JButton.new()
  self.stopJjButton = JButton.new()
  self.jPanel1 = JPanel.new()
  self.mainJPanel = JPanel.new()
  self.jTabbedPane = JTabbedPane.new()
  self.statusJPanel = JPanel.new()
  MyFrame.statusJLabel = JLabel.new()
  self.menuJMenuBar = JMenuBar.new()
  self.fileJMenu = JMenu.new()
  self.newJMenuItem = JMenuItem.new()
  self.openJMenuItem = JMenuItem.new()
  self.saveJMenuItem = JMenuItem.new()
  self.saveAsJMenuItem = JMenuItem.new()
  self.exportJMenuItem1 = JMenuItem.new()
  self.exitJMenuItem = JMenuItem.new()
  self.viewJMenu = JMenu.new()
  self.zoomInJMenuItem = JMenuItem.new()
  self.zoomOutJMenuItem = JMenuItem.new()
  self.objectJMenu = JMenu.new()
  self.explodeAllJMenuItem = JMenuItem.new()
  self.frameJMenu = JMenu.new()
  self.previousFrameJMenuItem = JMenuItem.new()
  self.nextFrameJMenuItem = JMenuItem.new()
  self.removeJMenuItem = JMenuItem.new()
  self.copyJMenuItem1 = JMenuItem.new()
  self.insertAfterJMenuItem = JMenuItem.new()
  self.insertBeforeJMenuItem = JMenuItem.new()
  self.generateJMenu = JMenu.new()
  self.centerJMenuItem = JMenuItem.new()
  self.autoDamageJMenuItem = JMenuItem.new()
  self.autoExplodeJMenuItem = JMenuItem.new()
  self.autoGrowJMenuItem = JMenuItem.new()
  self.jMenuItem1 = JMenuItem.new()
  self.autoRotateGenerationJMenuItem = JMenuItem.new()
  self.autoSheildMenuItem = JMenuItem.new()
  self.autoShrinkJMenuItem = JMenuItem.new()
  self.jMenu1 = JMenu.new()
  jm_fn_4 = ->
    java_outer_self = self
    o = WindowAdapter.new and WindowAdapter.new() or setmetatable({}, {__index: WindowAdapter})
    o.windowClosing = (evt) =>
      (self.exitForm and self or java_outer_self)\exitForm(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
    java_overload(o, 'windowClosing', 1, jm_fn_5)
    return o
  self\addWindowListener((jm_fn_4)())
  self.jButton2\setText('New')
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton2ActionPerformed and self or java_outer_self)\jButton2ActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7)
    return o
  self.jButton2\addActionListener((jm_fn_6)())
  self.jToolBar1\add(self.jButton2)
  self.saveJButton\setText('Save')
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.saveJButtonActionPerformed and self or java_outer_self)\saveJButtonActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9)
    return o
  self.saveJButton\addActionListener((jm_fn_8)())
  self.jToolBar1\add(self.saveJButton)
  self.jButton1\setText('Export')
  jm_fn_10 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton1ActionPerformed and self or java_outer_self)\jButton1ActionPerformed(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_11)
    return o
  self.jButton1\addActionListener((jm_fn_10)())
  self.jToolBar1\add(self.jButton1)
  self.openJButton\setText('Open')
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.openJButtonActionPerformed and self or java_outer_self)\openJButtonActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13)
    return o
  self.openJButton\addActionListener((jm_fn_12)())
  self.jToolBar1\add(self.openJButton)
  self.jButton3\setText('Copy')
  self.jToolBar1\add(self.jButton3)
  self.jButton4\setText('Insert Before')
  self.jToolBar1\add(self.jButton4)
  self.jButton41\setText('Insert After')
  self.jToolBar1\add(self.jButton41)
  self.jButton5\setText('Delete')
  self.jToolBar1\add(self.jButton5)
  self.animateJButton\setText('AnimateEdit')
  self.jToolBar1\add(self.animateJButton)
  self.playJButton\setText('Play')
  jm_fn_14 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.playJButtonMousePressed and self or java_outer_self)\playJButtonMousePressed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_15)
    return o
  self.playJButton\addMouseListener((jm_fn_14)())
  self.jToolBar1\add(self.playJButton)
  self.stopJjButton\setText('Stop')
  jm_fn_16 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.stopJjButtonMousePressed and self or java_outer_self)\stopJjButtonMousePressed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_17)
    return o
  self.stopJjButton\addMouseListener((jm_fn_16)())
  self.jToolBar1\add(self.stopJjButton)
  self\getContentPane()\add(self.jToolBar1, BorderLayout.NORTH)
  self.jPanel1\setLayout(GridLayout.new(1, 0))
  self.mainJPanel\setLayout(GridLayout.new(1, 0))
  self.jTabbedPane\setMinimumSize(Dimension.new(550, 400))
  jm_fn_18 = ->
    java_outer_self = self
    o = ChangeListener.new and ChangeListener.new() or setmetatable({}, {__index: ChangeListener})
    o.stateChanged = (evt) =>
      (self.jTabbedPaneStateChanged and self or java_outer_self)\jTabbedPaneStateChanged(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ChangeEvent'))
    java_overload(o, 'stateChanged', 1, jm_fn_19)
    return o
  self.jTabbedPane\addChangeListener((jm_fn_18)())
  self.mainJPanel\add(self.jTabbedPane)
  self.jPanel1\add(self.mainJPanel)
  self\getContentPane()\add(self.jPanel1, BorderLayout.CENTER)
  self.statusJPanel\setLayout(GridLayout.new(1, 0))
  MyFrame.statusJLabel\setText('Status Bar')
  self.statusJPanel\add(MyFrame.statusJLabel)
  self\getContentPane()\add(self.statusJPanel, BorderLayout.SOUTH)
  self.fileJMenu\setText('File')
  jm_fn_20 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.fileJMenuActionPerformed and self or java_outer_self)\fileJMenuActionPerformed(evt)
      return
    jm_fn_21 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_21)
    return o
  self.fileJMenu\addActionListener((jm_fn_20)())
  self.newJMenuItem\setText('New')
  jm_fn_22 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newJMenuItemActionPerformed and self or java_outer_self)\newJMenuItemActionPerformed(evt)
      return
    jm_fn_23 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_23)
    return o
  self.newJMenuItem\addActionListener((jm_fn_22)())
  self.fileJMenu\add(self.newJMenuItem)
  self.openJMenuItem\setText('Open')
  jm_fn_24 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.openJMenuItemActionPerformed and self or java_outer_self)\openJMenuItemActionPerformed(evt)
      return
    jm_fn_25 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_25)
    return o
  self.openJMenuItem\addActionListener((jm_fn_24)())
  self.fileJMenu\add(self.openJMenuItem)
  self.saveJMenuItem\setText('Save')
  jm_fn_26 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.saveJMenuItemMousePressed and self or java_outer_self)\saveJMenuItemMousePressed(evt)
      return
    jm_fn_27 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_27)
    return o
  self.saveJMenuItem\addMouseListener((jm_fn_26)())
  self.fileJMenu\add(self.saveJMenuItem)
  self.saveAsJMenuItem\setText('SaveAs')
  self.fileJMenu\add(self.saveAsJMenuItem)
  self.exportJMenuItem1\setText('Export')
  jm_fn_28 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.exportJMenuItem1ActionPerformed and self or java_outer_self)\exportJMenuItem1ActionPerformed(evt)
      return
    jm_fn_29 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_29)
    return o
  self.exportJMenuItem1\addActionListener((jm_fn_28)())
  self.fileJMenu\add(self.exportJMenuItem1)
  self.exitJMenuItem\setText('Exit')
  jm_fn_30 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.exitJMenuItemActionPerformed and self or java_outer_self)\exitJMenuItemActionPerformed(evt)
      return
    jm_fn_31 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_31)
    return o
  self.exitJMenuItem\addActionListener((jm_fn_30)())
  self.fileJMenu\add(self.exitJMenuItem)
  self.menuJMenuBar\add(self.fileJMenu)
  self.viewJMenu\setText('View')
  self.zoomInJMenuItem\setText('Zoom In')
  jm_fn_32 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.zoomInJMenuItemMousePressed and self or java_outer_self)\zoomInJMenuItemMousePressed(evt)
      return
    jm_fn_33 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_33)
    return o
  self.zoomInJMenuItem\addMouseListener((jm_fn_32)())
  self.viewJMenu\add(self.zoomInJMenuItem)
  self.zoomOutJMenuItem\setText('Zoom Out')
  jm_fn_34 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.zoomOutJMenuItemMousePressed and self or java_outer_self)\zoomOutJMenuItemMousePressed(evt)
      return
    jm_fn_35 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_35)
    return o
  self.zoomOutJMenuItem\addMouseListener((jm_fn_34)())
  self.viewJMenu\add(self.zoomOutJMenuItem)
  self.menuJMenuBar\add(self.viewJMenu)
  self.objectJMenu\setText('Objects')
  self.explodeAllJMenuItem\setText('Explode All')
  jm_fn_36 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.explodeAllJMenuItemMousePressed and self or java_outer_self)\explodeAllJMenuItemMousePressed(evt)
      return
    jm_fn_37 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_37)
    return o
  self.explodeAllJMenuItem\addMouseListener((jm_fn_36)())
  self.objectJMenu\add(self.explodeAllJMenuItem)
  self.menuJMenuBar\add(self.objectJMenu)
  self.frameJMenu\setText('Frame')
  jm_fn_38 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.frameJMenuActionPerformed and self or java_outer_self)\frameJMenuActionPerformed(evt)
      return
    jm_fn_39 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_39)
    return o
  self.frameJMenu\addActionListener((jm_fn_38)())
  self.previousFrameJMenuItem\setText('Previous')
  self.frameJMenu\add(self.previousFrameJMenuItem)
  self.nextFrameJMenuItem\setText(CommonLabels.getInstance().NEXT)
  self.frameJMenu\add(self.nextFrameJMenuItem)
  self.removeJMenuItem\setText('Remove')
  self.frameJMenu\add(self.removeJMenuItem)
  self.copyJMenuItem1\setText('Copy')
  self.frameJMenu\add(self.copyJMenuItem1)
  self.insertAfterJMenuItem\setText('Ins After')
  self.frameJMenu\add(self.insertAfterJMenuItem)
  self.insertBeforeJMenuItem\setText('Ins Before')
  self.frameJMenu\add(self.insertBeforeJMenuItem)
  self.menuJMenuBar\add(self.frameJMenu)
  self.generateJMenu\setText('Generate')
  self.centerJMenuItem\setText('Center')
  jm_fn_40 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.centerJMenuItemActionPerformed and self or java_outer_self)\centerJMenuItemActionPerformed(evt)
      return
    jm_fn_41 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_41)
    return o
  self.centerJMenuItem\addActionListener((jm_fn_40)())
  self.generateJMenu\add(self.centerJMenuItem)
  self.autoDamageJMenuItem\setText('Damage')
  self.generateJMenu\add(self.autoDamageJMenuItem)
  self.autoExplodeJMenuItem\setText('Explode')
  jm_fn_42 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.autoExplodeJMenuItemMousePressed and self or java_outer_self)\autoExplodeJMenuItemMousePressed(evt)
      return
    jm_fn_43 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_43)
    return o
  self.autoExplodeJMenuItem\addMouseListener((jm_fn_42)())
  self.generateJMenu\add(self.autoExplodeJMenuItem)
  self.autoGrowJMenuItem\setText('Grow')
  self.generateJMenu\add(self.autoGrowJMenuItem)
  self.jMenuItem1\setText('Mirror')
  jm_fn_44 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jMenuItem1ActionPerformed and self or java_outer_self)\jMenuItem1ActionPerformed(evt)
      return
    jm_fn_45 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_45)
    return o
  self.jMenuItem1\addActionListener((jm_fn_44)())
  self.generateJMenu\add(self.jMenuItem1)
  self.autoRotateGenerationJMenuItem\setText('Rotate')
  jm_fn_46 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.autoRotateGenerationJMenuItemMousePressed and self or java_outer_self)\autoRotateGenerationJMenuItemMousePressed(evt)
      return
    jm_fn_47 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_47)
    return o
  self.autoRotateGenerationJMenuItem\addMouseListener((jm_fn_46)())
  self.generateJMenu\add(self.autoRotateGenerationJMenuItem)
  self.autoSheildMenuItem\setText('Shield')
  self.generateJMenu\add(self.autoSheildMenuItem)
  self.autoShrinkJMenuItem\setText('Shrink')
  self.generateJMenu\add(self.autoShrinkJMenuItem)
  self.menuJMenuBar\add(self.generateJMenu)
  self.jMenu1\setText('Help')
  self.menuJMenuBar\add(self.jMenu1)
  self\setJMenuBar(self.menuJMenuBar)
  self\pack()
  return
java_overload(MyFrame, 'initComponents', 0)
MyFrame.explodeAllJMenuItemMousePressed = (evt) =>
  jm_fn_48 = ->
    MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.EXPLODE, nil)))
    return
  try_ok, try_error, try_value = pcall(jm_fn_48)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'explodeAllJMenuItemMousePressed', e)
  return
do
  jm_fn_49 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'explodeAllJMenuItemMousePressed', 1, jm_fn_49)
MyFrame.autoExplodeJMenuItemMousePressed = (evt) =>
  jm_fn_50 = ->
    MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.AUTOEXPLODE, nil)))
    return
  try_ok, try_error, try_value = pcall(jm_fn_50)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'autoExplodeJMenuItemMousePressed', e)
  return
do
  jm_fn_51 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'autoExplodeJMenuItemMousePressed', 1, jm_fn_51)
MyFrame.stopJjButtonMousePressed = (evt) =>
  self\getSelectedWorkArea()\stop()
  return
do
  jm_fn_52 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'stopJjButtonMousePressed', 1, jm_fn_52)
MyFrame.playJButtonMousePressed = (evt) =>
  self\getSelectedWorkArea()\play()
  return
do
  jm_fn_53 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'playJButtonMousePressed', 1, jm_fn_53)
MyFrame.autoRotateGenerationJMenuItemMousePressed = (evt) =>
  self.rotateJDialog\setVisible(true)
  return
do
  jm_fn_54 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'autoRotateGenerationJMenuItemMousePressed', 1, jm_fn_54)
MyFrame.zoomOutJMenuItemMousePressed = (evt) =>
  self\getSelectedWorkArea()\changeZoom(-1)
  return
do
  jm_fn_55 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'zoomOutJMenuItemMousePressed', 1, jm_fn_55)
MyFrame.zoomInJMenuItemMousePressed = (evt) =>
  self\getSelectedWorkArea()\changeZoom(1)
  return
do
  jm_fn_56 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'zoomInJMenuItemMousePressed', 1, jm_fn_56)
MyFrame.openJMenuItemActionPerformed = (evt) =>
  self\openGraphics()
  return
do
  jm_fn_57 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'openJMenuItemActionPerformed', 1, jm_fn_57)
MyFrame.exportJMenuItem1ActionPerformed = (evt) =>
  self\export()
  return
do
  jm_fn_58 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'exportJMenuItem1ActionPerformed', 1, jm_fn_58)
MyFrame.saveJMenuItemMousePressed = (evt) =>
  self\save()
  return
do
  jm_fn_59 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'saveJMenuItemMousePressed', 1, jm_fn_59)
MyFrame.jTabbedPaneStateChanged = (evt) =>
  self\updateSelectedWorkArea()
  return
do
  jm_fn_60 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ChangeEvent'))
  java_overload(MyFrame, 'jTabbedPaneStateChanged', 1, jm_fn_60)
MyFrame.frameJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_61 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'frameJMenuActionPerformed', 1, jm_fn_61)
MyFrame.exitJMenuItemActionPerformed = (evt) =>
  os.exit(0)
  return
do
  jm_fn_62 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'exitJMenuItemActionPerformed', 1, jm_fn_62)
MyFrame.newJMenuItemActionPerformed = (evt) =>
  self\newGraphics()
  return
do
  jm_fn_63 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'newJMenuItemActionPerformed', 1, jm_fn_63)
MyFrame.fileJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_64 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'fileJMenuActionPerformed', 1, jm_fn_64)
MyFrame.exitForm = (evt) =>
  os.exit(0)
  return
do
  jm_fn_65 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
  java_overload(MyFrame, 'exitForm', 1, jm_fn_65)
MyFrame.openJButtonActionPerformed = (evt) =>
  self\openGraphics()
  return
do
  jm_fn_66 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'openJButtonActionPerformed', 1, jm_fn_66)
MyFrame.jButton2ActionPerformed = (evt) =>
  self\newGraphics()
  return
do
  jm_fn_67 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'jButton2ActionPerformed', 1, jm_fn_67)
MyFrame.centerJMenuItemActionPerformed = (evt) =>
  jm_fn_68 = ->
    MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.CENTER, nil)))
    return
  try_ok, try_error, try_value = pcall(jm_fn_68)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'centerJMenuItemActionPerformed', e)
  return
do
  jm_fn_69 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'centerJMenuItemActionPerformed', 1, jm_fn_69)
MyFrame.saveJButtonActionPerformed = (evt) =>
  self\save()
  return
do
  jm_fn_70 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'saveJButtonActionPerformed', 1, jm_fn_70)
MyFrame.jButton1ActionPerformed = (evt) =>
  self\export()
  return
do
  jm_fn_71 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'jButton1ActionPerformed', 1, jm_fn_71)
MyFrame.jMenuItem1ActionPerformed = (evt) =>
  jm_fn_72 = ->
    self\getSelectedWorkArea()\autoMirror()
    return
  try_ok, try_error, try_value = pcall(jm_fn_72)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'centerJMenuItemActionPerformed', e)
  return
do
  jm_fn_73 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'jMenuItem1ActionPerformed', 1, jm_fn_73)
MyFrame.onFiles = (files) =>
  jm_fn_74 = ->
    self.logUtil\putF(require('allbinary_java').to_string('Reading: ') .. require('allbinary_java').to_string(files), self, 'onFiles')
    for index = 0, (files.n or (#files)) - 1
      document = DomHelper.getInstance()\createDocument(files[index + 1])
      workAreaJPanel = WorkAreaJPanel.new(WorkAreaDom.new(document), self\getSize())
      workAreaJPanel\setLayout(GridLayout.new(1, 1))
      self\add(workAreaJPanel)
    self.fileJDialog\setVisible(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_74)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onFiles', e)
  return
do
  jm_fn_75 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(MyFrame, 'onFiles', 1, jm_fn_75)
MyFrame.newGraphics = =>
  jm_fn_76 = ->
    newName = require('allbinary_java').to_string('graphic') .. require('allbinary_java').to_string(MyFrame.numberOfWorkAreas)
    dim = self\getSize()
    newDialog = NewWorkAreaJDialog.new(self, false, dim, newName)
    return
  try_ok, try_error, try_value = pcall(jm_fn_76)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LOGGING.contains(LOGGING.MENUEVENT)
      self.guiLog\put(self.commonStrings.EXCEPTION, self, 'newJMenuItemActionPerformed', e)
  return
java_overload(MyFrame, 'newGraphics', 0)
MyFrame.openGraphics = =>
  jm_fn_77 = ->
    self.logUtil\putF('Starting', self, 'openImageJMenuItemActionPerformed')
    self.fileJDialog\setVisible(true)
    return
  try_ok, try_error, try_value = pcall(jm_fn_77)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LOGGING.contains(LOGGING.MENUEVENT)
      self.guiLog\put(self.commonStrings.EXCEPTION, self, 'open', e)
  return
java_overload(MyFrame, 'openGraphics', 0)
MyFrame.export = =>
  jm_fn_78 = ->
    workAreaJPanel = self.jTabbedPane\getSelectedComponent()
    file = File.new(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(MyFrame.SAVE_PATH) .. require('allbinary_java').to_string('/')) .. require('allbinary_java').to_string(workAreaJPanel\getName())) .. require('allbinary_java').to_string(self.JAVAEXTENSION))
    document = workAreaJPanel\toDocument()
    self.logUtil\putF(require('allbinary_java').to_string('Export: ') .. require('allbinary_java').to_string(DomHelper.getInstance()\toString(document)), self, 'exportJMenuItem1ActionPerformed')
    self.xslHelper\export(file, require('allbinary_java').to_string(require('allbinary_java').to_string(MyFrame.TEMPLATE_EXPORT_PATH) .. require('allbinary_java').to_string('/')) .. require('allbinary_java').to_string(self.JAVA_TEMPLATE), document)
    return
  try_ok, try_error, try_value = pcall(jm_fn_78)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LOGGING.contains(LOGGING.MENUEVENT)
      self.guiLog\put(self.commonStrings.EXCEPTION, self, 'export', e)
  return
java_overload(MyFrame, 'export', 0)
MyFrame.save = =>
  jm_fn_79 = ->
    workAreaJPanel = self.jTabbedPane\getSelectedComponent()
    DomHelper.getInstance()\save(File.new(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(MyFrame.SAVE_PATH) .. require('allbinary_java').to_string('/')) .. require('allbinary_java').to_string(workAreaJPanel\getName())) .. require('allbinary_java').to_string(self.SAVEEXTENSION)), workAreaJPanel\toDocument())
    return
  try_ok, try_error, try_value = pcall(jm_fn_79)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LOGGING.contains(LOGGING.MENUEVENT)
      self.guiLog\put(self.commonStrings.EXCEPTION, self, self.commonStrings.SAVE, e)
  return
java_overload(MyFrame, 'save', 0)
MyFrame.onHashMap = (hashMap) =>
  angleIncrementInteger = hashMap\get(tostring(0))
  totalRotationInteger = hashMap\get(tostring(1))
  self\getSelectedWorkArea()\autoRotate(require('allbinary_java').number_value(angleIncrementInteger, 'intValue'), require('allbinary_java').number_value(totalRotationInteger, 'intValue'))
  return
do
  jm_fn_80 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(MyFrame, 'onHashMap', 1, jm_fn_80)
MyFrame.getSelectedWorkArea = =>
  return self.jTabbedPane\getSelectedComponent()
java_overload(MyFrame, 'getSelectedWorkArea', 0)
MyFrame.updateSelectedWorkArea = =>
  numberOfTabs = self.jTabbedPane\getTabCount()
  for index = 0, numberOfTabs - 1
    workAreaJPanel = self.jTabbedPane\getComponentAt(index)
    workAreaJPanel\deselect()
  workAreaJPanel = self.jTabbedPane\getSelectedComponent()
  if not rawequal(workAreaJPanel, nil)
    workAreaJPanel\select()
  return
java_overload(MyFrame, 'updateSelectedWorkArea', 0)
MyFrame.add = (newCanvasInterface) =>
  jm_fn_81 = ->
    MyFrame.numberOfWorkAreas = MyFrame.numberOfWorkAreas + 1
    if rawequal(MyFrame.numberOfWorkAreas, MyFrame.MAXWORKAREAS)
      error(require('java.lang.Exception').new(), 0)
    self.jTabbedPane\addTab(newCanvasInterface\getName(), newCanvasInterface)
    self.jTabbedPane\setSelectedComponent(newCanvasInterface)
    animationThread = require('java.lang.Thread').new(newCanvasInterface)
    animationThread\start()
    self\updateSelectedWorkArea()
    return
  try_ok, try_error, try_value = pcall(jm_fn_81)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LOGGING.contains(LOGGING.GRAPHICSCREATION)
      self.guiLog\put(self.commonStrings.EXCEPTION, self, 'addNewCanvas', e)
  return
do
  jm_fn_82 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WorkAreaJPanelInterface'))
  java_overload(MyFrame, 'add', 1, jm_fn_82)
MyFrame.keyPressed = (keyEvent) =>
  self\getSelectedWorkArea()\keyPressed(keyEvent)
  return
do
  jm_fn_83 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(MyFrame, 'keyPressed', 1, jm_fn_83)
MyFrame.keyReleased = (keyEvent) =>
  return
do
  jm_fn_84 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(MyFrame, 'keyReleased', 1, jm_fn_84)
MyFrame.keyTyped = (keyEvent) =>
  return
do
  jm_fn_85 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(MyFrame, 'keyTyped', 1, jm_fn_85)
MyFrame.main = (args) ->
  jm_fn_86 = ->
    AngleFactory.getInstance()
    SmallIntegerSingletonFactory.getInstance()\init()
    MyFrame.new()\show()
    return
  try_ok, try_error, try_value = pcall(jm_fn_86)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil = LogUtil.getInstance()
    logUtil\put(CommonStrings.getInstance().EXCEPTION, nil, 'main', e)
  return
MyFrame.MAXWORKAREAS = 10
MyFrame.numberOfWorkAreas = 0
MyFrame.PATH = 'G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication'
MyFrame.SAVE_PATH = require('allbinary_java').to_string(MyFrame.PATH) .. require('allbinary_java').to_string('/save')
MyFrame.TEMPLATE_EXPORT_PATH = require('allbinary_java').to_string(MyFrame.PATH) .. require('allbinary_java').to_string('/templates/export')
MyFrame.statusJLabel = nil
return MyFrame

