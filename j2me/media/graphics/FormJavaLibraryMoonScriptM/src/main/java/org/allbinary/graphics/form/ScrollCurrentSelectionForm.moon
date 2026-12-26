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
ScrollCurrentSelectionForm.__index = ScrollCurrentSelectionForm
ScrollCurrentSelectionForm.className = 'ScrollCurrentSelectionForm'
ScrollCurrentSelectionForm.javaClassName = 'org.allbinary.graphics.form.ScrollCurrentSelectionForm'
setmetatable(ScrollCurrentSelectionForm, {__index: ScrollSelectionForm})
ScrollCurrentSelectionForm.java_implements = ' UpdateMyFontInterface '
ScrollCurrentSelectionForm.java_interfaces = ->
  return {UpdateMyFontInterface}
ScrollCurrentSelectionForm._init_fields = =>
  if self.moveForSmallScreen_pScrollCurrentSelectionForm == nil
    self.moveForSmallScreen_pScrollCurrentSelectionForm = false
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  self.processor = Processor.getInstance()
  self.preItemIndexDx_pScrollCurrentSelectionForm = ItemIndexDx.getInstance()
  if self.dx_pScrollCurrentSelectionForm == nil
    self.dx_pScrollCurrentSelectionForm = 0
  if self.dy_pScrollCurrentSelectionForm == nil
    self.dy_pScrollCurrentSelectionForm = 0
  self.maxWidth_pScrollCurrentSelectionForm = 0
  return
ScrollCurrentSelectionForm._jinit = (self, title, items, formPaintableFactory, border, adjustedExtraBorder, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(ScrollSelectionForm, self, title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor)
  ScrollCurrentSelectionForm._init_fields(self)
  self.moveForSmallScreen_pScrollCurrentSelectionForm = moveForSmallScreen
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
    self.preItemIndexDx_pScrollCurrentSelectionForm = TempHorizontalItemIndexDx.new(self)
  elseif rawequal(formType, formTypeFactory.HORIZONTAL_FORM)
    self.processor = HorizontalFormProcessor.new(self)
    self.preItemIndexDx_pScrollCurrentSelectionForm = HorizontalItemIndexDx.new(self)
  elseif rawequal(formType, formTypeFactory.VERTICAL_CENTER_FORM)
    self.processor = VerticalFormProcessor.new(self)
    self.preItemIndexDx_pScrollCurrentSelectionForm = VerticalItemIndexDx.new(self)
  elseif rawequal(formType, formTypeFactory.NULL_FORM_TYPE)
    nil
  else
    self.logUtil\putF(formTypeFactory.UNK, self, self.commonStrings.INIT)
  self.myFontProcessor = self.updateMyFontProcessor
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle')) and (java_a2 == nil or java_is(java_a2, 'FormType'))
  java_overload(ScrollCurrentSelectionForm, 'init', 2, jm_fn_4, 'ClassOrInterfaceType:Rectangle,ClassOrInterfaceType:FormType')
ScrollCurrentSelectionForm.updateMeasurement = (graphics) =>
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ScrollCurrentSelectionForm, 'updateMeasurement', 1, jm_fn_5, 'ClassOrInterfaceType:Graphics')
ScrollCurrentSelectionForm.processTempHorizontalForm = =>
  self.dx_pScrollCurrentSelectionForm = (((self.x - 30 + (((self.rectangle\getWidth()) // (1 << ((1) & 31))))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.dy_pScrollCurrentSelectionForm = self.y
  return
java_overload(ScrollCurrentSelectionForm, 'processTempHorizontalForm', 0, nil, '')
ScrollCurrentSelectionForm.processHorizontalForm = =>
  size = self\size()
  totalWidth = 0
  item = nil
  for index = 0, size - 1
    item = self\get(index)
    totalWidth = java_int(totalWidth + (item\getMinimumWidth() + self.border))
  self.dx_pScrollCurrentSelectionForm = (((self.x + (((self.rectangle\getWidth()) // (1 << ((1) & 31)))) - (((totalWidth) // (1 << ((1) & 31))))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.dy_pScrollCurrentSelectionForm = (((self.y + (((self.rectangle\getHeight()) // (1 << ((1) & 31))))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if self.moveForSmallScreen_pScrollCurrentSelectionForm
    maxTitleHeight = 175
    if self.dy_pScrollCurrentSelectionForm < maxTitleHeight
      self.dy_pScrollCurrentSelectionForm = maxTitleHeight
  return
java_overload(ScrollCurrentSelectionForm, 'processHorizontalForm', 0, nil, '')
ScrollCurrentSelectionForm.processVerticalForm = =>
  totalHeight = 0
  size = self\size()
  item2 = nil
  for index = 0, size - 1
    item2 = self\get(index)
    if self.maxWidth_pScrollCurrentSelectionForm < item2\getMinimumWidth()
      self.maxWidth_pScrollCurrentSelectionForm = item2\getMinimumWidth()
    totalHeight = java_int(totalHeight + (item2\getMinimumHeight() + self.border))
  self.dx_pScrollCurrentSelectionForm = (java_idiv(((((self.rectangle\getWidth() - self.maxWidth_pScrollCurrentSelectionForm) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2))
  if self\size() > 0
    self.dy_pScrollCurrentSelectionForm = (((self.y + (java_idiv(((((self.rectangle\getHeight() - totalHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if self.moveForSmallScreen_pScrollCurrentSelectionForm
      maxTitleHeight = 175
      if self.dy_pScrollCurrentSelectionForm < maxTitleHeight
        self.dy_pScrollCurrentSelectionForm = maxTitleHeight
  else
    self.dy_pScrollCurrentSelectionForm = self.y
  return
java_overload(ScrollCurrentSelectionForm, 'processVerticalForm', 0, nil, '')
ScrollCurrentSelectionForm.getXTempHorizontalForm = (index, item, dx, dy) =>
  return self\getDiffX(item)
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollCurrentSelectionForm, 'getXTempHorizontalForm', 4, jm_fn_6, 'INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollCurrentSelectionForm.getXHorizontalForm = (index, item, dx, dy) =>
  return 0
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollCurrentSelectionForm, 'getXHorizontalForm', 4, jm_fn_7, 'INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollCurrentSelectionForm.getXVerticalForm = (index, item, dx, dy) =>
  return (((self\getDiffX(item) + self.halfBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_8 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(ScrollCurrentSelectionForm, 'getXVerticalForm', 4, jm_fn_8, 'INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
ScrollCurrentSelectionForm.getDiffX = (item) =>
  return (((((((self.maxWidth_pScrollCurrentSelectionForm - item\getMinimumWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) // (1 << ((1) & 31))))
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(ScrollCurrentSelectionForm, 'getDiffX', 1, jm_fn_9, 'ClassOrInterfaceType:ABCustomItem')
ScrollCurrentSelectionForm.getDx = =>
  return self.dx_pScrollCurrentSelectionForm
java_overload(ScrollCurrentSelectionForm, 'getDx', 0, nil, '')
ScrollCurrentSelectionForm.getDy = =>
  return self.dy_pScrollCurrentSelectionForm
java_overload(ScrollCurrentSelectionForm, 'getDy', 0, nil, '')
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
      diffX = self.preItemIndexDx_pScrollCurrentSelectionForm\getDx(index, item, self.dx_pScrollCurrentSelectionForm, self.dy_pScrollCurrentSelectionForm)
      if rawequal(index, self\getSelectedIndex())
        delta = self\paintItem(graphics, index, item, (((deltaX + diffX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), deltaY)
        self.paintable\paint(graphics, index, (((deltaX + diffX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), deltaY)
      else
        delta = self\paintUnselectedItem(graphics, index, item, (((deltaX + diffX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), deltaY)
        self.paintable\paint(graphics, index, (((deltaX + diffX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), deltaY)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.canvasStrings.PAINT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ScrollCurrentSelectionForm, 'paint', 1, jm_fn_11, 'ClassOrInterfaceType:Graphics')
return ScrollCurrentSelectionForm

