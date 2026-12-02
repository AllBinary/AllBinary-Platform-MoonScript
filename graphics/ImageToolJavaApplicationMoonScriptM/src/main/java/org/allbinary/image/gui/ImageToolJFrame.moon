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
-- package org.allbinary.image.gui
ImageToolJFrame = {}
package.loaded['org.allbinary.image.gui.ImageToolJFrame'] = ImageToolJFrame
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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
File = java_lazy('java.io.File')
Arrays = java_lazy('java.util.Arrays')
Comparator = java_lazy('java.util.Comparator')
ImageIO = java_lazy('javax.imageio.ImageIO')
FileJDialog = java_lazy('org.allbinary.gui.dialog.FileJDialog')
FileJDialogListenerInterface = java_lazy('org.allbinary.gui.dialog.FileJDialogListenerInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageProcessorInputCompositeInterface = java_lazy('org.allbinary.media.image.ImageProcessorInputCompositeInterface')
ColorRange = java_lazy('org.allbinary.media.image.analysis.ColorRange')
ColorRangeInterface = java_lazy('org.allbinary.media.image.analysis.ColorRangeInterface')
ImageAnalysis = java_lazy('org.allbinary.media.image.analysis.ImageAnalysis')
ImageAnalysisResults = java_lazy('org.allbinary.media.image.analysis.ImageAnalysisResults')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
GridLayout = java_lazy('java.awt.GridLayout')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
JButton = java_lazy('javax.swing.JButton')
JDialog = java_lazy('javax.swing.JDialog')
JFrame = java_lazy('javax.swing.JFrame')
JLabel = java_lazy('javax.swing.JLabel')
JMenu = java_lazy('javax.swing.JMenu')
JMenuBar = java_lazy('javax.swing.JMenuBar')
JMenuItem = java_lazy('javax.swing.JMenuItem')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
WindowConstants = java_lazy('javax.swing.WindowConstants')
CanvasImageJPanel = java_lazy('org.allbinary.image.gui.CanvasImageJPanel')
CreateIconImagesJPanel = java_lazy('org.allbinary.image.gui.CreateIconImagesJPanel')
ImageAnalysisResultsJPanel = java_lazy('org.allbinary.image.gui.ImageAnalysisResultsJPanel')
ImageUnifierJPanel = java_lazy('org.allbinary.image.gui.ImageUnifierJPanel')
MirrorImageJPanel = java_lazy('org.allbinary.image.gui.MirrorImageJPanel')
MirrorSpriteImageJPanel = java_lazy('org.allbinary.image.gui.MirrorSpriteImageJPanel')
ResizeImageJPanel = java_lazy('org.allbinary.image.gui.ResizeImageJPanel')
RotationImageJPanel = java_lazy('org.allbinary.image.gui.RotationImageJPanel')
RotationSpriteImageJPanel = java_lazy('org.allbinary.image.gui.RotationSpriteImageJPanel')
SpriteSplitterImageJPanel = java_lazy('org.allbinary.image.gui.SpriteSplitterImageJPanel')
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
ImageToolJFrame.__index = ImageToolJFrame
ImageToolJFrame.className = 'ImageToolJFrame'
ImageToolJFrame.javaClassName = 'org.allbinary.image.gui.ImageToolJFrame'
setmetatable(ImageToolJFrame, {__index: JFrame})
ImageToolJFrame.java_implements = ' FileJDialogListenerInterface '
ImageToolJFrame.java_interfaces = ->
  return {FileJDialogListenerInterface}
ImageToolJFrame._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.fileJDialog == nil
    self.fileJDialog = nil
  if self.imageProcessorInput == nil
    self.imageProcessorInput = nil
  if self.analysisActionJDialog == nil
    self.analysisActionJDialog = nil
  if self.analyzeJMenuItem == nil
    self.analyzeJMenuItem = nil
  if self.blueJLabel == nil
    self.blueJLabel = nil
  if self.colorRangeJLabel == nil
    self.colorRangeJLabel = nil
  if self.createStripImageJMenuItem == nil
    self.createStripImageJMenuItem = nil
  if self.fileJMenu == nil
    self.fileJMenu = nil
  if self.generateSpriteSplitterMenuItem == nil
    self.generateSpriteSplitterMenuItem = nil
  if self.generateRotationMenuItem == nil
    self.generateRotationMenuItem = nil
  if self.generateMirrorSpriteMenuItem == nil
    self.generateMirrorSpriteMenuItem = nil
  if self.generateRotationSpriteJMenuItem == nil
    self.generateRotationSpriteJMenuItem = nil
  if self.greenJLabel == nil
    self.greenJLabel = nil
  if self.jPanel1 == nil
    self.jPanel1 = nil
  if self.mainJMenuBar == nil
    self.mainJMenuBar = nil
  if self.maxBlueJTextField == nil
    self.maxBlueJTextField = nil
  if self.maxGreenJTextField == nil
    self.maxGreenJTextField = nil
  if self.maxJLabel == nil
    self.maxJLabel = nil
  if self.maxRedJTextField == nil
    self.maxRedJTextField = nil
  if self.minBlueJTextField == nil
    self.minBlueJTextField = nil
  if self.minGreenJTextField == nil
    self.minGreenJTextField = nil
  if self.minJLabel == nil
    self.minJLabel = nil
  if self.minRedJTextField == nil
    self.minRedJTextField = nil
  if self.mirrorJMenuItem == nil
    self.mirrorJMenuItem = nil
  if self.okJButton == nil
    self.okJButton = nil
  if self.openImageJMenuItem == nil
    self.openImageJMenuItem = nil
  if self.processingJMenu == nil
    self.processingJMenu = nil
  if self.redJLabel == nil
    self.redJLabel = nil
  if self.scaleImagesJMenuItem == nil
    self.scaleImagesJMenuItem = nil
  if self.canvasImagesJMenuItem == nil
    self.canvasImagesJMenuItem = nil
  if self.createIconImagesJMenuItem == nil
    self.createIconImagesJMenuItem = nil
  if self.titleJLabel == nil
    self.titleJLabel = nil
  return
ImageToolJFrame._jinit = (self) ->
  java_super_init(JFrame, self)
  ImageToolJFrame._init_fields(self)
  self\initComponents()
  commonPhoneStrings = CommonPhoneStrings.getInstance()
  self\setSize(640, 480)
  self\getMaxRedJTextField()\setText('255')
  self\getMaxGreenJTextField()\setText('255')
  self\getMaxBlueJTextField()\setText('255')
  self\getMinRedJTextField()\setText(commonPhoneStrings.ZERO)
  self\getMinGreenJTextField()\setText(commonPhoneStrings.ZERO)
  self\getMinBlueJTextField()\setText(commonPhoneStrings.ZERO)
  self.fileJDialog = FileJDialog.new()
  self.fileJDialog\addFinishedListener(self)
  return self
ImageToolJFrame.new = (...) ->
  self = setmetatable({}, ImageToolJFrame)
  ImageToolJFrame._jinit(self, ...)
  return self
ImageToolJFrame.initComponents = =>
  self.analysisActionJDialog = JDialog.new()
  self.titleJLabel = JLabel.new()
  self.colorRangeJLabel = JLabel.new()
  self.redJLabel = JLabel.new()
  self.minJLabel = JLabel.new()
  self.maxJLabel = JLabel.new()
  self.greenJLabel = JLabel.new()
  self.blueJLabel = JLabel.new()
  self.minRedJTextField = JTextField.new()
  self.maxRedJTextField = JTextField.new()
  self.maxGreenJTextField = JTextField.new()
  self.minBlueJTextField = JTextField.new()
  self.maxBlueJTextField = JTextField.new()
  self.okJButton = JButton.new()
  self.minGreenJTextField = JTextField.new()
  self.jPanel1 = JPanel.new()
  self.mainJMenuBar = JMenuBar.new()
  self.fileJMenu = JMenu.new()
  self.openImageJMenuItem = JMenuItem.new()
  self.processingJMenu = JMenu.new()
  self.analyzeJMenuItem = JMenuItem.new()
  self.generateSpriteSplitterMenuItem = JMenuItem.new()
  self.generateRotationMenuItem = JMenuItem.new()
  self.generateMirrorSpriteMenuItem = JMenuItem.new()
  self.generateRotationSpriteJMenuItem = JMenuItem.new()
  self.createStripImageJMenuItem = JMenuItem.new()
  self.mirrorJMenuItem = JMenuItem.new()
  self.scaleImagesJMenuItem = JMenuItem.new()
  self.canvasImagesJMenuItem = JMenuItem.new()
  self.createIconImagesJMenuItem = JMenuItem.new()
  self.analysisActionJDialog\setMinimumSize(Dimension.new(350, 250))
  self.titleJLabel\setText('              Color At Action Options            ')
  self.colorRangeJLabel\setText('Color Range')
  self.redJLabel\setText('Red:')
  self.minJLabel\setText('Minimum')
  self.maxJLabel\setText('Maximum')
  self.greenJLabel\setText('Green:')
  self.blueJLabel\setText('Blue:')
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
  analysisActionJDialogLayout = GroupLayout.new(self.analysisActionJDialog\getContentPane())
  self.analysisActionJDialog\getContentPane()\setLayout(analysisActionJDialogLayout)
  analysisActionJDialogLayout\setHorizontalGroup(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(analysisActionJDialogLayout\createSequentialGroup()\addContainerGap()\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(analysisActionJDialogLayout\createSequentialGroup()\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(self.blueJLabel)\add(self.greenJLabel)\add(self.redJLabel)\add(self.colorRangeJLabel))\add(29, 29, 29)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(require('org.jdesktop.layout.GroupLayout').TRAILING, self.minJLabel, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, 58, require('java.lang.Short').MAX_VALUE)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').TRAILING, false)\add(require('org.jdesktop.layout.GroupLayout').LEADING, self.minBlueJTextField)\add(require('org.jdesktop.layout.GroupLayout').LEADING, self.minGreenJTextField)\add(require('org.jdesktop.layout.GroupLayout').LEADING, self.minRedJTextField, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, 42, require('java.lang.Short').MAX_VALUE)\add(require('org.jdesktop.layout.GroupLayout').LEADING, self.okJButton)))\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').TRAILING)\add(require('org.jdesktop.layout.GroupLayout').LEADING, analysisActionJDialogLayout\createSequentialGroup()\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').TRAILING, false)\add(require('org.jdesktop.layout.GroupLayout').LEADING, self.maxRedJTextField)\add(require('org.jdesktop.layout.GroupLayout').LEADING, analysisActionJDialogLayout\createSequentialGroup()\add(1, 1, 1)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(self.maxBlueJTextField)\add(self.maxGreenJTextField, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, 43, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE))))\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED, 17, require('java.lang.Short').MAX_VALUE))\add(require('org.jdesktop.layout.GroupLayout').LEADING, self.maxJLabel, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, 61, require('java.lang.Short').MAX_VALUE))\addContainerGap())\add(require('org.jdesktop.layout.GroupLayout').TRAILING, analysisActionJDialogLayout\createSequentialGroup()\add(self.titleJLabel)\add(25, 25, 25)))))
  analysisActionJDialogLayout\setVerticalGroup(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(analysisActionJDialogLayout\createSequentialGroup()\add(self.titleJLabel)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').BASELINE)\add(self.minJLabel)\add(self.colorRangeJLabel)\add(self.maxJLabel))\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').TRAILING)\add(self.redJLabel)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').BASELINE)\add(self.minRedJTextField, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\add(self.maxRedJTextField, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)))\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').TRAILING)\add(self.greenJLabel)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').BASELINE)\add(self.minGreenJTextField, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\add(self.maxGreenJTextField, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)))\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').TRAILING)\add(self.blueJLabel)\add(analysisActionJDialogLayout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').BASELINE)\add(self.minBlueJTextField, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\add(self.maxBlueJTextField, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)))\add(16, 16, 16)\add(self.okJButton)\addContainerGap(require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  self\setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE)
  self\getContentPane()\setLayout(GridLayout.new(1, 0))
  self.jPanel1\setLayout(GridLayout.new(1, 0))
  self\getContentPane()\add(self.jPanel1)
  self.fileJMenu\setText('File')
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.fileJMenuActionPerformed and self or java_outer_self)\fileJMenuActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7)
    return o
  self.fileJMenu\addActionListener((jm_fn_6)())
  self.openImageJMenuItem\setText('Open')
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.openImageJMenuItemActionPerformed and self or java_outer_self)\openImageJMenuItemActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9)
    return o
  self.openImageJMenuItem\addActionListener((jm_fn_8)())
  self.fileJMenu\add(self.openImageJMenuItem)
  self.mainJMenuBar\add(self.fileJMenu)
  self.processingJMenu\setText('Processing')
  jm_fn_10 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.processingJMenuActionPerformed and self or java_outer_self)\processingJMenuActionPerformed(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_11)
    return o
  self.processingJMenu\addActionListener((jm_fn_10)())
  self.analyzeJMenuItem\setText('Image Analyze')
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.analyzeJMenuItemActionPerformed and self or java_outer_self)\analyzeJMenuItemActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13)
    return o
  self.analyzeJMenuItem\addActionListener((jm_fn_12)())
  self.processingJMenu\add(self.analyzeJMenuItem)
  self.generateMirrorSpriteMenuItem\setText('Mirror Sprite Generator')
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateMirrorSpriteMenuItemActionPerformed and self or java_outer_self)\generateMirrorSpriteMenuItemActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15)
    return o
  self.generateMirrorSpriteMenuItem\addActionListener((jm_fn_14)())
  self.processingJMenu\add(self.generateMirrorSpriteMenuItem)
  self.generateRotationSpriteJMenuItem\setText('Rotation Sprite Generator')
  jm_fn_16 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateRotationSpriteJMenuItemActionPerformed and self or java_outer_self)\generateRotationSpriteJMenuItemActionPerformed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_17)
    return o
  self.generateRotationSpriteJMenuItem\addActionListener((jm_fn_16)())
  self.processingJMenu\add(self.generateRotationSpriteJMenuItem)
  self.generateSpriteSplitterMenuItem\setText('Sprite Splitter Generator')
  jm_fn_18 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateSpriteSplitterMenuItemActionPerformed and self or java_outer_self)\generateSpriteSplitterMenuItemActionPerformed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_19)
    return o
  self.generateSpriteSplitterMenuItem\addActionListener((jm_fn_18)())
  self.processingJMenu\add(self.generateSpriteSplitterMenuItem)
  self.generateRotationMenuItem\setText('Rotate Image Generator')
  jm_fn_20 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateRotationMenuItemActionPerformed and self or java_outer_self)\generateRotationMenuItemActionPerformed(evt)
      return
    jm_fn_21 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_21)
    return o
  self.generateRotationMenuItem\addActionListener((jm_fn_20)())
  self.processingJMenu\add(self.generateRotationMenuItem)
  self.createStripImageJMenuItem\setText('Multi Image Unifier')
  jm_fn_22 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.createStripImageJMenuItemActionPerformed and self or java_outer_self)\createStripImageJMenuItemActionPerformed(evt)
      return
    jm_fn_23 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_23)
    return o
  self.createStripImageJMenuItem\addActionListener((jm_fn_22)())
  self.processingJMenu\add(self.createStripImageJMenuItem)
  self.mirrorJMenuItem\setText('Mirror Image(s)')
  jm_fn_24 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.mirrorJMenuItemActionPerformed and self or java_outer_self)\mirrorJMenuItemActionPerformed(evt)
      return
    jm_fn_25 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_25)
    return o
  self.mirrorJMenuItem\addActionListener((jm_fn_24)())
  self.processingJMenu\add(self.mirrorJMenuItem)
  self.scaleImagesJMenuItem\setText('Scale Image(s)')
  jm_fn_26 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.scaleImagesJMenuItemActionPerformed and self or java_outer_self)\scaleImagesJMenuItemActionPerformed(evt)
      return
    jm_fn_27 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_27)
    return o
  self.scaleImagesJMenuItem\addActionListener((jm_fn_26)())
  self.processingJMenu\add(self.scaleImagesJMenuItem)
  self.canvasImagesJMenuItem\setText('Canvas Image(s)')
  jm_fn_28 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.canvasImagesJMenuItemActionPerformed and self or java_outer_self)\canvasImagesJMenuItemActionPerformed(evt)
      return
    jm_fn_29 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_29)
    return o
  self.canvasImagesJMenuItem\addActionListener((jm_fn_28)())
  self.processingJMenu\add(self.canvasImagesJMenuItem)
  self.createIconImagesJMenuItem\setText('Create Icon Image(s)')
  jm_fn_30 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.createIconsJMenuItemActionPerformed and self or java_outer_self)\createIconsJMenuItemActionPerformed(evt)
      return
    jm_fn_31 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_31)
    return o
  self.createIconImagesJMenuItem\addActionListener((jm_fn_30)())
  self.processingJMenu\add(self.createIconImagesJMenuItem)
  self.mainJMenuBar\add(self.processingJMenu)
  self\setJMenuBar(self.mainJMenuBar)
  self\pack()
  return
java_overload(ImageToolJFrame, 'initComponents', 0)
ImageToolJFrame.createStripImageJMenuItemActionPerformed = (evt) =>
  jm_fn_32 = ->
    imageUnifierJPanel = ImageUnifierJPanel.new(self.imageProcessorInput)
    self.jPanel1\removeAll()
    self.jPanel1\add(imageUnifierJPanel)
    self.jPanel1\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = imageUnifierJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_32)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'createStripImageJMenuItemActionPerformed', e)
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'createStripImageJMenuItemActionPerformed', 1, jm_fn_33)
ImageToolJFrame.okJButtonActionPerformed = (evt) =>
  jm_fn_34 = ->
    self.logUtil\putF('Starting', self, 'okJButtonActionPerformed')
    imageAnalysisResultsArray = ImageAnalysis.getInstance()\process(self.imageProcessorInput\getBufferedImageArray(), self\getColorRangeInterface())
    self.jPanel1\removeAll()
    self.jPanel1\add(ImageAnalysisResultsJPanel.new(imageAnalysisResultsArray))
    self.jPanel1\updateUI()
    self.analysisActionJDialog\setVisible(false)
    ImageToolJFrame.imageProcessorInputCompositeInterface = nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_34)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'okJButtonActionPerformed', e)
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'okJButtonActionPerformed', 1, jm_fn_35)
ImageToolJFrame.processingJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'processingJMenuActionPerformed', 1, jm_fn_36)
ImageToolJFrame.openImageJMenuItemActionPerformed = (evt) =>
  jm_fn_37 = ->
    self.logUtil\putF('Starting', self, 'openImageJMenuItemActionPerformed')
    self.fileJDialog\setVisible(true)
    return
  try_ok, try_error, try_value = pcall(jm_fn_37)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'openImageJMenuItemActionPerformed', e)
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'openImageJMenuItemActionPerformed', 1, jm_fn_38)
ImageToolJFrame.onFiles = (files) =>
  jm_fn_39 = ->
    self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string('Reading ') .. require('allbinary_java').to_string((files.n or (#files)))) .. require('allbinary_java').to_string(' files.'), self, 'onFiles')
    jm_fn_40 = ->
      o = Comparator.new and Comparator.new() or setmetatable({}, {__index: Comparator})
      o.compare = (file1, file2) =>
        fileNameIndexValue1 = self\extractIndexNumberIfAnyFromFileName(file1\getName())
        fileNameIndexValue2 = self\extractIndexNumberIfAnyFromFileName(file2\getName())
        return fileNameIndexValue1 - fileNameIndexValue2
      jm_fn_41 = (java_a1, java_a2) ->
        return true and (java_a1 == nil or java_is(java_a1, 'File')) and (java_a2 == nil or java_is(java_a2, 'File'))
      java_overload(o, 'compare', 2, jm_fn_41)
      o.extractIndexNumberIfAnyFromFileName = (name) =>
        i = 0
        jm_fn_42 = ->
          start = name\lastIndexOf('_') + 1
          end_ = name\lastIndexOf('.')
          number = string.sub(name, (start) + 1, end_)
          i = math.tointeger(tonumber(number))
          return
        try_ok, try_error, try_value = pcall(jm_fn_42)
        if not try_ok
          e = try_error
          if type(e) != 'table'
            e = require('java.lang.RuntimeException').new(tostring(e))
          i = 0
        return i
      jm_fn_43 = (java_a1) ->
        return true and (java_a1 == nil or type(java_a1) == 'string')
      java_overload(o, 'extractIndexNumberIfAnyFromFileName', 1, jm_fn_43)
      return o
    Arrays.sort(files, (jm_fn_40)())
    bufferedImageArray = java_new_array(nil, (files.n or (#files)))
    for index = 0, (files.n or (#files)) - 1
      bufferedImageArray[index + 1] = ImageIO.read(files[index + 1])
      if rawequal(bufferedImageArray[index + 1], nil)
        error(require('java.lang.Exception').new(require('allbinary_java').to_string('Unable to read file: ') .. require('allbinary_java').to_string(files[index + 1]\getPath())), 0)
    self.imageProcessorInput = ImageProcessorInput.new(files, bufferedImageArray)
    self.fileJDialog\setVisible(false)
    if not rawequal(ImageToolJFrame.imageProcessorInputCompositeInterface, nil)
      ImageToolJFrame.imageProcessorInputCompositeInterface\setImageProcessorInput(self.imageProcessorInput)
    return
  try_ok, try_error, try_value = pcall(jm_fn_39)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onFiles', e)
  return
do
  jm_fn_44 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(ImageToolJFrame, 'onFiles', 1, jm_fn_44)
ImageToolJFrame.fileJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_45 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'fileJMenuActionPerformed', 1, jm_fn_45)
ImageToolJFrame.analyzeJMenuItemActionPerformed = (evt) =>
  jm_fn_46 = ->
    self.logUtil\putF('Starting', self, 'analyzeJMenuItemActionPerformed')
    self.analysisActionJDialog\setVisible(true)
    return
  try_ok, try_error, try_value = pcall(jm_fn_46)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'analyzeJMenuItemActionPerformed', e)
  return
do
  jm_fn_47 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'analyzeJMenuItemActionPerformed', 1, jm_fn_47)
ImageToolJFrame.generateRotationSpriteJMenuItemActionPerformed = (evt) =>
  jm_fn_48 = ->
    self.logUtil\putF('Starting', self, 'generateRotationSpriteJMenuItemActionPerformed')
    spriteImageJPanel = RotationSpriteImageJPanel.new(self.imageProcessorInput)
    self.jPanel1\removeAll()
    self.jPanel1\add(spriteImageJPanel)
    self.jPanel1\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_48)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'generateRotationSpriteJMenuItemActionPerformed', e)
  return
do
  jm_fn_49 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'generateRotationSpriteJMenuItemActionPerformed', 1, jm_fn_49)
ImageToolJFrame.generateSpriteSplitterMenuItemActionPerformed = (evt) =>
  jm_fn_50 = ->
    self.logUtil\putF('Starting', self, 'generateRotationSpriteJMenuItemActionPerformed')
    imageJPanel = SpriteSplitterImageJPanel.new(self.imageProcessorInput)
    self.jPanel1\removeAll()
    self.jPanel1\add(imageJPanel)
    self.jPanel1\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = imageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_50)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'generateRotationMenuItemActionPerformed', e)
  return
do
  jm_fn_51 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'generateSpriteSplitterMenuItemActionPerformed', 1, jm_fn_51)
ImageToolJFrame.generateRotationMenuItemActionPerformed = (evt) =>
  jm_fn_52 = ->
    self.logUtil\putF('Starting', self, 'generateRotationSpriteJMenuItemActionPerformed')
    rotationImageJPanel = RotationImageJPanel.new(self.imageProcessorInput)
    self.jPanel1\removeAll()
    self.jPanel1\add(rotationImageJPanel)
    self.jPanel1\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = rotationImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_52)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'generateRotationMenuItemActionPerformed', e)
  return
do
  jm_fn_53 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'generateRotationMenuItemActionPerformed', 1, jm_fn_53)
ImageToolJFrame.scaleImagesJMenuItemActionPerformed = (evt) =>
  jm_fn_54 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'scaleImagesJMenuItemActionPerformed')
    resizeImageJPanel = ResizeImageJPanel.new(self.imageProcessorInput)
    self.jPanel1\removeAll()
    self.jPanel1\add(resizeImageJPanel)
    self.jPanel1\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_54)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'scaleImagesJMenuItemActionPerformed', e)
  return
do
  jm_fn_55 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'scaleImagesJMenuItemActionPerformed', 1, jm_fn_55)
ImageToolJFrame.createIconsJMenuItemActionPerformed = (evt) =>
  jm_fn_56 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'createIconsJMenuItemActionPerformed')
    createIconImagesJPanel = CreateIconImagesJPanel.new(self.imageProcessorInput)
    self.jPanel1\removeAll()
    self.jPanel1\add(createIconImagesJPanel)
    self.jPanel1\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = createIconImagesJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_56)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'scaleImagesJMenuItemActionPerformed', e)
  return
do
  jm_fn_57 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'createIconsJMenuItemActionPerformed', 1, jm_fn_57)
ImageToolJFrame.canvasImagesJMenuItemActionPerformed = (evt) =>
  jm_fn_58 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'canvasImagesJMenuItemActionPerformed')
    resizeImageJPanel = CanvasImageJPanel.new(self.imageProcessorInput)
    self.jPanel1\removeAll()
    self.jPanel1\add(resizeImageJPanel)
    self.jPanel1\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_58)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'scaleImagesJMenuItemActionPerformed', e)
  return
do
  jm_fn_59 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'canvasImagesJMenuItemActionPerformed', 1, jm_fn_59)
ImageToolJFrame.generateMirrorSpriteMenuItemActionPerformed = (evt) =>
  jm_fn_60 = ->
    self.logUtil\putF('Starting', self, 'generateMirrorSpriteJMenuItemActionPerformed')
    spriteImageJPanel = MirrorSpriteImageJPanel.new(self.imageProcessorInput)
    self.jPanel1\removeAll()
    self.jPanel1\add(spriteImageJPanel)
    self.jPanel1\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_60)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'generateMirrorSpriteJMenuItemActionPerformed', e)
  return
do
  jm_fn_61 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'generateMirrorSpriteMenuItemActionPerformed', 1, jm_fn_61)
ImageToolJFrame.mirrorJMenuItemActionPerformed = (evt) =>
  jm_fn_62 = ->
    self.logUtil\putF('Starting', self, 'generateMirrorJMenuItemActionPerformed')
    mirrorImageJPanel = MirrorImageJPanel.new(self.imageProcessorInput)
    self.jPanel1\removeAll()
    self.jPanel1\add(mirrorImageJPanel)
    self.jPanel1\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = mirrorImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_62)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'generateMirrorJMenuItemActionPerformed', e)
  return
do
  jm_fn_63 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'mirrorJMenuItemActionPerformed', 1, jm_fn_63)
ImageToolJFrame.getColorRangeInterface = =>
  colorRangeInterface = ColorRange.new()
  colorRangeInterface\setMinRed(require('allbinary_java').number_value(self\getMinRedJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMaxRed(require('allbinary_java').number_value(self\getMaxRedJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMinGreen(require('allbinary_java').number_value(self\getMinGreenJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMaxGreen(require('allbinary_java').number_value(self\getMaxGreenJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMinBlue(require('allbinary_java').number_value(self\getMinBlueJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMaxBlue(require('allbinary_java').number_value(self\getMaxBlueJTextField()\getText(), 'intValue'))
  return colorRangeInterface
java_overload(ImageToolJFrame, 'getColorRangeInterface', 0)
ImageToolJFrame.getMaxBlueJTextField = =>
  return self.maxBlueJTextField
java_overload(ImageToolJFrame, 'getMaxBlueJTextField', 0)
ImageToolJFrame.setMaxBlueJTextField = (maxBlueJTextField) =>
  self.maxBlueJTextField = self.maxBlueJTextField
  return
do
  jm_fn_64 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMaxBlueJTextField', 1, jm_fn_64)
ImageToolJFrame.getMaxGreenJTextField = =>
  return self.maxGreenJTextField
java_overload(ImageToolJFrame, 'getMaxGreenJTextField', 0)
ImageToolJFrame.setMaxGreenJTextField = (maxGreenJTextField) =>
  self.maxGreenJTextField = self.maxGreenJTextField
  return
do
  jm_fn_65 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMaxGreenJTextField', 1, jm_fn_65)
ImageToolJFrame.getMaxRedJTextField = =>
  return self.maxRedJTextField
java_overload(ImageToolJFrame, 'getMaxRedJTextField', 0)
ImageToolJFrame.setMaxRedJTextField = (maxRedJTextField) =>
  self.maxRedJTextField = self.maxRedJTextField
  return
do
  jm_fn_66 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMaxRedJTextField', 1, jm_fn_66)
ImageToolJFrame.getMinBlueJTextField = =>
  return self.minBlueJTextField
java_overload(ImageToolJFrame, 'getMinBlueJTextField', 0)
ImageToolJFrame.setMinBlueJTextField = (minBlueJTextField) =>
  self.minBlueJTextField = self.minBlueJTextField
  return
do
  jm_fn_67 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMinBlueJTextField', 1, jm_fn_67)
ImageToolJFrame.getMinGreenJTextField = =>
  return self.minGreenJTextField
java_overload(ImageToolJFrame, 'getMinGreenJTextField', 0)
ImageToolJFrame.setMinGreenJTextField = (minGreenJTextField) =>
  self.minGreenJTextField = self.minGreenJTextField
  return
do
  jm_fn_68 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMinGreenJTextField', 1, jm_fn_68)
ImageToolJFrame.getMinRedJTextField = =>
  return self.minRedJTextField
java_overload(ImageToolJFrame, 'getMinRedJTextField', 0)
ImageToolJFrame.setMinRedJTextField = (minRedJTextField) =>
  self.minRedJTextField = self.minRedJTextField
  return
do
  jm_fn_69 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMinRedJTextField', 1, jm_fn_69)
ImageToolJFrame.imageProcessorInputCompositeInterface = nil
return ImageToolJFrame

