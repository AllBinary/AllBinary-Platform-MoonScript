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
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
ImageTypes = {}
package.loaded['org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes'] = ImageTypes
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
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
InputImageType = java_lazy('org.allbinary.input.media.image.InputImageType')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
ImageActionScriptOutputData = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData')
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
ImageTypes.__index = ImageTypes
ImageTypes.className = 'ImageTypes'
ImageTypes.javaClassName = 'org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes'
ImageTypes._init_fields = =>
  self.vector = BasicArrayListD.new()
  return
ImageTypes._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return ImageTypes._new0(self, ...)
  elseif count == 1
    return ImageTypes._new1(self, ...)
  error('No constructor of ImageTypes takes ' .. count .. ' arguments')
  return
ImageTypes.new = (...) ->
  self = setmetatable({}, ImageTypes)
  ImageTypes._jinit(self, ...)
  return self
ImageTypes._new0 = (self) ->
  ImageTypes._init_fields(self)
  return self
ImageTypes._new1 = (self, node) ->
  ImageTypes._init_fields(self)
  nodeList = node\getChildNodes()
  for index = 0, nodeList\getLength() - 1
    childNode = nodeList\item(index)
    if rawequal(childNode\getNodeName()\compareTo(ImageActionScriptOutputData.TYPE), 0)
      nextImageTypeString = DomNodeHelper.getTextNodeValue(childNode)
      self\getVector()\add(InputImageType.getInstance(nextImageTypeString))
    else
      error(require('java.lang.Exception').new('ImageTypes Unknown Node'), 0)
  return self
ImageTypes.valueOf = (anyType) ->
  imageTypes = ImageTypes.new()
  for index = 0, (anyType.n or (#anyType)) - 1
    imageType = InputImageType.getInstance(anyType[index + 1])
    imageTypes\getVector()\add(imageType)
  return imageTypes
ImageTypes.getVector = =>
  return self.vector
ImageTypes.toXmlNode = (document) =>
  newNode = document\createElement(ImageActionScriptOutputData.TYPES)
  size = self.vector\size()
  for index = 0, size - 1
    imageType = self.vector\get(index)
    newNode\appendChild(ModDomHelper.createTextNode(document, ImageActionScriptOutputData.TYPE, imageType\getName()))
  return newNode
ImageTypes.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('ImageTypes: ')
  size = self.vector\size()
  for index = 0, size - 1
    imageType = self.vector\get(index)
    stringBuffer\append(imageType\getName())
    if index < size - 1
      stringBuffer\append(', ')
  return tostring(stringBuffer)
ImageTypes.__tostring = (self) ->
  return self\toString()
return ImageTypes

