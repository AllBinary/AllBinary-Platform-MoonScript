-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form
MultipleScrollSelectionHorizontalForm = {}
package.loaded['org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm'] = MultipleScrollSelectionHorizontalForm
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
MultipleScrollSelectionHorizontalForm.__index = MultipleScrollSelectionHorizontalForm
MultipleScrollSelectionHorizontalForm.className = 'MultipleScrollSelectionHorizontalForm'
MultipleScrollSelectionHorizontalForm.javaClassName = 'org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm'
setmetatable(MultipleScrollSelectionHorizontalForm, {__index: ScrollSelectionForm})
MultipleScrollSelectionHorizontalForm.java_implements = ' UpdateMyFontInterface '
MultipleScrollSelectionHorizontalForm.java_interfaces = ->
  return {UpdateMyFontInterface}
MultipleScrollSelectionHorizontalForm._init_fields = =>
  self.rectPaintable = NullPaintable.getInstance()
  self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = ItemIndexPaintable.getInstance()
  self.backgroundColor = require('allbinary_java').number_value(BasicColorFactory.getInstance().TRANSPARENT_GREY, 'intValue')
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  self.logged = false
  self.fontHeight = 0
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
    self.rectPaintable = MultipleScrollSelectionFormRectPaintable.new(self)
  return self
MultipleScrollSelectionHorizontalForm.new = (...) ->
  self = setmetatable({}, MultipleScrollSelectionHorizontalForm)
  MultipleScrollSelectionHorizontalForm._jinit(self, ...)
  return self
MultipleScrollSelectionHorizontalForm.fillRect = (graphics) =>
  graphics\setColor(self.backgroundColor)
  graphics\fillRect(self.x, self.y, self.rectangle\getWidth(), self.rectangle\getHeight())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MultipleScrollSelectionHorizontalForm, 'fillRect', 1, jm_fn_4)
MultipleScrollSelectionHorizontalForm.init = (rectangle, formType) =>
  java_super(ScrollSelectionForm, 'init', 2)(self, rectangle, formType)
  formTypeFactory = FormTypeFactory.getInstance()
  if rawequal(formType, formTypeFactory.HORIZONTAL_FORM)
    self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = MultipleScrollSelectionFormHorizontalPaintable.new(self)
  elseif rawequal(formType, formTypeFactory.VERTICAL_CENTER_FORM)
    self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = MultipleScrollSelectionFormVerticalPaintable.new(self)
  elseif rawequal(formType, formTypeFactory.NULL_FORM_TYPE)
    nil
  else
    error(require('java.lang.Exception').new(formTypeFactory.UNK), 0)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle')) and (java_a2 == nil or java_is(java_a2, 'FormType'))
  java_overload(MultipleScrollSelectionHorizontalForm, 'init', 2, jm_fn_5)
MultipleScrollSelectionHorizontalForm.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.fontHeight = font\getHeight()
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MultipleScrollSelectionHorizontalForm, 'updateMeasurement', 1, jm_fn_6)
MultipleScrollSelectionHorizontalForm.paintHorizontal = (graphics, index, item, dx, dy) =>
  dx2 = self\paintItem(graphics, index, item, dx, dy) + self.border
  self.paintable\paint(graphics, index, dx, dy)
  dx = dx2
  return dx
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(MultipleScrollSelectionHorizontalForm, 'paintHorizontal', 5, jm_fn_7)
MultipleScrollSelectionHorizontalForm.paintVertical = (graphics, index, item, dx, dy) =>
  self\paintItem(graphics, index, item, dx, dy)
  self.paintable\paint(graphics, index, dx, dy)
  return dx
do
  jm_fn_8 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(MultipleScrollSelectionHorizontalForm, 'paintVertical', 5, jm_fn_8)
MultipleScrollSelectionHorizontalForm.getStartIndex = =>
  return self\getSelectedIndex()
java_overload(MultipleScrollSelectionHorizontalForm, 'getStartIndex', 0)
MultipleScrollSelectionHorizontalForm.paint = (graphics) =>
  jm_fn_9 = ->
    self.myFontProcessor\process(graphics)
    start = self\getStartIndex()
    size = self\size()
    dx = self.x
    dy = self.y
    self.rectPaintable\paint(graphics)
    graphics\drawString(self\getTitle(), self.x, self.y - self.fontHeight, 0)
    item = nil
    for index = start, size - 1
      item = self\get(index)
      if dx >= self.rectangle\getMaxX()
        if self.logged
          nil
        else
          self.logged = true
          PreLogUtil.put(tostring(StringMaker.new()\append('painting beyond maxx: ')\appendint(java_int(self.rectangle\getMaxX()))), self, self.canvasStrings.PAINT)
      dx = self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable\paint(graphics, index, item, dx, dy)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.put(self.commonStrings.EXCEPTION, self, self.canvasStrings.PAINT)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MultipleScrollSelectionHorizontalForm, 'paint', 1, jm_fn_10)
return MultipleScrollSelectionHorizontalForm

