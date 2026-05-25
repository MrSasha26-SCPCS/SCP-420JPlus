local GameObject = CS.UnityEngine.GameObject

---@class SCP420J:CS.Akequ.Items
SCP420J = {}

function SCP420J:PlaySound(go)
    local clip = CS.ResourcesManager.GetClip("420J")
    local source = go:AddComponent(typeof(CS.UnityEngine.AudioSource))
    source.clip = clip
    source.volume = 0.7
    source.maxDistance = 0.5
    source.spatialBlend = 2
    source:Play()
end

function SCP420J:GetWorldPrefab()
    return GameObject.Instantiate(CS.ResourcesManager.GetObject("item_w_scp420j"))
end

function SCP420J:OnUse()
    self.main:SendToEveryone("PlaySound", self.main.player.gameObject)
    self.main.player:RemoveItemOnServer(self.main)
    local effects = self.main.player:GetComponent(typeof(CS.EffectManager))
    effects:Add("Rainbow", 16, 5, false, false)          
    self.main.player.maxHealth = self.main.player.maxHealth + 10
    self.main.player:UpdateHealth()
end

function SCP420J:GetName()
    return "SCP-420-J"
end

function SCP420J:GetImage()
    return CS.ResourcesManager.GetSprite("inv_item_scp420j")
end

return SCP420J