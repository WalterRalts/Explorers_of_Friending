North = {}

function North.Upward()
      --Introduce the "sire" team

      --Story start
      COMMON.RespawnAllies()
      GROUND:Hide("PLAYER")
      GROUND:Hide("Teammate1")
      GROUND:Hide("Teammate1")

      GAME:CutsceneMode(true)
      local kassy = CH("Kassy")
      local quag = CH("Sire Quag")
      local clod = CH("Sire Clod")
      local sprout = CH("Sire Sproutious")
      local skits = CH("Sire Skits")
      local pins = CH("Sire Pins")

      local coro3 = TASK:BranchCoroutine(function()
            GAME:MoveCamera(MRKR("k1").Position.X, 224, 1, false)
            EXPLCOMMON.TeleportToMarker(kassy, "NorthEnter", Dir8.Down)
            end)
      local coro4 = TASK:BranchCoroutine(function()
            GAME:FadeIn(60)
            UI:SetSpeaker(kassy)
            UI:SetSpeakerEmotion("Normal")
            UI:WaitShowDialogue("Everything is falling into place...")
            UI:SetSpeakerEmotion("Happy")
            UI:WaitShowDialogue("The beast will get whatever this is, and I...[pause=40] I'll be free...!")
            end)
      TASK:JoinCoroutines({coro3, coro4})

      EXPLCOMMON.SetCharAndEmotion("none")
      UI:WaitShowDialogue("Hold it right here, criminal scum!")

      local function what()
            EXPLCOMMON.CharRealizeHeavy("Kassy")
      end
      local function huh()
            GROUND:CharAnimateTurnTo(kassy, Dir8.Up, 3)
            GAME:WaitFrames(10)
      end
      local function ohno()
            GROUND:CharAnimateTurnTo(kassy, Dir8.Down, 3)
      end

      UI:SetSpeaker(kassy)
      UI:SetSpeakerEmotion("Surprised")
      UI:WaitShowDialogue("([script=0]...what?![script=1] How did-...? ...[script=2]no way...)", {what, huh, ohno})
      --Epic music for epic Team Sire!

      --Hmm, GTI reference, mhm?
      GAME:MoveCamera(GAME:GetCameraCenter().X, quag.Position.Y, 1, false)
      UI:SetSpeaker(quag)
      UI:SetSpeakerEmotion("Normal")
      UI:WaitShowDialogue("Mhm, you're not allowed to take things that aren't yours, hmm?")

      UI:SetSpeaker(clod)
      UI:SetSpeakerEmotion("Normal")
      UI:WaitShowDialogue("Hmm, that's considered stealing, you know, mhm?")

      UI:SetSpeaker(quag)
      UI:SetSpeakerEmotion("Normal")
      UI:WaitShowDialogue("Mhm, we're gonna have to take it back and arrest you, hmm?")

      UI:SetSpeaker(kassy)
      UI:SetSpeakerEmotion("Stunned")
      UI:WaitShowDialogue("But I have nothing on my person[pause=10], you must have the wrong guy.")

      UI:SetSpeaker(sprout)
      UI:SetSpeakerEmotion("Stunned")
      UI:WaitShowDialogue("And thy tides art changing. It is now highly likely our best interest to stop you right here.")
      COMMON.BossTransition(false)

      SV.tablestats.bluetail_stats = GAME:GetPlayerPartyTable()

      GAME:RemovePlayerTeam(0)
      GAME:RemovePlayerTeam(0)
      GAME:RemovePlayerTeam(0)

      local mon_id = RogueEssence.Dungeon.MonsterID("quagsire", 0, "normal", Gender.Male)

      local p = _DATA.Save.ActiveTeam:CreatePlayer(_DATA.Save.Rand, mon_id, 50, "", 0)
      p.IsFounder = false
      p.IsPartner = true
      p.Nickname = "Sire Quag"

      _DATA.Save.ActiveTeam.Players:Add(p)

      mon_id = RogueEssence.Dungeon.MonsterID("clodsire", 0, "normal", Gender.Male)

      p = _DATA.Save.ActiveTeam:CreatePlayer(_DATA.Save.Rand, mon_id, 50, "", 0)
      p.IsFounder = false
      p.IsPartner = true
      p.Nickname = "Sire Clod"

      _DATA.Save.ActiveTeam.Players:Add(p)

      mon_id = RogueEssence.Dungeon.MonsterID("bellsprout", 0, "normal", Gender.Male)

      p = _DATA.Save.ActiveTeam:CreatePlayer(_DATA.Save.Rand, mon_id, 50, "", 0)
      p.IsFounder = false
      p.IsPartner = true
      p.Nickname = "Sire Sproutious"

      _DATA.Save.ActiveTeam.Players:Add(p)

      mon_id = RogueEssence.Dungeon.MonsterID("surskit", 0, "normal", Gender.Male)

      p = _DATA.Save.ActiveTeam:CreatePlayer(_DATA.Save.Rand, mon_id, 50, "", 0)
      p.IsFounder = false
      p.IsPartner = true
      p.Nickname = "Sire Skits"

      _DATA.Save.ActiveTeam.Players:Add(p)

      mon_id = RogueEssence.Dungeon.MonsterID("pinsir", 0, "normal", Gender.Male)

      p = _DATA.Save.ActiveTeam:CreatePlayer(_DATA.Save.Rand, mon_id, 50, "", 0)
      p.IsFounder = false
      p.IsPartner = true
      p.Nickname = "Sire Pin"

      _DATA.Save.ActiveTeam.Players:Add(p)

      
      GAME:EnterZone("dane_desert", 1, 0, 0)
end

function North.Downward()
      local kassy = CH("Kassy")
      local quag = CH("PLAYER")
      local clod = CH("Teammate1")
      local sprout = CH("Teammate2")
      local skits = CH("Teammate3")
      local pins = CH("Teammate4")

      EXPLCOMMON.TeleportToMarker(kassy, "k1", Direction.Down)
      UI:SetSpeaker(kassy)
      UI:SetSpeakerEmotion("Pain")
      UI:WaitShowDialogue("...no... no...!")

      UI:SetSpeaker(skits)
      UI:SetSpeakerEmotion("Happy")
      UI:WaitShowDialogue("Another victory for the Sire Team!")

      UI:SetSpeaker(quag)
      UI:SetSpeakerEmotion("Happy")
      UI:WaitShowDialogue("Let's get this one away from here then, hmm?")

      --Bro uses a second esxape orb
      GROUND:Hide("Kassy")

      UI:SetSpeaker(skits)
      UI:SetSpeakerEmotion("Surprised")
      UI:WaitShowDialogue("Huh!?")

      UI:SetSpeaker(quag)
      UI:SetSpeakerEmotion("Happy")
      UI:WaitShowDialogue("...looks like they had an Escape Orb, hmm.")

      UI:SetSpeaker(clod)
      UI:SetSpeakerEmotion("Happy")
      UI:WaitShowDialogue("Hmm, very unlucky, but they left the yarn ball here, mhm.")

      UI:SetSpeaker(quag)
      UI:SetSpeakerEmotion("Normal")
      UI:WaitShowDialogue("Mhm, yes yes, we'll tell the local guild.")

      --Up they all go
      GROUND:Hide("quag")
      UI:SetSpeaker(sprout)
      UI:SetSpeakerEmotion("Happy")
      UI:WaitShowDialogue("Mhm, yes yes, we'll tell the local guild.")

      GAME:EnterGroundMap("guild_field", "GuildField", "Start")
end