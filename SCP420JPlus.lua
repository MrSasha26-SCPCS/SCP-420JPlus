local GameObject = CS.UnityEngine.GameObject

---@class SCP420JPlus:CS.Akequ.Base.Item
SCP420JPlus = {}

function SCP420JPlus:PlaySound(go)
    local clip = CS.ResourcesManager.GetClip("420J")
    local source = go:AddComponent(typeof(CS.UnityEngine.AudioSource))
    source.clip = clip
    source.volume = 0.7
    source.maxDistance = 0.5
    source.spatialBlend = 2
    source:Play()
end

function SCP420JPlus:GetWorldPrefab()
    return GameObject.Instantiate(CS.ResourcesManager.GetObject("item_w_scp420j"))
end

function SCP420JPlus:OnUse()
    self.main:SendToEveryone("PlaySound", self.main.player.gameObject)
    self.main.player:RemoveItemOnServer(self.main)
    local effects = self.main.player:GetComponent(typeof(CS.EffectManager))
    effects:Add("Rainbow", 16, 5, false, false)          
    self.main.player.maxHealth = self.main.player.maxHealth + 10
    self.main.player:UpdateHealth()
end

function SCP420JPlus:GetName()
    return "SCP-420-J"
end

function SCP420JPlus:GetImage()
    return CS.ResourcesManager.GetSprite("inv_item_scp420j")
end

return SCP420JPlus