-- Chat Module - Chat manipulation features
-- This script runs as a ModuleScript

local ChatModule = {}
ChatModule.__index = ChatModule

function ChatModule.new()
	local self = setmetatable({}, ChatModule)
	
	-- Auto Reply
	function self:SetAutoReply(enabled)
		print("[Chat] Auto Reply: " .. tostring(enabled))
	end
	
	-- Auto Message
	function self:SetAutoMessage(message)
		print("[Chat] Auto Message: " .. message)
	end
	
	-- Mute All
	function self:SetMuteAll(enabled)
		print("[Chat] Mute All: " .. tostring(enabled))
	end
	
	-- Auto Join Voice
	function self:SetAutoJoinVoice(enabled)
		print("[Chat] Auto Join Voice: " .. tostring(enabled))
	end
	
	-- Auto Accept Friends
	function self:SetAutoAcceptFriends(enabled)
		print("[Chat] Auto Accept Friends: " .. tostring(enabled))
	end
	
	-- Nickname
	function self:SetNickname(nickname)
		print("[Chat] Set Nickname: " .. nickname)
	end
	
	return self
end

return ChatModule