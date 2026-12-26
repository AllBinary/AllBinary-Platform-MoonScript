-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form
MultipleScrollSelectionHorizontalForm = {}
package.loaded['org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm'] = MultipleScrollSelectionHorizontalForm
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ScrollSelectionForm = require('org.allbinary.graphics.form.ScrollSelectionForm')
FormType = java_lazy('org.allbinary.graphics.form.FormType')
FormTypeFactory = java_lazy('org.allbinary.graphics.form.FormTypeFactory')
ItemIndexPaintable = java_lazy('org.allbinary.graphics.form.ItemIndexPaintable')
ItemPaintableFactory = java_lazy('org.allbinary.graphics.form.ItemPaintableFactory')
MultipleScrollSelectionFormHorizontalPaintable = java_lazy('org.allbinary.graphics.form.MultipleScrollSelectionFormHorizontalPaintable')
MultipleScrollSelectionFormRectPaintable = java_lazy('org.allbinary.graphics.form.MultipleScrollSelectionFormRectPaintable')
MultipleScrollSelectionFormVerticalPaintable = java_lazy('org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable')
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
MultipleScrollSelectionHorizontalForm.__index = MultipleScrollSelectionHorizontalForm
MultipleScrollSelectionHorizontalForm.className = 'MultipleScrollSelectionHorizontalForm'
MultipleScrollSelectionHorizontalForm.javaClassName = 'org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm'
setmetatable(MultipleScrollSelectionHorizontalForm, {__index: ScrollSelectionForm})
MultipleScrollSelectionHorizontalForm.java_implements = ' UpdateMyFontInterface '
MultipleScrollSelectionHorizontalForm.java_interfaces = ->
  return {UpdateMyFontInterface}
MultipleScrollSelectionHorizontalForm._init_fields = =>
  self.rectPaintable_pMultipleScrollSelectionHorizontalForm = NullPaintable.getInstance()
  self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_pMultipleScrollSelectionHorizontalForm = ItemIndexPaintable.getInstance()
  self.backgroundColor_pMultipleScrollSelectionHorizontalForm = require('allbinary_java').number_value(BasicColorFactory.getInstance().TRANSPARENT_GREY, 'intValue')
  self.myFontProcessor_pMultipleScrollSelectionHorizontalForm = UpdateMyFontProcessor.new(self)
  self.logged_pMultipleScrollSelectionHorizontalForm = false
  self.fontHeight_pMultipleScrollSelectionHorizontalForm = 0
  return
MultipleScrollSelectionHorizontalForm.createForm = (title, items, rectangle, formType, border, backgroundBasicColor, foregroundBasicColor) ->
  scrollSelectionForm = MultipleScrollSelectionHorizontalForm.new(title, items, ItemPaintableFactory.getInstance(), border, backgroundBasicColor, foregroundBasicColor)
  scrollSelectionForm\init(rectangle, formType)
  return scrollSelectionForm
MultipleScrollSelectionHorizontalForm._jinit = (self, title, items, formPaintableFactory, border, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(ScrollSelectionForm, self, title, items, formPaintableFactory, border, 3, backgroundBasicColor, foregroundBasicColor)
  MultipleScrollSelectionHorizontalForm._init_fields(self)
  if J2MEUtil.isJ2ME() or J2MEUtil.isHTML()
    nil
  else
    self.rectPaintable_pMultipleScrollSelectionHorizontalForm = MultipleScrollSelectionFormRectPaintable.new(self)
  return self
MultipleScrollSelectionHorizontalForm.new = (...) ->
  self = setmetatable({}, MultipleScrollSelectionHorizontalForm)
  MultipleScrollSelectionHorizontalForm._jinit(self, ...)
  return self
MultipleScrollSelectionHorizontalForm.fillRect = (graphics) =>
  graphics\setColor(self.backgroundColor_pMultipleScrollSelectionHorizontalForm)
  graphics\fillRect(self.x, self.y, self.rectangle\getWidth(), self.rectangle\getHeight())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MultipleScrollSelectionHorizontalForm, 'fillRect', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
MultipleScrollSelectionHorizontalForm.init = (rectangle, formType) =>
  java_super(ScrollSelectionForm, 'init', 2)(self, rectangle, formType)
  formTypeFactory = FormTypeFactory.getInstance()
  if rawequal(formType, formTypeFactory.HORIZONTAL_FORM)
    self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_pMultipleScrollSelectionHorizontalForm = MultipleScrollSelectionFormHorizontalPaintable.new(self)
  elseif rawequal(formType, formTypeFactory.VERTICAL_CENTER_FORM)
    self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_pMultipleScrollSelectionHorizontalForm = MultipleScrollSelectionFormVerticalPaintable.new(self)
  elseif rawequal(formType, formTypeFactory.NULL_FORM_TYPE)
    nil
  else
    error(require('java.lang.Exception').new(formTypeFactory.UNK), 0)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle')) and (java_a2 == nil or java_is(java_a2, 'FormType'))
  java_overload(MultipleScrollSelectionHorizontalForm, 'init', 2, jm_fn_5, 'ClassOrInterfaceType:Rectangle,ClassOrInterfaceType:FormType')
MultipleScrollSelectionHorizontalForm.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.fontHeight_pMultipleScrollSelectionHorizontalForm = font\getHeight()
  self.myFontProcessor_pMultipleScrollSelectionHorizontalForm = MyFontProcessor.getInstance()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MultipleScrollSelectionHorizontalForm, 'updateMeasurement', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
MultipleScrollSelectionHorizontalForm.paintHorizontal = (graphics, index, item, dx, dy) =>
  dx2 = (((self\paintItem(graphics, index, item, dx, dy) + self.border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.paintable\paint(graphics, index, dx, dy)
  dx = dx2
  return dx
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(MultipleScrollSelectionHorizontalForm, 'paintHorizontal', 5, jm_fn_7, 'ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
MultipleScrollSelectionHorizontalForm.paintVertical = (graphics, index, item, dx, dy) =>
  self\paintItem(graphics, index, item, dx, dy)
  self.paintable\paint(graphics, index, dx, dy)
  return dx
do
  jm_fn_8 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(MultipleScrollSelectionHorizontalForm, 'paintVertical', 5, jm_fn_8, 'ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
MultipleScrollSelectionHorizontalForm.getStartIndex = =>
  return self\getSelectedIndex()
java_overload(MultipleScrollSelectionHorizontalForm, 'getStartIndex', 0, nil, '')
MultipleScrollSelectionHorizontalForm.paint = (graphics) =>
  jm_fn_9 = ->
    self.myFontProcessor_pMultipleScrollSelectionHorizontalForm\process(graphics)
    start = self\getStartIndex()
    size = self\size()
    dx = self.x
    dy = self.y
    self.rectPaintable_pMultipleScrollSelectionHorizontalForm\paint(graphics)
    graphics\drawString(self\getTitle(), self.x, (((self.y - self.fontHeight_pMultipleScrollSelectionHorizontalForm) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
    item = nil
    for index = start, size - 1
      item = self\get(index)
      if dx >= self.rectangle\getMaxX()
        if self.logged_pMultipleScrollSelectionHorizontalForm
          nil
        else
          self.logged_pMultipleScrollSelectionHorizontalForm = true
          PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append('painting beyond maxx: ')\appendint(self.rectangle\getMaxX())), self, self.canvasStrings.PAINT)
      dx = self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_pMultipleScrollSelectionHorizontalForm\paint(graphics, index, item, dx, dy)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.put(self.commonStrings.EXCEPTION, self, self.canvasStrings.PAINT)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MultipleScrollSelectionHorizontalForm, 'paint', 1, jm_fn_10, 'ClassOrInterfaceType:Graphics')
return MultipleScrollSelectionHorizontalForm

