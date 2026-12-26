-- Generated Code Do Not Modify
-- package org.allbinary.util
BasicArrayList = {}
package.loaded['org.allbinary.util.BasicArrayList'] = BasicArrayList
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
ArrayUtil = java_lazy('org.allbinary.util.ArrayUtil')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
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
BasicArrayList.__index = BasicArrayList
BasicArrayList.className = 'BasicArrayList'
BasicArrayList.javaClassName = 'org.allbinary.util.BasicArrayList'
BasicArrayList._init_fields = =>
  self.arrayUtil_pBasicArrayList = ArrayUtil.getInstance()
  if self.objectArray == nil
    self.objectArray = nil
  self.currentIndex_pBasicArrayList = 0
  return
BasicArrayList._jinit = (self, objectArray) ->
  BasicArrayList._init_fields(self)
  self.objectArray = objectArray
  return self
BasicArrayList.new = (...) ->
  self = setmetatable({}, BasicArrayList)
  BasicArrayList._jinit(self, ...)
  return self
BasicArrayList.addAt = (index, element) =>
  if index > self.currentIndex_pBasicArrayList or index < 0
    stringBuffer = StringMaker.new()
    stringBuffer\append(CommonLabels.getInstance().INDEX_LABEL)
    stringBuffer\appendint(index)
    stringBuffer\append(BasicArrayList.SIZE)
    stringBuffer\appendint(self.currentIndex_pBasicArrayList)
    error(require('java.lang.IndexOutOfBoundsException').new(require('allbinary_java').to_string(stringBuffer)), 0)
  self\ensureCapacity((((self.currentIndex_pBasicArrayList + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  table.move(self.objectArray, (index) + 1, (index) + ((((self.currentIndex_pBasicArrayList - index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, self.objectArray)
  self.objectArray[index + 1] = element
  self.currentIndex_pBasicArrayList = (((self.currentIndex_pBasicArrayList + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
BasicArrayList.add = (anyType) =>
  self\ensureCapacity((((self.currentIndex_pBasicArrayList + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  do
    jm_fn_4 = ->
      java_v = self.currentIndex_pBasicArrayList
      self.currentIndex_pBasicArrayList = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return java_v
    java_a, java_i = self.objectArray, (jm_fn_4)()
    java_a[java_i + 1] = anyType
  return true
BasicArrayList.removeAt = (index) =>
  if index >= self.currentIndex_pBasicArrayList
    stringBuffer = StringMaker.new()
    stringBuffer\append(CommonLabels.getInstance().INDEX_LABEL)
    stringBuffer\appendint(index)
    stringBuffer\append(BasicArrayList.SIZE)
    stringBuffer\appendint(self.currentIndex_pBasicArrayList)
    error(require('java.lang.IndexOutOfBoundsException').new(require('allbinary_java').to_string(stringBuffer)), 0)
  oldValue = self.objectArray[index + 1]
  numMoved = (((self.currentIndex_pBasicArrayList - index - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if numMoved > 0
    table.move(self.objectArray, ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + (numMoved), (index) + 1, self.objectArray)
  do
    jm_fn_5 = ->
      java_v = (((self.currentIndex_pBasicArrayList - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.currentIndex_pBasicArrayList = java_v
      return java_v
    java_a, java_i = self.objectArray, (jm_fn_5)()
    java_a[java_i + 1] = nil
  return oldValue
BasicArrayList.remove = (anyType) =>
  if rawequal(anyType, nil)
    do
      index = 0
      while index < self.currentIndex_pBasicArrayList
        if rawequal(self.objectArray[index + 1], nil)
          numMoved = (((self.currentIndex_pBasicArrayList - index - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          if numMoved > 0
            table.move(self.objectArray, (index + 1) + 1, (index + 1) + (numMoved), (index) + 1, self.objectArray)
          do
            jm_fn_6 = ->
              java_v = (((self.currentIndex_pBasicArrayList - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
              self.currentIndex_pBasicArrayList = java_v
              return java_v
            java_a, java_i = self.objectArray, (jm_fn_6)()
            java_a[java_i + 1] = nil
          return true
        index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  else
    do
      index = 0
      while index < self.currentIndex_pBasicArrayList
        if rawequal(anyType, self.objectArray[index + 1]) or require('allbinary_java').equals(anyType, self.objectArray[index + 1])
          numMoved = (((self.currentIndex_pBasicArrayList - index - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          if numMoved > 0
            table.move(self.objectArray, (index + 1) + 1, (index + 1) + (numMoved), (index) + 1, self.objectArray)
          do
            jm_fn_7 = ->
              java_v = (((self.currentIndex_pBasicArrayList - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
              self.currentIndex_pBasicArrayList = java_v
              return java_v
            java_a, java_i = self.objectArray, (jm_fn_7)()
            java_a[java_i + 1] = nil
          return true
        index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return false
BasicArrayList.removeAll2 = (list) =>
  result = true
  size = list\size()
  for index = 0, size - 1
    if self\remove(list\get(index))
      nil
    else
      result = false
  return result
BasicArrayList.addAll2 = (list) =>
  self\ensureCapacity((((self.currentIndex_pBasicArrayList + list.currentIndex_pBasicArrayList) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  listSize = list.currentIndex_pBasicArrayList
  for index = 0, listSize - 1
    do
      jm_fn_8 = ->
        java_v = self.currentIndex_pBasicArrayList
        self.currentIndex_pBasicArrayList = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = self.objectArray, (jm_fn_8)()
      java_a[java_i + 1] = list.objectArray[index + 1]
  return true
BasicArrayList.addAllList = (list) =>
  newObjectArray = list\toArray()
  return self\addAll(newObjectArray)
BasicArrayList.addAll = (newObjectArray) =>
  numSize = (newObjectArray.n or (#newObjectArray))
  self\ensureCapacity((((self.currentIndex_pBasicArrayList + numSize) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  table.move(newObjectArray, (0) + 1, (0) + (numSize), (self.currentIndex_pBasicArrayList) + 1, self.objectArray)
  self.currentIndex_pBasicArrayList = (((self.currentIndex_pBasicArrayList + (numSize)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return not rawequal(numSize, 0)
BasicArrayList.ensureCapacity = (minSize) =>
  oldCapacity = (self.objectArray.n or (#self.objectArray))
  if minSize > oldCapacity
    newCapacity = ((((((((((oldCapacity * 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) // (1 << ((1) & 31)))) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if newCapacity < minSize
      newCapacity = minSize
    self.objectArray = self.arrayUtil_pBasicArrayList\copyOf(self.objectArray, newCapacity)
  return
BasicArrayList.trimToSize = =>
  oldCapacity = (self.objectArray.n or (#self.objectArray))
  if self.currentIndex_pBasicArrayList < oldCapacity
    self.objectArray = self.arrayUtil_pBasicArrayList\copyOf(self.objectArray, self.currentIndex_pBasicArrayList)
  return
BasicArrayList.indexOf = (anyType) =>
  if rawequal(anyType, nil)
    for i = 0, self.currentIndex_pBasicArrayList - 1
      if rawequal(self.objectArray[i + 1], nil)
        return i
  else
    for i = 0, self.currentIndex_pBasicArrayList - 1
      if require('allbinary_java').equals(anyType, self.objectArray[i + 1])
        return i
  return -(1)
BasicArrayList.lastIndexOf = (anyType) =>
  if rawequal(anyType, nil)
    for i = (((self.currentIndex_pBasicArrayList - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, -1
      if rawequal(self.objectArray[i + 1], nil)
        return i
  else
    for i = (((self.currentIndex_pBasicArrayList - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, -1
      if require('allbinary_java').equals(anyType, self.objectArray[i + 1])
        return i
  return -(1)
BasicArrayList.get = (index) =>
  if index >= self.currentIndex_pBasicArrayList
    stringBuffer = StringMaker.new()
    stringBuffer\append(CommonLabels.getInstance().INDEX_LABEL)
    stringBuffer\appendint(index)
    stringBuffer\append(BasicArrayList.SIZE)
    stringBuffer\appendint(self.currentIndex_pBasicArrayList)
    error(require('java.lang.IndexOutOfBoundsException').new(require('allbinary_java').to_string(stringBuffer)), 0)
  return self.objectArray[index + 1]
BasicArrayList.set = (index, element) =>
  if index >= self.currentIndex_pBasicArrayList
    stringBuffer = StringMaker.new()
    stringBuffer\append(CommonLabels.getInstance().INDEX_LABEL)
    stringBuffer\appendint(index)
    stringBuffer\append(BasicArrayList.SIZE)
    stringBuffer\appendint(self.currentIndex_pBasicArrayList)
    error(require('java.lang.IndexOutOfBoundsException').new(require('allbinary_java').to_string(stringBuffer)), 0)
  oldValue = self.objectArray[index + 1]
  self.objectArray[index + 1] = element
  return oldValue
BasicArrayList.clear = =>
  for i = 0, self.currentIndex_pBasicArrayList - 1
    self.objectArray[i + 1] = nil
  self.currentIndex_pBasicArrayList = 0
  return
BasicArrayList.size = =>
  return self.currentIndex_pBasicArrayList
BasicArrayList.isEmpty = =>
  return rawequal(self.currentIndex_pBasicArrayList, 0)
BasicArrayList.contains = (anyType) =>
  return self\indexOf(anyType) >= 0
BasicArrayList.toArray = =>
  return self.arrayUtil_pBasicArrayList\copyOf(self.objectArray, self.currentIndex_pBasicArrayList)
BasicArrayList.toArrayType = (objectArray) =>
  if (objectArray.n or (#objectArray)) < self.currentIndex_pBasicArrayList
    return self.arrayUtil_pBasicArrayList\copyOfType(self.objectArray, self.currentIndex_pBasicArrayList, require('allbinary_java').get_class(objectArray))
  table.move(self.objectArray, (0) + 1, (0) + (self.currentIndex_pBasicArrayList), (0) + 1, objectArray)
  if (objectArray.n or (#objectArray)) > self.currentIndex_pBasicArrayList
    objectArray[self.currentIndex_pBasicArrayList + 1] = nil
  return objectArray
BasicArrayList.clone = =>
  size = self\size()
  list = BasicArrayListS.new(size)
  anyType = nil
  for index = 0, size - 1
    anyType = self.objectArray[index + 1]
    list\add(anyType)
  return list
BasicArrayList.toString = =>
  COMMA_SEP = CommonSeps.getInstance().COMMA_SEP
  stringBuffer = StringMaker.new()
  for index = 0, self.currentIndex_pBasicArrayList - 1
    stringBuffer\append(require('allbinary_java').to_string(self.objectArray[index + 1]))
    stringBuffer\append(COMMA_SEP)
  return require('allbinary_java').to_string(stringBuffer)
BasicArrayList.__tostring = (self) ->
  return self\toString()
BasicArrayList.SIZE = ', Size: '
return BasicArrayList

