-- Generated Code Do Not Modify
-- package org.allbinary.logic.string
StringMaker = {}
package.loaded['org.allbinary.logic.string.StringMaker'] = StringMaker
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
JsType = java_lazy('jsinterop.annotations.JsType')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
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
StringMaker.__index = StringMaker
StringMaker.className = 'StringMaker'
StringMaker.javaClassName = 'org.allbinary.logic.string.StringMaker'
StringMaker._init_fields = =>
  if self.charArray == nil
    self.charArray = nil
  if self.currentLength == nil
    self.currentLength = 0
  return
StringMaker._jinit = (self) ->
  StringMaker._init_fields(self)
  self.charArray = java_new_array('\0', 20)
  return self
StringMaker.new = (...) ->
  self = setmetatable({}, StringMaker)
  StringMaker._jinit(self, ...)
  return self
StringMaker.append = (string_) =>
  if string_ == nil
    string_ = 'null'
  stringLength = #string_
  self\ensureCapacity(self.currentLength + stringLength)
  jm_fn_3 = (text, first, last, destination, offset) ->
    for index = first, last - 1
      destination[offset + index - first + 1] = string.sub(text, index + 1, index + 1)
    return
  (jm_fn_3)(string_, 0, stringLength, self.charArray, self.currentLength)
  self.currentLength = self.currentLength + (stringLength)
  return self
StringMaker.appendchar = (c) =>
  self\ensureCapacity(self.currentLength + 1)
  jm_fn_4 = ->
    value = self.currentLength
    self.currentLength = value + 1
    return value
  self.charArray[(jm_fn_4)() + 1] = c
  return self
StringMaker.appendCharArray = (charArray, start, end_) =>
  self\ensureCapacity(self.currentLength + (end_ - start))
  for index = start, end_ - 1
    jm_fn_5 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_5)() + 1] = charArray[index + 1]
  return self
StringMaker.appendbyte = (b) =>
  self\append(tostring(b))
  return self
StringMaker.appendshort = (b) =>
  self\append(tostring(b))
  return self
StringMaker.appendint = (i) =>
  self\append(tostring(i))
  return self
StringMaker.appendlong = (l) =>
  self\append(tostring(l))
  return self
StringMaker.appendfloat = (f) =>
  self\append(tostring(f))
  return self
StringMaker.appendboolean = (bool) =>
  if bool
    self\ensureCapacity(self.currentLength + 4)
    jm_fn_6 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_6)() + 1] = 't'
    jm_fn_7 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_7)() + 1] = 'r'
    jm_fn_8 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_8)() + 1] = 'u'
    jm_fn_9 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_9)() + 1] = 'e'
  else
    self\ensureCapacity(self.currentLength + 5)
    jm_fn_10 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_10)() + 1] = 'f'
    jm_fn_11 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_11)() + 1] = 'a'
    jm_fn_12 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_12)() + 1] = 'l'
    jm_fn_13 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_13)() + 1] = 's'
    jm_fn_14 = ->
      value = self.currentLength
      self.currentLength = value + 1
      return value
    self.charArray[(jm_fn_14)() + 1] = 'e'
  return self
StringMaker.ensureCapacity = (minSize) =>
  oldCapacity = (self.charArray.n or (#self.charArray))
  if minSize > oldCapacity
    newCapacity = oldCapacity * 3
    if newCapacity < minSize
      newCapacity = minSize
    copy = java_new_array('\0', newCapacity)
    min = self\min((self.charArray.n or (#self.charArray)), newCapacity)
    table.move(self.charArray, (0) + 1, (0) + (min), (0) + 1, copy)
    self.charArray = copy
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
  self.currentLength = self.currentLength - ((end_ - start))
  return self
StringMaker.length = =>
  return self.currentLength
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
  return (jm_fn_16)(self.charArray, 0, self.currentLength)
StringMaker.__tostring = (self) ->
  return self\toString()
return StringMaker

