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
-- package org.allbinary.graphics.j2me.workarea
WorkAreaJPanel = {}
package.loaded['org.allbinary.graphics.j2me.workarea.WorkAreaJPanel'] = WorkAreaJPanel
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
Component = java_lazy('java.awt.Component')
Dimension = java_lazy('java.awt.Dimension')
GridBagLayout = java_lazy('java.awt.GridBagLayout')
EventListener = java_lazy('java.util.EventListener')
HashMap = java_lazy('java.util.HashMap')
LinkedList = java_lazy('java.util.LinkedList')
swing = java_lazy('javax.swing')
MutableTreeNode = java_lazy('javax.swing.tree.MutableTreeNode')
DomHelper = java_lazy('org.allbinary.dom.DomHelper')
StatusFactory = java_lazy('org.allbinary.graphics.j2me.StatusFactory')
CanvasDom = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasDom')
CanvasJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel')
MyCanvasEvent = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent')
MyCanvasEventListener = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener')
MyCanvasEventService = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService')
PropertiesJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel')
ToolJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.tools.ToolJPanel')
LOGGING = java_lazy('org.allbinary.log.LOGGING')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
GridBagConstraints = java_lazy('java.awt.GridBagConstraints')
GridLayout = java_lazy('java.awt.GridLayout')
KeyAdapter = java_lazy('java.awt.event.KeyAdapter')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
JPanel = java_lazy('javax.swing.JPanel')
WorkAreaJPanelInterface = require('org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface')
Runnable = require('java.lang.Runnable')
WorkAreaDom = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaDom')
WorkAreaJTreeJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
WorkAreaJPanel.__index = WorkAreaJPanel
WorkAreaJPanel.className = 'WorkAreaJPanel'
WorkAreaJPanel.javaClassName = 'org.allbinary.graphics.j2me.workarea.WorkAreaJPanel'
setmetatable(WorkAreaJPanel, {__index: JPanel})
WorkAreaJPanel.java_implements = ' WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable '
WorkAreaJPanel.java_interfaces = ->
  return {WorkAreaJPanelInterface, MyCanvasEventListener, EventListener, Runnable}
WorkAreaJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.canvasJPanelList == nil
    self.canvasJPanelList = nil
  if self.canvasHolderJPanel == nil
    self.canvasHolderJPanel = nil
  if self.name_f == nil
    self.name_f = nil
  if self.selectedFrame == nil
    self.selectedFrame = 0
  if self.propertiesJPanel == nil
    self.propertiesJPanel = nil
  if self.workAreaJTreeJPanel == nil
    self.workAreaJTreeJPanel = nil
  self.isPlaying_f = false
  if self.innerJPanel == nil
    self.innerJPanel = nil
  return
WorkAreaJPanel._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 4
    return WorkAreaJPanel._new4(self, ...)
  elseif count == 2
    return WorkAreaJPanel._new2(self, ...)
  error('No constructor of WorkAreaJPanel takes ' .. count .. ' arguments')
  return
WorkAreaJPanel.new = (...) ->
  self = setmetatable({}, WorkAreaJPanel)
  WorkAreaJPanel._jinit(self, ...)
  return self
WorkAreaJPanel._new4 = (self, name, dimension, x, y) ->
  java_super_init(JPanel, self)
  WorkAreaJPanel._init_fields(self)
  jm_fn_3 = ->
    self\initComponents()
    self.name_f = name
    self\initMyComponents(dimension)
    self.workAreaJTreeJPanel = WorkAreaJTreeJPanel.new(self.name_f)
    canvasJPanel = CanvasJPanel.new(self.workAreaJTreeJPanel, self\getSize(), x, y)
    self.canvasJPanelList\add(canvasJPanel)
    self.selectedFrame = 0
    self.propertiesJPanel\set(self.workAreaJTreeJPanel)
    self.canvasHolderJPanel\add(canvasJPanel)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  return self
WorkAreaJPanel._new2 = (self, workAreaDom, dimension) ->
  java_super_init(JPanel, self)
  WorkAreaJPanel._init_fields(self)
  jm_fn_4 = ->
    self\initComponents()
    self.name_f = workAreaDom\getName()
    self\initMyComponents(dimension)
    canvasNodeList = workAreaDom\getCanvasNodes()
    numberOfFrames = canvasNodeList\size()
    for index = 0, numberOfFrames - 1
      node = canvasNodeList\get(index)
      canvasJPanel = CanvasJPanel.new(self.workAreaJTreeJPanel, self\getSize(), CanvasDom.new(node))
      self.canvasJPanelList\add(canvasJPanel)
    self.selectedFrame = 0
    self.canvasHolderJPanel\add(self\getCurrentFrame())
    self.propertiesJPanel\set(self.workAreaJTreeJPanel)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LOGGING.contains(LOGGING.LOADINGERROR)
      self.logUtil\put('Constructor Error', self, 'WorkAreaJPanel', e)
    error(e, 0)
  return self
WorkAreaJPanel.initMyComponents = (dimension) =>
  self.workAreaJTreeJPanel = WorkAreaJTreeJPanel.new(self.name_f)
  self.canvasHolderJPanel = JPanel.new()
  self.canvasHolderJPanel\setSize(dimension)
  self.canvasHolderJPanel\setLayout(GridLayout.new(1, 1))
  self\setSize(dimension)
  self.canvasJPanelList = LinkedList.new()
  gridBagLayout = GridBagLayout.new()
  gridBagConstraints = GridBagConstraints.new()
  self.innerJPanel\setLayout(gridBagLayout)
  gridBagConstraints.gridx = 0
  gridBagConstraints.gridy = 0
  gridBagConstraints.gridwidth = 1
  gridBagConstraints.fill = GridBagConstraints.BOTH
  gridBagConstraints.weightx = .05
  gridBagConstraints.weighty = .05
  toolJPanel = ToolJPanel.new()
  gridBagLayout\setConstraints(toolJPanel, gridBagConstraints)
  self.innerJPanel\add(toolJPanel)
  gridBagConstraints = GridBagConstraints.new()
  gridBagConstraints.gridx = 1
  gridBagConstraints.gridy = 0
  gridBagConstraints.gridwidth = 6
  gridBagConstraints.fill = GridBagConstraints.BOTH
  gridBagConstraints.weightx = 1
  gridBagConstraints.weighty = 1
  gridBagLayout\setConstraints(self.canvasHolderJPanel, gridBagConstraints)
  self.innerJPanel\add(self.canvasHolderJPanel)
  gridBagConstraints = GridBagConstraints.new()
  gridBagConstraints.gridx = 8
  gridBagConstraints.gridy = 0
  gridBagConstraints.gridwidth = GridBagConstraints.REMAINDER
  gridBagConstraints.fill = GridBagConstraints.BOTH
  gridBagConstraints.weightx = .1
  gridBagConstraints.weighty = .1
  self.propertiesJPanel = PropertiesJPanel.new()
  gridBagLayout\setConstraints(self.propertiesJPanel, gridBagConstraints)
  self.innerJPanel\add(self.propertiesJPanel)
  MyCanvasEventService.addListener(self)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Dimension'))
  java_overload(WorkAreaJPanel, 'initMyComponents', 1, jm_fn_5)
WorkAreaJPanel.getCanvasHashMap = =>
  canvasJPanelHashMap = StdUtil.getInstance()\createHashMap()
  size = self.canvasJPanelList\size()
  for index = 0, size - 1
    canvasJPanel = self.canvasJPanelList\get(index)
    canvasJPanelHashMap\put(canvasJPanel\getTreeNode(), index)
  return canvasJPanelHashMap
java_overload(WorkAreaJPanel, 'getCanvasHashMap', 0)
WorkAreaJPanel.play = =>
  self.isPlaying_f = true
  return
java_overload(WorkAreaJPanel, 'play', 0)
WorkAreaJPanel.stop = =>
  self.isPlaying_f = false
  return
java_overload(WorkAreaJPanel, 'stop', 0)
WorkAreaJPanel.isPlaying = =>
  return self.isPlaying_f
java_overload(WorkAreaJPanel, 'isPlaying', 0)
WorkAreaJPanel.getName = =>
  return self.name_f
java_overload(WorkAreaJPanel, 'getName', 0)
WorkAreaJPanel.setName = (value) =>
  self.name_f = value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(WorkAreaJPanel, 'setName', 1, jm_fn_6)
WorkAreaJPanel.disableCanvas = =>
  self.canvasHolderJPanel\removeAll()
  return
java_overload(WorkAreaJPanel, 'disableCanvas', 0)
WorkAreaJPanel.enableCanvas = =>
  self.canvasHolderJPanel\add(self\getCurrentFrame())
  return
java_overload(WorkAreaJPanel, 'enableCanvas', 0)
WorkAreaJPanel.deselect = =>
  java_super(JPanel, 'setVisible', 1)(self, false)
  return
java_overload(WorkAreaJPanel, 'deselect', 0)
WorkAreaJPanel.select_j0 = =>
  java_super(JPanel, 'setVisible', 1)(self, true)
  if rawequal(self.canvasHolderJPanel\getComponentCount(), 1)
    component = self.canvasHolderJPanel\getComponent(0)
    if not rawequal(component, nil)
      component\repaint()
  return
WorkAreaJPanel.changeZoom = (factor) =>
  size = self.canvasJPanelList\size()
  for index = 0, size - 1
    canvasJPanel = self.canvasJPanelList\get(index)
    canvasJPanel\getGrid()\setZoom(canvasJPanel\getGrid()\getZoom() + factor)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WorkAreaJPanel, 'changeZoom', 1, jm_fn_7)
WorkAreaJPanel.getCurrentFrame = =>
  return self.canvasJPanelList\get(self.selectedFrame)
java_overload(WorkAreaJPanel, 'getCurrentFrame', 0)
WorkAreaJPanel.initDuplicate = (newCanvasJPanel) =>
  if not rawequal(newCanvasJPanel, nil)
    self.canvasJPanelList\add(newCanvasJPanel)
    self\select(self.canvasJPanelList\size() - 1)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CanvasJPanel'))
  java_overload(WorkAreaJPanel, 'initDuplicate', 1, jm_fn_8)
WorkAreaJPanel.duplicate_j1_1 = (treeNode) =>
  canvasJPanelHashMap = self\getCanvasHashMap()
  if canvasJPanelHashMap\containsKey(treeNode)
    frameInteger = canvasJPanelHashMap\get(treeNode)
    canvasJPanel = self.canvasJPanelList\get(require('allbinary_java').number_value(frameInteger, 'intValue'))
    self\initDuplicate(canvasJPanel\duplicate())
  return
WorkAreaJPanel.autoRotate = (increments, totalAngle) =>
  incrementAngle = (java_idiv(totalAngle, increments))
  for index = 1, increments - 1
    canvasJPanel = self\getCurrentFrame()
    newCanvasJPanel = canvasJPanel\duplicate()
    newCanvasJPanel\setAngle(incrementAngle * index)
    self\initDuplicate(newCanvasJPanel)
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(WorkAreaJPanel, 'autoRotate', 2, jm_fn_9)
WorkAreaJPanel.explodeAll = =>
  canvasJPanel = self\getCurrentFrame()
  canvasJPanel\explodeAll()
  return
java_overload(WorkAreaJPanel, 'explodeAll', 0)
WorkAreaJPanel.autoExplode_j2 = (numberOfFrames, explodeType) =>
  for index = 1, numberOfFrames - 1
    canvasJPanel = self\getCurrentFrame()
    newCanvasJPanel = canvasJPanel\duplicate()
    newCanvasJPanel\explode(index + 1, explodeType)
    self\initDuplicate(newCanvasJPanel)
  return
WorkAreaJPanel.autoMirror = =>
  canvasJPanel = self\getCurrentFrame()
  newCanvasJPanel = canvasJPanel\duplicate()
  newCanvasJPanel\mirror()
  self\initDuplicate(newCanvasJPanel)
  return
java_overload(WorkAreaJPanel, 'autoMirror', 0)
WorkAreaJPanel.select_j1_1 = (index) =>
  if index < self.canvasJPanelList\size()
    canvasJPanel = self.canvasJPanelList\get(index)
    if not rawequal(canvasJPanel, nil)
      self.canvasHolderJPanel\removeAll()
      self.canvasHolderJPanel\add(canvasJPanel)
      self.selectedFrame = index
      canvasJPanel\changed()
      self.canvasHolderJPanel\repaint()
      canvasJPanel\repaint()
  return
WorkAreaJPanel.select_j1_2 = (treeNode) =>
  canvasJPanelHashMap = self\getCanvasHashMap()
  frameInteger = canvasJPanelHashMap\get(treeNode)
  if not rawequal(frameInteger, nil)
    self\select(require('allbinary_java').number_value(frameInteger, 'intValue'))
  return
WorkAreaJPanel.getDocument = ->
  return WorkAreaJPanel.document
WorkAreaJPanel.toDocument = =>
  WorkAreaJPanel.document = DomHelper.getInstance()\createDocument()
  workAreaNode = WorkAreaJPanel.document\createElement(WorkAreaDom.WORKAREA)
  nameNode = WorkAreaJPanel.document\createElement(WorkAreaDom.NAME)
  nameTextNode = WorkAreaJPanel.document\createTextNode(self.name_f)
  nameNode\appendChild(nameTextNode)
  framesNode = WorkAreaJPanel.document\createElement(WorkAreaDom.FRAMES)
  size = self.canvasJPanelList\size()
  for index = 0, size - 1
    canvasJPanel = self.canvasJPanelList\get(index)
    framesNode\appendChild(canvasJPanel\toDom())
  workAreaNode\appendChild(nameNode)
  workAreaNode\appendChild(framesNode)
  WorkAreaJPanel.document\appendChild(workAreaNode)
  return WorkAreaJPanel.document
java_overload(WorkAreaJPanel, 'toDocument', 0)
WorkAreaJPanel.initComponents = =>
  self.innerJPanel = JPanel.new()
  self\setLayout(GridLayout.new(1, 1))
  jm_fn_10 = ->
    java_outer_self = self
    o = KeyAdapter.new and KeyAdapter.new() or setmetatable({}, {__index: KeyAdapter})
    o.keyTyped = (evt) =>
      (self.innerJPanelKeyTyped and self or java_outer_self)\innerJPanelKeyTyped(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
    java_overload(o, 'keyTyped', 1, jm_fn_11)
    o.keyPressed = (evt) =>
      (self.innerJPanelKeyPressed and self or java_outer_self)\innerJPanelKeyPressed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
    java_overload(o, 'keyPressed', 1, jm_fn_12)
    o.keyReleased = (evt) =>
      (self.innerJPanelKeyReleased and self or java_outer_self)\innerJPanelKeyReleased(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
    java_overload(o, 'keyReleased', 1, jm_fn_13)
    return o
  self.innerJPanel\addKeyListener((jm_fn_10)())
  self\add(self.innerJPanel)
  return
java_overload(WorkAreaJPanel, 'initComponents', 0)
WorkAreaJPanel.innerJPanelKeyReleased = (evt) =>
  StatusFactory.getInstance()\setStatus('Key Pressed1')
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(WorkAreaJPanel, 'innerJPanelKeyReleased', 1, jm_fn_14)
WorkAreaJPanel.innerJPanelKeyPressed = (evt) =>
  StatusFactory.getInstance()\setStatus('Key Pressed2')
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(WorkAreaJPanel, 'innerJPanelKeyPressed', 1, jm_fn_15)
WorkAreaJPanel.innerJPanelKeyTyped = (evt) =>
  StatusFactory.getInstance()\setStatus('Key Pressed3')
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(WorkAreaJPanel, 'innerJPanelKeyTyped', 1, jm_fn_16)
WorkAreaJPanel.keyPressed = (keyEvent) =>
  self\getCurrentFrame()\keyPressed(keyEvent)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(WorkAreaJPanel, 'keyPressed', 1, jm_fn_17)
WorkAreaJPanel.keyReleased = (keyEvent) =>
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(WorkAreaJPanel, 'keyReleased', 1, jm_fn_18)
WorkAreaJPanel.keyTyped = (keyEvent) =>
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(WorkAreaJPanel, 'keyTyped', 1, jm_fn_19)
WorkAreaJPanel.delete = (evt) =>
  canvasJPanelHashMap = self\getCanvasHashMap()
  if canvasJPanelHashMap\containsKey(evt\getTreeNode())
    self.canvasHolderJPanel\removeAll()
    frameInt = canvasJPanelHashMap\get(evt\getTreeNode())
    self.canvasJPanelList\remove(require('allbinary_java').number_value(frameInt, 'intValue'))
    self\select(require('allbinary_java').number_value(frameInt, 'intValue'))
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyCanvasEvent'))
  java_overload(WorkAreaJPanel, 'delete', 1, jm_fn_20)
WorkAreaJPanel.duplicate_j1_2 = (evt) =>
  self\duplicate(evt\getTreeNode())
  return
WorkAreaJPanel.duplicate = (...) =>
  count = select('#', ...)
  if count == 1
    return self\duplicate_j1(...)
  parent = getmetatable(WorkAreaJPanel).__index
  if parent.duplicate
    return parent.duplicate(self, ...)
  error('No method duplicate takes ' .. count .. ' arguments')
  return
WorkAreaJPanel.duplicate__jdispatcher = WorkAreaJPanel.duplicate
WorkAreaJPanel.duplicate_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'MutableTreeNode'))
    return WorkAreaJPanel.duplicate_j1_1(self, ...)
  return WorkAreaJPanel.duplicate_j1_2(self, ...)
WorkAreaJPanel.select_j1_3 = (evt) =>
  self\select(evt\getTreeNode())
  StatusFactory.getInstance()\setStatus('Frame Selected')
  return
WorkAreaJPanel.select = (...) =>
  count = select('#', ...)
  if count == 0
    return self\select_j0(...)
  if count == 1
    return self\select_j1(...)
  parent = getmetatable(WorkAreaJPanel).__index
  if parent.select
    return parent.select(self, ...)
  error('No method select takes ' .. count .. ' arguments')
  return
WorkAreaJPanel.select__jdispatcher = WorkAreaJPanel.select
WorkAreaJPanel.select_j1 = (...) =>
  java_a1 = ...
  if true and math.type(java_a1) == 'integer'
    return WorkAreaJPanel.select_j1_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'MutableTreeNode'))
    return WorkAreaJPanel.select_j1_2(self, ...)
  return WorkAreaJPanel.select_j1_3(self, ...)
WorkAreaJPanel.rotate = (evt) =>
  canvasJPanelHashMap = self\getCanvasHashMap()
  treeNode = evt\getTreeNode()
  frameInt = canvasJPanelHashMap\get(evt\getTreeNode())
  canvasJPanel = self.canvasJPanelList\get(require('allbinary_java').number_value(frameInt, 'intValue'))
  if not rawequal(canvasJPanel, nil)
    canvasJPanel\addAngle(evt\getAngle())
    self\select(require('allbinary_java').number_value(frameInt, 'intValue'))
  StatusFactory.getInstance()\setStatus('Canvas Rotated')
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyCanvasEvent'))
  java_overload(WorkAreaJPanel, 'rotate', 1, jm_fn_21)
WorkAreaJPanel.explode = (evt) =>
  self\explodeAll()
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyCanvasEvent'))
  java_overload(WorkAreaJPanel, 'explode', 1, jm_fn_22)
WorkAreaJPanel.autoExplode_j1 = (evt) =>
  self\autoExplode(10, 0)
  return
WorkAreaJPanel.autoExplode = (...) =>
  count = select('#', ...)
  if count == 2
    return self\autoExplode_j2(...)
  if count == 1
    return self\autoExplode_j1(...)
  parent = getmetatable(WorkAreaJPanel).__index
  if parent.autoExplode
    return parent.autoExplode(self, ...)
  error('No method autoExplode takes ' .. count .. ' arguments')
  return
WorkAreaJPanel.autoExplode__jdispatcher = WorkAreaJPanel.autoExplode
WorkAreaJPanel.center_j0 = =>
  canvasJPanel = self\getCurrentFrame()
  canvasJPanel\center()
  return
WorkAreaJPanel.center_j1 = (evt) =>
  self\center()
  return
WorkAreaJPanel.center = (...) =>
  count = select('#', ...)
  if count == 0
    return self\center_j0(...)
  if count == 1
    return self\center_j1(...)
  parent = getmetatable(WorkAreaJPanel).__index
  if parent.center
    return parent.center(self, ...)
  error('No method center takes ' .. count .. ' arguments')
  return
WorkAreaJPanel.center__jdispatcher = WorkAreaJPanel.center
WorkAreaJPanel.run = =>
  jm_fn_23 = ->
    while true
      if self\isPlaying()
        size = self.canvasJPanelList\size()
        for index = 0, size - 1
          if not (self\isPlaying())
            break
          self\select(index)
          require('java.lang.Thread').sleep(100)
      else
        require('java.lang.Thread').sleep(500)
      require('java.lang.Thread').sleep(250)
    return
  try_ok, try_error, try_value = pcall(jm_fn_23)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
  return
java_overload(WorkAreaJPanel, 'run', 0)
WorkAreaJPanel.document = nil
return WorkAreaJPanel

