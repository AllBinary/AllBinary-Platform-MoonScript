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
-- package org.allbinary.logic.system.loader
AbeClassLoader = {}
package.loaded['org.allbinary.logic.system.loader.AbeClassLoader'] = AbeClassLoader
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
FileInputStream = java_lazy('java.io.FileInputStream')
IOException = java_lazy('java.io.IOException')
Map = java_lazy('java.util.Map')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogBuffer = java_lazy('org.allbinary.logic.communication.log.LogBuffer')
LogFactory = java_lazy('org.allbinary.logic.communication.log.LogFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbCryptUtil = java_lazy('org.allbinary.logic.system.security.AbCryptUtil')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ClassLoader = require('java.lang.ClassLoader')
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
AbeClassLoader.__index = AbeClassLoader
AbeClassLoader.className = 'AbeClassLoader'
AbeClassLoader.javaClassName = 'org.allbinary.logic.system.loader.AbeClassLoader'
setmetatable(AbeClassLoader, {__index: ClassLoader})
AbeClassLoader._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.abCryptUtil_pAbeClassLoader = AbCryptUtil.getInstance()
  self.LOAD_CLASS_pAbeClassLoader = 'loadClass'
  self.ENCRYPTED_EXTENSION_pAbeClassLoader = require('allbinary_java').to_string(AbPathData.getInstance().EXTENSION_SEP) .. 'abc'
  if self.key_pAbeClassLoader == nil
    self.key_pAbeClassLoader = nil
  return
AbeClassLoader._jinit = (self, parent, key) ->
  java_super_init(ClassLoader, self, parent)
  AbeClassLoader._init_fields(self)
  self.key_pAbeClassLoader = key
  AbeClassLoader.PATH = require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. 'WEB-INF/classes/'
  return self
AbeClassLoader.new = (...) ->
  self = setmetatable({}, AbeClassLoader)
  AbeClassLoader._jinit(self, ...)
  return self
AbeClassLoader.findLoadedClass1 = (name) =>
  return AbeClassLoader.classes\get(name)
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AbeClassLoader, 'findLoadedClass1', 1, jm_fn_4, 'ClassOrInterfaceType:String')
AbeClassLoader.loadClass_j1 = (name) =>
  return self\loadClass(name, false)
AbeClassLoader.loadClass_j2 = (name, resolve) =>
  loadedWith = 'findLoadedClass1'
  logBuffer = LogBuffer.new()
  jm_fn_5 = ->
    myClass = self\findLoadedClass1(name)
    if rawequal(myClass, nil)
      jm_fn_6 = ->
        loadedWith = 'super.loadClass'
        normalClass = java_super(ClassLoader, 'loadClass', 2)(self, name, resolve)
        if not rawequal(normalClass, nil)
          do
            return '__jreturn', normalClass
        return
      try_ok, try_error, try_value = pcall(jm_fn_6)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'ClassNotFoundException')
          try_ok = true
          e = try_error
          logBuffer\add(LogFactory.getInstance('Failed to Load Class: ' .. require('allbinary_java').to_string(name) .. '\nwith: ' .. require('allbinary_java').to_string(loadedWith), self, self.LOAD_CLASS_pAbeClassLoader, e))
        elseif require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logBuffer\add(LogFactory.getInstance('Failed to Load Class: ' .. require('allbinary_java').to_string(name) .. '\nwith: ' .. require('allbinary_java').to_string(loadedWith), self, self.LOAD_CLASS_pAbeClassLoader, e))
        elseif require('allbinary_java').catches(try_error, 'NoClassDefFoundError')
          try_ok = true
          e = try_error
          logBuffer\add(LogFactory.getInstanceF('NoClassDefFoundError Failed Loaded Class: ' .. require('allbinary_java').to_string(name) .. '\nwith: ' .. require('allbinary_java').to_string(loadedWith), self, self.LOAD_CLASS_pAbeClassLoader))
      if not try_ok
        error(try_error, 0)
      if try_ok and try_error == '__jreturn'
        return try_error, try_value
      classBytes = self\loadClassBytesFromFile(name)
      if rawequal(classBytes, nil)
        error(require('java.lang.ClassNotFoundException').new('My Bytes not loaded for: ' .. require('allbinary_java').to_string(name) .. '\nwith: ' .. 'loadClassBytes'), 0)
      myClass = self\defineClass(name, classBytes, 0, (classBytes.n or (#classBytes)))
      if rawequal(myClass, nil)
        error(require('java.lang.ClassNotFoundException').new('My Class Not Defineable for: ' .. require('allbinary_java').to_string(name) .. '\nwith: ' .. 'loadClassBytes'), 0)
      AbeClassLoader.classes\put(name, myClass)
    else
      logBuffer\add(LogFactory.getInstanceF('Already Loaded: ' .. require('allbinary_java').to_string(name) .. '\nwith: ' .. require('allbinary_java').to_string(loadedWith), self, self.LOAD_CLASS_pAbeClassLoader))
    self\resolveClass(myClass)
    do
      return '__jreturn', myClass
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        logBuffer\logAll()
        self.logUtil\put('Failure loading: ' .. require('allbinary_java').to_string(name) .. '\nwith: ' .. require('allbinary_java').to_string(loadedWith), self, self.LOAD_CLASS_pAbeClassLoader, e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbeClassLoader.loadClass = (...) =>
  count = select('#', ...)
  if count == 1
    return self\loadClass_j1(...)
  if count == 2
    return self\loadClass_j2(...)
  parent = getmetatable(AbeClassLoader).__index
  if parent.loadClass
    return parent.loadClass(self, ...)
  error('No method loadClass takes ' .. count .. ' arguments')
  return
AbeClassLoader.loadClass__jdispatcher = AbeClassLoader.loadClass
AbeClassLoader.loadClassBytesFromFile = (name) =>
  in_ = nil
  cname = StringUtil.getInstance().EMPTY_STRING
  jm_fn_7 = ->
    cname = require('allbinary_java').to_string(AbeClassLoader.PATH) .. require('allbinary_java').to_string(name\replace('.', AbPathData.getInstance().SEPARATORCHAR)) .. require('allbinary_java').to_string(self.ENCRYPTED_EXTENSION_pAbeClassLoader)
    in_ = FileInputStream.new(cname)
    decrypted = self.abCryptUtil_pAbeClassLoader\decrypt(in_, self.key_pAbeClassLoader)
    do
      return '__jreturn', decrypted
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'IOException')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        self.logUtil\put('(Before LogBuffer Output) Failure loading Encrypted: ' .. require('allbinary_java').to_string(name) .. ' File: ' .. require('allbinary_java').to_string(cname), 'AbeClassLoader', 'loadClassBytes', e)
      StreamUtil.getInstance()\close(in_)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      loadedWith = 'loadClassBytes'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        self.logUtil\put('(Before LogBuffer Output) Failed to Loaded Class: ' .. require('allbinary_java').to_string(name) .. ' File: ' .. require('allbinary_java').to_string(cname) .. '\nwith: ' .. require('allbinary_java').to_string(loadedWith), self, 'loadClassBytes', e)
    elseif require('allbinary_java').catches(try_error, 'NoClassDefFoundError')
      try_ok = true
      e = try_error
      loadedWith = 'loadClassBytes'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        self.logUtil\putF('(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ' .. require('allbinary_java').to_string(name) .. ' File: ' .. require('allbinary_java').to_string(cname) .. '\nwith: ' .. require('allbinary_java').to_string(loadedWith), self, 'loadClassBytes')
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AbeClassLoader, 'loadClassBytesFromFile', 1, jm_fn_8, 'ClassOrInterfaceType:String')
AbeClassLoader.oldLoadClass = (name, resolve) =>
  loadedWith = 'findLoadedClass1'
  jm_fn_9 = ->
    myClass = self\findLoadedClass1(name)
    if rawequal(myClass, nil)
      jm_fn_10 = ->
        loadedWith = 'super.loadClass'
        normalClass = java_super(ClassLoader, 'loadClass', 2)(self, name, resolve)
        if not rawequal(normalClass, nil)
          do
            return '__jreturn', normalClass
        return
      try_ok, try_error, try_value = pcall(jm_fn_10)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'ClassNotFoundException')
          try_ok = true
          e = try_error
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADER)
            self.logUtil\putF('Failed Loaded Class: ' .. require('allbinary_java').to_string(name) .. ' with: ' .. require('allbinary_java').to_string(loadedWith), self, self.LOAD_CLASS_pAbeClassLoader)
        elseif require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADER)
            self.logUtil\putF('Failed Loaded Class: ' .. require('allbinary_java').to_string(name) .. ' with: ' .. require('allbinary_java').to_string(loadedWith), self, self.LOAD_CLASS_pAbeClassLoader)
        elseif require('allbinary_java').catches(try_error, 'NoClassDefFoundError')
          try_ok = true
          e = try_error
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADER)
            self.logUtil\putF('Failed Loaded Class: ' .. require('allbinary_java').to_string(name) .. ' with: ' .. require('allbinary_java').to_string(loadedWith), self, self.LOAD_CLASS_pAbeClassLoader)
      if not try_ok
        error(try_error, 0)
      if try_ok and try_error == '__jreturn'
        return try_error, try_value
      loadedWith = 'loadClassBytes'
      classBytes = self\loadClassBytesFromFile(name)
      if rawequal(classBytes, nil)
        error(require('java.lang.ClassNotFoundException').new('Bytes not loaded for: ' .. require('allbinary_java').to_string(name)), 0)
      myClass = self\defineClass(name, classBytes, 0, (classBytes.n or (#classBytes)))
      if rawequal(myClass, nil)
        error(require('java.lang.ClassNotFoundException').new('Class Not Defineable for: ' .. require('allbinary_java').to_string(name)), 0)
      AbeClassLoader.classes\put(name, myClass)
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADER)
        self.logUtil\putF('Already Loaded: ' .. require('allbinary_java').to_string(name) .. ' with: ' .. require('allbinary_java').to_string(loadedWith), self, self.LOAD_CLASS_pAbeClassLoader)
    self\resolveClass(myClass)
    do
      return '__jreturn', myClass
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        self.logUtil\put('Failure loading: ' .. require('allbinary_java').to_string(name), 'AbeClassLoader', self.LOAD_CLASS_pAbeClassLoader, e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'boolean'
  java_overload(AbeClassLoader, 'oldLoadClass', 2, jm_fn_11, 'ClassOrInterfaceType:String,BOOLEAN:')
AbeClassLoader.classes = StdUtil.getInstance()\createHashMap()
AbeClassLoader.PATH = nil
return AbeClassLoader

