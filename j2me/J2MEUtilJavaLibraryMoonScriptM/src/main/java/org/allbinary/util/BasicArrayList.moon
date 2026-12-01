-- Generated Code Do Not Modify
-- package org.allbinary.util
BasicArrayList = {}
package.loaded['org.allbinary.util.BasicArrayList'] = BasicArrayList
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
BasicArrayList.__index = BasicArrayList
BasicArrayList.className = 'BasicArrayList'
BasicArrayList.javaClassName = 'org.allbinary.util.BasicArrayList'
BasicArrayList._init_fields = =>
  self.arrayUtil = ArrayUtil.getInstance()
  if self.objectArray == nil
    self.objectArray = nil
  self.currentIndex = 0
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
  if index > self.currentIndex or index < 0
    stringBuffer = StringMaker.new()
    stringBuffer\append(CommonLabels.getInstance().INDEX_LABEL)
    stringBuffer\appendint(index)
    stringBuffer\append(BasicArrayList.SIZE)
    stringBuffer\appendint(self.currentIndex)
    error(require('java.lang.IndexOutOfBoundsException').new(tostring(stringBuffer)), 0)
  self\ensureCapacity(self.currentIndex + 1)
  table.move(self.objectArray, (index) + 1, (index) + (self.currentIndex - index), (index + 1) + 1, self.objectArray)
  self.objectArray[index + 1] = element
  self.currentIndex = self.currentIndex + 1
  return
BasicArrayList.add = (anyType) =>
  self\ensureCapacity(self.currentIndex + 1)
  jm_fn_4 = ->
    value = self.currentIndex
    self.currentIndex = value + 1
    return value
  self.objectArray[(jm_fn_4)() + 1] = anyType
  return true
BasicArrayList.removeAt = (index) =>
  if index >= self.currentIndex
    stringBuffer = StringMaker.new()
    stringBuffer\append(CommonLabels.getInstance().INDEX_LABEL)
    stringBuffer\appendint(index)
    stringBuffer\append(BasicArrayList.SIZE)
    stringBuffer\appendint(self.currentIndex)
    error(require('java.lang.IndexOutOfBoundsException').new(tostring(stringBuffer)), 0)
  oldValue = self.objectArray[index + 1]
  numMoved = self.currentIndex - index - 1
  if numMoved > 0
    table.move(self.objectArray, (index + 1) + 1, (index + 1) + (numMoved), (index) + 1, self.objectArray)
  jm_fn_5 = ->
    self.currentIndex = self.currentIndex - 1
    return self.currentIndex
  self.objectArray[(jm_fn_5)() + 1] = nil
  return oldValue
BasicArrayList.remove = (anyType) =>
  if rawequal(anyType, nil)
    for index = 0, self.currentIndex - 1
      if rawequal(self.objectArray[index + 1], nil)
        numMoved = self.currentIndex - index - 1
        if numMoved > 0
          table.move(self.objectArray, (index + 1) + 1, (index + 1) + (numMoved), (index) + 1, self.objectArray)
        jm_fn_6 = ->
          self.currentIndex = self.currentIndex - 1
          return self.currentIndex
        self.objectArray[(jm_fn_6)() + 1] = nil
        return true
  else
    for index = 0, self.currentIndex - 1
      if rawequal(anyType, self.objectArray[index + 1]) or require('allbinary_java').equals(anyType, self.objectArray[index + 1])
        numMoved = self.currentIndex - index - 1
        if numMoved > 0
          table.move(self.objectArray, (index + 1) + 1, (index + 1) + (numMoved), (index) + 1, self.objectArray)
        jm_fn_7 = ->
          self.currentIndex = self.currentIndex - 1
          return self.currentIndex
        self.objectArray[(jm_fn_7)() + 1] = nil
        return true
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
  self\ensureCapacity(self.currentIndex + list.currentIndex)
  listSize = list.currentIndex
  for index = 0, listSize - 1
    jm_fn_8 = ->
      value = self.currentIndex
      self.currentIndex = value + 1
      return value
    self.objectArray[(jm_fn_8)() + 1] = list.objectArray[index + 1]
  return true
BasicArrayList.addAllList = (list) =>
  newObjectArray = list\toArray()
  return self\addAll(newObjectArray)
BasicArrayList.addAll = (newObjectArray) =>
  numSize = (newObjectArray.n or (#newObjectArray))
  self\ensureCapacity(self.currentIndex + numSize)
  table.move(newObjectArray, (0) + 1, (0) + (numSize), (self.currentIndex) + 1, self.objectArray)
  self.currentIndex = self.currentIndex + (numSize)
  return not rawequal(numSize, 0)
BasicArrayList.ensureCapacity = (minSize) =>
  oldCapacity = (self.objectArray.n or (#self.objectArray))
  if minSize > oldCapacity
    newCapacity = ((((oldCapacity * 3)) // (1 << (1)))) + 1
    if newCapacity < minSize
      newCapacity = minSize
    self.objectArray = self.arrayUtil\copyOf(self.objectArray, newCapacity)
  return
BasicArrayList.trimToSize = =>
  oldCapacity = (self.objectArray.n or (#self.objectArray))
  if self.currentIndex < oldCapacity
    self.objectArray = self.arrayUtil\copyOf(self.objectArray, self.currentIndex)
  return
BasicArrayList.indexOf = (anyType) =>
  if rawequal(anyType, nil)
    for i = 0, self.currentIndex - 1
      if rawequal(self.objectArray[i + 1], nil)
        return i
  else
    for i = 0, self.currentIndex - 1
      if require('allbinary_java').equals(anyType, self.objectArray[i + 1])
        return i
  return -1
BasicArrayList.lastIndexOf = (anyType) =>
  if rawequal(anyType, nil)
    for i = self.currentIndex - 1, 0, -1
      if rawequal(self.objectArray[i + 1], nil)
        return i
  else
    for i = self.currentIndex - 1, 0, -1
      if require('allbinary_java').equals(anyType, self.objectArray[i + 1])
        return i
  return -1
BasicArrayList.get = (index) =>
  if index >= self.currentIndex
    stringBuffer = StringMaker.new()
    stringBuffer\append(CommonLabels.getInstance().INDEX_LABEL)
    stringBuffer\appendint(index)
    stringBuffer\append(BasicArrayList.SIZE)
    stringBuffer\appendint(self.currentIndex)
    error(require('java.lang.IndexOutOfBoundsException').new(tostring(stringBuffer)), 0)
  return self.objectArray[index + 1]
BasicArrayList.set = (index, element) =>
  if index >= self.currentIndex
    stringBuffer = StringMaker.new()
    stringBuffer\append(CommonLabels.getInstance().INDEX_LABEL)
    stringBuffer\appendint(index)
    stringBuffer\append(BasicArrayList.SIZE)
    stringBuffer\appendint(self.currentIndex)
    error(require('java.lang.IndexOutOfBoundsException').new(tostring(stringBuffer)), 0)
  oldValue = self.objectArray[index + 1]
  self.objectArray[index + 1] = element
  return oldValue
BasicArrayList.clear = =>
  for i = 0, self.currentIndex - 1
    self.objectArray[i + 1] = nil
  self.currentIndex = 0
  return
BasicArrayList.size = =>
  return self.currentIndex
BasicArrayList.isEmpty = =>
  return rawequal(self.currentIndex, 0)
BasicArrayList.contains = (anyType) =>
  return self\indexOf(anyType) >= 0
BasicArrayList.toArray = =>
  return self.arrayUtil\copyOf(self.objectArray, self.currentIndex)
BasicArrayList.toArrayType = (objectArray) =>
  if (objectArray.n or (#objectArray)) < self.currentIndex
    return self.arrayUtil\copyOfType(self.objectArray, self.currentIndex, getmetatable(objectArray))
  table.move(self.objectArray, (0) + 1, (0) + (self.currentIndex), (0) + 1, objectArray)
  if (objectArray.n or (#objectArray)) > self.currentIndex
    objectArray[self.currentIndex + 1] = nil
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
  for index = 0, self.currentIndex - 1
    stringBuffer\append(tostring(self.objectArray[index + 1]))
    stringBuffer\append(COMMA_SEP)
  return tostring(stringBuffer)
BasicArrayList.__tostring = (self) ->
  return self\toString()
BasicArrayList.SIZE = ', Size: '
return BasicArrayList

