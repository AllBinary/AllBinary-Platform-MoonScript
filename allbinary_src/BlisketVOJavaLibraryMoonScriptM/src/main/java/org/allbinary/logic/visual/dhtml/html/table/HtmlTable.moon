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
-- package org.allbinary.logic.visual.dhtml.html.table
HtmlTable = {}
package.loaded['org.allbinary.logic.visual.dhtml.html.table.HtmlTable'] = HtmlTable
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
HtmlTag = require('org.allbinary.logic.visual.dhtml.html.HtmlTag')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
HtmlRow = java_lazy('org.allbinary.logic.visual.dhtml.html.table.HtmlRow')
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
HtmlTable.__index = HtmlTable
HtmlTable.className = 'HtmlTable'
HtmlTable.javaClassName = 'org.allbinary.logic.visual.dhtml.html.table.HtmlTable'
setmetatable(HtmlTable, {__index: HtmlTag})
HtmlTable._init_fields = =>
  self.END = '>'
  self.START = '<table '
  self.ENDTAG = '</table>'
  self.CLASS = 'class'
  self.DIRECTION = 'dir'
  self.ID = 'id'
  self.LANG = 'lang'
  self.UNITS = 'units'
  self.BORDER = 'border'
  self.CELLPADDING = 'cellpadding'
  self.CELLSPACING = 'cellspacing'
  self.COLS = 'cols'
  self.FLOAT = 'float'
  self.FRAME = 'frame'
  self.RULES = 'rules'
  self.STYLE = 'style'
  self.BORDERCOLLAPSE = 'border-collapse: collapse'
  self.numberOfColumns = 0
  if self.before == nil
    self.before = nil
  if self.border == nil
    self.border = nil
  if self.cellpadding == nil
    self.cellpadding = nil
  if self.cellspacing == nil
    self.cellspacing = nil
  if self.style == nil
    self.style = nil
  if self.name_f == nil
    self.name_f = nil
  if self.after == nil
    self.after = nil
  if self.htmlRowsVector == nil
    self.htmlRowsVector = nil
  return
HtmlTable._jinit = (self, before, cellpadding, cellspacing, after) ->
  java_super_init(HtmlTag, self)
  HtmlTable._init_fields(self)
  self.before = before
  self.cellpadding = cellpadding
  self.cellspacing = cellspacing
  self.after = after
  self.htmlRowsVector = BasicArrayListD.new()
  self\addAttribute(self.BORDER, CommonPhoneStrings.getInstance().ZERO)
  self\addAttribute(self.CELLPADDING, self.cellpadding)
  self\addAttribute(self.CELLSPACING, self.cellspacing)
  self\addAttribute(self.STYLE, self.BORDERCOLLAPSE)
  return self
HtmlTable.new = (...) ->
  self = setmetatable({}, HtmlTable)
  HtmlTable._jinit(self, ...)
  return self
HtmlTable.addRow = (htmlRow) =>
  if self.numberOfColumns < htmlRow\getNumberOfColumns()
    self.numberOfColumns = htmlRow\getNumberOfColumns()
  self.htmlRowsVector\add(htmlRow)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HtmlRow'))
  java_overload(HtmlTable, 'addRow', 1, jm_fn_3)
HtmlTable.toString = =>
  stringUtil = StringUtil.getInstance()
  result = stringUtil.EMPTY_STRING
  attributeKeys = self.otherAttributes\keySet()\toArray()
  result = self.before
  result = result .. tostring(self.START)
  result = result .. tostring(' ')
  for i = 0, (attributeKeys.n or (#attributeKeys)) - 1
    key = attributeKeys[i + 1]
    value = self.otherAttributes\get(key)
    if (not rawequal(value, nil)) and (not rawequal(((value < stringUtil.EMPTY_STRING and (-1)) or (value > stringUtil.EMPTY_STRING and 1) or 0), 0))
      result = result .. tostring(key)
      result = result .. tostring('=\"')
      result = result .. tostring(value)
      result = result .. tostring('\" ')
  result = result .. tostring(self.END)
  size = self.htmlRowsVector\size()
  for i = 0, size - 1
    result = result .. tostring(tostring(self.htmlRowsVector\get(i)))
    result = result .. tostring(' ')
  result = result .. tostring(self.ENDTAG)
  result = result .. tostring(self.after)
  return result
java_overload(HtmlTable, 'toString', 0)
HtmlTable.__tostring = (self) ->
  return self\toString()
return HtmlTable

