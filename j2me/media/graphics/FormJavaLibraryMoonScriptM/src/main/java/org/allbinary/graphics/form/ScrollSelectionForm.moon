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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
ScrollSelectionForm.__index = ScrollSelectionForm
ScrollSelectionForm.className = 'ScrollSelectionForm'
ScrollSelectionForm.javaClassName = 'org.allbinary.graphics.form.ScrollSelectionForm'
setmetatable(ScrollSelectionForm, {__index: PaintableForm})
ScrollSelectionForm._init_fields = =>
  self.rectangleCollisionUtil_pScrollSelectionForm = RectangleCollisionUtil.getInstance()
  if self.border == nil
    self.border = 0
  if self.halfBorder == nil
    self.halfBorder = 0
  if self.buttonBasicColor_pScrollSelectionForm == nil
    self.buttonBasicColor_pScrollSelectionForm = nil
  self.scrollSelectionFormFormTypeItemIndexPaintable = ItemIndexPaintable.getInstance()
  self.formTypeItemIndexDx_pScrollSelectionForm = ItemIndexDx.getInstance()
  self.paintable = ItemPaintableFactory.getInstance()
  if self.adjustedExtraBorder_pScrollSelectionForm == nil
    self.adjustedExtraBorder_pScrollSelectionForm = 0
  return
ScrollSelectionForm.createForm = (title, items, formPaintableFactory, border, backgroundBasicColor, foregroundBasicColor) ->
  jm_fn_4 = ->
    if rawequal(formPaintableFactory, ItemPaintableFactory.getInstance())
      do
        return '__jreturn', ScrollSelectionForm.new(title, items, formPaintableFactory, border, -(3), backgroundBasicColor, foregroundBasicColor)
    else
      commonStrings = CommonStrings.getInstance()
      logUtil = LogUtil.getInstance()
      logUtil\putF(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION)
      do
        return '__jreturn', PaintableForm.getNullPaintableForm()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      logUtil = LogUtil.getInstance()
      logUtil\put(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION, e)
      return PaintableForm.getNullPaintableForm()
  if not try_ok
    error(try_error, 0)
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
  self.adjustedExtraBorder_pScrollSelectionForm = adjustedExtraBorder
  self.buttonBasicColor_pScrollSelectionForm = foregroundBasicColor
  self.border = border
  self.halfBorder = (((border) // (1 << ((1) & 31))))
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
    self.formTypeItemIndexDx_pScrollSelectionForm = ScrollSelectionFormHorizontalDx.new(self)
  elseif rawequal(formType, formTypeFactory.VERTICAL_CENTER_FORM)
    self.scrollSelectionFormFormTypeItemIndexPaintable = ScrollSelectionFormVerticalPaintable.new(self)
    self.formTypeItemIndexDx_pScrollSelectionForm = ScrollSelectionFormVericalDx.new(self)
  elseif rawequal(formType, formTypeFactory.TEMP_HORIZONTAL_FORM)
    self.scrollSelectionFormFormTypeItemIndexPaintable = ScrollSelectionFormTempHorizontalPaintable.new(self)
    self.formTypeItemIndexDx_pScrollSelectionForm = ScrollSelectionFormTempHorizontalDx.new(self)
  elseif rawequal(formType, formTypeFactory.NULL_FORM_TYPE)
    nil
  else
    error(require('java.lang.Exception').new(formTypeFactory.UNK), 0)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle')) and (java_a2 == nil or java_is(java_a2, 'FormType'))
  java_overload(ScrollSelectionForm, 'init', 2, jm_fn_5, 'ClassOrInterfaceType:Rectangle,ClassOrInterfaceType:FormType')
ScrollSelectionForm.paintItemHorizontal = (graphics, index, item, x, y) =>
  width = item\getMinimumWidth()
  return (((x + width + self.border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintItemHorizontal', 5, jm_fn_6, 'ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollSelectionForm.paintItemVertical = (graphics, index, item, x, y) =>
  height = item\getMinimumHeight()
  return (((y + height + self.border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintItemVertical', 5, jm_fn_7, 'ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollSelectionForm.paintItemTempHorizontal = (graphics, index, item, x, y) =>
  return 0
do
  jm_fn_8 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintItemTempHorizontal', 5, jm_fn_8, 'ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollSelectionForm.getSelectedIndexForPointHorizontalDx = (index, item, dx, dy) =>
  return (((dx - self.halfBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_9 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollSelectionForm, 'getSelectedIndexForPointHorizontalDx', 4, jm_fn_9, 'INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollSelectionForm.getSelectedIndexForPointVerticalDx = (index, item, dx, dy) =>
  return (((dx + self\getDiffX(item)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_10 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollSelectionForm, 'getSelectedIndexForPointVerticalDx', 4, jm_fn_10, 'INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollSelectionForm.getSelectedIndexForPointTempHorizontalDx = (index, item, dx, dy) =>
  return (((dx + self\getDiffX(item)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_11 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollSelectionForm, 'getSelectedIndexForPointTempHorizontalDx', 4, jm_fn_11, 'INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollSelectionForm.append = (item) =>
  return java_super(PaintableForm, 'append', 1)(self, item)
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(ScrollSelectionForm, 'append', 1, jm_fn_12, 'ClassOrInterfaceType:ABCustomItem')
ScrollSelectionForm.getSelectedItem = (point) =>
  index = self\getSelectedIndexForPoint(point)
  if not rawequal(index, -(1))
    return self\get(index)
  else
    return ABCustomItem.getNullInstance()
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GPoint'))
  java_overload(ScrollSelectionForm, 'getSelectedItem', 1, jm_fn_13, 'ClassOrInterfaceType:GPoint')
ScrollSelectionForm.getItemIndex = (item) =>
  nextItem = nil
  size = self\size()
  for index = 0, size - 1
    nextItem = self\get(index)
    if rawequal(nextItem, item)
      return index
  return -(1)
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(ScrollSelectionForm, 'getItemIndex', 1, jm_fn_14, 'ClassOrInterfaceType:ABCustomItem')
ScrollSelectionForm.getStartIndex = =>
  return 0
java_overload(ScrollSelectionForm, 'getStartIndex', 0, nil, '')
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
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, ScrollSelectionForm.GET_SELECTED_INDEX)
  item = nil
  width = 0
  height = 0
  diffX = 0
  for index = start, size - 1
    item = self\get(index)
    width = item\getMinimumWidth()
    height = item\getMinimumHeight()
    diffX = self.formTypeItemIndexDx_pScrollSelectionForm\getDx(index, item, dx, dy)
    if self.rectangleCollisionUtil_pScrollSelectionForm\isInside(diffX, (((dy - self.halfBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((diffX + width + self.border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((dy + height + self.halfBorder + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), point\getX(), point\getY())
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(commonLabels.ITEM_LABEL)
      stringBuffer\append(item\getLabel())
      stringBuffer\append(CommonSeps.getInstance().SPACE)
      stringBuffer\append(commonLabels.INDEX_LABEL)
      stringBuffer\appendint(index)
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, ScrollSelectionForm.GET_SELECTED_INDEX)
      return index
    if rawequal(self.formType, formTypeFactory.HORIZONTAL_FORM)
      dx = (((dx + width + self.border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if dx > self.rectangle\getMaxX()
        break
    elseif rawequal(self.formType, formTypeFactory.VERTICAL_CENTER_FORM)
      dy = (((dy + height + self.border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if dy > self.rectangle\getMaxY()
        break
    elseif rawequal(self.formType, formTypeFactory.NULL_FORM_TYPE)
      nil
    else
      error(require('java.lang.Exception').new(formTypeFactory.UNK), 0)
  return -(1)
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GPoint'))
  java_overload(ScrollSelectionForm, 'getSelectedIndexForPoint', 1, jm_fn_15, 'ClassOrInterfaceType:GPoint')
ScrollSelectionForm.processInputKey = (gameKeyCode) =>
  formTypeFactory = FormTypeFactory.getInstance()
  if rawequal(self\size(), 0)
    return -(1)
  index = self\getSelectedIndex()
  if rawequal(self.formType, formTypeFactory.HORIZONTAL_FORM) or rawequal(self.formType, formTypeFactory.TEMP_HORIZONTAL_FORM)
    if rawequal(gameKeyCode, Canvas.RIGHT)
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    elseif rawequal(gameKeyCode, Canvas.LEFT)
      index = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  elseif rawequal(self.formType, formTypeFactory.VERTICAL_CENTER_FORM)
    if rawequal(gameKeyCode, Canvas.DOWN)
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    elseif rawequal(gameKeyCode, Canvas.UP)
      index = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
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
  return -(1)
do
  jm_fn_16 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ScrollSelectionForm, 'processInputKey', 1, jm_fn_16, 'INT:')
ScrollSelectionForm.isInForm = (point) =>
  if self.rectangleCollisionUtil_pScrollSelectionForm\isInside(self.x, self.y - self.halfBorder, (((self.rectangle\getMaxX() + self.border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.rectangle\getMaxY() + self.border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), point\getX(), point\getY())
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(StringUtil.getInstance()\toString(point))\append(ScrollSelectionForm.INSIDE_FORM)), self, ScrollSelectionForm.IS_IN_FORM)
    return true
  return false
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GPoint'))
  java_overload(ScrollSelectionForm, 'isInForm', 1, jm_fn_17, 'ClassOrInterfaceType:GPoint')
ScrollSelectionForm.paintItem = (graphics, index, item, x, y) =>
  item\paintXY(graphics, x, y)
  width = item\getMinimumWidth()
  height = item\getMinimumHeight()
  graphics\setColor(require('allbinary_java').number_value(self\getButtonBasicColor(), 'intValue'))
  adjustedBorder = 3
  graphics\drawRect((((x - self.halfBorder - adjustedBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y - self.halfBorder - adjustedBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((width + self.border + self.adjustedExtraBorder_pScrollSelectionForm) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((height + self.border + self.adjustedExtraBorder_pScrollSelectionForm) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return self.scrollSelectionFormFormTypeItemIndexPaintable\paint(graphics, index, item, x, y)
do
  jm_fn_18 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintItem', 5, jm_fn_18, 'ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollSelectionForm.paintUnselectedItem = (graphics, index, item, x, y) =>
  graphics\setColor(require('allbinary_java').number_value(self\getButtonBasicColor(), 'intValue'))
  item\paintUnselected(graphics, x, y)
  return self.scrollSelectionFormFormTypeItemIndexPaintable\paint(graphics, index, item, x, y)
do
  jm_fn_19 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(ScrollSelectionForm, 'paintUnselectedItem', 5, jm_fn_19, 'ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollSelectionForm.getDiffX = (item) =>
  return 0
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(ScrollSelectionForm, 'getDiffX', 1, jm_fn_20, 'ClassOrInterfaceType:ABCustomItem')
ScrollSelectionForm.getDx = =>
  return self.x
java_overload(ScrollSelectionForm, 'getDx', 0, nil, '')
ScrollSelectionForm.getDy = =>
  return self.y
java_overload(ScrollSelectionForm, 'getDy', 0, nil, '')
ScrollSelectionForm.setButtonBasicColor = (buttonBasicColor) =>
  self.buttonBasicColor_pScrollSelectionForm = buttonBasicColor
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(ScrollSelectionForm, 'setButtonBasicColor', 1, jm_fn_21, 'ClassOrInterfaceType:BasicColor')
ScrollSelectionForm.getButtonBasicColor = =>
  return self.buttonBasicColor_pScrollSelectionForm
java_overload(ScrollSelectionForm, 'getButtonBasicColor', 0, nil, '')
ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM = NullUtil.getInstance().NULL_OBJECT
ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM = NullUtil.getInstance().NULL_OBJECT
ScrollSelectionForm.INSIDE_FORM = ' inside form'
ScrollSelectionForm.IS_IN_FORM = 'isInForm'
ScrollSelectionForm.GET_SELECTED_INDEX = 'getSelectedIndexForPoint'
return ScrollSelectionForm

