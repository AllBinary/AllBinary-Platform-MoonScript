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
-- package org.allbinary.logic.visual.transform
BasicTransformer = {}
package.loaded['org.allbinary.logic.visual.transform.BasicTransformer'] = BasicTransformer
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
InputStream = java_lazy('java.io.InputStream')
URIResolver = java_lazy('javax.xml.transform.URIResolver')
BasicUriResolver = java_lazy('org.allbinary.data.tree.dom.BasicUriResolver')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbCrypt = java_lazy('org.allbinary.logic.control.crypt.jcehelper.AbCrypt')
KeySpecFactory = java_lazy('org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
PathUtil = java_lazy('org.allbinary.logic.io.path.PathUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbKeys = java_lazy('org.allbinary.logic.system.security.AbKeys')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoTemplateData = java_lazy('org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbTransformer = require('org.allbinary.logic.visual.transform.AbTransformer')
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
BasicTransformer.__index = BasicTransformer
BasicTransformer.className = 'BasicTransformer'
BasicTransformer.javaClassName = 'org.allbinary.logic.visual.transform.BasicTransformer'
setmetatable(BasicTransformer, {__index: AbTransformer})
BasicTransformer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.streamUtil = StreamUtil.getInstance()
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  return
BasicTransformer._jinit = (self, abeClientInformation, transformInfoInterface) ->
  java_super_init(AbTransformer, self, transformInfoInterface)
  BasicTransformer._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self\setTemplateAsInputStream()
  return self
BasicTransformer.new = (...) ->
  self = setmetatable({}, BasicTransformer)
  BasicTransformer._jinit(self, ...)
  return self
BasicTransformer.setEncryptedTemplateFileAsInputStream = (file) =>
  outputStream = nil
  inputStream = nil
  jm_fn_4 = ->
    outputStream = require('java.io.ByteArrayOutputStream').new()
    inputStream = AbFileInputStream.createFromAbFile(file)
    outputStream = self.streamUtil\get(inputStream, outputStream, java_typed_array('B', java_new_array(0, 16384)))
    abCrypt = AbCrypt.new(KeySpecFactory.DESEDE, AbKeys.getInstance()\getKey(self.abeClientInformation, file\getAbsolutePath()))
    decrypted = abCrypt\decrypt(outputStream\toByteArray())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      jm_fn_5 = (value) ->
        parts = {}
        for index = 1, value.n or (#value)
          parts[index] = string.char(value[index] & 0xFF)
        return table.concat(parts)
      self.logUtil\putF(require('allbinary_java').to_string('Decrypted Template: \n') .. require('allbinary_java').to_string((jm_fn_5)(decrypted)), self, 'setEncryptedTemplateFileAsInputStream(file)')
    self\setInputStream(ByteArrayInputStream.new(decrypted))
    self\setURIResolver(BasicUriResolver.new(TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION))
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Failed to get Encrypted File: ')
      stringBuffer\append(file\getPath())
      stringBuffer\append(' \nName:')
      stringBuffer\append(file\getName())
      self.logUtil\put(tostring(stringBuffer), self, 'setEncryptedTemplateFileAsInputStream()', e)
    error(e, 0)
  do
    self.streamUtil\close(outputStream)
    self.streamUtil\close(inputStream)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbFile'))
  java_overload(BasicTransformer, 'setEncryptedTemplateFileAsInputStream', 1, jm_fn_6)
BasicTransformer.setEncryptedTemplateAsInputStream = =>
  outputStream = nil
  inputStream = nil
  jm_fn_7 = ->
    outputStream = require('java.io.ByteArrayOutputStream').new()
    inputStream = ByteArrayInputStream.new(self\getTransformInfoInterface()\getTemplate()\getBytes())
    outputStream = self.streamUtil\get(inputStream, outputStream, java_typed_array('B', java_new_array(0, 16384)))
    abCrypt = AbCrypt.new(KeySpecFactory.DESEDE, AbKeys.getInstance()\getKey(self.abeClientInformation, self\getTransformInfoInterface()\getName()))
    decrypted = abCrypt\decrypt(outputStream\toByteArray())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      self.logUtil\putF(require('allbinary_java').to_string('Decrypted Template: \n') .. require('allbinary_java').to_string(tostring(decrypted)), self, 'setEncryptedTemplateAsInputStream()')
    self\setInputStream(ByteArrayInputStream.new(decrypted))
    self\setURIResolver(BasicUriResolver.new(TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION))
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      self.logUtil\put(require('allbinary_java').to_string('Failed to set with template: ') .. require('allbinary_java').to_string(self\getTransformInfoInterface()\getTemplateFilePath()), self, 'setEncryptedTemplateFileAsInputStream()', e)
    error(e, 0)
  do
    self.streamUtil\close(outputStream)
    self.streamUtil\close(inputStream)
  return
java_overload(BasicTransformer, 'setEncryptedTemplateAsInputStream', 0)
BasicTransformer.setTemplateAsInputStream = =>
  inputStream = nil
  outputStream = nil
  jm_fn_8 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      self.logUtil\putF(self\getTransformInfoInterface()\log(), self, 'setTemplateAsInputStream()')
    transformInfoTemplateData = TransformInfoTemplateData.getInstance()
    pathUtil = PathUtil.getInstance()
    if not rawequal(self\getTransformInfoInterface()\getTemplateFilePath(), nil)
      extension = pathUtil\getExtensionWithAbPath(self\getTransformInfoInterface()\getTemplateFilePath())
      filePath = pathUtil\getWithoutExtensionWithAbPath(self\getTransformInfoInterface()\getTemplateFilePath())
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
        self.logUtil\putF(self\getTransformInfoInterface()\log(), self, 'setTemplateAsInputStream()')
      if rawequal(((extension < transformInfoTemplateData.UNCRYPTED_EXTENSION and (-1)) or (extension > transformInfoTemplateData.UNCRYPTED_EXTENSION and 1) or 0), 0)
        stringBuffer = StringMaker.new()
        stringBuffer\append(filePath)
        stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
        stringBuffer\append(transformInfoTemplateData.ENCRYPTED_EXTENSION)
        encFile = AbFile.createAbFile(tostring(stringBuffer))
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
          self.logUtil\putF(self\getTransformInfoInterface()\log(), self, 'setTemplateAsInputStream()')
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
          stringBuffer = StringMaker.new()
          stringBuffer\append('Encrypted Template File isFile=')
          stringBuffer\appendboolean(encFile\isFile())
          stringBuffer\append('\nEncTemplateFilePath: ')
          stringBuffer\append(encFile\getPath())
          self.logUtil\putF(tostring(stringBuffer), self, 'setTemplateAsInputStream()')
        if encFile\isFile()
          self\setEncryptedTemplateFileAsInputStream(encFile)
          do
            return '__jreturn'
        else
          file = AbFile.createAbFileFromAbPath(self\getTransformInfoInterface()\getTemplateFilePath())
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
            self.logUtil\putF(self\getTransformInfoInterface()\log(), self, 'setTemplateAsInputStream()')
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
            self.logUtil\putF(require('allbinary_java').to_string('Template File isFile=') .. require('allbinary_java').to_string(file\isFile()), self, 'setTemplateAsInputStream()')
          if file\isFile()
            inputStream = AbFileInputStream.createFromAbFile(file)
            outputStream = require('java.io.ByteArrayOutputStream').new()
            outputStream = self.streamUtil\get(inputStream, outputStream, java_typed_array('B', java_new_array(0, 16384)))
            if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
              self.logUtil\putF(require('allbinary_java').to_string('Template: ') .. require('allbinary_java').to_string(tostring(outputStream)), self, 'getTemplateAsInputStream()')
            self\setInputStream(ByteArrayInputStream.new(outputStream\toByteArray()))
            self\setURIResolver(BasicUriResolver.new(transformInfoTemplateData.UNCRYPTED_EXTENSION))
            do
              return '__jreturn'
      elseif rawequal(((extension < transformInfoTemplateData.ENCRYPTED_EXTENSION and (-1)) or (extension > transformInfoTemplateData.ENCRYPTED_EXTENSION and 1) or 0), 0)
        stringBuffer = StringMaker.new()
        stringBuffer\append(filePath)
        stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
        stringBuffer\append(transformInfoTemplateData.ENCRYPTED_EXTENSION)
        file = AbFile.createAbFile(tostring(stringBuffer))
        if file\isFile()
          self\setEncryptedTemplateFileAsInputStream(file)
      else
        error(require('java.lang.Exception').new(require('allbinary_java').to_string('View Template File Type Is Not Recognized: ') .. require('allbinary_java').to_string(self\getTransformInfoInterface()\getTemplateFilePath())), 0)
    else
      self\setEncryptedTemplateAsInputStream()
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      self.logUtil\put('Failed to get Template Data', self, 'setTemplateAsInputStream()', e)
    error(e, 0)
  do
    self.streamUtil\close(outputStream)
    self.streamUtil\close(inputStream)
  if try_ok and try_error == '__jreturn'
    return try_value
  error(require('java.lang.Exception').new('Error setTemplateAsInputStream()'), 0)
  return
java_overload(BasicTransformer, 'setTemplateAsInputStream', 0)
return BasicTransformer

