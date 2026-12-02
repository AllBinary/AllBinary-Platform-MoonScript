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
ImageAnalysisResultsJPanel.__index = ImageAnalysisResultsJPanel
ImageAnalysisResultsJPanel.className = 'ImageAnalysisResultsJPanel'
ImageAnalysisResultsJPanel.javaClassName = 'org.allbinary.image.gui.ImageAnalysisResultsJPanel'
setmetatable(ImageAnalysisResultsJPanel, {__index: JPanel})
ImageAnalysisResultsJPanel._init_fields = =>
  if self.avgBlueJTextField == nil
    self.avgBlueJTextField = nil
  if self.avgGreenJTextField == nil
    self.avgGreenJTextField = nil
  if self.avgRedJTextField == nil
    self.avgRedJTextField = nil
  if self.jComboBox1 == nil
    self.jComboBox1 = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jLabel10 == nil
    self.jLabel10 = nil
  if self.jLabel11 == nil
    self.jLabel11 = nil
  if self.jLabel12 == nil
    self.jLabel12 = nil
  if self.jLabel13 == nil
    self.jLabel13 = nil
  if self.jLabel2 == nil
    self.jLabel2 = nil
  if self.jLabel3 == nil
    self.jLabel3 = nil
  if self.jLabel4 == nil
    self.jLabel4 = nil
  if self.jLabel5 == nil
    self.jLabel5 = nil
  if self.jLabel6 == nil
    self.jLabel6 = nil
  if self.jLabel7 == nil
    self.jLabel7 = nil
  if self.jLabel8 == nil
    self.jLabel8 = nil
  if self.jLabel9 == nil
    self.jLabel9 = nil
  if self.matchingPixelsJTextField == nil
    self.matchingPixelsJTextField = nil
  if self.maxBlueJTextField == nil
    self.maxBlueJTextField = nil
  if self.maxGreenJTextField == nil
    self.maxGreenJTextField = nil
  if self.maxRedJTextField == nil
    self.maxRedJTextField = nil
  if self.minBlueJTextField == nil
    self.minBlueJTextField = nil
  if self.minGreenJTextField == nil
    self.minGreenJTextField = nil
  if self.minRedJTextField == nil
    self.minRedJTextField = nil
  if self.percentMatchingJTextField == nil
    self.percentMatchingJTextField = nil
  if self.totalPixelsJTextField == nil
    self.totalPixelsJTextField = nil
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
  self.jLabel1 = JLabel.new()
  self.jLabel2 = JLabel.new()
  self.jLabel3 = JLabel.new()
  self.percentMatchingJTextField = JTextField.new()
  self.totalPixelsJTextField = JTextField.new()
  self.matchingPixelsJTextField = JTextField.new()
  self.jComboBox1 = JComboBox.new()
  self.jLabel4 = JLabel.new()
  self.jLabel5 = JLabel.new()
  self.jLabel6 = JLabel.new()
  self.jLabel7 = JLabel.new()
  self.avgRedJTextField = JTextField.new()
  self.avgGreenJTextField = JTextField.new()
  self.avgBlueJTextField = JTextField.new()
  self.minGreenJTextField = JTextField.new()
  self.jLabel8 = JLabel.new()
  self.jLabel9 = JLabel.new()
  self.jLabel10 = JLabel.new()
  self.minRedJTextField = JTextField.new()
  self.minBlueJTextField = JTextField.new()
  self.jLabel11 = JLabel.new()
  self.jLabel12 = JLabel.new()
  self.jLabel13 = JLabel.new()
  self.maxRedJTextField = JTextField.new()
  self.maxGreenJTextField = JTextField.new()
  self.maxBlueJTextField = JTextField.new()
  self.jLabel1\setText('Matching Pixels:')
  self.jLabel2\setText('Total Pixels:')
  self.jLabel3\setText('Percent Matching:')
  self.percentMatchingJTextField\setEditable(false)
  self.totalPixelsJTextField\setEditable(false)
  self.matchingPixelsJTextField\setEditable(false)
  self.jComboBox1\setModel(DefaultComboBoxModel.new({CommonPhoneStrings.getInstance().ONE}))
  self.jComboBox1\setEnabled(false)
  self.jLabel4\setText('Image:')
  self.jLabel5\setText('Average Red:')
  self.jLabel6\setText('Average Green:')
  self.jLabel7\setText('Average Blue:')
  self.avgRedJTextField\setEditable(false)
  self.avgGreenJTextField\setEditable(false)
  self.avgBlueJTextField\setEditable(false)
  self.minGreenJTextField\setEditable(false)
  self.jLabel8\setText('Min Red:')
  self.jLabel9\setText('Min Green:')
  self.jLabel10\setText('Min Blue:')
  self.minRedJTextField\setEditable(false)
  self.minBlueJTextField\setEditable(false)
  self.jLabel11\setText('Max Red:')
  self.jLabel12\setText('Max Green:')
  self.jLabel13\setText('Max Blue:')
  self.maxRedJTextField\setEditable(false)
  self.maxGreenJTextField\setEditable(false)
  self.maxBlueJTextField\setEditable(false)
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel3)\addComponent(self.jLabel2)\addComponent(self.jLabel1)\addComponent(self.jLabel5)\addComponent(self.jLabel6)\addComponent(self.jLabel7)\addComponent(self.jLabel4))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jComboBox1, GroupLayout.PREFERRED_SIZE, 81, GroupLayout.PREFERRED_SIZE)\addComponent(self.avgBlueJTextField, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.avgGreenJTextField, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.avgRedJTextField, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.totalPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.percentMatchingJTextField, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE)\addComponent(self.matchingPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, require('java.lang.Short').MAX_VALUE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel12)\addComponent(self.jLabel13)\addComponent(self.jLabel8)\addComponent(self.jLabel9)\addComponent(self.jLabel10)\addComponent(self.jLabel11))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.minRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.minGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.minBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.maxRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)\addComponent(self.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE))\addContainerGap(18, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel4)\addComponent(self.jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1)\addComponent(self.matchingPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel8)\addComponent(self.minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel2)\addComponent(self.totalPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel9)\addComponent(self.minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel3)\addComponent(self.percentMatchingJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel10)\addComponent(self.minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel5)\addComponent(self.avgRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel11)\addComponent(self.maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel6)\addComponent(self.avgGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel12))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel7)\addComponent(self.avgBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel13)\addComponent(self.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))))
  return
java_overload(ImageAnalysisResultsJPanel, 'initComponents', 0)
ImageAnalysisResultsJPanel.updateImageColorRangeResults = (imageAnalysisResults) =>
  imageColorRangeResults = imageAnalysisResults\getImageColorRangeResults()
  self.matchingPixelsJTextField\setText(tostring(imageColorRangeResults\getMatchingPixelsChecked()))
  self.totalPixelsJTextField\setText(tostring(imageColorRangeResults\getTotalPixelsChecked()))
  self.percentMatchingJTextField\setText(tostring(imageColorRangeResults\getPercent()))
  imageColorResults = imageAnalysisResults\getImageColorResults()
  self.avgRedJTextField\setText(tostring(imageColorResults\getColorAverage()\getAvgRed()))
  self.avgGreenJTextField\setText(tostring(imageColorResults\getColorAverage()\getAvgGreen()))
  self.avgBlueJTextField\setText(tostring(imageColorResults\getColorAverage()\getAvgBlue()))
  self.minRedJTextField\setText(tostring(imageColorResults\getColorRange()\getMinRed()))
  self.minGreenJTextField\setText(tostring(imageColorResults\getColorRange()\getMinGreen()))
  self.minBlueJTextField\setText(tostring(imageColorResults\getColorRange()\getMinBlue()))
  self.maxRedJTextField\setText(tostring(imageColorResults\getColorRange()\getMaxRed()))
  self.maxGreenJTextField\setText(tostring(imageColorResults\getColorRange()\getMaxGreen()))
  self.maxBlueJTextField\setText(tostring(imageColorResults\getColorRange()\getMaxBlue()))
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageAnalysisResults'))
  java_overload(ImageAnalysisResultsJPanel, 'updateImageColorRangeResults', 1, jm_fn_3)
return ImageAnalysisResultsJPanel

