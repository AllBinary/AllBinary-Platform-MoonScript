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
-- package org.allbinary.business.user.address
StreetAddress = {}
package.loaded['org.allbinary.business.user.address.StreetAddress'] = StreetAddress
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
Set = java_lazy('java.util.Set')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
StreetAddressData = java_lazy('org.allbinary.business.user.address.StreetAddressData')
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
StreetAddress.__index = StreetAddress
StreetAddress.className = 'StreetAddress'
StreetAddress.javaClassName = 'org.allbinary.business.user.address.StreetAddress'
StreetAddress._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.id == nil
    self.id = nil
  if self.name_f == nil
    self.name_f = nil
  if self.street == nil
    self.street = nil
  if self.city == nil
    self.city = nil
  if self.state == nil
    self.state = nil
  if self.code == nil
    self.code = nil
  if self.country == nil
    self.country = nil
  self.isDefault_f = false
  return
StreetAddress._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return StreetAddress._new0(self, ...)
  elseif count == 1
    return StreetAddress._new1(self, ...)
  elseif count == 6
    return StreetAddress._new6(self, ...)
  error('No constructor of StreetAddress takes ' .. count .. ' arguments')
  return
StreetAddress.new = (...) ->
  self = setmetatable({}, StreetAddress)
  StreetAddress._jinit(self, ...)
  return self
StreetAddress._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return StreetAddress._new1_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'StreetAddress'))
    return StreetAddress._new1_2(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest'))
    return StreetAddress._new1_3(self, ...)
  return StreetAddress._new1_4(self, ...)
StreetAddress._new0 = (self) ->
  StreetAddress._init_fields(self)
  return self
StreetAddress._new1_1 = (self, node) ->
  StreetAddress._init_fields(self)
  nameNode = DomSearchHelper.getNode(StreetAddressData.NAME, node\getChildNodes())
  self.name_f = DomNodeHelper.getTextNodeValue(nameNode)
  streetNode = DomSearchHelper.getNode(StreetAddressData.STREET, node\getChildNodes())
  self.street = DomNodeHelper.getTextNodeValue(streetNode)
  cityNode = DomSearchHelper.getNode(StreetAddressData.CITY, node\getChildNodes())
  self.city = DomNodeHelper.getTextNodeValue(cityNode)
  stateNode = DomSearchHelper.getNode(StreetAddressData.STATE, node\getChildNodes())
  self.state = DomNodeHelper.getTextNodeValue(stateNode)
  codeNode = DomSearchHelper.getNode(StreetAddressData.CODE, node\getChildNodes())
  self.code = DomNodeHelper.getTextNodeValue(codeNode)
  countryNode = DomSearchHelper.getNode(StreetAddressData.COUNTRY, node\getChildNodes())
  self.country = DomNodeHelper.getTextNodeValue(countryNode)
  self\log()
  return self
StreetAddress._new1_2 = (self, streetAddress) ->
  StreetAddress._init_fields(self)
  self.id = streetAddress\getId()
  self.name_f = streetAddress\getName()
  self.street = streetAddress\getStreet()
  self.city = streetAddress\getCity()
  self.state = streetAddress\getState()
  self.code = streetAddress\getCode()
  self.country = streetAddress\getCountry()
  self.isDefault_f = streetAddress\isDefault()
  self\log()
  return self
StreetAddress._new1_3 = (self, request) ->
  StreetAddress._init_fields(self)
  self\setId(request\getParameter(StreetAddressData.ID))
  self\setName(request\getParameter(StreetAddressData.NAME))
  self\setStreet(request\getParameter(StreetAddressData.STREET))
  self\setCity(request\getParameter(StreetAddressData.CITY))
  self\setState(request\getParameter(StreetAddressData.STATE))
  self\setCode(request\getParameter(StreetAddressData.CODE))
  self\setCountry(request\getParameter(StreetAddressData.COUNTRY))
  self\log()
  return self
StreetAddress._new6 = (self, name, street, city, state, code, country) ->
  StreetAddress._init_fields(self)
  self.name_f = name
  self.street = street
  self.city = city
  self.state = state
  self.code = code
  self.country = country
  self\log()
  return self
StreetAddress._new1_4 = (self, address) ->
  StreetAddress._init_fields(self)
  self.id = address\get(StreetAddressData.ID)
  self.name_f = address\get(StreetAddressData.NAME)
  self.street = address\get(StreetAddressData.STREET)
  self.city = address\get(StreetAddressData.CITY)
  self.state = address\get(StreetAddressData.STATE)
  self.code = address\get(StreetAddressData.CODE)
  self.country = address\get(StreetAddressData.COUNTRY)
  def = address\get(StreetAddressData.DEFAULT)
  if (not rawequal(def, nil)) and rawequal(((def < StreetAddressData.DEFAULT and (-1)) or (def > StreetAddressData.DEFAULT and 1) or 0), 0)
    self.isDefault_f = true
  else
    self.isDefault_f = false
  self\log()
  return self
StreetAddress.log = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
    self.logUtil\putF(require('allbinary_java').to_string('Created Address: \n') .. require('allbinary_java').to_string(self\toHashMap()), self, 'log')
  return
StreetAddress.setId = (id) =>
  self.id = id
  return
StreetAddress.setName = (name) =>
  self.name_f = name
  return
StreetAddress.setStreet = (value) =>
  self.street = value
  return
StreetAddress.setCity = (value) =>
  self.city = value
  return
StreetAddress.setState = (value) =>
  self.state = value
  return
StreetAddress.setCode = (value) =>
  self.code = value
  return
StreetAddress.setCountry = (value) =>
  self.country = value
  return
StreetAddress.getName = =>
  return self.name_f
StreetAddress.getStreet = =>
  return self.street
StreetAddress.getCity = =>
  return self.city
StreetAddress.getState = =>
  return self.state
StreetAddress.getCode = =>
  return self.code
StreetAddress.getCountry = =>
  return self.country
StreetAddress.getId = =>
  return self.id
StreetAddress.isDefault = =>
  return self.isDefault_f
StreetAddress.isEmpty = =>
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  if rawequal(self\getName(), nil) and rawequal(self\getName()\compareTo(EMPTY_STRING), 0) and rawequal(self\getStreet(), nil) and rawequal(self\getStreet()\compareTo(EMPTY_STRING), 0) and rawequal(self\getCity(), nil) and rawequal(self\getCity()\compareTo(EMPTY_STRING), 0) and rawequal(self\getState(), nil) and rawequal(self\getState()\compareTo(EMPTY_STRING), 0) and rawequal(self\getCode(), nil) and rawequal(self\getCode()\compareTo(EMPTY_STRING), 0) and rawequal(self\getCountry(), nil) and rawequal(self\getCountry()\compareTo(EMPTY_STRING), 0)
    return true
  return false
StreetAddress.isValid = =>
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  if rawequal(self\getName(), nil) or rawequal(self\getName()\compareTo(EMPTY_STRING), 0) or rawequal(self\getStreet(), nil) or rawequal(self\getStreet()\compareTo(EMPTY_STRING), 0) or rawequal(self\getCity(), nil) or rawequal(self\getCity()\compareTo(EMPTY_STRING), 0) or rawequal(self\getState(), nil) or rawequal(self\getState()\compareTo(EMPTY_STRING), 0) or rawequal(self\getCode(), nil) or rawequal(self\getCode()\compareTo(EMPTY_STRING), 0) or rawequal(self\getCountry(), nil) or rawequal(self\getCountry()\compareTo(EMPTY_STRING), 0)
    return false
  return true
StreetAddress.validationInfo = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Address Failed To Validate - All fields must contain data.<br></br>')
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self\getName(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid name')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getStreet(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid street')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getCity(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid city')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getState(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid state')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getCode(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid zipcode')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getCountry(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid country')
    stringBuffer\append('<br></br>')
  return tostring(stringBuffer)
StreetAddress.toValidationInfoDoc = =>
  return nil
StreetAddress.toValidationInfoNode = (document) =>
  jm_fn_3 = ->
    node = document\createElement(StreetAddressData.FORM)
    node\appendChild(self\toXmlNode(document))
    do
      return '__jreturn', node
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'toValidationInfoNode', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StreetAddress.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(StreetAddressData.ID, self.id)
  hashMap\put(StreetAddressData.NAME, self.name_f)
  hashMap\put(StreetAddressData.STREET, self.street)
  hashMap\put(StreetAddressData.CITY, self.city)
  hashMap\put(StreetAddressData.STATE, self.state)
  hashMap\put(StreetAddressData.CODE, self.code)
  hashMap\put(StreetAddressData.COUNTRY, self.country)
  return hashMap
StreetAddress.toXmlNode = (document) =>
  stringUtil = StringUtil.getInstance()
  hashMap = self\toHashMap()
  keySet = hashMap\keySet()
  keyArray = keySet\toArray()
  size = (keyArray.n or (#keyArray))
  node = document\createElement(StreetAddressData.ADDRESS)
  for i = 0, size - 1
    name = keyArray[i + 1]
    value = stringUtil\getNonNull(hashMap\get(name))
    node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
  return node
return StreetAddress

