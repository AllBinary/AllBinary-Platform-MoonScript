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
ImageAnalysisResultsJPanel = {}
package.loaded['org.allbinary.image.gui.ImageAnalysisResultsJPanel'] = ImageAnalysisResultsJPanel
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
ImageAnalysisResults = java_lazy('org.allbinary.media.image.analysis.ImageAnalysisResults')
ImageColorRangeResults = java_lazy('org.allbinary.media.image.analysis.ImageColorRangeResults')
ImageColorResults = java_lazy('org.allbinary.media.image.analysis.ImageColorResults')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JComboBox = java_lazy('javax.swing.JComboBox')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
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
ImageAnalysisResultsJPanel.__index = ImageAnalysisResultsJPanel
ImageAnalysisResultsJPanel.className = 'ImageAnalysisResultsJPanel'
ImageAnalysisResultsJPanel.javaClassName = 'org.allbinary.image.gui.ImageAnalysisResultsJPanel'
setmetatable(ImageAnalysisResultsJPanel, {__index: JPanel})
ImageAnalysisResultsJPanel._init_fields = =>
  if self.avgBlueJTextField_pImageAnalysisResultsJPanel == nil
    self.avgBlueJTextField_pImageAnalysisResultsJPanel = nil
  if self.avgGreenJTextField_pImageAnalysisResultsJPanel == nil
    self.avgGreenJTextField_pImageAnalysisResultsJPanel = nil
  if self.avgRedJTextField_pImageAnalysisResultsJPanel == nil
    self.avgRedJTextField_pImageAnalysisResultsJPanel = nil
  if self.jComboBox1_pImageAnalysisResultsJPanel == nil
    self.jComboBox1_pImageAnalysisResultsJPanel = nil
  if self.jLabel1_pImageAnalysisResultsJPanel == nil
    self.jLabel1_pImageAnalysisResultsJPanel = nil
  if self.jLabel10_pImageAnalysisResultsJPanel == nil
    self.jLabel10_pImageAnalysisResultsJPanel = nil
  if self.jLabel11_pImageAnalysisResultsJPanel == nil
    self.jLabel11_pImageAnalysisResultsJPanel = nil
  if self.jLabel12_pImageAnalysisResultsJPanel == nil
    self.jLabel12_pImageAnalysisResultsJPanel = nil
  if self.jLabel13_pImageAnalysisResultsJPanel == nil
    self.jLabel13_pImageAnalysisResultsJPanel = nil
  if self.jLabel2_pImageAnalysisResultsJPanel == nil
    self.jLabel2_pImageAnalysisResultsJPanel = nil
  if self.jLabel3_pImageAnalysisResultsJPanel == nil
    self.jLabel3_pImageAnalysisResultsJPanel = nil
  if self.jLabel4_pImageAnalysisResultsJPanel == nil
    self.jLabel4_pImageAnalysisResultsJPanel = nil
  if self.jLabel5_pImageAnalysisResultsJPanel == nil
    self.jLabel5_pImageAnalysisResultsJPanel = nil
  if self.jLabel6_pImageAnalysisResultsJPanel == nil
    self.jLabel6_pImageAnalysisResultsJPanel = nil
  if self.jLabel7_pImageAnalysisResultsJPanel == nil
    self.jLabel7_pImageAnalysisResultsJPanel = nil
  if self.jLabel8_pImageAnalysisResultsJPanel == nil
    self.jLabel8_pImageAnalysisResultsJPanel = nil
  if self.jLabel9_pImageAnalysisResultsJPanel == nil
    self.jLabel9_pImageAnalysisResultsJPanel = nil
  if self.matchingPixelsJTextField_pImageAnalysisResultsJPanel == nil
    self.matchingPixelsJTextField_pImageAnalysisResultsJPanel = nil
  if self.maxBlueJTextField_pImageAnalysisResultsJPanel == nil
    self.maxBlueJTextField_pImageAnalysisResultsJPanel = nil
  if self.maxGreenJTextField_pImageAnalysisResultsJPanel == nil
    self.maxGreenJTextField_pImageAnalysisResultsJPanel = nil
  if self.maxRedJTextField_pImageAnalysisResultsJPanel == nil
    self.maxRedJTextField_pImageAnalysisResultsJPanel = nil
  if self.minBlueJTextField_pImageAnalysisResultsJPanel == nil
    self.minBlueJTextField_pImageAnalysisResultsJPanel = nil
  if self.minGreenJTextField_pImageAnalysisResultsJPanel == nil
    self.minGreenJTextField_pImageAnalysisResultsJPanel = nil
  if self.minRedJTextField_pImageAnalysisResultsJPanel == nil
    self.minRedJTextField_pImageAnalysisResultsJPanel = nil
  if self.percentMatchingJTextField_pImageAnalysisResultsJPanel == nil
    self.percentMatchingJTextField_pImageAnalysisResultsJPanel = nil
  if self.totalPixelsJTextField_pImageAnalysisResultsJPanel == nil
    self.totalPixelsJTextField_pImageAnalysisResultsJPanel = nil
  return
ImageAnalysisResultsJPanel._jinit = (self, imageAnalysisResultsArray) ->
  java_super_init(JPanel, self)
  ImageAnalysisResultsJPanel._init_fields(self)
  self\initComponents()
  imageAnalysisResults = imageAnalysisResultsArray[1]
  self\updateImageColorRangeResults(imageAnalysisResults)
  return self
ImageAnalysisResultsJPanel.new = (...) ->
  self = setmetatable({}, ImageAnalysisResultsJPanel)
  ImageAnalysisResultsJPanel._jinit(self, ...)
  return self
ImageAnalysisResultsJPanel.initComponents = =>
  self.jLabel1_pImageAnalysisResultsJPanel = JLabel.new()
  self.jLabel2_pImageAnalysisResultsJPanel = JLabel.new()
  self.jLabel3_pImageAnalysisResultsJPanel = JLabel.new()
  self.percentMatchingJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.totalPixelsJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.matchingPixelsJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.jComboBox1_pImageAnalysisResultsJPanel = JComboBox.new()
  self.jLabel4_pImageAnalysisResultsJPanel = JLabel.new()
  self.jLabel5_pImageAnalysisResultsJPanel = JLabel.new()
  self.jLabel6_pImageAnalysisResultsJPanel = JLabel.new()
  self.jLabel7_pImageAnalysisResultsJPanel = JLabel.new()
  self.avgRedJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.avgGreenJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.avgBlueJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.minGreenJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.jLabel8_pImageAnalysisResultsJPanel = JLabel.new()
  self.jLabel9_pImageAnalysisResultsJPanel = JLabel.new()
  self.jLabel10_pImageAnalysisResultsJPanel = JLabel.new()
  self.minRedJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.minBlueJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.jLabel11_pImageAnalysisResultsJPanel = JLabel.new()
  self.jLabel12_pImageAnalysisResultsJPanel = JLabel.new()
  self.jLabel13_pImageAnalysisResultsJPanel = JLabel.new()
  self.maxRedJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.maxGreenJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.maxBlueJTextField_pImageAnalysisResultsJPanel = JTextField.new()
  self.jLabel1_pImageAnalysisResultsJPanel\setText('Matching Pixels:')
  self.jLabel2_pImageAnalysisResultsJPanel\setText('Total Pixels:')
  self.jLabel3_pImageAnalysisResultsJPanel\setText('Percent Matching:')
  self.percentMatchingJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.totalPixelsJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.matchingPixelsJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.jComboBox1_pImageAnalysisResultsJPanel\setModel(DefaultComboBoxModel.new({CommonPhoneStrings.getInstance().ONE}))
  self.jComboBox1_pImageAnalysisResultsJPanel\setEnabled(false)
  self.jLabel4_pImageAnalysisResultsJPanel\setText('Image:')
  self.jLabel5_pImageAnalysisResultsJPanel\setText('Average Red:')
  self.jLabel6_pImageAnalysisResultsJPanel\setText('Average Green:')
  self.jLabel7_pImageAnalysisResultsJPanel\setText('Average Blue:')
  self.avgRedJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.avgGreenJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.avgBlueJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.minGreenJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.jLabel8_pImageAnalysisResultsJPanel\setText('Min Red:')
  self.jLabel9_pImageAnalysisResultsJPanel\setText('Min Green:')
  self.jLabel10_pImageAnalysisResultsJPanel\setText('Min Blue:')
  self.minRedJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.minBlueJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.jLabel11_pImageAnalysisResultsJPanel\setText('Max Red:')
  self.jLabel12_pImageAnalysisResultsJPanel\setText('Max Green:')
  self.jLabel13_pImageAnalysisResultsJPanel\setText('Max Blue:')
  self.maxRedJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.maxGreenJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  self.maxBlueJTextField_pImageAnalysisResultsJPanel\setEditable(false)
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel3_pImageAnalysisResultsJPanel)\addComponent(self.jLabel2_pImageAnalysisResultsJPanel)\addComponent(self.jLabel1_pImageAnalysisResultsJPanel)\addComponent(self.jLabel5_pImageAnalysisResultsJPanel)\addComponent(self.jLabel6_pImageAnalysisResultsJPanel)\addComponent(self.jLabel7_pImageAnalysisResultsJPanel)\addComponent(self.jLabel4_pImageAnalysisResultsJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jComboBox1_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, 81, GroupLayout.PREFERRED_SIZE)\addComponent(self.avgBlueJTextField_pImageAnalysisResultsJPanel, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.avgGreenJTextField_pImageAnalysisResultsJPanel, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.avgRedJTextField_pImageAnalysisResultsJPanel, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.totalPixelsJTextField_pImageAnalysisResultsJPanel, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.percentMatchingJTextField_pImageAnalysisResultsJPanel, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.matchingPixelsJTextField_pImageAnalysisResultsJPanel, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel12_pImageAnalysisResultsJPanel)\addComponent(self.jLabel13_pImageAnalysisResultsJPanel)\addComponent(self.jLabel8_pImageAnalysisResultsJPanel)\addComponent(self.jLabel9_pImageAnalysisResultsJPanel)\addComponent(self.jLabel10_pImageAnalysisResultsJPanel)\addComponent(self.jLabel11_pImageAnalysisResultsJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.minRedJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.maxGreenJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.minGreenJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.minBlueJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.maxRedJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.maxBlueJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE))\addContainerGap(18, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel4_pImageAnalysisResultsJPanel)\addComponent(self.jComboBox1_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1_pImageAnalysisResultsJPanel)\addComponent(self.matchingPixelsJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel8_pImageAnalysisResultsJPanel)\addComponent(self.minRedJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel2_pImageAnalysisResultsJPanel)\addComponent(self.totalPixelsJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel9_pImageAnalysisResultsJPanel)\addComponent(self.minGreenJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel3_pImageAnalysisResultsJPanel)\addComponent(self.percentMatchingJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel10_pImageAnalysisResultsJPanel)\addComponent(self.minBlueJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel5_pImageAnalysisResultsJPanel)\addComponent(self.avgRedJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel11_pImageAnalysisResultsJPanel)\addComponent(self.maxRedJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel6_pImageAnalysisResultsJPanel)\addComponent(self.avgGreenJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.maxGreenJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel12_pImageAnalysisResultsJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel7_pImageAnalysisResultsJPanel)\addComponent(self.avgBlueJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel13_pImageAnalysisResultsJPanel)\addComponent(self.maxBlueJTextField_pImageAnalysisResultsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))))
  return
java_overload(ImageAnalysisResultsJPanel, 'initComponents', 0, nil, '')
ImageAnalysisResultsJPanel.updateImageColorRangeResults = (imageAnalysisResults) =>
  imageColorRangeResults = imageAnalysisResults\getImageColorRangeResults()
  self.matchingPixelsJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorRangeResults\getMatchingPixelsChecked()))
  self.totalPixelsJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorRangeResults\getTotalPixelsChecked()))
  self.percentMatchingJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorRangeResults\getPercent()))
  imageColorResults = imageAnalysisResults\getImageColorResults()
  self.avgRedJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorResults\getColorAverage()\getAvgRed()))
  self.avgGreenJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorResults\getColorAverage()\getAvgGreen()))
  self.avgBlueJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorResults\getColorAverage()\getAvgBlue()))
  self.minRedJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorResults\getColorRange()\getMinRed()))
  self.minGreenJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorResults\getColorRange()\getMinGreen()))
  self.minBlueJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorResults\getColorRange()\getMinBlue()))
  self.maxRedJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorResults\getColorRange()\getMaxRed()))
  self.maxGreenJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorResults\getColorRange()\getMaxGreen()))
  self.maxBlueJTextField_pImageAnalysisResultsJPanel\setText(require('allbinary_java').to_string(imageColorResults\getColorRange()\getMaxBlue()))
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageAnalysisResults'))
  java_overload(ImageAnalysisResultsJPanel, 'updateImageColorRangeResults', 1, jm_fn_3, 'ClassOrInterfaceType:ImageAnalysisResults')
return ImageAnalysisResultsJPanel

