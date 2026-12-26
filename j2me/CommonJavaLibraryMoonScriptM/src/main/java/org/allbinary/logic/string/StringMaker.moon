-- Generated Code Do Not Modify
-- package org.allbinary.logic.string
StringMaker = {}
package.loaded['org.allbinary.logic.string.StringMaker'] = StringMaker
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
JsType = java_lazy('jsinterop.annotations.JsType')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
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
StringMaker.__index = StringMaker
StringMaker.className = 'StringMaker'
StringMaker.javaClassName = 'org.allbinary.logic.string.StringMaker'
StringMaker._init_fields = =>
  if self.charArray_pStringMaker == nil
    self.charArray_pStringMaker = nil
  if self.currentLength_pStringMaker == nil
    self.currentLength_pStringMaker = 0
  return
StringMaker._jinit = (self) ->
  StringMaker._init_fields(self)
  self.charArray_pStringMaker = java_new_array('\0', 20)
  return self
StringMaker.new = (...) ->
  self = setmetatable({}, StringMaker)
  StringMaker._jinit(self, ...)
  return self
StringMaker.append = (string_) =>
  if string_ == nil
    string_ = 'null'
  stringLength = #string_
  self\ensureCapacity((((self.currentLength_pStringMaker + stringLength) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  jm_fn_3 = (text, first, last, destination, offset) ->
    for index = first, last - 1
      destination[offset + index - first + 1] = string.sub(text, index + 1, index + 1)
    return
  (jm_fn_3)(string_, 0, stringLength, self.charArray_pStringMaker, self.currentLength_pStringMaker)
  self.currentLength_pStringMaker = (((self.currentLength_pStringMaker + (stringLength)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return self
StringMaker.appendchar = (c) =>
  self\ensureCapacity((((self.currentLength_pStringMaker + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  do
    jm_fn_4 = ->
      java_v = self.currentLength_pStringMaker
      self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return java_v
    java_a, java_i = self.charArray_pStringMaker, (jm_fn_4)()
    java_a[java_i + 1] = c
  return self
StringMaker.appendCharArray = (charArray, start, end_) =>
  self\ensureCapacity((((self.currentLength_pStringMaker + (end_ - start)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  for index = start, end_ - 1
    do
      jm_fn_5 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_5)()
      java_a[java_i + 1] = charArray[index + 1]
  return self
StringMaker.appendbyte = (b) =>
  self\append(require('java.lang.Integer').toString(b))
  return self
StringMaker.appendshort = (b) =>
  self\append(require('java.lang.Integer').toString(b))
  return self
StringMaker.appendint = (i) =>
  self\append(require('java.lang.Integer').toString(i))
  return self
StringMaker.appendlong = (l) =>
  self\append(require('java.lang.Long').toString(l))
  return self
StringMaker.appendfloat = (f) =>
  f = f + 0.0
  self\append(require('java.lang.Float').toString(f))
  return self
StringMaker.appendboolean = (bool) =>
  if bool
    self\ensureCapacity((((self.currentLength_pStringMaker + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    do
      jm_fn_6 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_6)()
      java_a[java_i + 1] = 't'
    do
      jm_fn_7 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_7)()
      java_a[java_i + 1] = 'r'
    do
      jm_fn_8 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_8)()
      java_a[java_i + 1] = 'u'
    do
      jm_fn_9 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_9)()
      java_a[java_i + 1] = 'e'
  else
    self\ensureCapacity((((self.currentLength_pStringMaker + 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    do
      jm_fn_10 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_10)()
      java_a[java_i + 1] = 'f'
    do
      jm_fn_11 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_11)()
      java_a[java_i + 1] = 'a'
    do
      jm_fn_12 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_12)()
      java_a[java_i + 1] = 'l'
    do
      jm_fn_13 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_13)()
      java_a[java_i + 1] = 's'
    do
      jm_fn_14 = ->
        java_v = self.currentLength_pStringMaker
        self.currentLength_pStringMaker = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.charArray_pStringMaker, (jm_fn_14)()
      java_a[java_i + 1] = 'e'
  return self
StringMaker.ensureCapacity = (minSize) =>
  oldCapacity = (self.charArray_pStringMaker.n or (#self.charArray_pStringMaker))
  if minSize > oldCapacity
    newCapacity = (((oldCapacity * 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if newCapacity < minSize
      newCapacity = minSize
    copy = java_new_array('\0', newCapacity)
    min = self\min((self.charArray_pStringMaker.n or (#self.charArray_pStringMaker)), newCapacity)
    table.move(self.charArray_pStringMaker, (0) + 1, (0) + (min), (0) + 1, copy)
    self.charArray_pStringMaker = copy
  return
StringMaker.min = (value, value2) =>
  jm_fn_15 = ->
    if (value <= value2)
      return value
    else
      return value2
    return
  return (jm_fn_15)()
StringMaker.delete = (start, end_) =>
  self.currentLength_pStringMaker = (((self.currentLength_pStringMaker - ((end_ - start))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return self
StringMaker.length = =>
  return self.currentLength_pStringMaker
StringMaker.toString = =>
  jm_fn_16 = (value, offset, count) ->
    parts = {}
    for index = offset + 1, offset + count
      item = value[index]
      if type(item) == 'string'
        parts[(#parts) + 1] = item
      else
        parts[(#parts) + 1] = string.char(item & 0xFF)
    return table.concat(parts)
  return (jm_fn_16)(self.charArray_pStringMaker, 0, self.currentLength_pStringMaker)
StringMaker.__tostring = (self) ->
  return self\toString()
return StringMaker

