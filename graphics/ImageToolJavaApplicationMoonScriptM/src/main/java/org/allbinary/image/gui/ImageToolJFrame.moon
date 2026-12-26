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
GroupLayout = java_lazy('org.jdesktop.layout.GroupLayout')
LayoutStyle = java_lazy('org.jdesktop.layout.LayoutStyle')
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
ImageToolJFrame.__index = ImageToolJFrame
ImageToolJFrame.className = 'ImageToolJFrame'
ImageToolJFrame.javaClassName = 'org.allbinary.image.gui.ImageToolJFrame'
setmetatable(ImageToolJFrame, {__index: JFrame})
ImageToolJFrame.java_implements = ' FileJDialogListenerInterface '
ImageToolJFrame.java_interfaces = ->
  return {FileJDialogListenerInterface}
ImageToolJFrame._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImageToolJFrame = CommonStrings.getInstance()
  if self.fileJDialog_pImageToolJFrame == nil
    self.fileJDialog_pImageToolJFrame = nil
  if self.imageProcessorInput_pImageToolJFrame == nil
    self.imageProcessorInput_pImageToolJFrame = nil
  if self.analysisActionJDialog_pImageToolJFrame == nil
    self.analysisActionJDialog_pImageToolJFrame = nil
  if self.analyzeJMenuItem_pImageToolJFrame == nil
    self.analyzeJMenuItem_pImageToolJFrame = nil
  if self.blueJLabel_pImageToolJFrame == nil
    self.blueJLabel_pImageToolJFrame = nil
  if self.colorRangeJLabel_pImageToolJFrame == nil
    self.colorRangeJLabel_pImageToolJFrame = nil
  if self.createStripImageJMenuItem_pImageToolJFrame == nil
    self.createStripImageJMenuItem_pImageToolJFrame = nil
  if self.fileJMenu_pImageToolJFrame == nil
    self.fileJMenu_pImageToolJFrame = nil
  if self.generateSpriteSplitterMenuItem_pImageToolJFrame == nil
    self.generateSpriteSplitterMenuItem_pImageToolJFrame = nil
  if self.generateRotationMenuItem_pImageToolJFrame == nil
    self.generateRotationMenuItem_pImageToolJFrame = nil
  if self.generateMirrorSpriteMenuItem_pImageToolJFrame == nil
    self.generateMirrorSpriteMenuItem_pImageToolJFrame = nil
  if self.generateRotationSpriteJMenuItem_pImageToolJFrame == nil
    self.generateRotationSpriteJMenuItem_pImageToolJFrame = nil
  if self.greenJLabel_pImageToolJFrame == nil
    self.greenJLabel_pImageToolJFrame = nil
  if self.jPanel1_pImageToolJFrame == nil
    self.jPanel1_pImageToolJFrame = nil
  if self.mainJMenuBar_pImageToolJFrame == nil
    self.mainJMenuBar_pImageToolJFrame = nil
  if self.maxBlueJTextField_pImageToolJFrame == nil
    self.maxBlueJTextField_pImageToolJFrame = nil
  if self.maxGreenJTextField_pImageToolJFrame == nil
    self.maxGreenJTextField_pImageToolJFrame = nil
  if self.maxJLabel_pImageToolJFrame == nil
    self.maxJLabel_pImageToolJFrame = nil
  if self.maxRedJTextField_pImageToolJFrame == nil
    self.maxRedJTextField_pImageToolJFrame = nil
  if self.minBlueJTextField_pImageToolJFrame == nil
    self.minBlueJTextField_pImageToolJFrame = nil
  if self.minGreenJTextField_pImageToolJFrame == nil
    self.minGreenJTextField_pImageToolJFrame = nil
  if self.minJLabel_pImageToolJFrame == nil
    self.minJLabel_pImageToolJFrame = nil
  if self.minRedJTextField_pImageToolJFrame == nil
    self.minRedJTextField_pImageToolJFrame = nil
  if self.mirrorJMenuItem_pImageToolJFrame == nil
    self.mirrorJMenuItem_pImageToolJFrame = nil
  if self.okJButton_pImageToolJFrame == nil
    self.okJButton_pImageToolJFrame = nil
  if self.openImageJMenuItem_pImageToolJFrame == nil
    self.openImageJMenuItem_pImageToolJFrame = nil
  if self.processingJMenu_pImageToolJFrame == nil
    self.processingJMenu_pImageToolJFrame = nil
  if self.redJLabel_pImageToolJFrame == nil
    self.redJLabel_pImageToolJFrame = nil
  if self.scaleImagesJMenuItem_pImageToolJFrame == nil
    self.scaleImagesJMenuItem_pImageToolJFrame = nil
  if self.canvasImagesJMenuItem_pImageToolJFrame == nil
    self.canvasImagesJMenuItem_pImageToolJFrame = nil
  if self.createIconImagesJMenuItem_pImageToolJFrame == nil
    self.createIconImagesJMenuItem_pImageToolJFrame = nil
  if self.titleJLabel_pImageToolJFrame == nil
    self.titleJLabel_pImageToolJFrame = nil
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
  self.fileJDialog_pImageToolJFrame = FileJDialog.new()
  self.fileJDialog_pImageToolJFrame\addFinishedListener(self)
  return self
ImageToolJFrame.new = (...) ->
  self = setmetatable({}, ImageToolJFrame)
  ImageToolJFrame._jinit(self, ...)
  return self
ImageToolJFrame.initComponents = =>
  self.analysisActionJDialog_pImageToolJFrame = JDialog.new()
  self.titleJLabel_pImageToolJFrame = JLabel.new()
  self.colorRangeJLabel_pImageToolJFrame = JLabel.new()
  self.redJLabel_pImageToolJFrame = JLabel.new()
  self.minJLabel_pImageToolJFrame = JLabel.new()
  self.maxJLabel_pImageToolJFrame = JLabel.new()
  self.greenJLabel_pImageToolJFrame = JLabel.new()
  self.blueJLabel_pImageToolJFrame = JLabel.new()
  self.minRedJTextField_pImageToolJFrame = JTextField.new()
  self.maxRedJTextField_pImageToolJFrame = JTextField.new()
  self.maxGreenJTextField_pImageToolJFrame = JTextField.new()
  self.minBlueJTextField_pImageToolJFrame = JTextField.new()
  self.maxBlueJTextField_pImageToolJFrame = JTextField.new()
  self.okJButton_pImageToolJFrame = JButton.new()
  self.minGreenJTextField_pImageToolJFrame = JTextField.new()
  self.jPanel1_pImageToolJFrame = JPanel.new()
  self.mainJMenuBar_pImageToolJFrame = JMenuBar.new()
  self.fileJMenu_pImageToolJFrame = JMenu.new()
  self.openImageJMenuItem_pImageToolJFrame = JMenuItem.new()
  self.processingJMenu_pImageToolJFrame = JMenu.new()
  self.analyzeJMenuItem_pImageToolJFrame = JMenuItem.new()
  self.generateSpriteSplitterMenuItem_pImageToolJFrame = JMenuItem.new()
  self.generateRotationMenuItem_pImageToolJFrame = JMenuItem.new()
  self.generateMirrorSpriteMenuItem_pImageToolJFrame = JMenuItem.new()
  self.generateRotationSpriteJMenuItem_pImageToolJFrame = JMenuItem.new()
  self.createStripImageJMenuItem_pImageToolJFrame = JMenuItem.new()
  self.mirrorJMenuItem_pImageToolJFrame = JMenuItem.new()
  self.scaleImagesJMenuItem_pImageToolJFrame = JMenuItem.new()
  self.canvasImagesJMenuItem_pImageToolJFrame = JMenuItem.new()
  self.createIconImagesJMenuItem_pImageToolJFrame = JMenuItem.new()
  self.analysisActionJDialog_pImageToolJFrame\setMinimumSize(Dimension.new(350, 250))
  self.titleJLabel_pImageToolJFrame\setText('              Color At Action Options            ')
  self.colorRangeJLabel_pImageToolJFrame\setText('Color Range')
  self.redJLabel_pImageToolJFrame\setText('Red:')
  self.minJLabel_pImageToolJFrame\setText('Minimum')
  self.maxJLabel_pImageToolJFrame\setText('Maximum')
  self.greenJLabel_pImageToolJFrame\setText('Green:')
  self.blueJLabel_pImageToolJFrame\setText('Blue:')
  self.okJButton_pImageToolJFrame\setText('OK')
  jm_fn_4 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_5, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.okJButton_pImageToolJFrame\addActionListener((jm_fn_4)())
  analysisActionJDialogLayout = GroupLayout.new(self.analysisActionJDialog_pImageToolJFrame\getContentPane())
  self.analysisActionJDialog_pImageToolJFrame\getContentPane()\setLayout(analysisActionJDialogLayout)
  analysisActionJDialogLayout\setHorizontalGroup(analysisActionJDialogLayout\createParallelGroup(GroupLayout.LEADING)\add(analysisActionJDialogLayout\createSequentialGroup()\addContainerGap()\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.LEADING)\add(analysisActionJDialogLayout\createSequentialGroup()\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.LEADING)\add(self.blueJLabel_pImageToolJFrame)\add(self.greenJLabel_pImageToolJFrame)\add(self.redJLabel_pImageToolJFrame)\add(self.colorRangeJLabel_pImageToolJFrame))\add(29, 29, 29)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.LEADING)\add(GroupLayout.TRAILING, self.minJLabel_pImageToolJFrame, GroupLayout.DEFAULT_SIZE, 58, require('java.lang.Short').MAX_VALUE)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.TRAILING, false)\add(GroupLayout.LEADING, self.minBlueJTextField_pImageToolJFrame)\add(GroupLayout.LEADING, self.minGreenJTextField_pImageToolJFrame)\add(GroupLayout.LEADING, self.minRedJTextField_pImageToolJFrame, GroupLayout.DEFAULT_SIZE, 42, require('java.lang.Short').MAX_VALUE)\add(GroupLayout.LEADING, self.okJButton_pImageToolJFrame)))\addPreferredGap(LayoutStyle.RELATED)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.TRAILING)\add(GroupLayout.LEADING, analysisActionJDialogLayout\createSequentialGroup()\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.TRAILING, false)\add(GroupLayout.LEADING, self.maxRedJTextField_pImageToolJFrame)\add(GroupLayout.LEADING, analysisActionJDialogLayout\createSequentialGroup()\add(1, 1, 1)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.LEADING)\add(self.maxBlueJTextField_pImageToolJFrame)\add(self.maxGreenJTextField_pImageToolJFrame, GroupLayout.PREFERRED_SIZE, 43, GroupLayout.PREFERRED_SIZE))))\addPreferredGap(LayoutStyle.RELATED, 17, require('java.lang.Short').MAX_VALUE))\add(GroupLayout.LEADING, self.maxJLabel_pImageToolJFrame, GroupLayout.DEFAULT_SIZE, 61, require('java.lang.Short').MAX_VALUE))\addContainerGap())\add(GroupLayout.TRAILING, analysisActionJDialogLayout\createSequentialGroup()\add(self.titleJLabel_pImageToolJFrame)\add(25, 25, 25)))))
  analysisActionJDialogLayout\setVerticalGroup(analysisActionJDialogLayout\createParallelGroup(GroupLayout.LEADING)\add(analysisActionJDialogLayout\createSequentialGroup()\add(self.titleJLabel_pImageToolJFrame)\addPreferredGap(LayoutStyle.RELATED)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.BASELINE)\add(self.minJLabel_pImageToolJFrame)\add(self.colorRangeJLabel_pImageToolJFrame)\add(self.maxJLabel_pImageToolJFrame))\addPreferredGap(LayoutStyle.RELATED)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.TRAILING)\add(self.redJLabel_pImageToolJFrame)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.BASELINE)\add(self.minRedJTextField_pImageToolJFrame, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\add(self.maxRedJTextField_pImageToolJFrame, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)))\addPreferredGap(LayoutStyle.RELATED)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.TRAILING)\add(self.greenJLabel_pImageToolJFrame)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.BASELINE)\add(self.minGreenJTextField_pImageToolJFrame, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\add(self.maxGreenJTextField_pImageToolJFrame, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)))\addPreferredGap(LayoutStyle.RELATED)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.TRAILING)\add(self.blueJLabel_pImageToolJFrame)\add(analysisActionJDialogLayout\createParallelGroup(GroupLayout.BASELINE)\add(self.minBlueJTextField_pImageToolJFrame, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\add(self.maxBlueJTextField_pImageToolJFrame, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)))\add(16, 16, 16)\add(self.okJButton_pImageToolJFrame)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  self\setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE)
  self\getContentPane()\setLayout(GridLayout.new(1, 0))
  self.jPanel1_pImageToolJFrame\setLayout(GridLayout.new(1, 0))
  self\getContentPane()\add(self.jPanel1_pImageToolJFrame)
  self.fileJMenu_pImageToolJFrame\setText('File')
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.fileJMenuActionPerformed and self or java_outer_self)\fileJMenuActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.fileJMenu_pImageToolJFrame\addActionListener((jm_fn_6)())
  self.openImageJMenuItem_pImageToolJFrame\setText('Open')
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.openImageJMenuItemActionPerformed and self or java_outer_self)\openImageJMenuItemActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.openImageJMenuItem_pImageToolJFrame\addActionListener((jm_fn_8)())
  self.fileJMenu_pImageToolJFrame\add(self.openImageJMenuItem_pImageToolJFrame)
  self.mainJMenuBar_pImageToolJFrame\add(self.fileJMenu_pImageToolJFrame)
  self.processingJMenu_pImageToolJFrame\setText('Processing')
  jm_fn_10 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.processingJMenuActionPerformed and self or java_outer_self)\processingJMenuActionPerformed(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_11, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.processingJMenu_pImageToolJFrame\addActionListener((jm_fn_10)())
  self.analyzeJMenuItem_pImageToolJFrame\setText('Image Analyze')
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.analyzeJMenuItemActionPerformed and self or java_outer_self)\analyzeJMenuItemActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.analyzeJMenuItem_pImageToolJFrame\addActionListener((jm_fn_12)())
  self.processingJMenu_pImageToolJFrame\add(self.analyzeJMenuItem_pImageToolJFrame)
  self.generateMirrorSpriteMenuItem_pImageToolJFrame\setText('Mirror Sprite Generator')
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateMirrorSpriteMenuItemActionPerformed and self or java_outer_self)\generateMirrorSpriteMenuItemActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.generateMirrorSpriteMenuItem_pImageToolJFrame\addActionListener((jm_fn_14)())
  self.processingJMenu_pImageToolJFrame\add(self.generateMirrorSpriteMenuItem_pImageToolJFrame)
  self.generateRotationSpriteJMenuItem_pImageToolJFrame\setText('Rotation Sprite Generator')
  jm_fn_16 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateRotationSpriteJMenuItemActionPerformed and self or java_outer_self)\generateRotationSpriteJMenuItemActionPerformed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_17, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.generateRotationSpriteJMenuItem_pImageToolJFrame\addActionListener((jm_fn_16)())
  self.processingJMenu_pImageToolJFrame\add(self.generateRotationSpriteJMenuItem_pImageToolJFrame)
  self.generateSpriteSplitterMenuItem_pImageToolJFrame\setText('Sprite Splitter Generator')
  jm_fn_18 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateSpriteSplitterMenuItemActionPerformed and self or java_outer_self)\generateSpriteSplitterMenuItemActionPerformed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_19, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.generateSpriteSplitterMenuItem_pImageToolJFrame\addActionListener((jm_fn_18)())
  self.processingJMenu_pImageToolJFrame\add(self.generateSpriteSplitterMenuItem_pImageToolJFrame)
  self.generateRotationMenuItem_pImageToolJFrame\setText('Rotate Image Generator')
  jm_fn_20 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateRotationMenuItemActionPerformed and self or java_outer_self)\generateRotationMenuItemActionPerformed(evt)
      return
    jm_fn_21 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_21, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.generateRotationMenuItem_pImageToolJFrame\addActionListener((jm_fn_20)())
  self.processingJMenu_pImageToolJFrame\add(self.generateRotationMenuItem_pImageToolJFrame)
  self.createStripImageJMenuItem_pImageToolJFrame\setText('Multi Image Unifier')
  jm_fn_22 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.createStripImageJMenuItemActionPerformed and self or java_outer_self)\createStripImageJMenuItemActionPerformed(evt)
      return
    jm_fn_23 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_23, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.createStripImageJMenuItem_pImageToolJFrame\addActionListener((jm_fn_22)())
  self.processingJMenu_pImageToolJFrame\add(self.createStripImageJMenuItem_pImageToolJFrame)
  self.mirrorJMenuItem_pImageToolJFrame\setText('Mirror Image(s)')
  jm_fn_24 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.mirrorJMenuItemActionPerformed and self or java_outer_self)\mirrorJMenuItemActionPerformed(evt)
      return
    jm_fn_25 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_25, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.mirrorJMenuItem_pImageToolJFrame\addActionListener((jm_fn_24)())
  self.processingJMenu_pImageToolJFrame\add(self.mirrorJMenuItem_pImageToolJFrame)
  self.scaleImagesJMenuItem_pImageToolJFrame\setText('Scale Image(s)')
  jm_fn_26 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.scaleImagesJMenuItemActionPerformed and self or java_outer_self)\scaleImagesJMenuItemActionPerformed(evt)
      return
    jm_fn_27 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_27, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.scaleImagesJMenuItem_pImageToolJFrame\addActionListener((jm_fn_26)())
  self.processingJMenu_pImageToolJFrame\add(self.scaleImagesJMenuItem_pImageToolJFrame)
  self.canvasImagesJMenuItem_pImageToolJFrame\setText('Canvas Image(s)')
  jm_fn_28 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.canvasImagesJMenuItemActionPerformed and self or java_outer_self)\canvasImagesJMenuItemActionPerformed(evt)
      return
    jm_fn_29 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_29, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.canvasImagesJMenuItem_pImageToolJFrame\addActionListener((jm_fn_28)())
  self.processingJMenu_pImageToolJFrame\add(self.canvasImagesJMenuItem_pImageToolJFrame)
  self.createIconImagesJMenuItem_pImageToolJFrame\setText('Create Icon Image(s)')
  jm_fn_30 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.createIconsJMenuItemActionPerformed and self or java_outer_self)\createIconsJMenuItemActionPerformed(evt)
      return
    jm_fn_31 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_31, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.createIconImagesJMenuItem_pImageToolJFrame\addActionListener((jm_fn_30)())
  self.processingJMenu_pImageToolJFrame\add(self.createIconImagesJMenuItem_pImageToolJFrame)
  self.mainJMenuBar_pImageToolJFrame\add(self.processingJMenu_pImageToolJFrame)
  self\setJMenuBar(self.mainJMenuBar_pImageToolJFrame)
  self\pack()
  return
java_overload(ImageToolJFrame, 'initComponents', 0, nil, '')
ImageToolJFrame.createStripImageJMenuItemActionPerformed = (evt) =>
  jm_fn_32 = ->
    imageUnifierJPanel = ImageUnifierJPanel.new(self.imageProcessorInput_pImageToolJFrame)
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(imageUnifierJPanel)
    self.jPanel1_pImageToolJFrame\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = imageUnifierJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_32)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'createStripImageJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'createStripImageJMenuItemActionPerformed', 1, jm_fn_33, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.okJButtonActionPerformed = (evt) =>
  jm_fn_34 = ->
    self.logUtil\putF('Starting', self, 'okJButtonActionPerformed')
    imageAnalysisResultsArray = ImageAnalysis.getInstance()\process(self.imageProcessorInput_pImageToolJFrame\getBufferedImageArray(), self\getColorRangeInterface())
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(ImageAnalysisResultsJPanel.new(imageAnalysisResultsArray))
    self.jPanel1_pImageToolJFrame\updateUI()
    self.analysisActionJDialog_pImageToolJFrame\setVisible(false)
    ImageToolJFrame.imageProcessorInputCompositeInterface = nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_34)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'okJButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'okJButtonActionPerformed', 1, jm_fn_35, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.processingJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'processingJMenuActionPerformed', 1, jm_fn_36, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.openImageJMenuItemActionPerformed = (evt) =>
  jm_fn_37 = ->
    self.logUtil\putF('Starting', self, 'openImageJMenuItemActionPerformed')
    self.fileJDialog_pImageToolJFrame\setVisible(true)
    return
  try_ok, try_error, try_value = pcall(jm_fn_37)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'openImageJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'openImageJMenuItemActionPerformed', 1, jm_fn_38, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.onFiles = (files) =>
  jm_fn_39 = ->
    self.logUtil\putF('Reading ' .. require('allbinary_java').to_string((files.n or (#files))) .. ' files.', self, 'onFiles')
    jm_fn_40 = ->
      o = Comparator.new and Comparator.new() or setmetatable({}, {__index: Comparator})
      o.compare = (file1, file2) =>
        fileNameIndexValue1 = self\extractIndexNumberIfAnyFromFileName(file1\getName())
        fileNameIndexValue2 = self\extractIndexNumberIfAnyFromFileName(file2\getName())
        return (((fileNameIndexValue1 - fileNameIndexValue2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      jm_fn_41 = (java_a1, java_a2) ->
        return true and (java_a1 == nil or java_is(java_a1, 'File')) and (java_a2 == nil or java_is(java_a2, 'File'))
      java_overload(o, 'compare', 2, jm_fn_41, 'ClassOrInterfaceType:File,ClassOrInterfaceType:File')
      o.extractIndexNumberIfAnyFromFileName = (name) =>
        i = 0
        jm_fn_42 = ->
          start = (((name\lastIndexOf('_') + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          end_ = name\lastIndexOf('.')
          number = string.sub(name, (start) + 1, end_)
          i = require('java.lang.Integer').parseInt(number)
          return
        try_ok, try_error, try_value = pcall(jm_fn_42)
        if not try_ok
          try_error = require('allbinary_java').throwable(try_error)
          if require('allbinary_java').catches(try_error, 'Exception')
            try_ok = true
            e = try_error
            i = 0
        if not try_ok
          error(try_error, 0)
        return i
      jm_fn_43 = (java_a1) ->
        return true and (java_a1 == nil or type(java_a1) == 'string')
      java_overload(o, 'extractIndexNumberIfAnyFromFileName', 1, jm_fn_43, 'ClassOrInterfaceType:String')
      return o
    Arrays.sort(files, (jm_fn_40)())
    bufferedImageArray = java_new_array(nil, (files.n or (#files)))
    for index = 0, (files.n or (#files)) - 1
      bufferedImageArray[index + 1] = ImageIO.read(files[index + 1])
      if rawequal(bufferedImageArray[index + 1], nil)
        error(require('java.lang.Exception').new('Unable to read file: ' .. require('allbinary_java').to_string(files[index + 1]\getPath())), 0)
    self.imageProcessorInput_pImageToolJFrame = ImageProcessorInput.new(files, bufferedImageArray)
    self.fileJDialog_pImageToolJFrame\setVisible(false)
    if not rawequal(ImageToolJFrame.imageProcessorInputCompositeInterface, nil)
      ImageToolJFrame.imageProcessorInputCompositeInterface\setImageProcessorInput(self.imageProcessorInput_pImageToolJFrame)
    return
  try_ok, try_error, try_value = pcall(jm_fn_39)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'onFiles', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_44 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(ImageToolJFrame, 'onFiles', 1, jm_fn_44, 'ArrayType:[ClassOrInterfaceType:File')
ImageToolJFrame.fileJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_45 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'fileJMenuActionPerformed', 1, jm_fn_45, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.analyzeJMenuItemActionPerformed = (evt) =>
  jm_fn_46 = ->
    self.logUtil\putF('Starting', self, 'analyzeJMenuItemActionPerformed')
    self.analysisActionJDialog_pImageToolJFrame\setVisible(true)
    return
  try_ok, try_error, try_value = pcall(jm_fn_46)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'analyzeJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_47 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'analyzeJMenuItemActionPerformed', 1, jm_fn_47, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.generateRotationSpriteJMenuItemActionPerformed = (evt) =>
  jm_fn_48 = ->
    self.logUtil\putF('Starting', self, 'generateRotationSpriteJMenuItemActionPerformed')
    spriteImageJPanel = RotationSpriteImageJPanel.new(self.imageProcessorInput_pImageToolJFrame)
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(spriteImageJPanel)
    self.jPanel1_pImageToolJFrame\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_48)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'generateRotationSpriteJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_49 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'generateRotationSpriteJMenuItemActionPerformed', 1, jm_fn_49, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.generateSpriteSplitterMenuItemActionPerformed = (evt) =>
  jm_fn_50 = ->
    self.logUtil\putF('Starting', self, 'generateRotationSpriteJMenuItemActionPerformed')
    imageJPanel = SpriteSplitterImageJPanel.new(self.imageProcessorInput_pImageToolJFrame)
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(imageJPanel)
    self.jPanel1_pImageToolJFrame\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = imageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_50)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'generateRotationMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_51 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'generateSpriteSplitterMenuItemActionPerformed', 1, jm_fn_51, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.generateRotationMenuItemActionPerformed = (evt) =>
  jm_fn_52 = ->
    self.logUtil\putF('Starting', self, 'generateRotationSpriteJMenuItemActionPerformed')
    rotationImageJPanel = RotationImageJPanel.new(self.imageProcessorInput_pImageToolJFrame)
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(rotationImageJPanel)
    self.jPanel1_pImageToolJFrame\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = rotationImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_52)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'generateRotationMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_53 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'generateRotationMenuItemActionPerformed', 1, jm_fn_53, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.scaleImagesJMenuItemActionPerformed = (evt) =>
  jm_fn_54 = ->
    self.logUtil\putF(self.commonStrings_pImageToolJFrame.START, self, 'scaleImagesJMenuItemActionPerformed')
    resizeImageJPanel = ResizeImageJPanel.new(self.imageProcessorInput_pImageToolJFrame)
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(resizeImageJPanel)
    self.jPanel1_pImageToolJFrame\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_54)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'scaleImagesJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_55 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'scaleImagesJMenuItemActionPerformed', 1, jm_fn_55, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.createIconsJMenuItemActionPerformed = (evt) =>
  jm_fn_56 = ->
    self.logUtil\putF(self.commonStrings_pImageToolJFrame.START, self, 'createIconsJMenuItemActionPerformed')
    createIconImagesJPanel = CreateIconImagesJPanel.new(self.imageProcessorInput_pImageToolJFrame)
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(createIconImagesJPanel)
    self.jPanel1_pImageToolJFrame\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = createIconImagesJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_56)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'scaleImagesJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_57 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'createIconsJMenuItemActionPerformed', 1, jm_fn_57, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.canvasImagesJMenuItemActionPerformed = (evt) =>
  jm_fn_58 = ->
    self.logUtil\putF(self.commonStrings_pImageToolJFrame.START, self, 'canvasImagesJMenuItemActionPerformed')
    resizeImageJPanel = CanvasImageJPanel.new(self.imageProcessorInput_pImageToolJFrame)
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(resizeImageJPanel)
    self.jPanel1_pImageToolJFrame\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_58)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'scaleImagesJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_59 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'canvasImagesJMenuItemActionPerformed', 1, jm_fn_59, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.generateMirrorSpriteMenuItemActionPerformed = (evt) =>
  jm_fn_60 = ->
    self.logUtil\putF('Starting', self, 'generateMirrorSpriteJMenuItemActionPerformed')
    spriteImageJPanel = MirrorSpriteImageJPanel.new(self.imageProcessorInput_pImageToolJFrame)
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(spriteImageJPanel)
    self.jPanel1_pImageToolJFrame\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_60)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'generateMirrorSpriteJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_61 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'generateMirrorSpriteMenuItemActionPerformed', 1, jm_fn_61, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.mirrorJMenuItemActionPerformed = (evt) =>
  jm_fn_62 = ->
    self.logUtil\putF('Starting', self, 'generateMirrorJMenuItemActionPerformed')
    mirrorImageJPanel = MirrorImageJPanel.new(self.imageProcessorInput_pImageToolJFrame)
    self.jPanel1_pImageToolJFrame\removeAll()
    self.jPanel1_pImageToolJFrame\add(mirrorImageJPanel)
    self.jPanel1_pImageToolJFrame\updateUI()
    ImageToolJFrame.imageProcessorInputCompositeInterface = mirrorImageJPanel
    return
  try_ok, try_error, try_value = pcall(jm_fn_62)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageToolJFrame.EXCEPTION, self, 'generateMirrorJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_63 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageToolJFrame, 'mirrorJMenuItemActionPerformed', 1, jm_fn_63, 'ClassOrInterfaceType:ActionEvent')
ImageToolJFrame.getColorRangeInterface = =>
  colorRangeInterface = ColorRange.new()
  colorRangeInterface\setMinRed(require('allbinary_java').number_value(self\getMinRedJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMaxRed(require('allbinary_java').number_value(self\getMaxRedJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMinGreen(require('allbinary_java').number_value(self\getMinGreenJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMaxGreen(require('allbinary_java').number_value(self\getMaxGreenJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMinBlue(require('allbinary_java').number_value(self\getMinBlueJTextField()\getText(), 'intValue'))
  colorRangeInterface\setMaxBlue(require('allbinary_java').number_value(self\getMaxBlueJTextField()\getText(), 'intValue'))
  return colorRangeInterface
java_overload(ImageToolJFrame, 'getColorRangeInterface', 0, nil, '')
ImageToolJFrame.getMaxBlueJTextField = =>
  return self.maxBlueJTextField_pImageToolJFrame
java_overload(ImageToolJFrame, 'getMaxBlueJTextField', 0, nil, '')
ImageToolJFrame.setMaxBlueJTextField = (maxBlueJTextField) =>
  self.maxBlueJTextField_pImageToolJFrame = self.maxBlueJTextField_pImageToolJFrame
  return
do
  jm_fn_64 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMaxBlueJTextField', 1, jm_fn_64, 'ClassOrInterfaceType:JTextField')
ImageToolJFrame.getMaxGreenJTextField = =>
  return self.maxGreenJTextField_pImageToolJFrame
java_overload(ImageToolJFrame, 'getMaxGreenJTextField', 0, nil, '')
ImageToolJFrame.setMaxGreenJTextField = (maxGreenJTextField) =>
  self.maxGreenJTextField_pImageToolJFrame = self.maxGreenJTextField_pImageToolJFrame
  return
do
  jm_fn_65 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMaxGreenJTextField', 1, jm_fn_65, 'ClassOrInterfaceType:JTextField')
ImageToolJFrame.getMaxRedJTextField = =>
  return self.maxRedJTextField_pImageToolJFrame
java_overload(ImageToolJFrame, 'getMaxRedJTextField', 0, nil, '')
ImageToolJFrame.setMaxRedJTextField = (maxRedJTextField) =>
  self.maxRedJTextField_pImageToolJFrame = self.maxRedJTextField_pImageToolJFrame
  return
do
  jm_fn_66 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMaxRedJTextField', 1, jm_fn_66, 'ClassOrInterfaceType:JTextField')
ImageToolJFrame.getMinBlueJTextField = =>
  return self.minBlueJTextField_pImageToolJFrame
java_overload(ImageToolJFrame, 'getMinBlueJTextField', 0, nil, '')
ImageToolJFrame.setMinBlueJTextField = (minBlueJTextField) =>
  self.minBlueJTextField_pImageToolJFrame = self.minBlueJTextField_pImageToolJFrame
  return
do
  jm_fn_67 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMinBlueJTextField', 1, jm_fn_67, 'ClassOrInterfaceType:JTextField')
ImageToolJFrame.getMinGreenJTextField = =>
  return self.minGreenJTextField_pImageToolJFrame
java_overload(ImageToolJFrame, 'getMinGreenJTextField', 0, nil, '')
ImageToolJFrame.setMinGreenJTextField = (minGreenJTextField) =>
  self.minGreenJTextField_pImageToolJFrame = self.minGreenJTextField_pImageToolJFrame
  return
do
  jm_fn_68 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMinGreenJTextField', 1, jm_fn_68, 'ClassOrInterfaceType:JTextField')
ImageToolJFrame.getMinRedJTextField = =>
  return self.minRedJTextField_pImageToolJFrame
java_overload(ImageToolJFrame, 'getMinRedJTextField', 0, nil, '')
ImageToolJFrame.setMinRedJTextField = (minRedJTextField) =>
  self.minRedJTextField_pImageToolJFrame = self.minRedJTextField_pImageToolJFrame
  return
do
  jm_fn_69 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ImageToolJFrame, 'setMinRedJTextField', 1, jm_fn_69, 'ClassOrInterfaceType:JTextField')
ImageToolJFrame.imageProcessorInputCompositeInterface = nil
return ImageToolJFrame

