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
-- package org.allbinary.graphics.form
ScrollCurrentSelectionForm = {}
package.loaded['org.allbinary.graphics.form.ScrollCurrentSelectionForm'] = ScrollCurrentSelectionForm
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Processor = java_lazy('org.allbinary.canvas.Processor')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
ScrollSelectionForm = require('org.allbinary.graphics.form.ScrollSelectionForm')
FormType = java_lazy('org.allbinary.graphics.form.FormType')
FormTypeFactory = java_lazy('org.allbinary.graphics.form.FormTypeFactory')
HorizontalFormProcessor = java_lazy('org.allbinary.graphics.form.HorizontalFormProcessor')
HorizontalItemIndexDx = java_lazy('org.allbinary.graphics.form.HorizontalItemIndexDx')
ItemIndexDx = java_lazy('org.allbinary.graphics.form.ItemIndexDx')
ItemPaintableFactory = java_lazy('org.allbinary.graphics.form.ItemPaintableFactory')
TempHorizontalFormProcessor = java_lazy('org.allbinary.graphics.form.TempHorizontalFormProcessor')
TempHorizontalItemIndexDx = java_lazy('org.allbinary.graphics.form.TempHorizontalItemIndexDx')
VerticalFormProcessor = java_lazy('org.allbinary.graphics.form.VerticalFormProcessor')
VerticalItemIndexDx = java_lazy('org.allbinary.graphics.form.VerticalItemIndexDx')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
ScrollCurrentSelectionForm.__index = ScrollCurrentSelectionForm
ScrollCurrentSelectionForm.className = 'ScrollCurrentSelectionForm'
ScrollCurrentSelectionForm.javaClassName = 'org.allbinary.graphics.form.ScrollCurrentSelectionForm'
setmetatable(ScrollCurrentSelectionForm, {__index: ScrollSelectionForm})
ScrollCurrentSelectionForm.java_implements = ' UpdateMyFontInterface '
ScrollCurrentSelectionForm.java_interfaces = ->
  return {UpdateMyFontInterface}
ScrollCurrentSelectionForm._init_fields = =>
  if self.moveForSmallScreen == nil
    self.moveForSmallScreen = false
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  self.processor = Processor.getInstance()
  self.preItemIndexDx = ItemIndexDx.getInstance()
  if self.dx == nil
    self.dx = 0
  if self.dy == nil
    self.dy = 0
  self.maxWidth = 0
  return
ScrollCurrentSelectionForm._jinit = (self, title, items, formPaintableFactory, border, adjustedExtraBorder, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(ScrollSelectionForm, self, title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor)
  ScrollCurrentSelectionForm._init_fields(self)
  self.moveForSmallScreen = moveForSmallScreen
  return self
ScrollCurrentSelectionForm.new = (...) ->
  self = setmetatable({}, ScrollCurrentSelectionForm)
  ScrollCurrentSelectionForm._jinit(self, ...)
  return self
ScrollCurrentSelectionForm.init = (rectangle, formType) =>
  java_super(ScrollSelectionForm, 'init', 2)(self, rectangle, formType)
  formTypeFactory = FormTypeFactory.getInstance()
  if rawequal(formType, formTypeFactory.TEMP_HORIZONTAL_FORM)
    self.processor = TempHorizontalFormProcessor.new(self)
    self.preItemIndexDx = TempHorizontalItemIndexDx.new(self)
  elseif rawequal(formType, formTypeFactory.HORIZONTAL_FORM)
    self.processor = HorizontalFormProcessor.new(self)
    self.preItemIndexDx = HorizontalItemIndexDx.new(self)
  elseif rawequal(formType, formTypeFactory.VERTICAL_CENTER_FORM)
    self.processor = VerticalFormProcessor.new(self)
    self.preItemIndexDx = VerticalItemIndexDx.new(self)
  elseif rawequal(formType, formTypeFactory.NULL_FORM_TYPE)
    nil
  else
    self.logUtil\putF(formTypeFactory.UNK, self, self.commonStrings.INIT)
  self.myFontProcessor = self.updateMyFontProcessor
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle')) and (java_a2 == nil or java_is(java_a2, 'FormType'))
  java_overload(ScrollCurrentSelectionForm, 'init', 2, jm_fn_4)
ScrollCurrentSelectionForm.updateMeasurement = (graphics) =>
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ScrollCurrentSelectionForm, 'updateMeasurement', 1, jm_fn_5)
ScrollCurrentSelectionForm.processTempHorizontalForm = =>
  self.dx = self.x - 30 + (((self.rectangle\getWidth()) // (1 << (1))))
  self.dy = self.y
  return
java_overload(ScrollCurrentSelectionForm, 'processTempHorizontalForm', 0)
ScrollCurrentSelectionForm.processHorizontalForm = =>
  size = self\size()
  totalWidth = 0
  item = nil
  for index = 0, size - 1
    item = self\get(index)
    totalWidth = totalWidth + (item\getMinimumWidth() + self.border)
  self.dx = self.x + (((self.rectangle\getWidth()) // (1 << (1)))) - (((totalWidth) // (1 << (1))))
  self.dy = self.y + (((self.rectangle\getHeight()) // (1 << (1))))
  if self.moveForSmallScreen
    maxTitleHeight = 175
    if self.dy < maxTitleHeight
      self.dy = maxTitleHeight
  return
java_overload(ScrollCurrentSelectionForm, 'processHorizontalForm', 0)
ScrollCurrentSelectionForm.processVerticalForm = =>
  totalHeight = 0
  size = self\size()
  item2 = nil
  for index = 0, size - 1
    item2 = self\get(index)
    if self.maxWidth < item2\getMinimumWidth()
      self.maxWidth = item2\getMinimumWidth()
    totalHeight = totalHeight + (item2\getMinimumHeight() + self.border)
  self.dx = ((self.rectangle\getWidth() - self.maxWidth) / 2)
  if self\size() > 0
    self.dy = self.y + ((self.rectangle\getHeight() - totalHeight) / 2)
    if self.moveForSmallScreen
      maxTitleHeight = 175
      if self.dy < maxTitleHeight
        self.dy = maxTitleHeight
  else
    self.dy = self.y
  return
java_overload(ScrollCurrentSelectionForm, 'processVerticalForm', 0)
ScrollCurrentSelectionForm.getXTempHorizontalForm = (index, item, dx, dy) =>
  return self\getDiffX(item)
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollCurrentSelectionForm, 'getXTempHorizontalForm', 4, jm_fn_6)
ScrollCurrentSelectionForm.getXHorizontalForm = (index, item, dx, dy) =>
  return 0
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollCurrentSelectionForm, 'getXHorizontalForm', 4, jm_fn_7)
ScrollCurrentSelectionForm.getXVerticalForm = (index, item, dx, dy) =>
  return self\getDiffX(item) + self.halfBorder
do
  jm_fn_8 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollCurrentSelectionForm, 'getXVerticalForm', 4, jm_fn_8)
ScrollCurrentSelectionForm.getDiffX = (item) =>
  return ((((self.maxWidth - item\getMinimumWidth())) // (1 << (1))))
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(ScrollCurrentSelectionForm, 'getDiffX', 1, jm_fn_9)
ScrollCurrentSelectionForm.getDx = =>
  return self.dx
java_overload(ScrollCurrentSelectionForm, 'getDx', 0)
ScrollCurrentSelectionForm.getDy = =>
  return self.dy
java_overload(ScrollCurrentSelectionForm, 'getDy', 0)
ScrollCurrentSelectionForm.paint = (graphics) =>
  jm_fn_10 = ->
    self.processor\process()
    delta = 0
    deltaX = self\getDx()
    deltaY = self\getDy()
    size = self\size()
    formTypeFactory = FormTypeFactory.getInstance()
    item = nil
    for index = 0, size - 1
      item = self\get(index)
      diffX = self.preItemIndexDx\getDx(index, item, self.dx, self.dy)
      if rawequal(index, self\getSelectedIndex())
        delta = self\paintItem(graphics, index, item, deltaX + diffX, deltaY)
        self.paintable\paint(graphics, index, deltaX + diffX, deltaY)
      else
        delta = self\paintUnselectedItem(graphics, index, item, deltaX + diffX, deltaY)
        self.paintable\paint(graphics, index, deltaX + diffX, deltaY)
      if rawequal(self.formType, formTypeFactory.TEMP_HORIZONTAL_FORM)
        nil
      elseif rawequal(self.formType, formTypeFactory.HORIZONTAL_FORM)
        deltaX = delta
      elseif rawequal(self.formType, formTypeFactory.VERTICAL_CENTER_FORM)
        deltaY = delta
      else
        error(require('java.lang.Exception').new(formTypeFactory.UNK), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.canvasStrings.PAINT, e)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ScrollCurrentSelectionForm, 'paint', 1, jm_fn_11)
return ScrollCurrentSelectionForm

