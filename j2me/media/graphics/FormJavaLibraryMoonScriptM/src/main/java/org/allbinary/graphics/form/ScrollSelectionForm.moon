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
ScrollSelectionForm = {}
package.loaded['org.allbinary.graphics.form.ScrollSelectionForm'] = ScrollSelectionForm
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
RectangleCollisionUtil = java_lazy('org.allbinary.math.RectangleCollisionUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
PaintableForm = require('org.allbinary.graphics.form.PaintableForm')
FormType = java_lazy('org.allbinary.graphics.form.FormType')
FormTypeFactory = java_lazy('org.allbinary.graphics.form.FormTypeFactory')
ItemIndexDx = java_lazy('org.allbinary.graphics.form.ItemIndexDx')
ItemIndexPaintable = java_lazy('org.allbinary.graphics.form.ItemIndexPaintable')
ItemPaintable = java_lazy('org.allbinary.graphics.form.ItemPaintable')
ItemPaintableFactory = java_lazy('org.allbinary.graphics.form.ItemPaintableFactory')
ScrollSelectionFormHorizontalDx = java_lazy('org.allbinary.graphics.form.ScrollSelectionFormHorizontalDx')
ScrollSelectionFormHorizontalPaintable = java_lazy('org.allbinary.graphics.form.ScrollSelectionFormHorizontalPaintable')
ScrollSelectionFormTempHorizontalDx = java_lazy('org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalDx')
ScrollSelectionFormTempHorizontalPaintable = java_lazy('org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable')
ScrollSelectionFormVericalDx = java_lazy('org.allbinary.graphics.form.ScrollSelectionFormVericalDx')
ScrollSelectionFormVerticalPaintable = java_lazy('org.allbinary.graphics.form.ScrollSelectionFormVerticalPaintable')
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
ScrollSelectionForm.__index = ScrollSelectionForm
ScrollSelectionForm.className = 'ScrollSelectionForm'
ScrollSelectionForm.javaClassName = 'org.allbinary.graphics.form.ScrollSelectionForm'
setmetatable(ScrollSelectionForm, {__index: PaintableForm})
ScrollSelectionForm._init_fields = =>
  self.rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
  if self.border == nil
    self.border = 0
  if self.halfBorder == nil
    self.halfBorder = 0
  if self.buttonBasicColor == nil
    self.buttonBasicColor = nil
  self.scrollSelectionFormFormTypeItemIndexPaintable = ItemIndexPaintable.getInstance()
  self.formTypeItemIndexDx = ItemIndexDx.getInstance()
  self.paintable = ItemPaintableFactory.getInstance()
  if self.adjustedExtraBorder == nil
    self.adjustedExtraBorder = 0
  return
ScrollSelectionForm.createForm = (title, items, formPaintableFactory, border, backgroundBasicColor, foregroundBasicColor) ->
  jm_fn_4 = ->
    if rawequal(formPaintableFactory, ItemPaintableFactory.getInstance())
      do
        return '__jreturn', ScrollSelectionForm.new(title, items, formPaintableFactory, border, -3, backgroundBasicColor, foregroundBasicColor)
    else
      commonStrings = CommonStrings.getInstance()
      logUtil = LogUtil.getInstance()
      logUtil\putF(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION)
      do
        return '__jreturn', PaintableForm.getNullPaintableForm()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    logUtil = LogUtil.getInstance()
    logUtil\put(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION, e)
    return PaintableForm.getNullPaintableForm()
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ScrollSelectionForm.getNullScrollSelectionForm = ->
  if rawequal(ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM, NullUtil.getInstance().NULL_OBJECT)
    ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM = ScrollSelectionForm.createForm(StringUtil.getInstance().EMPTY_STRING, java_new_array(nil, 0), ItemPaintableFactory.getInstance(), 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
  return ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM
ScrollSelectionForm.getNullScrollSelectionFormHorizontal = ->
  if rawequal(ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM, NullUtil.getInstance().NULL_OBJECT)
    ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM = ScrollSelectionForm.createForm(StringUtil.getInstance().EMPTY_STRING, java_new_array(nil, 0), ItemPaintableFactory.getInstance(), 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
  return ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM
ScrollSelectionForm._jinit = (self, title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(PaintableForm, self, title, items, backgroundBasicColor, foregroundBasicColor)
  ScrollSelectionForm._init_fields(self)
  self.adjustedExtraBorder = adjustedExtraBorder
  self.buttonBasicColor = foregroundBasicColor
  self.border = border
  self.halfBorder = (((border) // (1 << (1))))
  self.paintable = formPaintableFactory\getInstanceItemPaintable(self)
  return self
ScrollSelectionForm.new = (...) ->
  self = setmetatable({}, ScrollSelectionForm)
  ScrollSelectionForm._jinit(self, ...)
  return self
ScrollSelectionForm.init = (rectangle, formType) =>
  java_super(PaintableForm, 'init', 2)(self, rectangle, formType)
  formTypeFactory = FormTypeFactory.getInstance()
  if rawequal(formType, formTypeFactory.HORIZONTAL_FORM)
    self.scrollSelectionFormFormTypeItemIndexPaintable = ScrollSelectionFormHorizontalPaintable.new(self)
    self.formTypeItemIndexDx = ScrollSelectionFormHorizontalDx.new(self)
  elseif rawequal(formType, formTypeFactory.VERTICAL_CENTER_FORM)
    self.scrollSelectionFormFormTypeItemIndexPaintable = ScrollSelectionFormVerticalPaintable.new(self)
    self.formTypeItemIndexDx = ScrollSelectionFormVericalDx.new(self)
  elseif rawequal(formType, formTypeFactory.TEMP_HORIZONTAL_FORM)
    self.scrollSelectionFormFormTypeItemIndexPaintable = ScrollSelectionFormTempHorizontalPaintable.new(self)
    self.formTypeItemIndexDx = ScrollSelectionFormTempHorizontalDx.new(self)
  elseif rawequal(formType, formTypeFactory.NULL_FORM_TYPE)
    nil
  else
    error(require('java.lang.Exception').new(formTypeFactory.UNK), 0)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle')) and (java_a2 == nil or java_is(java_a2, 'FormType'))
  java_overload(ScrollSelectionForm, 'init', 2, jm_fn_5)
ScrollSelectionForm.paintItemHorizontal = (graphics, index, item, x, y) =>
  width = item\getMinimumWidth()
  return x + width + self.border
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintItemHorizontal', 5, jm_fn_6)
ScrollSelectionForm.paintItemVertical = (graphics, index, item, x, y) =>
  height = item\getMinimumHeight()
  return y + height + self.border
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintItemVertical', 5, jm_fn_7)
ScrollSelectionForm.paintItemTempHorizontal = (graphics, index, item, x, y) =>
  return 0
do
  jm_fn_8 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintItemTempHorizontal', 5, jm_fn_8)
ScrollSelectionForm.getSelectedIndexForPointHorizontalDx = (index, item, dx, dy) =>
  return dx - self.halfBorder
do
  jm_fn_9 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollSelectionForm, 'getSelectedIndexForPointHorizontalDx', 4, jm_fn_9)
ScrollSelectionForm.getSelectedIndexForPointVerticalDx = (index, item, dx, dy) =>
  return dx + self\getDiffX(item)
do
  jm_fn_10 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollSelectionForm, 'getSelectedIndexForPointVerticalDx', 4, jm_fn_10)
ScrollSelectionForm.getSelectedIndexForPointTempHorizontalDx = (index, item, dx, dy) =>
  return dx + self\getDiffX(item)
do
  jm_fn_11 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollSelectionForm, 'getSelectedIndexForPointTempHorizontalDx', 4, jm_fn_11)
ScrollSelectionForm.append = (item) =>
  return java_super(PaintableForm, 'append', 1)(self, item)
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(ScrollSelectionForm, 'append', 1, jm_fn_12)
ScrollSelectionForm.getSelectedItem = (point) =>
  index = self\getSelectedIndexForPoint(point)
  if not rawequal(index, -1)
    return self\get(index)
  else
    return ABCustomItem.getNullInstance()
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GPoint'))
  java_overload(ScrollSelectionForm, 'getSelectedItem', 1, jm_fn_13)
ScrollSelectionForm.getItemIndex = (item) =>
  nextItem = nil
  size = self\size()
  for index = 0, size - 1
    nextItem = self\get(index)
    if rawequal(nextItem, item)
      return index
  return -1
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(ScrollSelectionForm, 'getItemIndex', 1, jm_fn_14)
ScrollSelectionForm.getStartIndex = =>
  return 0
java_overload(ScrollSelectionForm, 'getStartIndex', 0)
ScrollSelectionForm.getSelectedIndexForPoint = (point) =>
  start = self\getStartIndex()
  size = self\size()
  dx = self\getDx()
  dy = self\getDy()
  formTypeFactory = FormTypeFactory.getInstance()
  commonLabels = CommonLabels.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(commonLabels.START_LABEL)
  stringBuffer\appendint(start)
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(commonLabels.TOTAL_LABEL)
  stringBuffer\appendint(size)
  self.logUtil\putF(tostring(stringBuffer), self, ScrollSelectionForm.GET_SELECTED_INDEX)
  item = nil
  width = 0
  height = 0
  diffX = 0
  for index = start, size - 1
    item = self\get(index)
    width = item\getMinimumWidth()
    height = item\getMinimumHeight()
    diffX = self.formTypeItemIndexDx\getDx(index, item, dx, dy)
    if self.rectangleCollisionUtil\isInside(diffX, dy - self.halfBorder, diffX + width + self.border, dy + height + self.halfBorder + 1, point\getX(), point\getY())
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(commonLabels.ITEM_LABEL)
      stringBuffer\append(item\getLabel())
      stringBuffer\append(CommonSeps.getInstance().SPACE)
      stringBuffer\append(commonLabels.INDEX_LABEL)
      stringBuffer\appendint(index)
      self.logUtil\putF(tostring(stringBuffer), self, ScrollSelectionForm.GET_SELECTED_INDEX)
      return index
    if rawequal(self.formType, formTypeFactory.HORIZONTAL_FORM)
      dx = dx + width + self.border
      if dx > self.rectangle\getMaxX()
        break
    elseif rawequal(self.formType, formTypeFactory.VERTICAL_CENTER_FORM)
      dy = dy + height + self.border
      if dy > self.rectangle\getMaxY()
        break
    elseif rawequal(self.formType, formTypeFactory.NULL_FORM_TYPE)
      nil
    else
      error(require('java.lang.Exception').new(formTypeFactory.UNK), 0)
  return -1
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GPoint'))
  java_overload(ScrollSelectionForm, 'getSelectedIndexForPoint', 1, jm_fn_15)
ScrollSelectionForm.processInputKey = (gameKeyCode) =>
  formTypeFactory = FormTypeFactory.getInstance()
  if rawequal(self\size(), 0)
    return -1
  index = self\getSelectedIndex()
  if rawequal(self.formType, formTypeFactory.HORIZONTAL_FORM) or rawequal(self.formType, formTypeFactory.TEMP_HORIZONTAL_FORM)
    if rawequal(gameKeyCode, Canvas.RIGHT)
      index = index + 1
    elseif rawequal(gameKeyCode, Canvas.LEFT)
      index = index - 1
  elseif rawequal(self.formType, formTypeFactory.VERTICAL_CENTER_FORM)
    if rawequal(gameKeyCode, Canvas.DOWN)
      index = index + 1
    elseif rawequal(gameKeyCode, Canvas.UP)
      index = index - 1
  elseif rawequal(self.formType, formTypeFactory.NULL_FORM_TYPE)
    nil
  else
    error(require('java.lang.Exception').new(formTypeFactory.UNK), 0)
  max = self\size() - 1
  if index < 0
    self\setSelectedIndex(0)
  elseif index > max
    self\setSelectedIndex(max)
  else
    self\setSelectedIndex(index)
  return -1
do
  jm_fn_16 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ScrollSelectionForm, 'processInputKey', 1, jm_fn_16)
ScrollSelectionForm.isInForm = (point) =>
  if self.rectangleCollisionUtil\isInside(self.x, self.y - self.halfBorder, self.rectangle\getMaxX() + self.border, self.rectangle\getMaxY() + self.border, point\getX(), point\getY())
    self.logUtil\putF(tostring(StringMaker.new()\append(StringUtil.getInstance()\toString(point))\append(ScrollSelectionForm.INSIDE_FORM)), self, ScrollSelectionForm.IS_IN_FORM)
    return true
  return false
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GPoint'))
  java_overload(ScrollSelectionForm, 'isInForm', 1, jm_fn_17)
ScrollSelectionForm.paintItem = (graphics, index, item, x, y) =>
  item\paintXY(graphics, x, y)
  width = item\getMinimumWidth()
  height = item\getMinimumHeight()
  graphics\setColor(require('allbinary_java').number_value(self\getButtonBasicColor(), 'intValue'))
  adjustedBorder = 3
  graphics\drawRect(x - self.halfBorder - adjustedBorder, y - self.halfBorder - adjustedBorder, width + self.border + self.adjustedExtraBorder, height + self.border + self.adjustedExtraBorder)
  return self.scrollSelectionFormFormTypeItemIndexPaintable\paint(graphics, index, item, x, y)
do
  jm_fn_18 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintItem', 5, jm_fn_18)
ScrollSelectionForm.paintUnselectedItem = (graphics, index, item, x, y) =>
  graphics\setColor(require('allbinary_java').number_value(self\getButtonBasicColor(), 'intValue'))
  item\paintUnselected(graphics, x, y)
  return self.scrollSelectionFormFormTypeItemIndexPaintable\paint(graphics, index, item, x, y)
do
  jm_fn_19 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintUnselectedItem', 5, jm_fn_19)
ScrollSelectionForm.getDiffX = (item) =>
  return 0
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(ScrollSelectionForm, 'getDiffX', 1, jm_fn_20)
ScrollSelectionForm.getDx = =>
  return self.x
java_overload(ScrollSelectionForm, 'getDx', 0)
ScrollSelectionForm.getDy = =>
  return self.y
java_overload(ScrollSelectionForm, 'getDy', 0)
ScrollSelectionForm.setButtonBasicColor = (buttonBasicColor) =>
  self.buttonBasicColor = buttonBasicColor
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(ScrollSelectionForm, 'setButtonBasicColor', 1, jm_fn_21)
ScrollSelectionForm.getButtonBasicColor = =>
  return self.buttonBasicColor
java_overload(ScrollSelectionForm, 'getButtonBasicColor', 0)
ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM = NullUtil.getInstance().NULL_OBJECT
ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM = NullUtil.getInstance().NULL_OBJECT
ScrollSelectionForm.INSIDE_FORM = ' inside form'
ScrollSelectionForm.IS_IN_FORM = 'isInForm'
ScrollSelectionForm.GET_SELECTED_INDEX = 'getSelectedIndexForPoint'
return ScrollSelectionForm

