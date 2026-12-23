--==========================================================================================================================
-- LEADER DIPLO TEXT
--==========================================================================================================================
INSERT OR REPLACE INTO LocalizedText
		(Language, Tag,	Text)
VALUES
--------------------------------------------------------------------
-- Historical Agenda
--------------------------------------------------------------------
		-- Agenda
		("en_US", 
		"LOC_AGENDA_MER_ENTU_NAME",					
		"Entu"),
		("en_US", 
		"LOC_AGENDA_MER_ENTU_DESCRIPTION",					
		"Likes Civilizations that pursue wonders and have high culture and tourism. Dislikes Civilizations with few wonders and low culture and tourism."),
		
		-- Kudos
		("en_US", 
		"LOC_DIPLO_MODIFIER_AGENDA_MER_ENTU_MER_ENNIGALDI_WONDERS_WORKS_TOURISM",					
		"Ennigaldi admires your collection of wonders, great works, and artifacts."),
		("en_US", 
		"LOC_DIPLO_KUDOS_LEADER_MER_ENNIGALDI_REASON_MER_ENNIGALDI_WONDERS_WORKS_TOURISM",
		"(You have wonders, culture, and tourism)"),
		--
		("en_US", 
		"LOC_DIPLO_KUDO_EXIT_LEADER_MER_ENNIGALDI_ANY",
		"The wonders and craft your civilization offers the world is to be admired, and will one day sit in the finest collections: forever preserved."),
		-- Warnings
		("en_US", 
		"LOC_DIPLO_MODIFIER_AGENDA_MER_ENTU_LOW_WONDERS_WORKS_TOURISM",					
		"Ennigaldi sees nothing of interest in your empire."),
		("en_US", 
		"LOC_DIPLO_WARNING_LEADER_MER_ENNIGALDI_REASON_LOW_WONDERS_WORKS_TOURISM",
		"(You have few wonders, and low culture and tourism.)"),
		--
		("en_US", 
		"LOC_DIPLO_WARNING_EXIT_LEADER_MER_ENNIGALDI_ANY",
		"Your civilization shows nothing of worth to the world; all you create is destined to gather dust in a storeroom."),
		

--------------------------------------------------------------------
-- Early Meetings
--------------------------------------------------------------------
		-- First AI Line
		("en_US", 
		"LOC_DIPLO_FIRST_MEET_LEADER_MER_ENNIGALDI_ANY",					
		"I am she who was desired by the moon god, I perform his rites, I am Ennigaldi-Nanna."),
		
		-- AI invitation to visit nearby City
		("en_US", 
		"LOC_DIPLO_FIRST_MEET_VISIT_RECIPIENT_LEADER_MER_ENNIGALDI_ANY",					
		"Come, I have a collection of artifacts you really must see."),
		
		-- AI accepts Human invitation
		("en_US", 
		"LOC_DIPLO_FIRST_MEET_NEAR_INITIATOR_POSITIVE_LEADER_MER_ENNIGALDI_ANY",					
		"I would gladly see what your empire has to offer the world."),
		
		-- AI invitation to exchange Capital Information
		("en_US", 
		"LOC_DIPLO_FIRST_MEET_NO_MANS_INFO_EXCHANGE_LEADER_MER_ENNIGALDI_ANY",					
		"If our culture is great, it will be deserved to be shared and remembered."),
		
		-- AI sends a Delegation
		("en_US", 
		"LOC_DIPLO_DELEGATION_FROM_AI_LEADER_MER_ENNIGALDI_ANY",					
		"I have sent my most diligent priestesses as a delegation, they bring some small items of interest that I dug up myself, and tablets to explain them further."),
		
		-- AI accepts the Player's Delegation
		("en_US", 
		"LOC_DIPLO_ACCEPT_DELEGATION_FROM_HUMAN_LEADER_MER_ENNIGALDI_ANY",					
		"Your delegation may sit in on a rite I must perform tonight, they can take home stories of our culture."),
		
		-- AI rejects the Player's Delegation
		("en_US", 
		"LOC_DIPLO_REJECT_DELEGATION_FROM_HUMAN_LEADER_MER_ENNIGALDI_ANY",					
		"These gifts aren't fit for my collection."),

--------------------------------------------------------------------
-- Open Borders
--------------------------------------------------------------------
		-- AI Proposes Open Borders
		("en_US", 
		"LOC_DIPLO_OPEN_BORDERS_FROM_AI_LEADER_MER_ENNIGALDI_ANY",					
		"Let us discuss free passage."),
		-- AI Accepts Open Borders
		("en_US", 
		"LOC_DIPLO_ACCEPT_OPEN_BORDERS_FROM_HUMAN_LEADER_MER_ENNIGALDI_ANY",					
		"I agree to these terms."),
		-- AI Rejects Open Borders
		("en_US", 
		"LOC_DIPLO_REJECT_OPEN_BORDERS_FROM_HUMAN_LEADER_MER_ENNIGALDI_ANY",					
		"Your eyes are not quite ready for the wonders of my empire."),

--------------------------------------------------------------------
-- Friendship
--------------------------------------------------------------------
		-- AI Proposes Friendship
		("en_US", 
		"LOC_DIPLO_DECLARE_FRIEND_FROM_AI_LEADER_MER_ENNIGALDI_ANY",					
		"A formal declaration of friendship, as witnessed by Nanna."),
		-- AI Accepts Friendship
		("en_US", 
		"LOC_DIPLO_ACCEPT_DECLARE_FRIEND_FROM_HUMAN_LEADER_MER_ENNIGALDI_ANY",					
		"With Nanna as my witness and beloved, I agree."),
		-- AI Rejects Friendship
		("en_US", 
		"LOC_DIPLO_REJECT_DECLARE_FRIEND_FROM_HUMAN_LEADER_MER_ENNIGALDI_ANY",					
		"I am too busy for this frivolity."),

--------------------------------------------------------------------
-- Denounce
--------------------------------------------------------------------
		-- AI Denounced by Human
		("en_US", 
		"LOC_DIPLO_DENOUNCE_FROM_HUMAN_LEADER_MER_ENNIGALDI_ANY",					
		"I know that the history I am building will stand the tests of time, while your words today will be forgotten."),
		-- AI Denounces
		("en_US", 
		"LOC_DIPLO_DENOUNCE_FROM_AI_LEADER_MER_ENNIGALDI_ANY",					
		"Your empire is doomed to the footnotes of history! (Denounces You)"),
		
--------------------------------------------------------------------
-- Trade Agreement with England
--------------------------------------------------------------------
		-- AI Accepts Deal
		("en_US", 
		"LOC_DIPLO_ACCEPT_MAKE_DEAL_FROM_AI_LEADER_MER_ENNIGALDI_ANY",					
		"I agree to these terms."),
		-- AI Rejects Deal
		("en_US", 
		"LOC_DIPLO_REJECT_MAKE_DEAL_FROM_AI_LEADER_MER_ENNIGALDI_ANY",					
		"I can't agree to this."),

--------------------------------------------------------------------
-- Other Diplo
--------------------------------------------------------------------
		-- AI Proposes Alliance
		("en_US", 
		"LOC_DIPLO_MAKE_ALLIANCE_FROM_AI_LEADER_MER_ENNIGALDI_ANY",					
		"My rites have guided me to you, I would propose closer ties - if you would accept."),
		
		-- AI warns player for border troops
		("en_US", 
		"LOC_DIPLO_WARNING_TOO_MANY_TROOPS_NEAR_ME_LEADER_MER_ENNIGALDI_ANY",					
		"Your armies amass on my borders, and I do not approve of unwanted visitors."),

--------------------------------------------------------------------
-- War and Peace
--------------------------------------------------------------------
		-- Human declares war to the AI
		("en_US", 
		"LOC_DIPLO_DECLARE_WAR_FROM_HUMAN_LEADER_MER_ENNIGALDI_ANY",					
		"Nanna protect me."),
		
		-- AI declares war to Human
		("en_US", 
		"LOC_DIPLO_DECLARE_WAR_FROM_AI_LEADER_MER_ENNIGALDI_ANYY",					
		"Nanna, forgive me, I will spill blood in your name. Know it is done for you."),
		
		-- AI accepts peace from Human
		("en_US", 
		"LOC_DIPLO_MAKE_PEACE_AI_ACCEPT_DEAL_LEADER_MER_ENNIGALDI_ANY",					
		"Finally, I can return to curating my collection."),
		-- AI rejects peace from Human
		("en_US", 
		"LOC_DIPLO_MAKE_PEACE_AI_REFUSE_DEAL_LEADER_MER_ENNIGALDI_ANY",	-- this should be Reject_Peace probably?				
		"You would threaten the history of my nation with downfall, I will not let that go easily."),
		-- AI asks for peace
		("en_US", 
		"LOC_DIPLO_MAKE_PEACE_FROM_AI_LEADER_MER_ENNIGALDI_ANY",					
		"Let neither of us be forgotten to history today. Let us make peace."),
		
		-- AI defeats human (hotseat)
		("en_US", 
		"LOC_DIPLO_DEFEAT_FROM_HUMAN_LEADER_MER_ENNIGALDI_ANY",					
		"Please, take care of it all."),
		
		-- AI is defeated
		("en_US", 
		"LOC_DIPLO_DEFEAT_FROM_AI_LEADER_MER_ENNIGALDI_ANY",					
		"I'll reserve a nice pedestal for your bust - the plaque shall tell of your defeat by my hands.");
		