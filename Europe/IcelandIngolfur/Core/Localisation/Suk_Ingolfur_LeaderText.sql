--========================================================================================================================
-- LocalizedText
--========================================================================================================================
INSERT OR REPLACE INTO BaseGameText
		(Tag,					Text)
VALUES
--========================================================================================================================
-- Leader
--========================================================================================================================
		("LOC_LOADING_INFO_LEADER_SUK_INGOLFUR",
		"Venture forth Ingólfur Arnarson, for the world is wide and full of wonder! Distant lands hold great opportunities as well as great hardships, but rest assured that your people's resilience and ingenuity will carry Iceland ever onwards. The Age of Settlement is upon you, and the stories you forge today will live on forever in the Sagas."),
--========================================================================================================================
-- Diplo
--========================================================================================================================
-- First Meet
-------------------------------------
		("LOC_DIPLO_FIRST_MEET_LEADER_SUK_INGOLFUR_ANY",
		"I am Ingólfur Arnarson. On behalf of the Althing, I welcome you to Iceland, and to my humble homestead."),
		("LOC_DIPLO_FIRST_MEET_VISIT_RECIPIENT_LEADER_SUK_INGOLFUR_ANY",
		"We have a little settlement nearby. You should visit! We can't have people saying that we Icelanders aren't hospitable!"),
		("LOC_DIPLO_FIRST_MEET_NEAR_INITIATOR_POSITIVE_LEADER_SUK_INGOLFUR_ANY",
		"Yes! It will be excellent seeing new lands!"),
		("LOC_DIPLO_FIRST_MEET_NO_MANS_INFO_EXCHANGE_LEADER_SUK_INGOLFUR_ANY",
		"Our main settlement doesn't have too much right now. But the hot springs are excellent! That's why we call it Reykjarvík!"),
-------------------------------------
-- Agenda Diplo
-------------------------------------
		("LOC_DIPLO_KUDO_EXIT_LEADER_SUK_INGOLFUR_ANY",
		"Living in the shadow of such majestic wonders gives one a great urge to explore, doesn't it?"),
		("LOC_DIPLO_WARNING_EXIT_LEADER_SUK_INGOLFUR_ANY",
		"Have you no sense of adventure? You have no idea of the wonders the world holds."),
-------------------------------------
-- War and Peace
-------------------------------------
	-- Human Declares War
		("LOC_DIPLO_DECLARE_WAR_FROM_HUMAN_LEADER_SUK_INGOLFUR_ANY",
		"Our men are tough, or they would not have settled here. Do you truly think your warriors can match their mettle?"),
	-- AI Declares War
		("LOC_DIPLO_DECLARE_WAR_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"We fight for glory! The skalds shall sing and write poems of our coming battles!"),
	-- Making Peace
		("LOC_DIPLO_MAKE_PEACE_AI_ACCEPT_DEAL_LEADER_SUK_INGOLFUR_ANY",
		"Well fought. We have both earned this peace."),
		("LOC_DIPLO_MAKE_PEACE_AI_REFUSE_DEAL_LEADER_SUK_INGOLFUR_ANY",
		"That offer is almost offensive."),
		("LOC_DIPLO_MAKE_PEACE_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"We have both proven our bravery. It is time for the bloodshed to end."),
	-- Defeat
		("LOC_DIPLO_DEFEAT_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"And thus my journey comes to an end. At least my story will live on in the sagas."),
-------------------------------------
-- DoF
-------------------------------------
		("LOC_DIPLO_DECLARE_FRIEND_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"The world is harsh. Let us work together as friends"),
	-- AI requested friendship
		("LOC_DIPLO_ACCEPT_DECLARE_FRIEND_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"Good, good."),
		("LOC_DIPLO_REJECT_DECLARE_FRIEND_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"Maybe next time then?"),
	-- On human requests friendship
		("LOC_DIPLO_ACCEPT_DECLARE_FRIEND_FROM_HUMAN_LEADER_SUK_INGOLFUR_ANY",
		"I heartily accept! Let me bring out some mead to celebrate!"),
		("LOC_DIPLO_REJECT_DECLARE_FRIEND_FROM_HUMAN_LEADER_SUK_INGOLFUR_ANY",
		"While I would love to say yes, the Althing thinks it best to wait a little longer."),
-------------------------------------
-- Delegation
-------------------------------------
		("LOC_DIPLO_DELEGATION_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"I've sent you an assortment of Þorramatur. There's Svið, Harðfiskur, and Hákarl! Enjoy!"),
		("LOC_DIPLO_ACCEPT_DELEGATION_FROM_HUMAN_LEADER_SUK_INGOLFUR_ANY",
		"I will welcome them personally into my home."),
		("LOC_DIPLO_REJECT_DELEGATION_FROM_HUMAN_LEADER_SUK_INGOLFUR_ANY",
		"I regret to say that the Althing has decided against it."),
-------------------------------------
-- Denounce
-------------------------------------
		("LOC_DIPLO_DENOUNCE_FROM_HUMAN_LEADER_SUK_INGOLFUR_ANY",
		"You would insult me? I promise you will regret these words."),
		("LOC_DIPLO_DENOUNCE_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"What does it say that even I cannot stand you? (Denounces You)."),
-------------------------------------
-- Alliance
-------------------------------------
		("LOC_DIPLO_MAKE_ALLIANCE_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"The world is vast. Let us work together, that we might explore it together!"),
-------------------------------------
-- Misc Standard Lines
-------------------------------------
		("LOC_DIPLO_GREETING_LEADER_SUK_INGOLFUR_ANY",
		"Hail!"),
		("LOC_DIPLO_REJECT_MAKE_DEAL_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"Unacceptable."),
		("LOC_DIPLO_ACCEPT_MAKE_DEAL_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"The Althing approves! As do I!"),
		("LOC_DIPLO_OPEN_BORDERS_FROM_AI_LEADER_SUK_INGOLFUR_ANY",
		"I seek to learn more about your country. Would you give us leave to enter your lands?"),
		("LOC_DIPLO_ACCEPT_OPEN_BORDERS_FROM_HUMAN_LEADER_SUK_INGOLFUR_ANY",
		"Why not? The wonders of Iceland deserve to be seen."),
		("LOC_DIPLO_REJECT_OPEN_BORDERS_FROM_HUMAN_LEADER_SUK_INGOLFUR_ANY",
		"I'm sorry, but I can't allow this."),
		("LOC_DIPLO_WARNING_TOO_MANY_TROOPS_NEAR_ME_LEADER_SUK_INGOLFUR_ANY",
		"You do realise the only ones intimidated by that army are the sheep, right?"),
--------------------------------------------------------------------
-- Quote and Pedia
--------------------------------------------------------------------
		("LOC_PEDIA_LEADERS_PAGE_SUK_INGOLFUR_QUOTE",
		"Every man is the smith of his own fortune."), -- Hver er sinnar gæfu smiður.
		("LOC_PEDIA_LEADERS_PAGE_SUK_INGOLFUR_TITLE",
		"Ingólfur Arnarson"),
		("LOC_PEDIA_LEADERS_PAGE_SUK_INGOLFUR_SUBTITLE",
		"First Norse Settler of Iceland"),
		("LOC_PEDIA_LEADERS_PAGE_LEADER_SUK_INGOLFUR_CHAPTER_CAPSULE_BODY",
		"Embrace new lands and new challenges with Iceland. Led by Ingólfur, their first settler, you can safely settle ever more distant shores."),
		("LOC_PEDIA_LEADERS_PAGE_LEADER_SUK_INGOLFUR_CHAPTER_DETAILED_BODY",
		"Iceland is the civ for explorers and writers. Send out scouts early to gain Historic Moments (and [ICON_GreatWriter] Great Writer Points), and spot potential spot for further settlements. Natural wonders will be particularly valuable: many of your districts get a major bonus from being adjacent to them! Torfbæir will relieve reliance on fresh water as they can be built anywhere except on desert tiles, and provide a small amount of [ICON_Food] Food and [ICON_Production] to help get your cities up and running. The Lawspeaker, while expensive, provides a further boost, giving you extra Loyalty and Yields where you need it. Under Ingólfur, gaining a foothold on distant lands is easier, with Loyalty and [ICON_GreatWriter] Great Writer Point boosts."),
		("LOC_PEDIA_LEADERS_PAGE_LEADER_SUK_INGOLFUR_CHAPTER_HISTORY_PARA_1",
		"According to Landnámabók (a medieval manuscript detailing the Norse settlement of Iceland), Ingólfur Arnarson is widely ascribed to have been one of the first permanent settlers of Iceland, alongside his wife, Hallveig Fróðadóttir, and his foster brother Hjörleifur Hróðmarsson. A nobleman of Norwegian descent, Ingólfur (his name literally meaning ‘noble wolf’) was forced to leave early medieval Norway during the late part of the 9th century in the wake of a skirmish in which he and his foster brother took part against the sons of a powerful Norse jarl (earl). So it is that after he had murdered two of the Norse jarl’s sons he was forced to give up all of his land possessions to him. Having virtually speaking nothing to stand for in his native land, Ingólfur decided to set sail westward, in a quest for a better life."),
		("LOC_PEDIA_LEADERS_PAGE_LEADER_SUK_INGOLFUR_CHAPTER_HISTORY_PARA_2",
		"At some point throughout the early 870s, he embarked along with his wife, Hjörleifur’s family, some slaves in their service, and anything else valuable that they could pack up. Among these things were a pair of stone pillars he had thrown off board while in the proximity of Iceland. Because he wanted to live in a place directed by divine intervention, these pillars represented the will of the Norse gods. Thereupon, when the pillars reached the shores of Iceland Ingólfur knew he had to settle there. Shortly thereafter, he and his crew spent their first winter on Icelandic soil at the Ingólfshöfði headland which is situated in the southern coast of Iceland. Subsequently, he sent two of his slaves to scout the surroundings in the search for the drifted pillars. They have done so all the way on the south-western coast of Iceland until they saw them in a bay with some hot springs. Thus, in 874, Ingólfur Arnarson is credited for being the founder of Iceland’s capital city, which was originally named, Reykjarvík (or the ‘Smoky Bay’ as it literally translates to in English) by building his new farmstead there. He named the place this way because of the ‘smoke’ (actually steam) which came up from the hot springs in the vicinity of present day Reykjavík."),
		("LOC_PEDIA_LEADERS_PAGE_LEADER_SUK_INGOLFUR_CHAPTER_HISTORY_PARA_3",
		"It must be equally mentioned that Ingólfur was, even for a relatively brief period of time, the legal owner of the south-western part of the island, but since he could not inhabit all of it he had either donated or sold much of his land property to the upcoming waves of Scandinavian colonists who took part in the Norse settlement phase of Iceland. Nowadays, on a small hill called Arnarhóll in the middle of Reykjavík stands a statue erected in the honour of Ingólfur."),
		("LOC_PEDIA_LEADERS_PAGE_LEADER_SUK_INGOLFUR_CHAPTER_HISTORY_PARA_4",
		"Nonetheless, not much is known regarding Ingólfur’s fate after the foundation of Reykjavik. What is for certain though, is that his son Þorsteinn (Torstein) grew up to become a noteworthy chieftain in Viking Age Iceland and is also remembered for his efforts of establishing one of the country’s first assemblies at Kjalarnes, currently a district of the capital city.");
 --========================================================================================================================
--========================================================================================================================