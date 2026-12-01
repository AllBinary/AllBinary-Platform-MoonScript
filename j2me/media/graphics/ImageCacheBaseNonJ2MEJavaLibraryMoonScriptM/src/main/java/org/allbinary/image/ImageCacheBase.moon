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
-- package org.allbinary.image
ImageCacheBase = {}
package.loaded['org.allbinary.image.ImageCacheBase'] = ImageCacheBase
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
InputStream = java_lazy('java.io.InputStream')
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
ImageFactory = java_lazy('org.allbinary.image.ImageFactory')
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
ImageCacheBase.__index = ImageCacheBase
ImageCacheBase.className = 'ImageCacheBase'
ImageCacheBase.javaClassName = 'org.allbinary.image.ImageCacheBase'
ImageCacheBase._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.imageFactory = ImageFactory.getInstance()
  self.hashtable = StdUtil.getInstance()\createHashtable()
  self.SIZE = 128
  self.widths = java_typed_array('I', java_new_array(0, self.SIZE))
  self.heights = java_typed_array('I', java_new_array(0, self.SIZE))
  self.listOfList = java_new_array(nil, self.SIZE)
  self.availableListOfList = java_new_array(nil, self.SIZE)
  self.volume = 0
  self.nextIndex = 0
  return
ImageCacheBase._jinit = (self) ->
  ImageCacheBase._init_fields(self)
  for index = (self.listOfList.n or (#self.listOfList)) - 1, 0, -1
    self.listOfList[index + 1] = BasicArrayListD.new()
  for index = (self.availableListOfList.n or (#self.availableListOfList)) - 1, 0, -1
    self.availableListOfList[index + 1] = BasicArrayListD.new()
  return self
ImageCacheBase.new = (...) ->
  self = setmetatable({}, ImageCacheBase)
  ImageCacheBase._jinit(self, ...)
  return self
ImageCacheBase.getImage = (resourceId) =>
  imageCanBeNull = self.hashtable\get(resourceId)
  if rawequal(imageCanBeNull, nil)
    return NullImage.NULL_IMAGE
  return imageCanBeNull
ImageCacheBase.releaseAll = =>
  for index = (self.listOfList.n or (#self.listOfList)) - 1, 0, -1
    self.availableListOfList[index + 1]\clear()
    self.availableListOfList[index + 1]\addAllList(self.listOfList[index + 1])
  self.logUtil\putF(tostring(StringMaker.new()\append('ImageCache: ')\append(tostring(self))), self, 'releaseAll')
  return
ImageCacheBase.getIndexWH = (width, height) =>
  foundIndex = -1
  size = (self.widths.n or (#self.widths))
  for index = 0, size - 1
    if rawequal(self.widths[index + 1], width) and rawequal(self.heights[index + 1], height)
      foundIndex = index
      return foundIndex
  return foundIndex
ImageCacheBase.getFromAvailable = (foundIndex, width, height) =>
  if not rawequal(foundIndex, -1)
    if self.availableListOfList[foundIndex + 1]\size() > 0
      list = self.availableListOfList[foundIndex + 1]
      return list\removeAt(list\size() - 1)
  return NullImage.NULL_IMAGE
ImageCacheBase.get = (caller, width, height) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
ImageCacheBase.getWithKey = (key) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
ImageCacheBase.createImage = (caller, width, height) =>
  return self.imageFactory\createImage(caller, width, height)
ImageCacheBase.createImageFromInputStream = (key, inputStream) =>
  return self.imageFactory\createImageFromInputStream(key, inputStream)
ImageCacheBase.toString = =>
  stringBuffer = StringMaker.new()
  for index = self.nextIndex - 1, 0, -1
    width = self.widths[index + 1]
    height = self.heights[index + 1]
    total = self.listOfList[index + 1]\size()
    totalAvailable = self.availableListOfList[index + 1]\size()
    stringBuffer\append(' w: ')
    stringBuffer\appendint(width)
    stringBuffer\append(' h: ')
    stringBuffer\appendint(height)
    stringBuffer\append(CommonSeps.getInstance().SPACE)
    stringBuffer\append(CommonLabels.getInstance().TOTAL_LABEL)
    stringBuffer\appendint(total)
    stringBuffer\append(' available: ')
    stringBuffer\appendint(totalAvailable)
  return tostring(stringBuffer)
ImageCacheBase.__tostring = (self) ->
  return self\toString()
ImageCacheBase.getHashtableP = =>
  return self.hashtable
ImageCacheBase.init = (image) =>
  return
ImageCacheBase.initProgress = =>
  return
return ImageCacheBase

