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
-- package org.allbinary.input.automation
InputAutomationJFrame = {}
package.loaded['org.allbinary.input.automation.InputAutomationJFrame'] = InputAutomationJFrame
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
ARunnable = java_lazy('org.allbinary.thread.ARunnable')
URI = java_lazy('java.net.URI')
URL = java_lazy('java.net.URL')
Desktop = java_lazy('java.awt.Desktop')
List = java_lazy('java.util.List')
ImageIcon = java_lazy('javax.swing.ImageIcon')
JDialog = java_lazy('javax.swing.JDialog')
HelpSet = java_lazy('javax.help.HelpSet')
HelpSetEvent = java_lazy('javax.help.event.HelpSetEvent')
HelpSetListener = java_lazy('javax.help.event.HelpSetListener')
InputAutomationBundleActivatorListenerInterface = java_lazy('bundle.input.automation.InputAutomationBundleActivatorListenerInterface')
InputAutomationConfigurationModuleChangeListener = java_lazy('bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener')
InputAutomationRobotChangeListener = java_lazy('bundle.input.automation.robot.InputAutomationRobotChangeListener')
AppUrlGlobals = java_lazy('org.allbinary.globals.AppUrlGlobals')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
BasicTextJDialog = java_lazy('org.allbinary.gui.dialog.BasicTextJDialog')
JListSwingWorker = java_lazy('org.allbinary.gui.swing.workers.JListSwingWorker')
InputAutomationConfiguration = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfiguration')
InputAutomationConfigurationFactory = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory')
InputAutomationConfigurationModuleChangeEvent = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent')
InputAutomationModuleFactoryFactory = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory')
InputAutomationModuleFactoryInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface')
InputAutomationModuleConfiguration = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration')
InputAutomationModuleConfigurations = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations')
DesktopBundle = java_lazy('org.allbinary.input.automation.osgi.DesktopBundle')
InputRobotFactory = java_lazy('org.allbinary.input.automation.robot.InputRobotFactory')
InputAutomationRobotChangeEvent = java_lazy('org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
JavaHelpUtil = java_lazy('org.allbinary.logic.java.help.JavaHelpUtil')
WebappClassLoaderInfo = java_lazy('org.allbinary.logic.system.loader.WebappClassLoaderInfo')
InputAutomationClientInformationFactory = java_lazy('org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
RunnableInterface = java_lazy('org.allbinary.thread.RunnableInterface')
Dimension = java_lazy('java.awt.Dimension')
EventQueue = java_lazy('java.awt.EventQueue')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
FocusAdapter = java_lazy('java.awt.event.FocusAdapter')
FocusEvent = java_lazy('java.awt.event.FocusEvent')
WindowEvent = java_lazy('java.awt.event.WindowEvent')
WindowFocusListener = java_lazy('java.awt.event.WindowFocusListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JCheckBoxMenuItem = java_lazy('javax.swing.JCheckBoxMenuItem')
JFrame = java_lazy('javax.swing.JFrame')
JLabel = java_lazy('javax.swing.JLabel')
JList = java_lazy('javax.swing.JList')
JMenu = java_lazy('javax.swing.JMenu')
JMenuBar = java_lazy('javax.swing.JMenuBar')
JMenuItem = java_lazy('javax.swing.JMenuItem')
JPanel = java_lazy('javax.swing.JPanel')
JScrollPane = java_lazy('javax.swing.JScrollPane')
JTabbedPane = java_lazy('javax.swing.JTabbedPane')
WindowConstants = java_lazy('javax.swing.WindowConstants')
ListSelectionEvent = java_lazy('javax.swing.event.ListSelectionEvent')
ListSelectionListener = java_lazy('javax.swing.event.ListSelectionListener')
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
InputAutomationJFrame.__index = InputAutomationJFrame
InputAutomationJFrame.className = 'InputAutomationJFrame'
InputAutomationJFrame.javaClassName = 'org.allbinary.input.automation.InputAutomationJFrame'
setmetatable(InputAutomationJFrame, {__index: JFrame})
InputAutomationJFrame.java_implements = ' InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener '
InputAutomationJFrame.java_interfaces = ->
  return {InputAutomationConfigurationModuleChangeListener, InputAutomationRobotChangeListener, HelpSetListener}
InputAutomationJFrame._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.inputAutomationModuleConfigurations_pInputAutomationJFrame = InputAutomationModuleConfigurations.new()
  if self.inputAutomationModuleFactory_pInputAutomationJFrame == nil
    self.inputAutomationModuleFactory_pInputAutomationJFrame = nil
  if self.inputAutomationModuleInterface_pInputAutomationJFrame == nil
    self.inputAutomationModuleInterface_pInputAutomationJFrame = nil
  if self.runnableInterface_pInputAutomationJFrame == nil
    self.runnableInterface_pInputAutomationJFrame = nil
  if self.thread_pInputAutomationJFrame == nil
    self.thread_pInputAutomationJFrame = nil
  if self.helpSet_pInputAutomationJFrame == nil
    self.helpSet_pInputAutomationJFrame = nil
  self.uri_pInputAutomationJFrame = URI.new('http://geocities.com/allbinary/')
  if self.aboutJMenuItem_pInputAutomationJFrame == nil
    self.aboutJMenuItem_pInputAutomationJFrame = nil
  if self.automationModuleConfigurationJPanel_pInputAutomationJFrame == nil
    self.automationModuleConfigurationJPanel_pInputAutomationJFrame = nil
  if self.gameRobotJTabbedPane_pInputAutomationJFrame == nil
    self.gameRobotJTabbedPane_pInputAutomationJFrame = nil
  if self.helpJMenuItem_pInputAutomationJFrame == nil
    self.helpJMenuItem_pInputAutomationJFrame = nil
  if self.inputAutomationModuleJList_pInputAutomationJFrame == nil
    self.inputAutomationModuleJList_pInputAutomationJFrame = nil
  if self.inputAutomationModuleJPanel_pInputAutomationJFrame == nil
    self.inputAutomationModuleJPanel_pInputAutomationJFrame = nil
  if self.jScrollPane1_pInputAutomationJFrame == nil
    self.jScrollPane1_pInputAutomationJFrame = nil
  if self.mainJMenuBar_pInputAutomationJFrame == nil
    self.mainJMenuBar_pInputAutomationJFrame = nil
  if self.modulesJMenuItem_pInputAutomationJFrame == nil
    self.modulesJMenuItem_pInputAutomationJFrame = nil
  if self.noModuleSelectedJDialog_pInputAutomationJFrame == nil
    self.noModuleSelectedJDialog_pInputAutomationJFrame = nil
  if self.noModuleSelectedJLabel_pInputAutomationJFrame == nil
    self.noModuleSelectedJLabel_pInputAutomationJFrame = nil
  if self.optionsJMenu_pInputAutomationJFrame == nil
    self.optionsJMenu_pInputAutomationJFrame = nil
  if self.processingJMenu_pInputAutomationJFrame == nil
    self.processingJMenu_pInputAutomationJFrame = nil
  if self.startJMenuItem_pInputAutomationJFrame == nil
    self.startJMenuItem_pInputAutomationJFrame = nil
  if self.stopJMenuItem_pInputAutomationJFrame == nil
    self.stopJMenuItem_pInputAutomationJFrame = nil
  if self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame == nil
    self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame = nil
  if self.subscriptionJMenuItem_pInputAutomationJFrame == nil
    self.subscriptionJMenuItem_pInputAutomationJFrame = nil
  if self.toolsJMenu_pInputAutomationJFrame == nil
    self.toolsJMenu_pInputAutomationJFrame = nil
  if self.updatesJMenuItem_pInputAutomationJFrame == nil
    self.updatesJMenuItem_pInputAutomationJFrame = nil
  return
InputAutomationJFrame._jinit = (self) ->
  java_super_init(JFrame, self)
  InputAutomationJFrame._init_fields(self)
  self\initComponents()
  url = require('java.lang.ClassLoader').classResource(getmetatable(self), '/help/Help.hs', false)
  self.logUtil\putF('URL: ' .. require('allbinary_java').to_string(url), self, self.commonStrings.CONSTRUCTOR)
  self.helpSet_pInputAutomationJFrame = JavaHelpUtil.getInstance()\getHelpSet(url)
  url = require('java.lang.ClassLoader').classResource(getmetatable(self), '/resources/allbinaryicon8bit.jpg', false)
  imageIcon = ImageIcon.new(url)
  self\setIconImage(imageIcon\getImage())
  self\init()
  return self
InputAutomationJFrame.new = (...) ->
  self = setmetatable({}, InputAutomationJFrame)
  InputAutomationJFrame._jinit(self, ...)
  return self
InputAutomationJFrame.helpSetAdded = (helpSetEvent) =>
  self.helpSet_pInputAutomationJFrame\add(helpSetEvent\getHelpSet())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HelpSetEvent'))
  java_overload(InputAutomationJFrame, 'helpSetAdded', 1, jm_fn_4, 'ClassOrInterfaceType:HelpSetEvent')
InputAutomationJFrame.helpSetRemoved = (helpSetEvent) =>
  self.helpSet_pInputAutomationJFrame\remove(helpSetEvent\getHelpSet())
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HelpSetEvent'))
  java_overload(InputAutomationJFrame, 'helpSetRemoved', 1, jm_fn_5, 'ClassOrInterfaceType:HelpSetEvent')
InputAutomationJFrame.init = =>
  inputAutomationConfigurationFactory = InputAutomationConfigurationFactory.getInstance()
  inputAutomationConfigurationFactory\init(InputAutomationClientInformationFactory.getInstance())
  inputAutomationModuleConfigurationList = inputAutomationConfigurationFactory.inputAutomationConfiguration\getInputAutomationModuleConfigurationList()
  if rawequal(inputAutomationModuleConfigurationList, nil)
    nil
  else
    self.inputAutomationModuleConfigurations_pInputAutomationJFrame = InputAutomationModuleConfigurations.new(inputAutomationModuleConfigurationList)
  self.inputAutomationModuleFactory_pInputAutomationJFrame = InputAutomationModuleFactoryFactory.new(self.inputAutomationModuleConfigurations_pInputAutomationJFrame, self)
  (JListSwingWorker.new(self.inputAutomationModuleJList_pInputAutomationJFrame, self.inputAutomationModuleFactory_pInputAutomationJFrame\getListModel()))\execute()
  self.gameRobotJTabbedPane_pInputAutomationJFrame\setEnabledAt(1, false)
  self.gameRobotJTabbedPane_pInputAutomationJFrame\setSelectedIndex(0)
  return
java_overload(InputAutomationJFrame, 'init', 0, nil, '')
InputAutomationJFrame.initComponents = =>
  self.noModuleSelectedJDialog_pInputAutomationJFrame = JDialog.new()
  self.noModuleSelectedJLabel_pInputAutomationJFrame = JLabel.new()
  self.gameRobotJTabbedPane_pInputAutomationJFrame = JTabbedPane.new()
  self.inputAutomationModuleJPanel_pInputAutomationJFrame = JPanel.new()
  self.jScrollPane1_pInputAutomationJFrame = JScrollPane.new()
  self.inputAutomationModuleJList_pInputAutomationJFrame = JList.new()
  self.automationModuleConfigurationJPanel_pInputAutomationJFrame = JPanel.new()
  self.mainJMenuBar_pInputAutomationJFrame = JMenuBar.new()
  self.processingJMenu_pInputAutomationJFrame = JMenu.new()
  self.startJMenuItem_pInputAutomationJFrame = JMenuItem.new()
  self.stopJMenuItem_pInputAutomationJFrame = JMenuItem.new()
  self.optionsJMenu_pInputAutomationJFrame = JMenu.new()
  self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame = JCheckBoxMenuItem.new()
  self.toolsJMenu_pInputAutomationJFrame = JMenu.new()
  self.helpJMenuItem_pInputAutomationJFrame = JMenuItem.new()
  self.updatesJMenuItem_pInputAutomationJFrame = JMenuItem.new()
  self.subscriptionJMenuItem_pInputAutomationJFrame = JMenuItem.new()
  self.modulesJMenuItem_pInputAutomationJFrame = JMenuItem.new()
  self.aboutJMenuItem_pInputAutomationJFrame = JMenuItem.new()
  self.noModuleSelectedJDialog_pInputAutomationJFrame\setMinimumSize(Dimension.new(200, 100))
  self.noModuleSelectedJLabel_pInputAutomationJFrame\setText('Please Select A Module')
  noModuleSelectedJDialogLayout = GroupLayout.new(self.noModuleSelectedJDialog_pInputAutomationJFrame\getContentPane())
  self.noModuleSelectedJDialog_pInputAutomationJFrame\getContentPane()\setLayout(noModuleSelectedJDialogLayout)
  noModuleSelectedJDialogLayout\setHorizontalGroup(noModuleSelectedJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(noModuleSelectedJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.noModuleSelectedJLabel_pInputAutomationJFrame)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  noModuleSelectedJDialogLayout\setVerticalGroup(noModuleSelectedJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.noModuleSelectedJLabel_pInputAutomationJFrame, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 48, require('java.lang.Short').MAX_VALUE))
  self\setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE)
  self\setMinimumSize(Dimension.new(325, 215))
  self\setResizable(false)
  jm_fn_6 = ->
    java_outer_self = self
    o = WindowFocusListener.new and WindowFocusListener.new() or setmetatable({}, {__index: WindowFocusListener})
    o.windowGainedFocus = (evt) =>
      (self.formWindowGainedFocus and self or java_outer_self)\formWindowGainedFocus(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
    java_overload(o, 'windowGainedFocus', 1, jm_fn_7, 'ClassOrInterfaceType:WindowEvent')
    o.windowLostFocus = (evt) =>
      (self.formWindowLostFocus and self or java_outer_self)\formWindowLostFocus(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
    java_overload(o, 'windowLostFocus', 1, jm_fn_8, 'ClassOrInterfaceType:WindowEvent')
    return o
  self\addWindowFocusListener((jm_fn_6)())
  jm_fn_9 = ->
    java_outer_self = self
    o = FocusAdapter.new and FocusAdapter.new() or setmetatable({}, {__index: FocusAdapter})
    o.focusGained = (evt) =>
      (self.formFocusGained and self or java_outer_self)\formFocusGained(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'FocusEvent'))
    java_overload(o, 'focusGained', 1, jm_fn_10, 'ClassOrInterfaceType:FocusEvent')
    o.focusLost = (evt) =>
      (self.formFocusLost and self or java_outer_self)\formFocusLost(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'FocusEvent'))
    java_overload(o, 'focusLost', 1, jm_fn_11, 'ClassOrInterfaceType:FocusEvent')
    return o
  self\addFocusListener((jm_fn_9)())
  self.gameRobotJTabbedPane_pInputAutomationJFrame\setMinimumSize(Dimension.new(320, 200))
  self.inputAutomationModuleJList_pInputAutomationJFrame\setMinimumSize(Dimension.new(200, 0))
  jm_fn_12 = ->
    java_outer_self = self
    o = ListSelectionListener.new and ListSelectionListener.new() or setmetatable({}, {__index: ListSelectionListener})
    o.valueChanged = (evt) =>
      (self.inputAutomationModuleJListValueChanged and self or java_outer_self)\inputAutomationModuleJListValueChanged(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
    java_overload(o, 'valueChanged', 1, jm_fn_13, 'ClassOrInterfaceType:ListSelectionEvent')
    return o
  self.inputAutomationModuleJList_pInputAutomationJFrame\addListSelectionListener((jm_fn_12)())
  self.jScrollPane1_pInputAutomationJFrame\setViewportView(self.inputAutomationModuleJList_pInputAutomationJFrame)
  inputAutomationModuleJPanelLayout = GroupLayout.new(self.inputAutomationModuleJPanel_pInputAutomationJFrame)
  self.inputAutomationModuleJPanel_pInputAutomationJFrame\setLayout(inputAutomationModuleJPanelLayout)
  inputAutomationModuleJPanelLayout\setHorizontalGroup(inputAutomationModuleJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(inputAutomationModuleJPanelLayout\createSequentialGroup()\addComponent(self.jScrollPane1_pInputAutomationJFrame, GroupLayout.PREFERRED_SIZE, 199, GroupLayout.PREFERRED_SIZE)\addContainerGap(367, require('java.lang.Short').MAX_VALUE)))
  inputAutomationModuleJPanelLayout\setVerticalGroup(inputAutomationModuleJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(inputAutomationModuleJPanelLayout\createSequentialGroup()\addComponent(self.jScrollPane1_pInputAutomationJFrame, GroupLayout.PREFERRED_SIZE, 330, GroupLayout.PREFERRED_SIZE)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  self.gameRobotJTabbedPane_pInputAutomationJFrame\addTab('Modules', self.inputAutomationModuleJPanel_pInputAutomationJFrame)
  automationModuleConfigurationJPanelLayout = GroupLayout.new(self.automationModuleConfigurationJPanel_pInputAutomationJFrame)
  self.automationModuleConfigurationJPanel_pInputAutomationJFrame\setLayout(automationModuleConfigurationJPanelLayout)
  automationModuleConfigurationJPanelLayout\setHorizontalGroup(automationModuleConfigurationJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 566, require('java.lang.Short').MAX_VALUE))
  automationModuleConfigurationJPanelLayout\setVerticalGroup(automationModuleConfigurationJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 334, require('java.lang.Short').MAX_VALUE))
  self.gameRobotJTabbedPane_pInputAutomationJFrame\addTab('Configuration', self.automationModuleConfigurationJPanel_pInputAutomationJFrame)
  self.processingJMenu_pInputAutomationJFrame\setText('Processing')
  self.processingJMenu_pInputAutomationJFrame\setToolTipText('Set module processing state')
  self.startJMenuItem_pInputAutomationJFrame\setText(self.commonStrings.START)
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.startJMenuItemActionPerformed and self or java_outer_self)\startJMenuItemActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.startJMenuItem_pInputAutomationJFrame\addActionListener((jm_fn_14)())
  self.processingJMenu_pInputAutomationJFrame\add(self.startJMenuItem_pInputAutomationJFrame)
  self.stopJMenuItem_pInputAutomationJFrame\setText('Stop')
  jm_fn_16 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.stopJMenuItemActionPerformed and self or java_outer_self)\stopJMenuItemActionPerformed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_17, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.stopJMenuItem_pInputAutomationJFrame\addActionListener((jm_fn_16)())
  self.processingJMenu_pInputAutomationJFrame\add(self.stopJMenuItem_pInputAutomationJFrame)
  self.mainJMenuBar_pInputAutomationJFrame\add(self.processingJMenu_pInputAutomationJFrame)
  self.optionsJMenu_pInputAutomationJFrame\setText('Options')
  jm_fn_18 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.optionsJMenuActionPerformed and self or java_outer_self)\optionsJMenuActionPerformed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_19, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.optionsJMenu_pInputAutomationJFrame\addActionListener((jm_fn_18)())
  self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame\setSelected(true)
  self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame\setEnabled(false)
  self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame\setLabel('Stop Module On Focus')
  jm_fn_20 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.stopOnFocusJCheckBoxMenuItemActionPerformed and self or java_outer_self)\stopOnFocusJCheckBoxMenuItemActionPerformed(evt)
      return
    jm_fn_21 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_21, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame\addActionListener((jm_fn_20)())
  self.optionsJMenu_pInputAutomationJFrame\add(self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame)
  self.mainJMenuBar_pInputAutomationJFrame\add(self.optionsJMenu_pInputAutomationJFrame)
  self.toolsJMenu_pInputAutomationJFrame\setText('Help')
  self.helpJMenuItem_pInputAutomationJFrame\setText('Help')
  jm_fn_22 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.helpJMenuItemActionPerformed and self or java_outer_self)\helpJMenuItemActionPerformed(evt)
      return
    jm_fn_23 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_23, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.helpJMenuItem_pInputAutomationJFrame\addActionListener((jm_fn_22)())
  self.toolsJMenu_pInputAutomationJFrame\add(self.helpJMenuItem_pInputAutomationJFrame)
  self.updatesJMenuItem_pInputAutomationJFrame\setText('Updates')
  jm_fn_24 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.updatesJMenuItemActionPerformed and self or java_outer_self)\updatesJMenuItemActionPerformed(evt)
      return
    jm_fn_25 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_25, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.updatesJMenuItem_pInputAutomationJFrame\addActionListener((jm_fn_24)())
  self.toolsJMenu_pInputAutomationJFrame\add(self.updatesJMenuItem_pInputAutomationJFrame)
  self.subscriptionJMenuItem_pInputAutomationJFrame\setText('Subscription')
  jm_fn_26 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.subscriptionJMenuItemActionPerformed and self or java_outer_self)\subscriptionJMenuItemActionPerformed(evt)
      return
    jm_fn_27 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_27, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.subscriptionJMenuItem_pInputAutomationJFrame\addActionListener((jm_fn_26)())
  self.toolsJMenu_pInputAutomationJFrame\add(self.subscriptionJMenuItem_pInputAutomationJFrame)
  self.modulesJMenuItem_pInputAutomationJFrame\setText('Module Manager')
  jm_fn_28 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.modulesJMenuItemActionPerformed and self or java_outer_self)\modulesJMenuItemActionPerformed(evt)
      return
    jm_fn_29 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_29, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.modulesJMenuItem_pInputAutomationJFrame\addActionListener((jm_fn_28)())
  self.toolsJMenu_pInputAutomationJFrame\add(self.modulesJMenuItem_pInputAutomationJFrame)
  self.aboutJMenuItem_pInputAutomationJFrame\setText('About')
  jm_fn_30 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.aboutJMenuItemActionPerformed and self or java_outer_self)\aboutJMenuItemActionPerformed(evt)
      return
    jm_fn_31 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_31, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.aboutJMenuItem_pInputAutomationJFrame\addActionListener((jm_fn_30)())
  self.toolsJMenu_pInputAutomationJFrame\add(self.aboutJMenuItem_pInputAutomationJFrame)
  self.mainJMenuBar_pInputAutomationJFrame\add(self.toolsJMenu_pInputAutomationJFrame)
  self\setJMenuBar(self.mainJMenuBar_pInputAutomationJFrame)
  layout = GroupLayout.new(self\getContentPane())
  self\getContentPane()\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.gameRobotJTabbedPane_pInputAutomationJFrame, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 571, require('java.lang.Short').MAX_VALUE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.gameRobotJTabbedPane_pInputAutomationJFrame, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 359, require('java.lang.Short').MAX_VALUE))
  self\pack()
  return
java_overload(InputAutomationJFrame, 'initComponents', 0, nil, '')
InputAutomationJFrame.subscriptionJMenuItemActionPerformed = (evt) =>
  jm_fn_32 = ->
    Desktop.getDesktop()\browse(self.uri_pInputAutomationJFrame)
    return
  try_ok, try_error, try_value = pcall(jm_fn_32)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'subscriptionJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'subscriptionJMenuItemActionPerformed', 1, jm_fn_33, 'ClassOrInterfaceType:ActionEvent')
InputAutomationJFrame.updatesJMenuItemActionPerformed = (evt) =>
  jm_fn_34 = ->
    Desktop.getDesktop()\browse(self.uri_pInputAutomationJFrame)
    return
  try_ok, try_error, try_value = pcall(jm_fn_34)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'updatesJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'updatesJMenuItemActionPerformed', 1, jm_fn_35, 'ClassOrInterfaceType:ActionEvent')
InputAutomationJFrame.aboutJMenuItemActionPerformed = (evt) =>
  textJDialog = BasicTextJDialog.new('Copyright (c) 2002-2007 AllBinary')
  textJDialog\setVisible(true)
  textJDialog\setLocationRelativeTo(self)
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'aboutJMenuItemActionPerformed', 1, jm_fn_36, 'ClassOrInterfaceType:ActionEvent')
InputAutomationJFrame.modulesJMenuItemActionPerformed = (evt) =>
  jm_fn_37 = ->
    DesktopBundle.new()\start()
    return
  try_ok, try_error, try_value = pcall(jm_fn_37)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'modulesJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'modulesJMenuItemActionPerformed', 1, jm_fn_38, 'ClassOrInterfaceType:ActionEvent')
InputAutomationJFrame.helpJMenuItemActionPerformed = (evt) =>
  JavaHelpUtil.getInstance()\show(self.helpSet_pInputAutomationJFrame)
  return
do
  jm_fn_39 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'helpJMenuItemActionPerformed', 1, jm_fn_39, 'ClassOrInterfaceType:ActionEvent')
InputAutomationJFrame.stopOnFocusJCheckBoxMenuItemActionPerformed = (evt) =>
  return
do
  jm_fn_40 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'stopOnFocusJCheckBoxMenuItemActionPerformed', 1, jm_fn_40, 'ClassOrInterfaceType:ActionEvent')
InputAutomationJFrame.optionsJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_41 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'optionsJMenuActionPerformed', 1, jm_fn_41, 'ClassOrInterfaceType:ActionEvent')
InputAutomationJFrame.formWindowLostFocus = (evt) =>
  self.logUtil\putF('Nothing', self, 'focusLost')
  return
do
  jm_fn_42 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
  java_overload(InputAutomationJFrame, 'formWindowLostFocus', 1, jm_fn_42, 'ClassOrInterfaceType:WindowEvent')
InputAutomationJFrame.formWindowGainedFocus = (evt) =>
  if self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame\isSelected()
    self.logUtil\putF('Stopping', self, 'focusGained')
    if not rawequal(self.runnableInterface_pInputAutomationJFrame, nil)
      self.runnableInterface_pInputAutomationJFrame\setRunning(false)
  return
do
  jm_fn_43 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
  java_overload(InputAutomationJFrame, 'formWindowGainedFocus', 1, jm_fn_43, 'ClassOrInterfaceType:WindowEvent')
InputAutomationJFrame.formFocusLost = (evt) =>
  return
do
  jm_fn_44 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'FocusEvent'))
  java_overload(InputAutomationJFrame, 'formFocusLost', 1, jm_fn_44, 'ClassOrInterfaceType:FocusEvent')
InputAutomationJFrame.formFocusGained = (evt) =>
  return
do
  jm_fn_45 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'FocusEvent'))
  java_overload(InputAutomationJFrame, 'formFocusGained', 1, jm_fn_45, 'ClassOrInterfaceType:FocusEvent')
InputAutomationJFrame.inputAutomationModuleJListValueChanged = (evt) =>
  jm_fn_46 = ->
    gameAutomationRobotModuleNameString = self.inputAutomationModuleJList_pInputAutomationJFrame\getSelectedValue()
    if not rawequal(gameAutomationRobotModuleNameString, nil)
      self.inputAutomationModuleInterface_pInputAutomationJFrame = self.inputAutomationModuleFactory_pInputAutomationJFrame\getInstance(gameAutomationRobotModuleNameString)
      self\getAutomationModuleConfigurationJPanel()\removeAll()
      layout = self\getAutomationModuleConfigurationJPanel()\getLayout()
      layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE)\addComponent(self.inputAutomationModuleInterface_pInputAutomationJFrame\getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
      layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 256, require('java.lang.Short').MAX_VALUE)\addComponent(self.inputAutomationModuleInterface_pInputAutomationJFrame\getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
      self.gameRobotJTabbedPane_pInputAutomationJFrame\setEnabledAt(1, true)
      self.logUtil\putF('Setting Module: ' .. require('allbinary_java').to_string(gameAutomationRobotModuleNameString) .. ' and Configuration JPanel', self, 'gameAutomationRobotModuleJListValueChanged')
    else
      self.logUtil\putF('Module name was null', self, 'gameAutomationRobotModuleJListValueChanged')
      self.gameRobotJTabbedPane_pInputAutomationJFrame\setEnabledAt(1, false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_46)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'gameAutomationRobotModuleJListValueChanged', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_47 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
  java_overload(InputAutomationJFrame, 'inputAutomationModuleJListValueChanged', 1, jm_fn_47, 'ClassOrInterfaceType:ListSelectionEvent')
InputAutomationJFrame.stopJMenuItemActionPerformed = (evt) =>
  if not rawequal(self.runnableInterface_pInputAutomationJFrame, nil)
    self.runnableInterface_pInputAutomationJFrame\setRunning(false)
  else
    self.noModuleSelectedJDialog_pInputAutomationJFrame\setVisible(true)
    self.noModuleSelectedJDialog_pInputAutomationJFrame\setLocationRelativeTo(self)
  return
do
  jm_fn_48 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'stopJMenuItemActionPerformed', 1, jm_fn_48, 'ClassOrInterfaceType:ActionEvent')
InputAutomationJFrame.startJMenuItemActionPerformed = (evt) =>
  jm_fn_49 = ->
    self.logUtil\putF('Starting', self, 'startJMenuItemActionPerformed')
    if not rawequal(self.inputAutomationModuleInterface_pInputAutomationJFrame, nil)
      self.runnableInterface_pInputAutomationJFrame = self.inputAutomationModuleInterface_pInputAutomationJFrame\getInstance()
      if not rawequal(self.runnableInterface_pInputAutomationJFrame, nil)
        self.thread_pInputAutomationJFrame = require('java.lang.Thread').new(self.runnableInterface_pInputAutomationJFrame)
        self.thread_pInputAutomationJFrame\setPriority(require('java.lang.Thread').MIN_PRIORITY + 1)
        self.thread_pInputAutomationJFrame\start()
      else
        self.logUtil\putF('Runnnable was null', self, 'startJMenuItemActionPerformed')
        self.noModuleSelectedJDialog_pInputAutomationJFrame\setVisible(true)
        self.noModuleSelectedJDialog_pInputAutomationJFrame\setLocationRelativeTo(self)
    else
      self.logUtil\putF('InputAutomationModuleInterface was null', self, 'startJMenuItemActionPerformed')
      self.noModuleSelectedJDialog_pInputAutomationJFrame\setVisible(true)
      self.noModuleSelectedJDialog_pInputAutomationJFrame\setLocationRelativeTo(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_49)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'startJMenuItemActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_50 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'startJMenuItemActionPerformed', 1, jm_fn_50, 'ClassOrInterfaceType:ActionEvent')
InputAutomationJFrame.getInstance = ->
  return InputAutomationJFrame.INPUTAUTOMATION_JFRAME
InputAutomationJFrame.destroy = ->
  InputAutomationJFrame.INPUTAUTOMATION_JFRAME\setVisible(false)
  return
InputAutomationJFrame.create = (inputAutomationBundleActivatorListenerInterface) ->
  LogConfigTypeFactory.getInstance()
  appUrlGlobals = AppUrlGlobals.new()
  appUrlGlobals\setWebappPath('G:/mnt/bc/mydev/work_automation/automation/run/')
  URLGLOBALS.init(appUrlGlobals)
  WebappClassLoaderInfo.setLoader(require('java.lang.ClassLoader').getSystemClassLoader())
  jm_fn_51 = ->
    java_outer_self = self
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      logUtil = LogUtil.getInstance()
      commonStrings = CommonStrings.getInstance()
      jm_fn_52 = ->
        logUtil\putF('Running', self, commonStrings.RUN)
        InputAutomationJFrame.INPUTAUTOMATION_JFRAME = InputAutomationJFrame.new()
        InputRobotFactory.getInstance()\addListener(InputAutomationJFrame.getInstance())
        if not rawequal(inputAutomationBundleActivatorListenerInterface, nil)
          inputAutomationBundleActivatorListenerInterface\registerAsService()
          inputAutomationBundleActivatorListenerInterface\useServices()
        InputAutomationJFrame.INPUTAUTOMATION_JFRAME\setVisible(true)
        return
      try_ok, try_error, try_value = pcall(jm_fn_52)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  EventQueue.invokeLater((jm_fn_51)())
  return
InputAutomationJFrame.main = (args) ->
  InputAutomationJFrame.create(nil)
  return
InputAutomationJFrame.getAutomationModuleConfigurationJPanel = =>
  return self.automationModuleConfigurationJPanel_pInputAutomationJFrame
java_overload(InputAutomationJFrame, 'getAutomationModuleConfigurationJPanel', 0, nil, '')
InputAutomationJFrame.setAutomationModuleConfigurationJPanel = (automationModuleConfigurationJPanel) =>
  self.automationModuleConfigurationJPanel_pInputAutomationJFrame = automationModuleConfigurationJPanel
  return
do
  jm_fn_53 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(InputAutomationJFrame, 'setAutomationModuleConfigurationJPanel', 1, jm_fn_53, 'ClassOrInterfaceType:JPanel')
InputAutomationJFrame.onAdd_j1_1 = (inputAutomationRobotChangeEvent) =>
  jm_fn_54 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onAdd')
    InputRobotFactory.getInstance()\add(inputAutomationRobotChangeEvent\getInputAutomationRobotInterfaceWrapper()\getInputRobotInterface())
    return
  try_ok, try_error, try_value = pcall(jm_fn_54)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onAdd', e)
  if not try_ok
    error(try_error, 0)
  return
InputAutomationJFrame.onRemove_j1_1 = (inputAutomationRobotChangeEvent) =>
  jm_fn_55 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onRemove')
    InputRobotFactory.getInstance()\add(inputAutomationRobotChangeEvent\getInputAutomationRobotInterfaceWrapper()\getInputRobotInterface())
    return
  try_ok, try_error, try_value = pcall(jm_fn_55)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onRemove', e)
  if not try_ok
    error(try_error, 0)
  return
InputAutomationJFrame.onAdd_j1_2 = (inputAutomationConfigurationChangeEvent) =>
  jm_fn_56 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onAdd')
    self.inputAutomationModuleConfigurations_pInputAutomationJFrame\add(inputAutomationConfigurationChangeEvent\getInputAutomationModuleConfiguration())
    self\init()
    return
  try_ok, try_error, try_value = pcall(jm_fn_56)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onAdd', e)
  if not try_ok
    error(try_error, 0)
  return
InputAutomationJFrame.onAdd = (...) =>
  count = select('#', ...)
  if count == 1
    return self\onAdd_j1(...)
  parent = getmetatable(InputAutomationJFrame).__index
  if parent.onAdd
    return parent.onAdd(self, ...)
  error('No method onAdd takes ' .. count .. ' arguments')
  return
InputAutomationJFrame.onAdd__jdispatcher = InputAutomationJFrame.onAdd
InputAutomationJFrame.onAdd_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'InputAutomationRobotChangeEvent'))
    return InputAutomationJFrame.onAdd_j1_1(self, ...)
  return InputAutomationJFrame.onAdd_j1_2(self, ...)
InputAutomationJFrame.onRemove_j1_2 = (inputAutomationConfigurationChangeEvent) =>
  jm_fn_57 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onRemove')
    inputAutomationConfiguration = InputAutomationConfigurationFactory.getInstance().inputAutomationConfiguration
    inputAutomationModuleConfigurationList = inputAutomationConfiguration\getInputAutomationModuleConfigurationList()
    if rawequal(inputAutomationModuleConfigurationList, nil)
      logUtil = LogUtil.getInstance()
      commonStrings = CommonStrings.getInstance()
      logUtil\putF('inputAutomationModuleConfigurationList: ' .. require('allbinary_java').to_string(inputAutomationModuleConfigurationList), self, commonStrings.INIT)
      error(require('java.lang.Exception').new(), 0)
    inputAutomationModuleConfigurations = InputAutomationModuleConfigurations.new(inputAutomationConfiguration\getInputAutomationModuleConfigurationList())
    inputAutomationModuleConfigurations\remove(inputAutomationConfigurationChangeEvent\getInputAutomationModuleConfiguration())
    self\init()
    return
  try_ok, try_error, try_value = pcall(jm_fn_57)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onRemove', e)
  if not try_ok
    error(try_error, 0)
  return
InputAutomationJFrame.onRemove = (...) =>
  count = select('#', ...)
  if count == 1
    return self\onRemove_j1(...)
  parent = getmetatable(InputAutomationJFrame).__index
  if parent.onRemove
    return parent.onRemove(self, ...)
  error('No method onRemove takes ' .. count .. ' arguments')
  return
InputAutomationJFrame.onRemove__jdispatcher = InputAutomationJFrame.onRemove
InputAutomationJFrame.onRemove_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'InputAutomationRobotChangeEvent'))
    return InputAutomationJFrame.onRemove_j1_1(self, ...)
  return InputAutomationJFrame.onRemove_j1_2(self, ...)
InputAutomationJFrame.INPUTAUTOMATION_JFRAME = nil
return InputAutomationJFrame

