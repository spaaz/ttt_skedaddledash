ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Skedaddledash"
ENT.Author = "Spaaz"
ENT.Category = "Skedaddledash"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.IconOverride = "vgui/skedaddledash_ent_icon.png"

if SERVER then
    AddCSLuaFile()

    function ENT:Initialize()
        
        self:SetModel("models/items/combine_rifle_ammo01.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
       
        self:SetSolid(SOLID_VPHYSICS)
		self:SetCollisionGroup(COLLISION_GROUP_WEAPON)
        self:SetUseType(SIMPLE_USE)
        self:SetTrigger(true)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
        end
    end

    -- Core function to grant the perk safely
    local function GrantSkedaddledash(ent, ply)
        if not IsValid(ply) or not ply:IsPlayer() or not ply:Alive() then return end

        if ply:GetNWBool("HasSkedaddledash", false) then
            return false
        end

        -- Grant passive ability
        ply:SetNWBool("HasSkedaddledash", true)
        ply:ChatPrint("SKEDADDLEDASH:\nDouble-tap sprint or use your bound key to escape!")

        -- Play pickup sound if enabled
        if GetConVar("ttt_skedaddledash_buy_sound") and GetConVar("ttt_skedaddledash_buy_sound"):GetBool() then
            sound.Play("skedadledash.buy", ent:GetPos(), 80, 100, 1.0)
        end

        ent:Remove()
        return true
    end

    -- 2. Auto-pickup when player walks over the item
    function ENT:StartTouch(other)
        GrantSkedaddledash(self, other)
    end

    -- Manual pickup fallback when player presses E on it
    function ENT:Use(activator, caller)
        if activator:GetNWBool("HasSkedaddledash", false) then
            activator:ChatPrint("[Skedaddledash] You already have this ability!")
            return
        end
        GrantSkedaddledash(self, activator)
    end

elseif CLIENT then
    function ENT:Draw()
        self:DrawModel()
    end
end