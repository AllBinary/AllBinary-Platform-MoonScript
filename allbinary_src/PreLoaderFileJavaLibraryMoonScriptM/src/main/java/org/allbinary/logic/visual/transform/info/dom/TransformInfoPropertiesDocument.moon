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
-- package org.allbinary.logic.visual.transform.info.dom
TransformInfoPropertiesDocument = {}
package.loaded['org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument'] = TransformInfoPropertiesDocument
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentFileHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentFileHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoProperties = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoProperties')
TransformInfoPropertiesFactory = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory')
TransformInfosData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfosData')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
TransformInfoPropertiesDocument.__index = TransformInfoPropertiesDocument
TransformInfoPropertiesDocument.className = 'TransformInfoPropertiesDocument'
TransformInfoPropertiesDocument.javaClassName = 'org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument'
TransformInfoPropertiesDocument._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.document == nil
    self.document = nil
  return
TransformInfoPropertiesDocument._jinit = (self, filePath) ->
  TransformInfoPropertiesDocument._init_fields(self)
  xmlFile = AbFile.createAbFile(filePath)
  self.document = DomDocumentFileHelper.createDocument(xmlFile)
  return self
TransformInfoPropertiesDocument.new = (...) ->
  self = setmetatable({}, TransformInfoPropertiesDocument)
  TransformInfoPropertiesDocument._jinit(self, ...)
  return self
TransformInfoPropertiesDocument.toTransformInfoPropertiesHashMap = =>
  jm_fn_3 = ->
    transformInfoPropertiesHashMap = StdUtil.getInstance()\createHashMap()
    transformInfosNode = self.document\getElementsByTagName(TransformInfosData.getInstance().NAME)\item(0)
    transformInfosChildNodeList = transformInfosNode\getChildNodes()
    transformInfoNodeVector = DomSearchHelper.getAllNodes(TransformInfoData.getInstance().NAME, transformInfosChildNodeList)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Size: ') .. require('allbinary_java').to_string(transformInfoNodeVector\size()), self, 'toTransformInfoPropertiesHashMap()')
    size = transformInfoNodeVector\size()
    node = nil
    transformInfoProperties = nil
    for index = 0, size - 1
      node = transformInfoNodeVector\get(index)
      transformInfoProperties = TransformInfoPropertiesFactory.getInstance()\getInstance(node)
      transformInfoPropertiesHashMap\put(transformInfoProperties\getName(), transformInfoProperties)
    do
      return '__jreturn', transformInfoPropertiesHashMap
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'toTransformInfoPropertiesHashMap()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return TransformInfoPropertiesDocument

