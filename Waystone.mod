<?xml version="1.0" encoding="UTF-8"?>
<ModuleFile xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
    <UiMod name="Waystone" version="0.8.5" date="2026-12-31">
        <Author name="Wholdar" />
        <Description text="Type /way to point an arrow at a map location or NPC." />
        <VersionSettings gameVersion="1.4.8" windowsVersion="0.1" savedVariablesVersion="1.0" />
        <Dependencies>
            <Dependency name="EATemplate_DefaultWindowSkin" />
            <Dependency name="LibSlash" forceEnable="true" />
            <Dependency name="LibSurveyor" optional="true" forceEnable="false" />
            <Dependency name="EASystem_TargetInfo" optional="true" forceEnable="false" />
            <Dependency name="EASystem_Tooltips" optional="true" forceEnable="false" />
            <Dependency name="EA_WorldMapWindow" optional="true" forceEnable="false" />
            <Dependency name="EA_ContextMenu" optional="true" forceEnable="false" />
            <Dependency name="EA_ChatWindow" optional="true" forceEnable="false" />
        </Dependencies>
        <Files>
            <File name="Waystone.xml" />
            <File name="Waystone_Panel.xml" />
            <File name="Waystone.lua" />
            <File name="Waystone_Compat.lua" />
            <File name="Waystone_Trail.lua" />
            <File name="Waystone_Flights.lua" />
            <File name="Waystone_Merchants.lua" />
            <File name="Waystone_Services.lua" />
            <File name="Waystone_Routes.lua" />
            <File name="Waystone_Links.lua" />
            <File name="Waystone_Travel.lua" />
            <File name="Waystone_Panel.lua" />
        </Files>
        <SavedVariables>
            <SavedVariable name="Waystone.settings" global="false" />
        </SavedVariables>
        <OnInitialize>
            <CallFunction name="Waystone.OnInitialize" />
        </OnInitialize>
        <OnShutdown>
            <CallFunction name="Waystone.OnShutdown" />
        </OnShutdown>
    </UiMod>
</ModuleFile>
