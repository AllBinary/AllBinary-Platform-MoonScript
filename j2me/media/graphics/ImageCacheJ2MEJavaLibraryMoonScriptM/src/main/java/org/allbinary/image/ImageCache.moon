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
ImageCache = {}
package.loaded['org.allbinary.image.ImageCache'] = ImageCache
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
InputStream = java_lazy('java.io.InputStream')
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
TsUtil = java_lazy('org.allbinary.TsUtil')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
GDResources = java_lazy('org.allbinary.game.gd.resource.GDResources')
ABSystemWrapper = java_lazy('org.allbinary.logic.ABSystemWrapper')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Memory = java_lazy('org.allbinary.system.Memory')
ImageCacheBase = require('org.allbinary.image.ImageCacheBase')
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
ImageCache.__index = ImageCache
ImageCache.className = 'ImageCache'
ImageCache.javaClassName = 'org.allbinary.image.ImageCache'
setmetatable(ImageCache, {__index: ImageCacheBase})
ImageCache._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.tsUtil_pImageCache = TsUtil.getInstance()
  return
ImageCache._jinit = (self) ->
  java_super_init(ImageCacheBase, self)
  ImageCache._init_fields(self)
  return self
ImageCache.new = (...) ->
  self = setmetatable({}, ImageCache)
  ImageCache._jinit(self, ...)
  return self
ImageCache.addListener = (renderer) =>
  return
java_overload(ImageCache, 'addListener', 1, nil, 'ClassOrInterfaceType:Any')
ImageCache.getIndex = (key) =>
  gdResources = GDResources.getInstance()
  resourceStringArray = gdResources.resourceStringArray
  size = (resourceStringArray.n or (#resourceStringArray))
  for index = 0, size - 1
    if rawequal(resourceStringArray[index + 1], key)
      return index
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('unable to find key: ')\append(StringUtil.getInstance()\toString(key))), self, self.commonStrings.RUN)
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(ImageCache, 'getIndex', 1, nil, 'ClassOrInterfaceType:Any')
ImageCache.get = (caller, width, height) =>
  foundIndex = self\getIndexWH(width, height)
  image = self\getFromAvailable(foundIndex, width, height)
  if rawequal(image, NullImage.NULL_IMAGE)
    self.volume = (((self.volume + (width * height)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if self.volume > 32000
      self.tsUtil_pImageCache\gc()
      self.volume = 0
    image = self\createImage(caller, width, height)
    widths = self.widths
    if self.nextIndex > (widths.n or (#widths)) - 1
      if rawequal(foundIndex, -(1))
        foundIndex = self.nextIndex
        widths[self.nextIndex + 1] = width
        self.heights[self.nextIndex + 1] = height
        self.nextIndex = (((self.nextIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.listOfList[foundIndex + 1]\add(image)
  return image
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(ImageCache, 'get', 3, jm_fn_4, 'ClassOrInterfaceType:String,INT:,INT:')
ImageCache.getWithKey = (key) =>
  image = self\getImage(key)
  if rawequal(image, NullImage.NULL_IMAGE)
    resourceUtil = ResourceUtil.getInstance()
    resourceInputStream = resourceUtil\getResourceAsStream(key)
    if rawequal(resourceInputStream, nil)
      error(require('java.lang.RuntimeException').new(require('allbinary_java').to_string(StringMaker.new()\append('Image resource is not available for key: ')\append(StringUtil.getInstance()\toString(key)))), 0)
    jm_fn_5 = ->
      image = self\createImageFromInputStream(key, resourceInputStream)
      return
    try_ok, try_error, try_value = pcall(jm_fn_5)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        self.logUtil\put('Exception: Trying Again After GC', self, self.commonStrings.GET, e)
        self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('InputStream: ')\append(StringUtil.getInstance()\toString(resourceInputStream))), self, self.commonStrings.GET)
        self.tsUtil_pImageCache\gc()
        self.tsUtil_pImageCache\gc()
        self.logUtil\putF(Memory.getInfo(), self, self.commonStrings.GET)
        require('java.lang.Thread').sleep(100)
        image = self\createImageFromInputStream(key, resourceInputStream)
    if not try_ok
      error(try_error, 0)
    if J2MEUtil.isHTML()
      nil
    else
      resourceInputStream\close()
    self.hashtable\put(key, image)
  return image
java_overload(ImageCache, 'getWithKey', 1, nil, 'ClassOrInterfaceType:Any')
ImageCache.loadImageForAnimation = =>
  return
java_overload(ImageCache, 'loadImageForAnimation', 0, nil, '')
ImageCache.progressEnded = =>
  return
java_overload(ImageCache, 'progressEnded', 0, nil, '')
ImageCache.runTask = =>
  return
java_overload(ImageCache, 'runTask', 0, nil, '')
ImageCache.isLazy = =>
  return false
java_overload(ImageCache, 'isLazy', 0, nil, '')
ImageCache.NULL_IMAGE_CACHE = ImageCache.new()
return ImageCache

