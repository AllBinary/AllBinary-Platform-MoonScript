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
HtmlTable.__index = HtmlTable
HtmlTable.className = 'HtmlTable'
HtmlTable.javaClassName = 'org.allbinary.logic.visual.dhtml.html.table.HtmlTable'
setmetatable(HtmlTable, {__index: HtmlTag})
HtmlTable._init_fields = =>
  self.END_pHtmlTable = '>'
  self.START_pHtmlTable = '<table '
  self.ENDTAG_pHtmlTable = '</table>'
  self.CLASS_pHtmlTable = 'class'
  self.DIRECTION_pHtmlTable = 'dir'
  self.ID_pHtmlTable = 'id'
  self.LANG_pHtmlTable = 'lang'
  self.UNITS_pHtmlTable = 'units'
  self.BORDER_pHtmlTable = 'border'
  self.CELLPADDING_pHtmlTable = 'cellpadding'
  self.CELLSPACING_pHtmlTable = 'cellspacing'
  self.COLS_pHtmlTable = 'cols'
  self.FLOAT_pHtmlTable = 'float'
  self.FRAME_pHtmlTable = 'frame'
  self.RULES_pHtmlTable = 'rules'
  self.STYLE_pHtmlTable = 'style'
  self.BORDERCOLLAPSE = 'border-collapse: collapse'
  self.numberOfColumns_pHtmlTable = 0
  if self.before_pHtmlTable == nil
    self.before_pHtmlTable = nil
  if self.border_pHtmlTable == nil
    self.border_pHtmlTable = nil
  if self.cellpadding_pHtmlTable == nil
    self.cellpadding_pHtmlTable = nil
  if self.cellspacing_pHtmlTable == nil
    self.cellspacing_pHtmlTable = nil
  if self.style_pHtmlTable == nil
    self.style_pHtmlTable = nil
  if self.name_f_pHtmlTable == nil
    self.name_f_pHtmlTable = nil
  if self.after_pHtmlTable == nil
    self.after_pHtmlTable = nil
  if self.htmlRowsVector_pHtmlTable == nil
    self.htmlRowsVector_pHtmlTable = nil
  return
HtmlTable._jinit = (self, before, cellpadding, cellspacing, after) ->
  java_super_init(HtmlTag, self)
  HtmlTable._init_fields(self)
  self.before_pHtmlTable = before
  self.cellpadding_pHtmlTable = cellpadding
  self.cellspacing_pHtmlTable = cellspacing
  self.after_pHtmlTable = after
  self.htmlRowsVector_pHtmlTable = BasicArrayListD.new()
  self\addAttribute(self.BORDER_pHtmlTable, CommonPhoneStrings.getInstance().ZERO)
  self\addAttribute(self.CELLPADDING_pHtmlTable, self.cellpadding_pHtmlTable)
  self\addAttribute(self.CELLSPACING_pHtmlTable, self.cellspacing_pHtmlTable)
  self\addAttribute(self.STYLE_pHtmlTable, self.BORDERCOLLAPSE)
  return self
HtmlTable.new = (...) ->
  self = setmetatable({}, HtmlTable)
  HtmlTable._jinit(self, ...)
  return self
HtmlTable.addRow = (htmlRow) =>
  if self.numberOfColumns_pHtmlTable < htmlRow\getNumberOfColumns()
    self.numberOfColumns_pHtmlTable = htmlRow\getNumberOfColumns()
  self.htmlRowsVector_pHtmlTable\add(htmlRow)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HtmlRow'))
  java_overload(HtmlTable, 'addRow', 1, jm_fn_3, 'ClassOrInterfaceType:HtmlRow')
HtmlTable.toString = =>
  stringUtil = StringUtil.getInstance()
  result = stringUtil.EMPTY_STRING
  attributeKeys = self.otherAttributes\keySet()\toArray()
  result = self.before_pHtmlTable
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.START_pHtmlTable))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((' '))
  for i = 0, (attributeKeys.n or (#attributeKeys)) - 1
    key = attributeKeys[i + 1]
    value = self.otherAttributes\get(key)
    if (not rawequal(value, nil)) and (not rawequal(((value < stringUtil.EMPTY_STRING and (-1)) or (value > stringUtil.EMPTY_STRING and 1) or 0), 0))
      result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((key))
      result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string(('=\"'))
      result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((value))
      result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string(('\" '))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.END_pHtmlTable))
  size = self.htmlRowsVector_pHtmlTable\size()
  for i = 0, size - 1
    result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((require('allbinary_java').to_string(self.htmlRowsVector_pHtmlTable\get(i))))
    result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((' '))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.ENDTAG_pHtmlTable))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.after_pHtmlTable))
  return result
java_overload(HtmlTable, 'toString', 0, nil, '')
HtmlTable.__tostring = (self) ->
  return self\toString()
return HtmlTable

