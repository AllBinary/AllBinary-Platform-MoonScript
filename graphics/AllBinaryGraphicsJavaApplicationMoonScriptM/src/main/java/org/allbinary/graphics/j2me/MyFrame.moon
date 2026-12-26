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
MyFrame.__index = MyFrame
MyFrame.className = 'MyFrame'
MyFrame.javaClassName = 'org.allbinary.graphics.j2me.MyFrame'
setmetatable(MyFrame, {__index: JFrame})
MyFrame.java_implements = ' FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener '
MyFrame.java_interfaces = ->
  return {FileJDialogListenerInterface, HashMapJDialogListenerInterface, KeyListener}
MyFrame._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pMyFrame = CommonStrings.getInstance()
  self.guiLog_pMyFrame = GuiLog.getInstance()
  self.xslHelper_pMyFrame = XslHelper.getInstance()
  self.JAVA_TEMPLATE_pMyFrame = 'svgExport.xsl'
  self.SAVEEXTENSION_pMyFrame = '.gxml'
  self.JAVAEXTENSION_pMyFrame = '.javax'
  if self.fileJDialog_pMyFrame == nil
    self.fileJDialog_pMyFrame = nil
  if self.rotateJDialog_pMyFrame == nil
    self.rotateJDialog_pMyFrame = nil
  if self.animateJButton_pMyFrame == nil
    self.animateJButton_pMyFrame = nil
  if self.autoDamageJMenuItem_pMyFrame == nil
    self.autoDamageJMenuItem_pMyFrame = nil
  if self.autoExplodeJMenuItem_pMyFrame == nil
    self.autoExplodeJMenuItem_pMyFrame = nil
  if self.autoGrowJMenuItem_pMyFrame == nil
    self.autoGrowJMenuItem_pMyFrame = nil
  if self.autoRotateGenerationJMenuItem_pMyFrame == nil
    self.autoRotateGenerationJMenuItem_pMyFrame = nil
  if self.autoSheildMenuItem_pMyFrame == nil
    self.autoSheildMenuItem_pMyFrame = nil
  if self.autoShrinkJMenuItem_pMyFrame == nil
    self.autoShrinkJMenuItem_pMyFrame = nil
  if self.centerJMenuItem_pMyFrame == nil
    self.centerJMenuItem_pMyFrame = nil
  if self.copyJMenuItem1_pMyFrame == nil
    self.copyJMenuItem1_pMyFrame = nil
  if self.exitJMenuItem_pMyFrame == nil
    self.exitJMenuItem_pMyFrame = nil
  if self.explodeAllJMenuItem_pMyFrame == nil
    self.explodeAllJMenuItem_pMyFrame = nil
  if self.exportJMenuItem1_pMyFrame == nil
    self.exportJMenuItem1_pMyFrame = nil
  if self.fileJMenu_pMyFrame == nil
    self.fileJMenu_pMyFrame = nil
  if self.frameJMenu_pMyFrame == nil
    self.frameJMenu_pMyFrame = nil
  if self.generateJMenu_pMyFrame == nil
    self.generateJMenu_pMyFrame = nil
  if self.insertAfterJMenuItem_pMyFrame == nil
    self.insertAfterJMenuItem_pMyFrame = nil
  if self.insertBeforeJMenuItem_pMyFrame == nil
    self.insertBeforeJMenuItem_pMyFrame = nil
  if self.jButton1_pMyFrame == nil
    self.jButton1_pMyFrame = nil
  if self.jButton2_pMyFrame == nil
    self.jButton2_pMyFrame = nil
  if self.jButton3_pMyFrame == nil
    self.jButton3_pMyFrame = nil
  if self.jButton4_pMyFrame == nil
    self.jButton4_pMyFrame = nil
  if self.jButton41_pMyFrame == nil
    self.jButton41_pMyFrame = nil
  if self.jButton5_pMyFrame == nil
    self.jButton5_pMyFrame = nil
  if self.jMenu1_pMyFrame == nil
    self.jMenu1_pMyFrame = nil
  if self.jMenuItem1_pMyFrame == nil
    self.jMenuItem1_pMyFrame = nil
  if self.jPanel1_pMyFrame == nil
    self.jPanel1_pMyFrame = nil
  if self.jTabbedPane_pMyFrame == nil
    self.jTabbedPane_pMyFrame = nil
  if self.jToolBar1_pMyFrame == nil
    self.jToolBar1_pMyFrame = nil
  if self.mainJPanel_pMyFrame == nil
    self.mainJPanel_pMyFrame = nil
  if self.menuJMenuBar_pMyFrame == nil
    self.menuJMenuBar_pMyFrame = nil
  if self.newJMenuItem_pMyFrame == nil
    self.newJMenuItem_pMyFrame = nil
  if self.nextFrameJMenuItem_pMyFrame == nil
    self.nextFrameJMenuItem_pMyFrame = nil
  if self.objectJMenu_pMyFrame == nil
    self.objectJMenu_pMyFrame = nil
  if self.openJButton_pMyFrame == nil
    self.openJButton_pMyFrame = nil
  if self.openJMenuItem_pMyFrame == nil
    self.openJMenuItem_pMyFrame = nil
  if self.playJButton_pMyFrame == nil
    self.playJButton_pMyFrame = nil
  if self.previousFrameJMenuItem_pMyFrame == nil
    self.previousFrameJMenuItem_pMyFrame = nil
  if self.removeJMenuItem_pMyFrame == nil
    self.removeJMenuItem_pMyFrame = nil
  if self.saveAsJMenuItem_pMyFrame == nil
    self.saveAsJMenuItem_pMyFrame = nil
  if self.saveJButton_pMyFrame == nil
    self.saveJButton_pMyFrame = nil
  if self.saveJMenuItem_pMyFrame == nil
    self.saveJMenuItem_pMyFrame = nil
  if self.statusJPanel_pMyFrame == nil
    self.statusJPanel_pMyFrame = nil
  if self.stopJjButton_pMyFrame == nil
    self.stopJjButton_pMyFrame = nil
  if self.viewJMenu_pMyFrame == nil
    self.viewJMenu_pMyFrame = nil
  if self.zoomInJMenuItem_pMyFrame == nil
    self.zoomInJMenuItem_pMyFrame = nil
  if self.zoomOutJMenuItem_pMyFrame == nil
    self.zoomOutJMenuItem_pMyFrame = nil
  return
MyFrame._jinit = (self) ->
  java_super_init(JFrame, self)
  MyFrame._init_fields(self)
  self\initComponents()
  self\setSize(Dimension.new(550, 400))
  self.mainJPanel_pMyFrame\setSize(Dimension.new(550, 400))
  self.jTabbedPane_pMyFrame\setSize(Dimension.new(550, 400))
  self.fileJDialog_pMyFrame = FileJDialog.new()
  self.fileJDialog_pMyFrame\addFinishedListener(self)
  self.rotateJDialog_pMyFrame = RotateJDialog.new(self, false)
  return self
MyFrame.new = (...) ->
  self = setmetatable({}, MyFrame)
  MyFrame._jinit(self, ...)
  return self
MyFrame.initComponents = =>
  self.jToolBar1_pMyFrame = JToolBar.new()
  self.jButton2_pMyFrame = JButton.new()
  self.saveJButton_pMyFrame = JButton.new()
  self.jButton1_pMyFrame = JButton.new()
  self.openJButton_pMyFrame = JButton.new()
  self.jButton3_pMyFrame = JButton.new()
  self.jButton4_pMyFrame = JButton.new()
  self.jButton41_pMyFrame = JButton.new()
  self.jButton5_pMyFrame = JButton.new()
  self.animateJButton_pMyFrame = JButton.new()
  self.playJButton_pMyFrame = JButton.new()
  self.stopJjButton_pMyFrame = JButton.new()
  self.jPanel1_pMyFrame = JPanel.new()
  self.mainJPanel_pMyFrame = JPanel.new()
  self.jTabbedPane_pMyFrame = JTabbedPane.new()
  self.statusJPanel_pMyFrame = JPanel.new()
  MyFrame.statusJLabel = JLabel.new()
  self.menuJMenuBar_pMyFrame = JMenuBar.new()
  self.fileJMenu_pMyFrame = JMenu.new()
  self.newJMenuItem_pMyFrame = JMenuItem.new()
  self.openJMenuItem_pMyFrame = JMenuItem.new()
  self.saveJMenuItem_pMyFrame = JMenuItem.new()
  self.saveAsJMenuItem_pMyFrame = JMenuItem.new()
  self.exportJMenuItem1_pMyFrame = JMenuItem.new()
  self.exitJMenuItem_pMyFrame = JMenuItem.new()
  self.viewJMenu_pMyFrame = JMenu.new()
  self.zoomInJMenuItem_pMyFrame = JMenuItem.new()
  self.zoomOutJMenuItem_pMyFrame = JMenuItem.new()
  self.objectJMenu_pMyFrame = JMenu.new()
  self.explodeAllJMenuItem_pMyFrame = JMenuItem.new()
  self.frameJMenu_pMyFrame = JMenu.new()
  self.previousFrameJMenuItem_pMyFrame = JMenuItem.new()
  self.nextFrameJMenuItem_pMyFrame = JMenuItem.new()
  self.removeJMenuItem_pMyFrame = JMenuItem.new()
  self.copyJMenuItem1_pMyFrame = JMenuItem.new()
  self.insertAfterJMenuItem_pMyFrame = JMenuItem.new()
  self.insertBeforeJMenuItem_pMyFrame = JMenuItem.new()
  self.generateJMenu_pMyFrame = JMenu.new()
  self.centerJMenuItem_pMyFrame = JMenuItem.new()
  self.autoDamageJMenuItem_pMyFrame = JMenuItem.new()
  self.autoExplodeJMenuItem_pMyFrame = JMenuItem.new()
  self.autoGrowJMenuItem_pMyFrame = JMenuItem.new()
  self.jMenuItem1_pMyFrame = JMenuItem.new()
  self.autoRotateGenerationJMenuItem_pMyFrame = JMenuItem.new()
  self.autoSheildMenuItem_pMyFrame = JMenuItem.new()
  self.autoShrinkJMenuItem_pMyFrame = JMenuItem.new()
  self.jMenu1_pMyFrame = JMenu.new()
  jm_fn_4 = ->
    java_outer_self = self
    o = WindowAdapter.new and WindowAdapter.new() or setmetatable({}, {__index: WindowAdapter})
    o.windowClosing = (evt) =>
      (self.exitForm and self or java_outer_self)\exitForm(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
    java_overload(o, 'windowClosing', 1, jm_fn_5, 'ClassOrInterfaceType:WindowEvent')
    return o
  self\addWindowListener((jm_fn_4)())
  self.jButton2_pMyFrame\setText('New')
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton2ActionPerformed and self or java_outer_self)\jButton2ActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.jButton2_pMyFrame\addActionListener((jm_fn_6)())
  self.jToolBar1_pMyFrame\add(self.jButton2_pMyFrame)
  self.saveJButton_pMyFrame\setText('Save')
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.saveJButtonActionPerformed and self or java_outer_self)\saveJButtonActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.saveJButton_pMyFrame\addActionListener((jm_fn_8)())
  self.jToolBar1_pMyFrame\add(self.saveJButton_pMyFrame)
  self.jButton1_pMyFrame\setText('Export')
  jm_fn_10 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton1ActionPerformed and self or java_outer_self)\jButton1ActionPerformed(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_11, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.jButton1_pMyFrame\addActionListener((jm_fn_10)())
  self.jToolBar1_pMyFrame\add(self.jButton1_pMyFrame)
  self.openJButton_pMyFrame\setText('Open')
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.openJButtonActionPerformed and self or java_outer_self)\openJButtonActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.openJButton_pMyFrame\addActionListener((jm_fn_12)())
  self.jToolBar1_pMyFrame\add(self.openJButton_pMyFrame)
  self.jButton3_pMyFrame\setText('Copy')
  self.jToolBar1_pMyFrame\add(self.jButton3_pMyFrame)
  self.jButton4_pMyFrame\setText('Insert Before')
  self.jToolBar1_pMyFrame\add(self.jButton4_pMyFrame)
  self.jButton41_pMyFrame\setText('Insert After')
  self.jToolBar1_pMyFrame\add(self.jButton41_pMyFrame)
  self.jButton5_pMyFrame\setText('Delete')
  self.jToolBar1_pMyFrame\add(self.jButton5_pMyFrame)
  self.animateJButton_pMyFrame\setText('AnimateEdit')
  self.jToolBar1_pMyFrame\add(self.animateJButton_pMyFrame)
  self.playJButton_pMyFrame\setText('Play')
  jm_fn_14 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.playJButtonMousePressed and self or java_outer_self)\playJButtonMousePressed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_15, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.playJButton_pMyFrame\addMouseListener((jm_fn_14)())
  self.jToolBar1_pMyFrame\add(self.playJButton_pMyFrame)
  self.stopJjButton_pMyFrame\setText('Stop')
  jm_fn_16 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.stopJjButtonMousePressed and self or java_outer_self)\stopJjButtonMousePressed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_17, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.stopJjButton_pMyFrame\addMouseListener((jm_fn_16)())
  self.jToolBar1_pMyFrame\add(self.stopJjButton_pMyFrame)
  self\getContentPane()\add(self.jToolBar1_pMyFrame, BorderLayout.NORTH)
  self.jPanel1_pMyFrame\setLayout(GridLayout.new(1, 0))
  self.mainJPanel_pMyFrame\setLayout(GridLayout.new(1, 0))
  self.jTabbedPane_pMyFrame\setMinimumSize(Dimension.new(550, 400))
  jm_fn_18 = ->
    java_outer_self = self
    o = ChangeListener.new and ChangeListener.new() or setmetatable({}, {__index: ChangeListener})
    o.stateChanged = (evt) =>
      (self.jTabbedPaneStateChanged and self or java_outer_self)\jTabbedPaneStateChanged(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ChangeEvent'))
    java_overload(o, 'stateChanged', 1, jm_fn_19, 'ClassOrInterfaceType:ChangeEvent')
    return o
  self.jTabbedPane_pMyFrame\addChangeListener((jm_fn_18)())
  self.mainJPanel_pMyFrame\add(self.jTabbedPane_pMyFrame)
  self.jPanel1_pMyFrame\add(self.mainJPanel_pMyFrame)
  self\getContentPane()\add(self.jPanel1_pMyFrame, BorderLayout.CENTER)
  self.statusJPanel_pMyFrame\setLayout(GridLayout.new(1, 0))
  MyFrame.statusJLabel\setText('Status Bar')
  self.statusJPanel_pMyFrame\add(MyFrame.statusJLabel)
  self\getContentPane()\add(self.statusJPanel_pMyFrame, BorderLayout.SOUTH)
  self.fileJMenu_pMyFrame\setText('File')
  jm_fn_20 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.fileJMenuActionPerformed and self or java_outer_self)\fileJMenuActionPerformed(evt)
      return
    jm_fn_21 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_21, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.fileJMenu_pMyFrame\addActionListener((jm_fn_20)())
  self.newJMenuItem_pMyFrame\setText('New')
  jm_fn_22 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newJMenuItemActionPerformed and self or java_outer_self)\newJMenuItemActionPerformed(evt)
      return
    jm_fn_23 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_23, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.newJMenuItem_pMyFrame\addActionListener((jm_fn_22)())
  self.fileJMenu_pMyFrame\add(self.newJMenuItem_pMyFrame)
  self.openJMenuItem_pMyFrame\setText('Open')
  jm_fn_24 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.openJMenuItemActionPerformed and self or java_outer_self)\openJMenuItemActionPerformed(evt)
      return
    jm_fn_25 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_25, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.openJMenuItem_pMyFrame\addActionListener((jm_fn_24)())
  self.fileJMenu_pMyFrame\add(self.openJMenuItem_pMyFrame)
  self.saveJMenuItem_pMyFrame\setText('Save')
  jm_fn_26 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.saveJMenuItemMousePressed and self or java_outer_self)\saveJMenuItemMousePressed(evt)
      return
    jm_fn_27 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_27, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.saveJMenuItem_pMyFrame\addMouseListener((jm_fn_26)())
  self.fileJMenu_pMyFrame\add(self.saveJMenuItem_pMyFrame)
  self.saveAsJMenuItem_pMyFrame\setText('SaveAs')
  self.fileJMenu_pMyFrame\add(self.saveAsJMenuItem_pMyFrame)
  self.exportJMenuItem1_pMyFrame\setText('Export')
  jm_fn_28 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.exportJMenuItem1ActionPerformed and self or java_outer_self)\exportJMenuItem1ActionPerformed(evt)
      return
    jm_fn_29 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_29, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.exportJMenuItem1_pMyFrame\addActionListener((jm_fn_28)())
  self.fileJMenu_pMyFrame\add(self.exportJMenuItem1_pMyFrame)
  self.exitJMenuItem_pMyFrame\setText('Exit')
  jm_fn_30 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.exitJMenuItemActionPerformed and self or java_outer_self)\exitJMenuItemActionPerformed(evt)
      return
    jm_fn_31 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_31, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.exitJMenuItem_pMyFrame\addActionListener((jm_fn_30)())
  self.fileJMenu_pMyFrame\add(self.exitJMenuItem_pMyFrame)
  self.menuJMenuBar_pMyFrame\add(self.fileJMenu_pMyFrame)
  self.viewJMenu_pMyFrame\setText('View')
  self.zoomInJMenuItem_pMyFrame\setText('Zoom In')
  jm_fn_32 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.zoomInJMenuItemMousePressed and self or java_outer_self)\zoomInJMenuItemMousePressed(evt)
      return
    jm_fn_33 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_33, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.zoomInJMenuItem_pMyFrame\addMouseListener((jm_fn_32)())
  self.viewJMenu_pMyFrame\add(self.zoomInJMenuItem_pMyFrame)
  self.zoomOutJMenuItem_pMyFrame\setText('Zoom Out')
  jm_fn_34 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.zoomOutJMenuItemMousePressed and self or java_outer_self)\zoomOutJMenuItemMousePressed(evt)
      return
    jm_fn_35 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_35, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.zoomOutJMenuItem_pMyFrame\addMouseListener((jm_fn_34)())
  self.viewJMenu_pMyFrame\add(self.zoomOutJMenuItem_pMyFrame)
  self.menuJMenuBar_pMyFrame\add(self.viewJMenu_pMyFrame)
  self.objectJMenu_pMyFrame\setText('Objects')
  self.explodeAllJMenuItem_pMyFrame\setText('Explode All')
  jm_fn_36 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.explodeAllJMenuItemMousePressed and self or java_outer_self)\explodeAllJMenuItemMousePressed(evt)
      return
    jm_fn_37 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_37, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.explodeAllJMenuItem_pMyFrame\addMouseListener((jm_fn_36)())
  self.objectJMenu_pMyFrame\add(self.explodeAllJMenuItem_pMyFrame)
  self.menuJMenuBar_pMyFrame\add(self.objectJMenu_pMyFrame)
  self.frameJMenu_pMyFrame\setText('Frame')
  jm_fn_38 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.frameJMenuActionPerformed and self or java_outer_self)\frameJMenuActionPerformed(evt)
      return
    jm_fn_39 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_39, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.frameJMenu_pMyFrame\addActionListener((jm_fn_38)())
  self.previousFrameJMenuItem_pMyFrame\setText('Previous')
  self.frameJMenu_pMyFrame\add(self.previousFrameJMenuItem_pMyFrame)
  self.nextFrameJMenuItem_pMyFrame\setText(CommonLabels.getInstance().NEXT)
  self.frameJMenu_pMyFrame\add(self.nextFrameJMenuItem_pMyFrame)
  self.removeJMenuItem_pMyFrame\setText('Remove')
  self.frameJMenu_pMyFrame\add(self.removeJMenuItem_pMyFrame)
  self.copyJMenuItem1_pMyFrame\setText('Copy')
  self.frameJMenu_pMyFrame\add(self.copyJMenuItem1_pMyFrame)
  self.insertAfterJMenuItem_pMyFrame\setText('Ins After')
  self.frameJMenu_pMyFrame\add(self.insertAfterJMenuItem_pMyFrame)
  self.insertBeforeJMenuItem_pMyFrame\setText('Ins Before')
  self.frameJMenu_pMyFrame\add(self.insertBeforeJMenuItem_pMyFrame)
  self.menuJMenuBar_pMyFrame\add(self.frameJMenu_pMyFrame)
  self.generateJMenu_pMyFrame\setText('Generate')
  self.centerJMenuItem_pMyFrame\setText('Center')
  jm_fn_40 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.centerJMenuItemActionPerformed and self or java_outer_self)\centerJMenuItemActionPerformed(evt)
      return
    jm_fn_41 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_41, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.centerJMenuItem_pMyFrame\addActionListener((jm_fn_40)())
  self.generateJMenu_pMyFrame\add(self.centerJMenuItem_pMyFrame)
  self.autoDamageJMenuItem_pMyFrame\setText('Damage')
  self.generateJMenu_pMyFrame\add(self.autoDamageJMenuItem_pMyFrame)
  self.autoExplodeJMenuItem_pMyFrame\setText('Explode')
  jm_fn_42 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.autoExplodeJMenuItemMousePressed and self or java_outer_self)\autoExplodeJMenuItemMousePressed(evt)
      return
    jm_fn_43 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_43, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.autoExplodeJMenuItem_pMyFrame\addMouseListener((jm_fn_42)())
  self.generateJMenu_pMyFrame\add(self.autoExplodeJMenuItem_pMyFrame)
  self.autoGrowJMenuItem_pMyFrame\setText('Grow')
  self.generateJMenu_pMyFrame\add(self.autoGrowJMenuItem_pMyFrame)
  self.jMenuItem1_pMyFrame\setText('Mirror')
  jm_fn_44 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jMenuItem1ActionPerformed and self or java_outer_self)\jMenuItem1ActionPerformed(evt)
      return
    jm_fn_45 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_45, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.jMenuItem1_pMyFrame\addActionListener((jm_fn_44)())
  self.generateJMenu_pMyFrame\add(self.jMenuItem1_pMyFrame)
  self.autoRotateGenerationJMenuItem_pMyFrame\setText('Rotate')
  jm_fn_46 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.autoRotateGenerationJMenuItemMousePressed and self or java_outer_self)\autoRotateGenerationJMenuItemMousePressed(evt)
      return
    jm_fn_47 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_47, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.autoRotateGenerationJMenuItem_pMyFrame\addMouseListener((jm_fn_46)())
  self.generateJMenu_pMyFrame\add(self.autoRotateGenerationJMenuItem_pMyFrame)
  self.autoSheildMenuItem_pMyFrame\setText('Shield')
  self.generateJMenu_pMyFrame\add(self.autoSheildMenuItem_pMyFrame)
  self.autoShrinkJMenuItem_pMyFrame\setText('Shrink')
  self.generateJMenu_pMyFrame\add(self.autoShrinkJMenuItem_pMyFrame)
  self.menuJMenuBar_pMyFrame\add(self.generateJMenu_pMyFrame)
  self.jMenu1_pMyFrame\setText('Help')
  self.menuJMenuBar_pMyFrame\add(self.jMenu1_pMyFrame)
  self\setJMenuBar(self.menuJMenuBar_pMyFrame)
  self\pack()
  return
java_overload(MyFrame, 'initComponents', 0, nil, '')
MyFrame.explodeAllJMenuItemMousePressed = (evt) =>
  jm_fn_48 = ->
    MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.EXPLODE, nil)))
    return
  try_ok, try_error, try_value = pcall(jm_fn_48)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pMyFrame.EXCEPTION, self, 'explodeAllJMenuItemMousePressed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_49 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'explodeAllJMenuItemMousePressed', 1, jm_fn_49, 'ClassOrInterfaceType:MouseEvent')
MyFrame.autoExplodeJMenuItemMousePressed = (evt) =>
  jm_fn_50 = ->
    MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.AUTOEXPLODE, nil)))
    return
  try_ok, try_error, try_value = pcall(jm_fn_50)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pMyFrame.EXCEPTION, self, 'autoExplodeJMenuItemMousePressed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_51 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'autoExplodeJMenuItemMousePressed', 1, jm_fn_51, 'ClassOrInterfaceType:MouseEvent')
MyFrame.stopJjButtonMousePressed = (evt) =>
  self\getSelectedWorkArea()\stop()
  return
do
  jm_fn_52 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'stopJjButtonMousePressed', 1, jm_fn_52, 'ClassOrInterfaceType:MouseEvent')
MyFrame.playJButtonMousePressed = (evt) =>
  self\getSelectedWorkArea()\play()
  return
do
  jm_fn_53 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'playJButtonMousePressed', 1, jm_fn_53, 'ClassOrInterfaceType:MouseEvent')
MyFrame.autoRotateGenerationJMenuItemMousePressed = (evt) =>
  self.rotateJDialog_pMyFrame\setVisible(true)
  return
do
  jm_fn_54 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'autoRotateGenerationJMenuItemMousePressed', 1, jm_fn_54, 'ClassOrInterfaceType:MouseEvent')
MyFrame.zoomOutJMenuItemMousePressed = (evt) =>
  self\getSelectedWorkArea()\changeZoom(-(1))
  return
do
  jm_fn_55 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'zoomOutJMenuItemMousePressed', 1, jm_fn_55, 'ClassOrInterfaceType:MouseEvent')
MyFrame.zoomInJMenuItemMousePressed = (evt) =>
  self\getSelectedWorkArea()\changeZoom(1)
  return
do
  jm_fn_56 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'zoomInJMenuItemMousePressed', 1, jm_fn_56, 'ClassOrInterfaceType:MouseEvent')
MyFrame.openJMenuItemActionPerformed = (evt) =>
  self\openGraphics()
  return
do
  jm_fn_57 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'openJMenuItemActionPerformed', 1, jm_fn_57, 'ClassOrInterfaceType:ActionEvent')
MyFrame.exportJMenuItem1ActionPerformed = (evt) =>
  self\export()
  return
do
  jm_fn_58 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'exportJMenuItem1ActionPerformed', 1, jm_fn_58, 'ClassOrInterfaceType:ActionEvent')
MyFrame.saveJMenuItemMousePressed = (evt) =>
  self\save()
  return
do
  jm_fn_59 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(MyFrame, 'saveJMenuItemMousePressed', 1, jm_fn_59, 'ClassOrInterfaceType:MouseEvent')
MyFrame.jTabbedPaneStateChanged = (evt) =>
  self\updateSelectedWorkArea()
  return
do
  jm_fn_60 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ChangeEvent'))
  java_overload(MyFrame, 'jTabbedPaneStateChanged', 1, jm_fn_60, 'ClassOrInterfaceType:ChangeEvent')
MyFrame.frameJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_61 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'frameJMenuActionPerformed', 1, jm_fn_61, 'ClassOrInterfaceType:ActionEvent')
MyFrame.exitJMenuItemActionPerformed = (evt) =>
  os.exit(0)
  return
do
  jm_fn_62 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'exitJMenuItemActionPerformed', 1, jm_fn_62, 'ClassOrInterfaceType:ActionEvent')
MyFrame.newJMenuItemActionPerformed = (evt) =>
  self\newGraphics()
  return
do
  jm_fn_63 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'newJMenuItemActionPerformed', 1, jm_fn_63, 'ClassOrInterfaceType:ActionEvent')
MyFrame.fileJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_64 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'fileJMenuActionPerformed', 1, jm_fn_64, 'ClassOrInterfaceType:ActionEvent')
MyFrame.exitForm = (evt) =>
  os.exit(0)
  return
do
  jm_fn_65 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
  java_overload(MyFrame, 'exitForm', 1, jm_fn_65, 'ClassOrInterfaceType:WindowEvent')
MyFrame.openJButtonActionPerformed = (evt) =>
  self\openGraphics()
  return
do
  jm_fn_66 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'openJButtonActionPerformed', 1, jm_fn_66, 'ClassOrInterfaceType:ActionEvent')
MyFrame.jButton2ActionPerformed = (evt) =>
  self\newGraphics()
  return
do
  jm_fn_67 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'jButton2ActionPerformed', 1, jm_fn_67, 'ClassOrInterfaceType:ActionEvent')
MyFrame.centerJMenuItemActionPerformed = (evt) =>
  jm_fn_68 = ->
    MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.CENTER, nil)))
    return
  try_ok, try_error, try_value = pcall(jm_fn_68)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pMyFrame.EXCEPTION, self, 'centerJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_69 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'centerJMenuItemActionPerformed', 1, jm_fn_69, 'ClassOrInterfaceType:ActionEvent')
MyFrame.saveJButtonActionPerformed = (evt) =>
  self\save()
  return
do
  jm_fn_70 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'saveJButtonActionPerformed', 1, jm_fn_70, 'ClassOrInterfaceType:ActionEvent')
MyFrame.jButton1ActionPerformed = (evt) =>
  self\export()
  return
do
  jm_fn_71 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'jButton1ActionPerformed', 1, jm_fn_71, 'ClassOrInterfaceType:ActionEvent')
MyFrame.jMenuItem1ActionPerformed = (evt) =>
  jm_fn_72 = ->
    self\getSelectedWorkArea()\autoMirror()
    return
  try_ok, try_error, try_value = pcall(jm_fn_72)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pMyFrame.EXCEPTION, self, 'centerJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_73 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MyFrame, 'jMenuItem1ActionPerformed', 1, jm_fn_73, 'ClassOrInterfaceType:ActionEvent')
MyFrame.onFiles = (files) =>
  jm_fn_74 = ->
    self.logUtil\putF('Reading: ' .. require('allbinary_java').to_string(files), self, 'onFiles')
    for index = 0, (files.n or (#files)) - 1
      document = DomHelper.getInstance()\createDocument(files[index + 1])
      workAreaJPanel = WorkAreaJPanel.new(WorkAreaDom.new(document), self\getSize())
      workAreaJPanel\setLayout(GridLayout.new(1, 1))
      self\add(workAreaJPanel)
    self.fileJDialog_pMyFrame\setVisible(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_74)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pMyFrame.EXCEPTION, self, 'onFiles', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_75 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(MyFrame, 'onFiles', 1, jm_fn_75, 'ArrayType:[ClassOrInterfaceType:File')
MyFrame.newGraphics = =>
  jm_fn_76 = ->
    newName = 'graphic' .. require('allbinary_java').to_string(MyFrame.numberOfWorkAreas)
    dim = self\getSize()
    newDialog = NewWorkAreaJDialog.new(self, false, dim, newName)
    return
  try_ok, try_error, try_value = pcall(jm_fn_76)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LOGGING.contains(LOGGING.MENUEVENT)
        self.guiLog_pMyFrame\put(self.commonStrings_pMyFrame.EXCEPTION, self, 'newJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(MyFrame, 'newGraphics', 0, nil, '')
MyFrame.openGraphics = =>
  jm_fn_77 = ->
    self.logUtil\putF('Starting', self, 'openImageJMenuItemActionPerformed')
    self.fileJDialog_pMyFrame\setVisible(true)
    return
  try_ok, try_error, try_value = pcall(jm_fn_77)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LOGGING.contains(LOGGING.MENUEVENT)
        self.guiLog_pMyFrame\put(self.commonStrings_pMyFrame.EXCEPTION, self, 'open', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(MyFrame, 'openGraphics', 0, nil, '')
MyFrame.export = =>
  jm_fn_78 = ->
    workAreaJPanel = self.jTabbedPane_pMyFrame\getSelectedComponent()
    file = File.new(require('allbinary_java').to_string(MyFrame.SAVE_PATH) .. '/' .. require('allbinary_java').to_string(workAreaJPanel\getName()) .. require('allbinary_java').to_string(self.JAVAEXTENSION_pMyFrame))
    document = workAreaJPanel\toDocument()
    self.logUtil\putF('Export: ' .. require('allbinary_java').to_string(DomHelper.getInstance()\toString(document)), self, 'exportJMenuItem1ActionPerformed')
    self.xslHelper_pMyFrame\export(file, require('allbinary_java').to_string(MyFrame.TEMPLATE_EXPORT_PATH) .. '/' .. require('allbinary_java').to_string(self.JAVA_TEMPLATE_pMyFrame), document)
    return
  try_ok, try_error, try_value = pcall(jm_fn_78)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LOGGING.contains(LOGGING.MENUEVENT)
        self.guiLog_pMyFrame\put(self.commonStrings_pMyFrame.EXCEPTION, self, 'export', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(MyFrame, 'export', 0, nil, '')
MyFrame.save = =>
  jm_fn_79 = ->
    workAreaJPanel = self.jTabbedPane_pMyFrame\getSelectedComponent()
    DomHelper.getInstance()\save(File.new(require('allbinary_java').to_string(MyFrame.SAVE_PATH) .. '/' .. require('allbinary_java').to_string(workAreaJPanel\getName()) .. require('allbinary_java').to_string(self.SAVEEXTENSION_pMyFrame)), workAreaJPanel\toDocument())
    return
  try_ok, try_error, try_value = pcall(jm_fn_79)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LOGGING.contains(LOGGING.MENUEVENT)
        self.guiLog_pMyFrame\put(self.commonStrings_pMyFrame.EXCEPTION, self, self.commonStrings_pMyFrame.SAVE, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(MyFrame, 'save', 0, nil, '')
MyFrame.onHashMap = (hashMap) =>
  angleIncrementInteger = hashMap\get(require('java.lang.Integer').valueOf(0))
  totalRotationInteger = hashMap\get(require('java.lang.Integer').valueOf(1))
  self\getSelectedWorkArea()\autoRotate(require('allbinary_java').number_value(angleIncrementInteger, 'intValue'), require('allbinary_java').number_value(totalRotationInteger, 'intValue'))
  return
do
  jm_fn_80 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(MyFrame, 'onHashMap', 1, jm_fn_80, 'ClassOrInterfaceType:HashMap')
MyFrame.getSelectedWorkArea = =>
  return self.jTabbedPane_pMyFrame\getSelectedComponent()
java_overload(MyFrame, 'getSelectedWorkArea', 0, nil, '')
MyFrame.updateSelectedWorkArea = =>
  numberOfTabs = self.jTabbedPane_pMyFrame\getTabCount()
  for index = 0, numberOfTabs - 1
    workAreaJPanel = self.jTabbedPane_pMyFrame\getComponentAt(index)
    workAreaJPanel\deselect()
  workAreaJPanel = self.jTabbedPane_pMyFrame\getSelectedComponent()
  if not rawequal(workAreaJPanel, nil)
    workAreaJPanel\select()
  return
java_overload(MyFrame, 'updateSelectedWorkArea', 0, nil, '')
MyFrame.add = (newCanvasInterface) =>
  jm_fn_81 = ->
    MyFrame.numberOfWorkAreas = (((MyFrame.numberOfWorkAreas + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if rawequal(MyFrame.numberOfWorkAreas, MyFrame.MAXWORKAREAS)
      error(require('java.lang.Exception').new(), 0)
    self.jTabbedPane_pMyFrame\addTab(newCanvasInterface\getName(), newCanvasInterface)
    self.jTabbedPane_pMyFrame\setSelectedComponent(newCanvasInterface)
    animationThread = require('java.lang.Thread').new(newCanvasInterface)
    animationThread\start()
    self\updateSelectedWorkArea()
    return
  try_ok, try_error, try_value = pcall(jm_fn_81)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LOGGING.contains(LOGGING.GRAPHICSCREATION)
        self.guiLog_pMyFrame\put(self.commonStrings_pMyFrame.EXCEPTION, self, 'addNewCanvas', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_82 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WorkAreaJPanelInterface'))
  java_overload(MyFrame, 'add', 1, jm_fn_82, 'ClassOrInterfaceType:WorkAreaJPanelInterface')
MyFrame.keyPressed = (keyEvent) =>
  self\getSelectedWorkArea()\keyPressed(keyEvent)
  return
do
  jm_fn_83 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(MyFrame, 'keyPressed', 1, jm_fn_83, 'ClassOrInterfaceType:KeyEvent')
MyFrame.keyReleased = (keyEvent) =>
  return
do
  jm_fn_84 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(MyFrame, 'keyReleased', 1, jm_fn_84, 'ClassOrInterfaceType:KeyEvent')
MyFrame.keyTyped = (keyEvent) =>
  return
do
  jm_fn_85 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(MyFrame, 'keyTyped', 1, jm_fn_85, 'ClassOrInterfaceType:KeyEvent')
MyFrame.main = (args) ->
  jm_fn_86 = ->
    AngleFactory.getInstance()
    SmallIntegerSingletonFactory.getInstance()\init()
    MyFrame.new()\show()
    return
  try_ok, try_error, try_value = pcall(jm_fn_86)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      logUtil = LogUtil.getInstance()
      logUtil\put(CommonStrings.getInstance().EXCEPTION, nil, 'main', e)
  if not try_ok
    error(try_error, 0)
  return
MyFrame.MAXWORKAREAS = 10
MyFrame.numberOfWorkAreas = 0
MyFrame.PATH = 'G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication'
MyFrame.SAVE_PATH = require('allbinary_java').to_string(MyFrame.PATH) .. '/save'
MyFrame.TEMPLATE_EXPORT_PATH = require('allbinary_java').to_string(MyFrame.PATH) .. '/templates/export'
MyFrame.statusJLabel = nil
return MyFrame

