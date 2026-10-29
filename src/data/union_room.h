#define UNION_ROOM_DATA __attribute__((section(".rodata.union_room_intro")))

static const u8 sText_EmptyString[] UNION_ROOM_DATA = {0xFF, 0x00, 0x00, 0x00};

ALIGNED(4) static const u8 sText_Colon[] UNION_ROOM_DATA = _(":");

ALIGNED(4) static const u8 sText_ID[] UNION_ROOM_DATA = _("{ID}");

ALIGNED(4) static const u8 sText_PleaseStartOver[] UNION_ROOM_DATA = _(
    "もういちど　さいしょから\n"
    "てつづきを　やりなおして　ください");

ALIGNED(4) static const u8 sText_WirelessSearchCanceled[] UNION_ROOM_DATA = _(
    "ジョイスポットの　けんさくを\n"
    "ちゅうししました"
);

ALIGNED(4) static const u8 sText_AwaitingCommunucation2[] UNION_ROOM_DATA = _(
    "ともだちからの　れんらくを\n"
    "まっています"
);

ALIGNED(4) static const u8 sText_AwaitingCommunication[28] UNION_ROOM_DATA = _(
    "{STR_VAR_1}！\n"
    "ともだちからの　れんらくを　まっています");

static const u8 sText_AwaitingLinkPressStart[] ALIGNED(4) UNION_ROOM_DATA = _(
    "{STR_VAR_1}！　れんらくまち！\n"
    "にんずうが　そろったら　STARTボタン");

static const u8 sJPText_SingleBattle[] ALIGNED(4) UNION_ROOM_DATA = _("シングルバトルを　かいさいする");

static const u8 sJPText_DoubleBattle[] ALIGNED(4) UNION_ROOM_DATA = _("ダブルバトルを　かいさいする");

static const u8 sJPText_MultiBattle[] ALIGNED(4) UNION_ROOM_DATA = _("マルチバトルを　かいさいする");

static const u8 sJPText_TradePokemon[] ALIGNED(4) UNION_ROOM_DATA = _("ポケモンこうかんを　かいさいする");

static const u8 sJPText_Chat[] ALIGNED(4) UNION_ROOM_DATA = _("チャットを　かいさいする");

static const u8 sJPText_DistWonderCard[] ALIGNED(4) UNION_ROOM_DATA = _("ふしぎなカードをくばる");

static const u8 sJPText_DistWonderNews[] ALIGNED(4) UNION_ROOM_DATA = _("ふしぎなニュースをくばる");

static const u8 sJPText_DistMysteryEvent[] ALIGNED(4) UNION_ROOM_DATA = _("ふしぎなできごとを　かいさいする");

static const u8 sJPText_HoldPokemonJump[] ALIGNED(4) UNION_ROOM_DATA = _("なわとびを　かいさいする");

static const u8 sJPText_HoldBerryCrush[] ALIGNED(4) UNION_ROOM_DATA = _("きのみマッシャーを　かいさいする");

static const u8 sJPText_HoldBerryPicking[] ALIGNED(4) UNION_ROOM_DATA = _("きのみどりを　かいさいする");

static const u8 sJPText_HoldSpinTrade[] ALIGNED(4) UNION_ROOM_DATA = _("ぐるぐるこうかんを　かいさいする");

static const u8 sJPText_HoldSpinShop[] ALIGNED(4) UNION_ROOM_DATA = _("ぐるぐるショップを　かいさいする");

static const u8 *const sJPLinkGroupActionTexts[] ALIGNED(4) UNION_ROOM_DATA = {
    sJPText_SingleBattle,
    sJPText_DoubleBattle,
    sJPText_MultiBattle,
    sJPText_TradePokemon,
    sJPText_Chat,
    sJPText_DistWonderCard,
    sJPText_DistWonderNews,
    sJPText_DistWonderCard,
    sJPText_HoldPokemonJump,
    sJPText_HoldBerryCrush,
    sJPText_HoldBerryPicking,
    sJPText_HoldBerryPicking,
    sJPText_HoldSpinTrade,
    sJPText_HoldSpinShop,
};

static const u8 sText_1PlayerNeeded[] ALIGNED(1) UNION_ROOM_DATA = _("あと1にん\nひつよう");

static const u8 sText_2PlayersNeeded[] ALIGNED(1) UNION_ROOM_DATA = _("あと2にん\nひつよう");

static const u8 sText_3PlayersNeeded[] ALIGNED(1) UNION_ROOM_DATA = _("あと3にん\nひつよう");

static const u8 sText_4PlayersNeeded[] ALIGNED(1) UNION_ROOM_DATA = _("あと4にん\nひつよう");

static const u8 sText_2PlayerMode[] ALIGNED(1) UNION_ROOM_DATA = _("2にん\nプレイ");

static const u8 sText_3PlayerMode[] ALIGNED(1) UNION_ROOM_DATA = _("3にん\nプレイ");

static const u8 sText_4PlayerMode[] ALIGNED(1) UNION_ROOM_DATA = _("4にん\nプレイ");

static const u8 sText_5PlayerMode[] ALIGNED(1) UNION_ROOM_DATA = _("5にん\nプレイ");

#undef UNION_ROOM_DATA

#define UNION_ROOM_DATA __attribute__((section(".rodata.union_room_core")))

ALIGNED(4) static const u8 sText_BButtonCancel[] UNION_ROOM_DATA = _(
    "{B_BUTTON}やめる"
);

ALIGNED(4) static const u8 sJPText_SearchingForParticipants[] UNION_ROOM_DATA = _(
    "ため\n"
    "さんかしゃ　ぼしゅうちゅう　です！"
);

ALIGNED(4) static const u8 sText_PlayerContactedYouForXAccept[] UNION_ROOM_DATA = _(
    "{STR_VAR_2}から　れんらくあり！\n"
    "{STR_VAR_1}を　しますか？");

ALIGNED(4) static const u8 sText_PlayerContactedYouShareX[] UNION_ROOM_DATA = _(
    "{STR_VAR_2}から　れんらくあり！\n"
    "{STR_VAR_1}を　くばりますか？");

ALIGNED(4) static const u8 sText_PlayerContactedYouAddToMembers[] UNION_ROOM_DATA = _(
    "{STR_VAR_2}から　れんらくあり！\n"
    "メンバーに　しますか？");

ALIGNED(4) static const u8 sText_AreTheseMembersOK[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}！\n"
    "この　メンバーで　よろしいですか？");

ALIGNED(4) static const u8 sText_CancelModeWithTheseMembers[28] UNION_ROOM_DATA = _(
    "この　メンバーで　{STR_VAR_1}を\n"
    "するのは　やめますか？");

ALIGNED(4) static const u8 sText_AnOKWasSentToPlayer[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}に　OKの\n"
    "へんじを　だしました");

ALIGNED(4) static const u8 sText_OtherTrainerUnavailableNow[] UNION_ROOM_DATA = _(
    "あいての\n"
    "つごうが　わるいみたい⋯\p");

ALIGNED(4) static const u8 sText_CantTransmitTrainerTooFar[] UNION_ROOM_DATA = _(
    "まだ　とおくの　かたとは\n"
    "つうしんは　できません\p");

ALIGNED(4) static const u8 sText_TrainersNotReadyYet[] UNION_ROOM_DATA = _(
    "あいての　じゅんびが\n"
    "できていません\p");

static const u8 *const sCantTransmitToTrainerTexts[] UNION_ROOM_DATA = {
    sText_CantTransmitTrainerTooFar,
    sText_TrainersNotReadyYet,
};

ALIGNED(4) static const u8 sText_ModeWithTheseMembersWillBeCanceled[] UNION_ROOM_DATA = _(
    "この　メンバーで　{STR_VAR_1}を\n"
    "するのは　やめます{PAUSE 60}");

ALIGNED(4) static const u8 sText_MemberNoLongerAvailable[] UNION_ROOM_DATA = _(
    "つごうが　わるくなってしまった\n"
    "メンバーが　います\p");

static const u8 *const sPlayerUnavailableTexts[] UNION_ROOM_DATA = {
    sText_OtherTrainerUnavailableNow,
    sText_MemberNoLongerAvailable,
};

ALIGNED(4) static const u8 sText_TrainerAppearsUnavailable[] UNION_ROOM_DATA = _("つごうが　わるいみたい⋯\p");

ALIGNED(4) static const u8 sText_PlayerSentBackOK[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}から　OKとの\n"
    "へんじが　ありました！");

ALIGNED(4) static const u8 sText_PlayerOKdRegistration[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}から　メンバー　とうろく\n"
    "OKとの　れんらくが　きました！");

ALIGNED(4) static const u8 sText_PlayerRepliedNo[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}から　NGとの\n"
    "へんじが　きてしまいました⋯\p");

ALIGNED(4) static const u8 sText_AwaitingOtherMembers[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}！\n"
    "ほかの　メンバーを　まっています！");

ALIGNED(4) static const u8 sText_QuitBeingMember[] UNION_ROOM_DATA = _("メンバーから　ぬけますか？");

ALIGNED(4) static const u8 sText_StoppedBeingMember[] UNION_ROOM_DATA = _("メンバーから　ぬけました\p");

static const u8 *const sPlayerDisconnectedTexts[] UNION_ROOM_DATA = {
    [RFU_STATUS_OK] = NULL,
    [RFU_STATUS_FATAL_ERROR] = sText_MemberNoLongerAvailable,
    [RFU_STATUS_CONNECTION_ERROR] = sText_TrainerAppearsUnavailable,
    [RFU_STATUS_CHILD_SEND_COMPLETE] = NULL,
    [RFU_STATUS_NEW_CHILD_DETECTED] = NULL,
    [RFU_STATUS_JOIN_GROUP_OK] = NULL,
    [RFU_STATUS_JOIN_GROUP_NO] = sText_PlayerRepliedNo,
    [RFU_STATUS_WAIT_ACK_JOIN_GROUP] = NULL,
    [RFU_STATUS_LEAVE_GROUP_NOTICE] = NULL,
    [RFU_STATUS_LEAVE_GROUP] = sText_StoppedBeingMember,
};

ALIGNED(4) static const u8 sText_WirelessLinkEstablished[] UNION_ROOM_DATA = _(
    "ジョイスポットとの　せつぞくに\n"
    "せいこう　しました！");

ALIGNED(4) static const u8 sText_WirelessLinkDropped[] UNION_ROOM_DATA = _(
    "ジョイスポットから　せつぞくを\n"
    "せつだん　されました⋯");

ALIGNED(4) static const u8 sText_LinkWithFriendDropped[] UNION_ROOM_DATA = _(
    "おともだちとの　つうしんが\n"
    "せつだん　されました⋯");

ALIGNED(4) static const u8 sText_PlayerRepliedNo2[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}から　NGとの\n"
    "へんじが　きてしまいました⋯");

static const u8 *const sLinkDroppedTexts[] UNION_ROOM_DATA = {
    [RFU_STATUS_OK] = NULL,
    [RFU_STATUS_FATAL_ERROR] = sText_LinkWithFriendDropped,
    [RFU_STATUS_CONNECTION_ERROR] = sText_LinkWithFriendDropped,
    [RFU_STATUS_CHILD_SEND_COMPLETE] = NULL,
    [RFU_STATUS_NEW_CHILD_DETECTED] = NULL,
    [RFU_STATUS_JOIN_GROUP_OK] = NULL,
    [RFU_STATUS_JOIN_GROUP_NO] = sText_PlayerRepliedNo2,
    [RFU_STATUS_WAIT_ACK_JOIN_GROUP] = NULL,
    [RFU_STATUS_LEAVE_GROUP_NOTICE] = NULL,
    [RFU_STATUS_LEAVE_GROUP] = NULL,
};

ALIGNED(4) static const u8 sText_DoYouWantXMode[] UNION_ROOM_DATA = _("{STR_VAR_2}を　したいのかい？");

ALIGNED(4) static const u8 sText_DoYouWantXMode2[] UNION_ROOM_DATA = _("{STR_VAR_2}で　いいかしら？");

static const u8 *const sDoYouWantModeTexts[] UNION_ROOM_DATA = {
    sText_DoYouWantXMode,
    sText_DoYouWantXMode2,
};

ALIGNED(4) static const u8 sText_CommunicatingPleaseWait[] UNION_ROOM_DATA = _(
    "はなしかけています⋯\n"
    "しょうしょう　おまちください");

ALIGNED(4) static const u8 sText_AwaitingPlayersResponseAboutTrade[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}からの　こうかんの\n"
    "へんじを　まっています⋯");

ALIGNED(4) static const u8 sText_Communicating[] UNION_ROOM_DATA = _(
    "はなしかけています{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·\n"
    "{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·");

ALIGNED(4) static const u8 sText_CommunicatingWithPlayer[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}に　はなしかけています{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·\n"
    "{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·");

ALIGNED(4) static const u8 sText_PleaseWaitAWhile[] UNION_ROOM_DATA = _(
    "しょうしょうおまちください{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·\n"
    "{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·{PAUSE 15}·");

static const u8 *const sCommunicatingWaitTexts[] UNION_ROOM_DATA = {
    sText_Communicating,
    sText_CommunicatingWithPlayer,
    sText_PleaseWaitAWhile,
};

ALIGNED(4) static const u8 sText_HiDoSomethingMale[] UNION_ROOM_DATA = _(
    "やあ！\n"
    "なにか　するかい？");

ALIGNED(4) static const u8 sText_HiDoSomethingFemale[] UNION_ROOM_DATA = _(
    "こんにちは！\n"
    "なにか　する？");

ALIGNED(4) static const u8 sText_HiDoSomethingAgainMale[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}‘やあ　また　あったね！\n"
    "こんどは　なにをする？");

ALIGNED(4) static const u8 sText_HiDoSomethingAgainFemale[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}‘あ！　{MUS_RG_VS_TRAINER}\n"
    "こんにちは！　また　なにかする？");

static const u8 *const sHiDoSomethingTexts[][GENDER_COUNT] UNION_ROOM_DATA = {
    { sText_HiDoSomethingMale, sText_HiDoSomethingFemale },
    { sText_HiDoSomethingAgainMale, sText_HiDoSomethingAgainFemale },
};

ALIGNED(4) static const u8 sText_DoSomethingMale[] UNION_ROOM_DATA = _("なにか　するかい？");

ALIGNED(4) static const u8 sText_DoSomethingFemale[] UNION_ROOM_DATA = _("なにか　する？");

ALIGNED(4) static const u8 sText_DoSomethingAgainMale[] UNION_ROOM_DATA = _("{STR_VAR_1}‘こんどは　なにをする？");

ALIGNED(4) static const u8 sText_DoSomethingAgainFemale[] UNION_ROOM_DATA = _("{STR_VAR_1}‘また　なにかする？");

static const u8 *const sDoSomethingTexts[] UNION_ROOM_DATA = {
    sText_DoSomethingMale,
    sText_DoSomethingFemale,
    sText_DoSomethingAgainMale,
    sText_DoSomethingAgainMale,
};

ALIGNED(4) static const u8 sText_SomebodyHasContactedYou[] UNION_ROOM_DATA = _(
    "だれかが\n"
    "はなしかけて　きました{PAUSE 60}");

ALIGNED(4) static const u8 sText_PlayerHasContactedYou[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}が\n"
    "はなしかけて　きました{PAUSE 60}");

static const u8 *const sPlayerContactedYouTexts[] UNION_ROOM_DATA = {
    sText_SomebodyHasContactedYou,
    sText_PlayerHasContactedYou,
};

ALIGNED(4) static const u8 sText_AwaitingResponseFromTrainer[] UNION_ROOM_DATA = _(
    "あいての　へんじを\n"
    "まっています");

ALIGNED(4) static const u8 sText_AwaitingResponseFromPlayer[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}の　へんじを\n"
    "まっています");

static const u8 *const sAwaitingResponseTexts[] UNION_ROOM_DATA = {
    sText_AwaitingResponseFromTrainer,
    sText_AwaitingResponseFromPlayer,
};

ALIGNED(4) static const u8 sText_ShowTrainerCard[] UNION_ROOM_DATA = _(
    "あいてが　トレーナーカードを\n"
    "みせて　きました\pこちらも　トレーナーカードを\n"
    "みせますか？");

ALIGNED(4) static const u8 sText_BattleChallenge[] UNION_ROOM_DATA = _(
    "あいてが　たいせんを\n"
    "もうしこんで　きました\pたいせん　しますか？");

ALIGNED(4) static const u8 sText_ChatInvitation[] UNION_ROOM_DATA = _(
    "あいてが　チャット　に\n"
    "さそって　きました\pいっしょに　チャット\n"
    "しますか？");

ALIGNED(4) static const u8 sText_OfferToTradeMon[] UNION_ROOM_DATA = _(
    "とうろく　していた\n"
    "LV{DYNAMIC 0}の　{DYNAMIC 1}　と\pLV{DYNAMIC 2}の　{DYNAMIC 3}　の\n"
    "こうかん　もうしこみが　きています\pこうかん　しますか？");

ALIGNED(4) static const u8 sText_OfferToTradeEgg[] UNION_ROOM_DATA = _(
    "とうろく　していた　タマゴの\n"
    "こうかん　もうしこみが　きています\lこうかん　しますか？");

ALIGNED(4) static const u8 sText_ChatDropped[] UNION_ROOM_DATA = _("かいわが　きれました\p");

ALIGNED(4) static const u8 sText_OfferDeclined1[] UNION_ROOM_DATA = _(
    "もうしこみを\n"
    "ことわり　ました\p");

ALIGNED(4) static const u8 sText_OfferDeclined2[] UNION_ROOM_DATA = _(
    "おさそいを\n"
    "ことわり　ました\p");

ALIGNED(4) static const u8 sText_ChatEnded[] UNION_ROOM_DATA = _("かいわを　きりました\p");

static const u8 *const sInvitationTexts[] UNION_ROOM_DATA = {
    sText_ShowTrainerCard,
    sText_BattleChallenge,
    sText_ChatInvitation,
    sText_OfferToTradeMon,
};

ALIGNED(4) static const u8 sText_JoinChatMale[] UNION_ROOM_DATA = _(
    "お！　いま　おれたち\n"
    "チャットちゅう　なんだ！\lよかったら　いっしょに　はいるかい？");

ALIGNED(4) static const u8 sText_JoinChatFemale[] UNION_ROOM_DATA = _(
    "{B_COPY_VAR_1}‘お！　{MUS_RG_VS_TRAINER}\n"
    "いま　チャットちゅう　なんだ！\lよかったら　いっしょに　はいるかい？");

ALIGNED(4) static const u8 sText_PlayerJoinChatMale[] UNION_ROOM_DATA = _(
    "あ！　いまね　わたしたち\n"
    "チャット　してるんだ\lよかったら　いっしょに　しない？");

ALIGNED(4) static const u8 sText_PlayerJoinChatFemale[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}‘あ！　{MUS_RG_VS_TRAINER}\n"
    "いまね　チャット　してるんだ\lよかったら　いっしょに　しない？");

static const u8 *const sJoinChatTexts[][GENDER_COUNT] UNION_ROOM_DATA = {
    { sText_JoinChatMale, sText_PlayerJoinChatMale },
    { sText_JoinChatFemale, sText_PlayerJoinChatFemale },
};

ALIGNED(4) static const u8 sText_TrainerAppearsBusy[24] UNION_ROOM_DATA = _(
    "⋯⋯\n"
    "いまは　とりこみちゅうの　ようだ\p");

ALIGNED(4) static const u8 sText_WaitForBattleMale[] UNION_ROOM_DATA = _(
    "たいせんだね！\n"
    "よーし　ちょっと　まってて！");

ALIGNED(4) static const u8 sText_WaitForChatMale[] UNION_ROOM_DATA = _(
    "チャットだね！\n"
    "わかった　ちょっと　まってて！");

ALIGNED(4) static const u8 sText_ShowTrainerCardMale[] UNION_ROOM_DATA = _(
    "わかった！　じゃあ　あいさつがわりに\n"
    "トレーナーカードを　みせてあげるよ");

ALIGNED(4) static const u8 sText_WaitForBattleFemale[] UNION_ROOM_DATA = _(
    "たいせんね！\n"
    "よーし　ちょっと　まってて！");

ALIGNED(4) static const u8 sText_WaitForChatFemale[] UNION_ROOM_DATA = _(
    "チャットね！\n"
    "わかったわ　ちょっと　まってて！");

ALIGNED(4) static const u8 sText_ShowTrainerCardFemale[] UNION_ROOM_DATA = _(
    "じゃあ　あいさつの　かわりに\n"
    "トレーナーカードを　みせてあげるね");

static const u8 *const sText_WaitOrShowCardTexts[][4] UNION_ROOM_DATA = {
    { sText_WaitForBattleMale, sText_WaitForChatMale, NULL, sText_ShowTrainerCardMale },
    { sText_WaitForBattleFemale, sText_WaitForChatFemale, NULL, sText_ShowTrainerCardFemale },
};

ALIGNED(4) static const u8 sText_WaitForChatMale2[] UNION_ROOM_DATA = _(
    "チャットだね！\n"
    "わかった　ちょっと　まってて！");

ALIGNED(4) static const u8 sText_DoneWaitingBattleMale[] UNION_ROOM_DATA = _(
    "またせたね！\n"
    "それじゃあ　たいせん　しようか！{PAUSE 60}");

ALIGNED(4) static const u8 sText_DoneWaitingChatMale[] UNION_ROOM_DATA = _(
    "よし！　じゃあ　いっしょに\n"
    "チャット　しようぜ！{PAUSE 60}");

ALIGNED(4) static const u8 sText_DoneWaitingBattleFemale[] UNION_ROOM_DATA = _(
    "おまたせ！\n"
    "それじゃあ　はじめましょう！{PAUSE 60}");

ALIGNED(4) static const u8 sText_DoneWaitingChatFemale[] UNION_ROOM_DATA = _(
    "おまたせ！　じゃあ　いっしょに\n"
    "チャット　しましょう！{PAUSE 60}");

ALIGNED(4) static const u8 sText_TradeWillBeStarted[] UNION_ROOM_DATA = _(
    "こうかんを\n"
    "かいし　します{PAUSE 60}");

ALIGNED(4) static const u8 sText_BattleWillBeStarted[] UNION_ROOM_DATA = _(
    "たいせんを\n"
    "かいし　します！{PAUSE 60}");

ALIGNED(4) static const u8 sText_EnteringChat[] UNION_ROOM_DATA = _(
    "チャットを\n"
    "かいし　します！{PAUSE 60}");

static const u8 *const sStartActivityTexts[][2][3] UNION_ROOM_DATA = {
    {
        { sText_BattleWillBeStarted, sText_EnteringChat, sText_TradeWillBeStarted },
        { sText_BattleWillBeStarted, sText_EnteringChat, sText_TradeWillBeStarted },
    }, {
        { sText_DoneWaitingBattleMale, sText_DoneWaitingChatMale, sText_TradeWillBeStarted },
        { sText_DoneWaitingBattleFemale, sText_DoneWaitingChatFemale, sText_TradeWillBeStarted },
    }
};

ALIGNED(4) static const u8 sText_BattleDeclinedMale[] UNION_ROOM_DATA = _(
    "ごめん！　ちょっと　ポケモンの\n"
    "ちょうしが　わるい　みたいなんだ\lまた　こんど　たいせん　しよう\p");

ALIGNED(4) static const u8 sText_BattleDeclinedFemale[] UNION_ROOM_DATA = _(
    "ごめんなさい！\n"
    "ちょっと　ポケモンの　ちょうしが\lわるい　みたいなの⋯⋯\pまた　こんど\n"
    "たいせん　しようね！\p");

static const u8 *const sBattleDeclinedTexts[] UNION_ROOM_DATA = {
    sText_BattleDeclinedMale,
    sText_BattleDeclinedFemale,
};

ALIGNED(4) static const u8 sText_ShowTrainerCardDeclinedMale[] UNION_ROOM_DATA = _(
    "あれ！？　トレーナーカードが\n"
    "みあたらない　なあ\lごめん！　またこんどね\p");

ALIGNED(4) static const u8 sText_ShowTrainerCardDeclinedFemale[] UNION_ROOM_DATA = _(
    "あれ！？　トレーナーカード\n"
    "どこ　いったかな？⋯⋯\lごめん！　またこんどね\p");

static const u8 *const sShowTrainerCardDeclinedTexts[] UNION_ROOM_DATA = {
    sText_ShowTrainerCardDeclinedMale,
    sText_ShowTrainerCardDeclinedFemale,
};

ALIGNED(4) static const u8 sText_IfYouWantToDoSomethingMale[] UNION_ROOM_DATA = _(
    "なにか　したくなったら\n"
    "また　こえを　かけてくれよ\p");

ALIGNED(4) static const u8 sText_IfYouWantToDoSomethingFemale[] UNION_ROOM_DATA = _(
    "なにか　したくなったら\n"
    "また　こえを　かけてね！\p");

static const u8 *const sIfYouWantToDoSomethingTexts[] UNION_ROOM_DATA = {
    sText_IfYouWantToDoSomethingMale,
    sText_IfYouWantToDoSomethingFemale,
};

ALIGNED(4) static const u8 sText_TrainerBattleBusy[] UNION_ROOM_DATA = _(
    "あ！　ごめん\n"
    "ほかに　ようじが　あるから\lまたこんどね\p");

ALIGNED(4) static const u8 sText_NeedTwoMonsOfLevel30OrLower1[] UNION_ROOM_DATA = _(
    "たいせんを　するためには\n"
    "レベル30より　ひくい　ポケモンが\l2ひき　ひつよう　だよ\p");

ALIGNED(4) static const u8 sText_NeedTwoMonsOfLevel30OrLower2[] UNION_ROOM_DATA = _(
    "たいせんを　するためには\n"
    "レベル30　よりひくい　ポケモンが\l2ひき　ひつようです\p");

ALIGNED(4) static const u8 sText_DeclineChatMale[] UNION_ROOM_DATA = _(
    "そうか\n"
    "また　いつでも　おいでよ！\p");

ALIGNED(4) static const u8 stext_DeclineChatFemale[] UNION_ROOM_DATA = _(
    "そう⋯⋯\n"
    "また　いつでも　きてね！\p");

static const u8 *const sDeclineChatTexts[] UNION_ROOM_DATA = {
    sText_DeclineChatMale,
    stext_DeclineChatFemale,
};

ALIGNED(4) static const u8 sText_ChatDeclinedMale[] UNION_ROOM_DATA = _(
    "あっ　ごめん！\n"
    "やっぱり　いま　つごうがわるいんだ\lまた　こんど　チャット　しような\p");

ALIGNED(4) static const u8 sText_ChatDeclinedFemale[] UNION_ROOM_DATA = _(
    "ごめん！\n"
    "やっぱり　いま　つごうが　わるいの\lまた　こんど　チャット　しようね\p");

static const u8 *const sChatDeclinedTexts[] UNION_ROOM_DATA = {
    sText_ChatDeclinedMale,
    sText_ChatDeclinedFemale,
};

ALIGNED(4) static const u8 sText_YoureToughMale[] UNION_ROOM_DATA = _(
    "おー！\n"
    "なかなか　てごわいな！\p");

ALIGNED(4) static const u8 sText_UsedGoodMoveMale[] UNION_ROOM_DATA = _(
    "ここで　そんな　わざを\n"
    "だして　くるなんて　やるな！\p");

ALIGNED(4) static const u8 sText_BattleSurpriseMale[] UNION_ROOM_DATA = _(
    "さすがだ！\n"
    "そんな　たたかいかたも　あるのか！\p");

ALIGNED(4) static const u8 sText_SwitchedMonsMale[] UNION_ROOM_DATA = _(
    "この　ポケモンを\n"
    "こんな　ばめんで　だしてくるとは！\p");

ALIGNED(4) static const u8 sText_YoureToughFemale[] UNION_ROOM_DATA = _(
    "その　ポケモン\n"
    "すごくよく　そだてられてるね！\p");

ALIGNED(4) static const u8 sText_UsedGoodMoveFemale[] UNION_ROOM_DATA = _(
    "そうよ！\n"
    "そこで　このわざよ！！\p");

ALIGNED(4) static const u8 sText_BattleSurpriseFemale[] UNION_ROOM_DATA = _(
    "すごい！\n"
    "そんな　たたかいかたも　あるのね！\p");

ALIGNED(4) static const u8 sText_SwitchedMonsFemale[] UNION_ROOM_DATA = _(
    "ポケモン　いれかえの　タイミングが\n"
    "ぜつみょうね！\p");

static const u8 *const sBattleReactionTexts[][4] UNION_ROOM_DATA = {
    { sText_YoureToughMale, sText_UsedGoodMoveMale, sText_BattleSurpriseMale, sText_SwitchedMonsMale },
    { sText_YoureToughFemale, sText_UsedGoodMoveFemale, sText_BattleSurpriseFemale, sText_SwitchedMonsFemale },
};

ALIGNED(4) static const u8 sText_LearnedSomethingMale[] UNION_ROOM_DATA = _(
    "なるほど！\n"
    "へー　ふむふむ\p");

ALIGNED(4) static const u8 sText_ThatsFunnyMale[] UNION_ROOM_DATA = _(
    "また　へんなこと　いって\n"
    "あんまり　わらわせるなよ！\p");

ALIGNED(4) static const u8 sText_RandomChatMale1[] UNION_ROOM_DATA = _(
    "へー\n"
    "そんなことが　あったんだ\p");

ALIGNED(4) static const u8 sText_RandomChatMale2[] UNION_ROOM_DATA = _(
    "⋯⋯ふんふん　なに？\n"
    "と　いうことは　こういうことか？\p");

ALIGNED(4) static const u8 sText_LearnedSomethingFemale[] UNION_ROOM_DATA = _(
    "⋯⋯え？\n"
    "そんなこと　しらなかったわ！\p");

ALIGNED(4) static const u8 sText_ThatsFunnyFemale[] UNION_ROOM_DATA = _(
    "あはは！\n"
    "なにそれ！\p");

ALIGNED(4) static const u8 sText_RandomChatFemale1[] UNION_ROOM_DATA = _(
    "あっ　そうそう！\n"
    "そのことよ！\p");

ALIGNED(4) static const u8 sText_RandomChatFemale2[] UNION_ROOM_DATA = _(
    "つまりね⋯⋯\n"
    "うん！　それそれ！\p");

static const u8 *const sChatReactionTexts[][4] UNION_ROOM_DATA = {
    { sText_LearnedSomethingMale, sText_ThatsFunnyMale, sText_RandomChatMale1, sText_RandomChatMale2 },
    { sText_LearnedSomethingFemale, sText_ThatsFunnyFemale, sText_RandomChatFemale1, sText_RandomChatFemale2 },
};

ALIGNED(4) static const u8 sText_ShowedTrainerCardMale1[] UNION_ROOM_DATA = _(
    "いま　あいさつがわりに\n"
    "トレーナーカードを　みせてるんだ\p");

ALIGNED(4) static const u8 sText_ShowedTrainerCardMale2[] UNION_ROOM_DATA = _(
    "これからも\n"
    "よろしく！\p");

ALIGNED(4) static const u8 sText_ShowedTrainerCardFemale1[] UNION_ROOM_DATA = _(
    "いま　あいさつの　かわりに\n"
    "トレーナーカードを　みせあってるの\p");

ALIGNED(4) static const u8 sText_ShowedTrainerCardFemale2[] UNION_ROOM_DATA = _(
    "これからも\n"
    "よろしくね！\p");

static const u8 *const sTrainerCardReactionTexts[][2] UNION_ROOM_DATA = {
    { sText_ShowedTrainerCardMale1, sText_ShowedTrainerCardMale2 },
    { sText_ShowedTrainerCardFemale1, sText_ShowedTrainerCardFemale2 },
};

ALIGNED(4) static const u8 sText_MaleTraded1[] UNION_ROOM_DATA = _(
    "やった！\n"
    "このポケモン　ほしかったんだ！\p");

ALIGNED(4) static const u8 sText_MaleTraded2[] UNION_ROOM_DATA = _(
    "さがしてた　ポケモンを\n"
    "やっと　こうかんして　もらったよ\p\n"
    "");

ALIGNED(4) static const u8 sText_FemaleTraded1[] UNION_ROOM_DATA = _(
    "いまね　ポケモンの\n"
    "こうかんを　してるの！\p");

ALIGNED(4) static const u8 sText_FemaleTraded2[] UNION_ROOM_DATA = _(
    "ほしい　ポケモンが\n"
    "やっと　こうかんして　もらえたわ！\p");

static const u8 *const sTradeReactionTexts[][4] UNION_ROOM_DATA = {
    { sText_MaleTraded1, sText_MaleTraded2, NULL, NULL },
    { sText_FemaleTraded1, sText_FemaleTraded2, NULL, NULL },
};

ALIGNED(4) static const u8 sText_XCheckedTradingBoard[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}は\n"
    "こうかんけいじばんを　みた！\p");

ALIGNED(4) static const u8 sText_RegisterMonAtTradingBoard[] UNION_ROOM_DATA = _(
    "いらっしゃいませ\n"
    "ここでは　こうかんけいじばん　に\pごじぶんの　ポケモンを　とうろく\n"
    "することが　できます\pとうろく　しますか？");

ALIGNED(4) static const u8 sText_TradingBoardInfo[] UNION_ROOM_DATA = _(
    "この　こうかんけいじばん　に\n"
    "ポケモンを　とうろく　しておくと\p"
    "けいじばんを　みた　トレーナーが\n"
    "その　とうろくされた　ポケモンと\p"
    "てもちの　ポケモンを\n"
    "こうかん　することが　できます\p"
    "ぜひポケモンを　とうろくして\n"
    "いろいろな　トレーナー　との\l"
    "こうかんを　たのしんで　ください\p"
    "とうろく　しますか？"
);

ALIGNED(4) static const u8 sText_ThankYouForRegistering[] UNION_ROOM_DATA = _(
    "こうかんけいじばん　の　とうろくが\n"
    "かんりょう　しました\p"
    "ごりよう　ありがとう\n"
    "ございました！\p"
);

ALIGNED(4) static const u8 sText_NobodyHasRegistered[] UNION_ROOM_DATA = _(
    "けいじばんに　だれも　ポケモンを\n"
    "とうろく　していません\p"
    "\n"
);

ALIGNED(4) static const u8 sText_ChooseRequestedMonType[] UNION_ROOM_DATA = _(
    "ほしい　ポケモンの　タイプを\n"
    "えらんで　ください\n"
    "");

ALIGNED(4) static const u8 sText_WhichMonWillYouOffer[] UNION_ROOM_DATA = _(
    "こうかんに　だす　ポケモンを\n"
    "てもちから　えらんで　ください\p");

ALIGNED(4) static const u8 sText_RegistrationCanceled[] UNION_ROOM_DATA = _("とうろくを　ちゅうし　しました\p");

ALIGNED(4) static const u8 sText_RegistrationCompleted[] UNION_ROOM_DATA = _("とうろくが　かんりょう　しました！\p");

ALIGNED(4) static const u8 sText_TradeCanceled[] UNION_ROOM_DATA = _("こうかんを　キャンセルしました\p");

ALIGNED(4) static const u8 sText_CancelRegistrationOfMon[] UNION_ROOM_DATA = _(
    "とうろく　されている　{STR_VAR_1}\n"
    "レベル{STR_VAR_2}を　かいじょ　しますか？");

ALIGNED(4) static const u8 sText_CancelRegistrationOfEgg[] UNION_ROOM_DATA = _(
    "とうろく　されている　タマゴを\n"
    "かいじょ　しますか？");

ALIGNED(4) static const u8 sText_RegistrationCanceled2[] UNION_ROOM_DATA = _(
    "とうろくを　かいじょ　しました\p"
);

ALIGNED(4) static const u8 sText_TradeTrainersWillBeListed[] UNION_ROOM_DATA = _(
    "こうかんを　きぼうしているひとを\n"
    "ひょうじします"
);

ALIGNED(4) static const u8 sText_ChooseTrainerToTradeWith2[] UNION_ROOM_DATA = _(
    "こうかん　したい　トレーナーを\n"
    "えらんで　ください"
);

ALIGNED(4) static const u8 sText_AskTrainerToMakeTrade[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}に　こうかんを\n"
    "もうしこみ　ますか？"
);

ALIGNED(4) static const u8 sText_AwaitingResponseFromTrainer2[] UNION_ROOM_DATA = _(
    "⋯⋯\n"
    "あいての　へんじを　まっています"
);

ALIGNED(4) static const u8 sText_NotRegisteredAMonForTrade[] UNION_ROOM_DATA = _(
    "あなたが　こうかんにだす\n"
    "ポケモンが　とうろくされていません\p"
);

ALIGNED(4) static const u8 sText_DontHaveTypeTrainerWants[] UNION_ROOM_DATA = _(
    "てもちに\n"
    "{STR_VAR_1}の　ほしがっている\l{STR_VAR_2}ポケモンが　ありません\p");

ALIGNED(4) static const u8 sText_DontHaveEggTrainerWants[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}の　ほしがっている\n"
    "タマゴを　もっていません\p");

ALIGNED(4) static const u8 sText_PlayerCantTradeForYourMon[] UNION_ROOM_DATA = _(
    "いまは　{STR_VAR_1}は　あなたの\n"
    "ポケモンと　こうかんできません\p");

ALIGNED(4) static const u8 sText_CantTradeForPartnersMon[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}の　ポケモンとは\n"
    "いまは　こうかんできません\p");

static const u8 *const sCantTradeMonTexts[] UNION_ROOM_DATA = {
    sText_PlayerCantTradeForYourMon,
    sText_CantTradeForPartnersMon,
};

ALIGNED(4) static const u8 sText_TradeOfferRejected[] UNION_ROOM_DATA = _(
    "こうかんを\n"
    "ことわられ　ました\p");

ALIGNED(4) static const u8 sText_EggTrade[] UNION_ROOM_DATA = _("タマゴのこうかん");

ALIGNED(4) static const u8 sText_ChooseJoinCancel[] UNION_ROOM_DATA = _("{DPAD_UPDOWN}えらぶ:{A_BUTTON}さんかする:{B_BUTTON}やめる");

ALIGNED(4) static const u8 sText_ChooseTrainer[16] UNION_ROOM_DATA = _("ともだちを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseTrainerSingleBattle[] UNION_ROOM_DATA = _(
    "シングルバトルをする　ともだちを\n"
    "えらんでください");

ALIGNED(4) static const u8 sText_ChooseTrainerDoubleBattle[] UNION_ROOM_DATA = _(
    "ダブルバトルをする　ともだちを\n"
    "えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderMultiBattle[] UNION_ROOM_DATA = _(
    "マルチバトル！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseTrainerToTradeWith[] UNION_ROOM_DATA = _(
    "ポケモンの　こうかんをする\n"
    "ともだちを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseTrainerToShareWonderCards[] UNION_ROOM_DATA = _(
    "ふしぎなカードを　くばっている\n"
    "ともだちを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseTrainerToShareWonderNews[] UNION_ROOM_DATA = _(
    "ふしぎなニュースを　くばっている\n"
    "ともだちを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderPokemonJump[] UNION_ROOM_DATA = _(
    "ミニポケモンでジャンプ！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderBerryCrush[] UNION_ROOM_DATA = _(
    "きのみクラッシュ！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderBerryPicking[] UNION_ROOM_DATA = _(
    "ドードリオのきのみどり！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderBerryBlender[] UNION_ROOM_DATA = _(
    "きのみブレンダー！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderRecordCorner[] UNION_ROOM_DATA = _(
    "レコードコーナー！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderCoolContest[] UNION_ROOM_DATA = _(
    "かっこよさコンテスト！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderBeautyContest[] UNION_ROOM_DATA = _(
    "うつくしさコンテスト！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderCuteContest[] UNION_ROOM_DATA = _(
    "かわいさコンテスト！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderSmartContest[] UNION_ROOM_DATA = _(
    "かしこさコンテスト！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderToughContest[] UNION_ROOM_DATA = _(
    "たくましさコンテスト！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderBattleTowerLv50[] UNION_ROOM_DATA = _(
    "バトルタワー　レベル50！\n"
    "リーダーを　えらんでください");

ALIGNED(4) static const u8 sText_ChooseLeaderBattleTowerOpenLv[] UNION_ROOM_DATA = _(
    "バトルタワー　オープンレベル！\n"
    "リーダーを　えらんでください");

static const u8 *const sChooseTrainerTexts[NUM_LINK_GROUP_TYPES] UNION_ROOM_DATA = {
    [LINK_GROUP_SINGLE_BATTLE] = sText_ChooseTrainerSingleBattle,
    [LINK_GROUP_DOUBLE_BATTLE] = sText_ChooseTrainerDoubleBattle,
    [LINK_GROUP_MULTI_BATTLE] = sText_ChooseLeaderMultiBattle,
    [LINK_GROUP_TRADE] = sText_ChooseTrainerToTradeWith,
    [LINK_GROUP_POKEMON_JUMP] = sText_ChooseLeaderPokemonJump,
    [LINK_GROUP_BERRY_CRUSH] = sText_ChooseLeaderBerryCrush,
    [LINK_GROUP_BERRY_PICKING] = sText_ChooseLeaderBerryPicking,
    [LINK_GROUP_WONDER_CARD] = sText_ChooseTrainerToShareWonderCards,
    [LINK_GROUP_WONDER_NEWS] = sText_ChooseTrainerToShareWonderNews,
    [LINK_GROUP_UNION_ROOM_RESUME] = NULL,
    [LINK_GROUP_UNION_ROOM_INIT] = NULL,
    [LINK_GROUP_UNK_11] = NULL,
    [LINK_GROUP_RECORD_CORNER] = sText_ChooseLeaderRecordCorner,
    [LINK_GROUP_BERRY_BLENDER] = sText_ChooseLeaderBerryBlender,
    [LINK_GROUP_UNK_14] = NULL,
    [LINK_GROUP_COOL_CONTEST] = sText_ChooseLeaderCoolContest,
    [LINK_GROUP_BEAUTY_CONTEST] = sText_ChooseLeaderBeautyContest,
    [LINK_GROUP_CUTE_CONTEST] = sText_ChooseLeaderCuteContest,
    [LINK_GROUP_SMART_CONTEST] = sText_ChooseLeaderSmartContest,
    [LINK_GROUP_TOUGH_CONTEST] = sText_ChooseLeaderToughContest,
    [LINK_GROUP_BATTLE_TOWER] = sText_ChooseLeaderBattleTowerLv50,
    [LINK_GROUP_BATTLE_TOWER_OPEN] = sText_ChooseLeaderBattleTowerOpenLv,
};

ALIGNED(4) static const u8 sText_SearchingForWirelessSystemWait[] UNION_ROOM_DATA = _(
    "ジョイスポットを　さがしています\n"
    "しばらく　おまちください"
);

ALIGNED(4) static const u8 sText_MustHaveTwoMonsForDoubleBattle[] UNION_ROOM_DATA = _(
    "ダブルバトルでは　2ひき　いじょうの\n"
    "ポケモンが　ひつようです\p"
);

ALIGNED(4) static const u8 sText_AwaitingPlayersResponse[] UNION_ROOM_DATA = _(
    "{STR_VAR_1}からの\n"
    "へんじを　まっています");

ALIGNED(4) static const u8 sText_PlayerHasBeenAskedToRegisterYouPleaseWait[36] UNION_ROOM_DATA = _(
    "{STR_VAR_1}に　メンバー　とうろくを\n"
    "おねがいしています！　おまちください");

ALIGNED(4) static const u8 sText_AwaitingResponseFromWirelessSystem[] UNION_ROOM_DATA = _(
    "ジョイスポットからの\n"
    "へんじを　まっています");

ALIGNED(4) static const u8 sText_PleaseWaitForOtherTrainersToGather[] UNION_ROOM_DATA = _(
    "ほかの　さんかしゃが　そろうまで\n"
    "しょうしょう　おまちください");

ALIGNED(4) static const u8 sText_NoCardsSharedRightNow[] UNION_ROOM_DATA = _(
    "ただいま　カードの　はいふは\n"
    "おこなわれて　いないようです⋯");

ALIGNED(4) static const u8 sText_NoNewsSharedRightNow[] UNION_ROOM_DATA = _(
    "ただいま　ニュースの　はいふは\n"
    "おこなわれて　いないようです⋯");

static const u8 *const sNoWonderSharedTexts[] UNION_ROOM_DATA = {
    sText_NoCardsSharedRightNow,
    sText_NoNewsSharedRightNow,
};

ALIGNED(4) static const u8 sText_Battle[] UNION_ROOM_DATA = _("たいせん");

ALIGNED(4) static const u8 sText_Chat2[] UNION_ROOM_DATA = _("チャット");

ALIGNED(4) static const u8 sText_Greetings[] UNION_ROOM_DATA = _("あいさつ");

ALIGNED(4) static const u8 sText_Exit[] UNION_ROOM_DATA = _("やめる");

ALIGNED(4) static const u8 sText_Exit2[] UNION_ROOM_DATA = _("とじる");

ALIGNED(4) static const u8 sText_Info[] UNION_ROOM_DATA = _("せつめいをきく");

ALIGNED(4) static const u8 sText_NameWantedOfferLv[] UNION_ROOM_DATA = _("なまえ　　　　ほしいタイプ　あげるポケモン　　レベル");

ALIGNED(4) static const u8 sText_SingleBattle[] UNION_ROOM_DATA = _("シングルバトル");

ALIGNED(4) static const u8 sText_DoubleBattle[] UNION_ROOM_DATA = _("ダブルバトル");

ALIGNED(4) static const u8 sText_MultiBattle[] UNION_ROOM_DATA = _("マルチバトル");

ALIGNED(4) static const u8 sText_PokemonTrades[] UNION_ROOM_DATA = _("ポケモンこうかん");

ALIGNED(4) static const u8 sText_Chat[] UNION_ROOM_DATA = _("チャット");

ALIGNED(4) static const u8 sText_Cards[] UNION_ROOM_DATA = _("カード");

ALIGNED(4) static const u8 sText_WonderCards[] UNION_ROOM_DATA = _("ふしぎなカード");

ALIGNED(4) static const u8 sText_WonderNews[] UNION_ROOM_DATA = _("ふしぎなニュース");

ALIGNED(4) static const u8 sText_PokemonJump[] UNION_ROOM_DATA = _("ポケモンジャンプ");

ALIGNED(4) static const u8 sText_BerryCrush[] UNION_ROOM_DATA = _("きのみクラッシュ");

ALIGNED(4) static const u8 sText_BerryPicking[] UNION_ROOM_DATA = _("きのみどり");

ALIGNED(4) static const u8 sText_Search[] UNION_ROOM_DATA = _("サーチ");

ALIGNED(4) static const u8 sText_BerryBlender[] UNION_ROOM_DATA = _("きのみブレンダー");

ALIGNED(4) static const u8 sText_RecordCorner[] UNION_ROOM_DATA = _("レコードコーナー");

ALIGNED(4) static const u8 sText_CoolContest[] UNION_ROOM_DATA = _("かっこよさコンテスト");

ALIGNED(4) static const u8 sText_BeautyContest[] UNION_ROOM_DATA = _("うつくしさコンテスト");

ALIGNED(4) static const u8 sText_CuteContest[] UNION_ROOM_DATA = _("かわいさコンテスト");

ALIGNED(4) static const u8 sText_SmartContest[] UNION_ROOM_DATA = _("かしこさコンテスト");

ALIGNED(4) static const u8 sText_ToughContest[] UNION_ROOM_DATA = _("たくましさコンテスト");

static const u8 sText_BattleTowerLv50[] UNION_ROOM_DATA = _("　バトルタワー　レベル50");

static const u8 sText_BattleTowerOpenLv[19] UNION_ROOM_DATA = _("　　　バトルタワー　オープンレベル");

static const u8 *const sLinkGroupActivityNameTexts[] UNION_ROOM_DATA = {
    [ACTIVITY_NONE] = sText_EmptyString,
    [ACTIVITY_BATTLE_SINGLE] = sText_SingleBattle,
    [ACTIVITY_BATTLE_DOUBLE] = sText_DoubleBattle,
    [ACTIVITY_BATTLE_MULTI] = sText_MultiBattle,
    [ACTIVITY_TRADE] = sText_PokemonTrades,
    [ACTIVITY_CHAT] = sText_Chat,
    [ACTIVITY_WONDER_CARD_DUP] = sText_WonderCards,
    [ACTIVITY_WONDER_NEWS_DUP] = sText_WonderNews,
    [ACTIVITY_CARD] = sText_Cards,
    [ACTIVITY_POKEMON_JUMP] = sText_PokemonJump,
    [ACTIVITY_BERRY_CRUSH] = sText_BerryCrush,
    [ACTIVITY_BERRY_PICK] = sText_BerryPicking,
    [ACTIVITY_SEARCH] = sText_Search,
    [ACTIVITY_SPIN_TRADE] = sText_EmptyString,
    [ACTIVITY_BATTLE_TOWER_OPEN] = sText_BattleTowerOpenLv + 3,
    [ACTIVITY_RECORD_CORNER] = sText_RecordCorner,
    [ACTIVITY_BERRY_BLENDER] = sText_BerryBlender,
    [ACTIVITY_ACCEPT] = sText_EmptyString,
    [ACTIVITY_DECLINE] = sText_EmptyString,
    [ACTIVITY_NPCTALK] = sText_EmptyString,
    [ACTIVITY_PLYRTALK] = sText_EmptyString,
    [ACTIVITY_WONDER_CARD] = sText_EmptyString,
    [ACTIVITY_WONDER_NEWS] = sText_EmptyString,
    [ACTIVITY_CONTEST_COOL] = sText_CoolContest,
    [ACTIVITY_CONTEST_BEAUTY] = sText_BeautyContest,
    [ACTIVITY_CONTEST_CUTE] = sText_CuteContest,
    [ACTIVITY_CONTEST_SMART] = sText_SmartContest,
    [ACTIVITY_CONTEST_TOUGH] = sText_ToughContest,
    [ACTIVITY_BATTLE_TOWER] = sText_BattleTowerLv50 + 1,
};

ALIGNED(4) static const u8 sText_ItsNormalCard[] UNION_ROOM_DATA = _("ノーマルカードだ！");

ALIGNED(4) static const u8 sText_ItsBronzeCard[] UNION_ROOM_DATA = _("ブロンズカードだ！");

ALIGNED(4) static const u8 sText_ItsCopperCard[] UNION_ROOM_DATA = _("カッパーカードだ！");

ALIGNED(4) static const u8 sText_ItsSilverCard[] UNION_ROOM_DATA = _("シルバーカードだ！");

ALIGNED(4) static const u8 sText_ItsGoldCard[] UNION_ROOM_DATA = _("ゴールドカードだ！");

static const u8 *const sCardColorTexts[] UNION_ROOM_DATA = {
    sText_ItsNormalCard,
    sText_ItsBronzeCard,
    sText_ItsCopperCard,
    sText_ItsSilverCard,
    sText_ItsGoldCard,
};

ALIGNED(4) static const u8 sText_TrainerCardInfoPage1[] UNION_ROOM_DATA = _(
    "{DYNAMIC 0}の　{DYNAMIC 1}の\n"
    "トレーナーカードを　みせてもらった\l{DYNAMIC 2}\pポケモンずかん　{DYNAMIC 3}\n"
    "プレイ　じかん　{DYNAMIC 4}:{DYNAMIC 5}\p");

ALIGNED(4) static const u8 sText_TrainerCardInfoPage2[] UNION_ROOM_DATA = _(
    "たいせん　かち{DYNAMIC 0}　まけ{DYNAMIC 2}\n"
    "こうかん　{DYNAMIC 3}かい\p"
    "‘{DYNAMIC 4}　{DYNAMIC 5}\n"
    "　{DYNAMIC 6}　{DYNAMIC 7}\p"
);

ALIGNED(4) static const u8 sText_GladToMeetYouMale[] UNION_ROOM_DATA = _(
    "{DYNAMIC 1}‘これからも　よろしく！{PAUSE 60}"
);

ALIGNED(4) static const u8 sText_GladToMeetYouFemale[] UNION_ROOM_DATA = _(
    "{DYNAMIC 1}‘これからも　よろしくね！{PAUSE 60}"
);

static const u8 *const sGladToMeetYouTexts[2] UNION_ROOM_DATA = {
    sText_GladToMeetYouMale,
    sText_GladToMeetYouFemale,
};

ALIGNED(4) static const u8 sText_FinishedCheckingPlayersTrainerCard[] UNION_ROOM_DATA = _(
    "{DYNAMIC 1}の　トレーナーカードを\n"
    "みおわった！{PAUSE 60}");

static const struct WindowTemplate sWindowTemplate_BButtonCancel UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 0,
    .tilemapTop = 0,
    .width = 30,
    .height = 2,
    .paletteNum = 15,
    .baseBlock = 0x0008,
};

static const u32 sLinkGroupToActivityAndCapacity[NUM_LINK_GROUP_TYPES] UNION_ROOM_DATA = {
    [LINK_GROUP_SINGLE_BATTLE]     = ACTIVITY_BATTLE_SINGLE     | LINK_GROUP_CAPACITY(0, 2),
    [LINK_GROUP_DOUBLE_BATTLE]     = ACTIVITY_BATTLE_DOUBLE     | LINK_GROUP_CAPACITY(0, 2),
    [LINK_GROUP_MULTI_BATTLE]      = ACTIVITY_BATTLE_MULTI      | LINK_GROUP_CAPACITY(0, 4),
    [LINK_GROUP_TRADE]             = ACTIVITY_TRADE             | LINK_GROUP_CAPACITY(0, 2),
    [LINK_GROUP_POKEMON_JUMP]      = ACTIVITY_POKEMON_JUMP      | LINK_GROUP_CAPACITY(2, 5),
    [LINK_GROUP_BERRY_CRUSH]       = ACTIVITY_BERRY_CRUSH       | LINK_GROUP_CAPACITY(2, 5),
    [LINK_GROUP_BERRY_PICKING]     = ACTIVITY_BERRY_PICK        | LINK_GROUP_CAPACITY(3, 5),
    [LINK_GROUP_WONDER_CARD]       = ACTIVITY_NONE              | LINK_GROUP_CAPACITY(0, 0),
    [LINK_GROUP_WONDER_NEWS]       = ACTIVITY_NONE              | LINK_GROUP_CAPACITY(0, 0),
    [LINK_GROUP_UNION_ROOM_RESUME] = ACTIVITY_NONE              | LINK_GROUP_CAPACITY(0, 0),
    [LINK_GROUP_UNION_ROOM_INIT]   = ACTIVITY_NONE              | LINK_GROUP_CAPACITY(0, 0),
    [LINK_GROUP_UNK_11]            = ACTIVITY_NONE              | LINK_GROUP_CAPACITY(0, 0),
    [LINK_GROUP_RECORD_CORNER]     = ACTIVITY_RECORD_CORNER     | LINK_GROUP_CAPACITY(2, 4),
    [LINK_GROUP_BERRY_BLENDER]     = ACTIVITY_BERRY_BLENDER     | LINK_GROUP_CAPACITY(2, 4),
    [LINK_GROUP_UNK_14]            = ACTIVITY_NONE              | LINK_GROUP_CAPACITY(0, 0),
    [LINK_GROUP_COOL_CONTEST]      = ACTIVITY_CONTEST_COOL      | LINK_GROUP_CAPACITY(2, 4),
    [LINK_GROUP_BEAUTY_CONTEST]    = ACTIVITY_CONTEST_BEAUTY    | LINK_GROUP_CAPACITY(2, 4),
    [LINK_GROUP_CUTE_CONTEST]      = ACTIVITY_CONTEST_CUTE      | LINK_GROUP_CAPACITY(2, 4),
    [LINK_GROUP_SMART_CONTEST]     = ACTIVITY_CONTEST_SMART     | LINK_GROUP_CAPACITY(2, 4),
    [LINK_GROUP_TOUGH_CONTEST]     = ACTIVITY_CONTEST_TOUGH     | LINK_GROUP_CAPACITY(2, 4),
    [LINK_GROUP_BATTLE_TOWER]      = ACTIVITY_BATTLE_TOWER      | LINK_GROUP_CAPACITY(0, 2),
    [LINK_GROUP_BATTLE_TOWER_OPEN] = ACTIVITY_BATTLE_TOWER_OPEN | LINK_GROUP_CAPACITY(0, 2),
};

static const struct WindowTemplate sWindowTemplate_PlayerList UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 3,
    .width = 13,
    .height = 8,
    .paletteNum = 15,
    .baseBlock = 0x0044,
};

static const struct WindowTemplate sWindowTemplate_5PlayerList UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 3,
    .width = 13,
    .height = 10,
    .paletteNum = 15,
    .baseBlock = 0x0044,
};

static const struct WindowTemplate sWindowTemplate_NumPlayerMode UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 16,
    .tilemapTop = 3,
    .width = 7,
    .height = 4,
    .paletteNum = 15,
    .baseBlock = 0x00C6,
};

static const struct ListMenuItem sPossibleGroupMembersListMenuItems[] UNION_ROOM_DATA = {
    { sText_EmptyString, 0 },
    { sText_EmptyString, 1 },
    { sText_EmptyString, 2 },
    { sText_EmptyString, 3 },
    { sText_EmptyString, 4 },
};

static const struct ListMenuTemplate sListMenuTemplate_PossibleGroupMembers UNION_ROOM_DATA = {
    .items = sPossibleGroupMembersListMenuItems,
    .moveCursorFunc = NULL,
    .itemPrintFunc = ItemPrintFunc_PossibleGroupMembers,
    .totalItems = 5,
    .maxShowed = 5,
    .windowId = 0,
    .header_X = 0,
    .item_X = 1,
    .cursor_X = 0,
    .upText_Y = 0,
    .cursorPal = 2,
    .fillValue = 1,
    .cursorShadowPal = 3,
    .lettersSpacing = 0,
    .itemVerticalPadding = 0,
    .scrollMultiple = LIST_NO_MULTIPLE_SCROLL,
    .fontId = FONT_NORMAL,
    .cursorKind = CURSOR_INVISIBLE,
};

static const struct WindowTemplate sWindowTemplate_GroupList UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 3,
    .width = 17,
    .height = 10,
    .paletteNum = 15,
    .baseBlock = 0x0044,
};

static const struct WindowTemplate sWindowTemplate_PlayerNameAndId UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 20,
    .tilemapTop = 3,
    .width = 7,
    .height = 4,
    .paletteNum = 15,
    .baseBlock = 0x00EE,
};

static const struct ListMenuItem sUnionRoomGroupsMenuItems[] UNION_ROOM_DATA = {
    { sText_EmptyString,  0 },
    { sText_EmptyString,  1 },
    { sText_EmptyString,  2 },
    { sText_EmptyString,  3 },
    { sText_EmptyString,  4 },
    { sText_EmptyString,  5 },
    { sText_EmptyString,  6 },
    { sText_EmptyString,  7 },
    { sText_EmptyString,  8 },
    { sText_EmptyString,  9 },
    { sText_EmptyString, 10 },
    { sText_EmptyString, 11 },
    { sText_EmptyString, 12 },
    { sText_EmptyString, 13 },
    { sText_EmptyString, 14 },
    { sText_EmptyString, 15 },
};

static const struct ListMenuTemplate sListMenuTemplate_UnionRoomGroups UNION_ROOM_DATA = {
    .items = sUnionRoomGroupsMenuItems,
    .moveCursorFunc = ListMenuDefaultCursorMoveFunc,
    .itemPrintFunc = ListMenuItemPrintFunc_UnionRoomGroups,
    .totalItems = 16,
    .maxShowed = 5,
    .windowId = 0,
    .header_X = 0,
    .item_X = 8,
    .cursor_X = 1,
    .upText_Y = 1,
    .cursorPal = 2,
    .fillValue = 1,
    .cursorShadowPal = 3,
    .lettersSpacing = 0,
    .itemVerticalPadding = 0,
    .scrollMultiple = LIST_MULTIPLE_SCROLL_DPAD,
    .fontId = FONT_NORMAL,
    .cursorKind = CURSOR_BLACK_ARROW,
};

static const struct WindowTemplate sWindowTemplate_InviteToActivity UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 20,
    .tilemapTop = 5,
    .width = 8,
    .height = 8,
    .paletteNum = 15,
    .baseBlock = 0x0001,
};

static const struct ListMenuItem sInviteToActivityMenuItems[] UNION_ROOM_DATA = {
    { sText_Greetings, ACTIVITY_CARD | LINK_GROUP_CAPACITY(0, 2) },
    { sText_Battle,    ACTIVITY_BATTLE_SINGLE | IN_UNION_ROOM | LINK_GROUP_CAPACITY(0, 2) },
    { sText_Chat2,     ACTIVITY_CHAT | IN_UNION_ROOM | LINK_GROUP_CAPACITY(0, 2) },
    { sText_Exit,      ACTIVITY_NONE | IN_UNION_ROOM },
};

static const struct ListMenuTemplate sListMenuTemplate_InviteToActivity UNION_ROOM_DATA = {
    .items = sInviteToActivityMenuItems,
    .moveCursorFunc = ListMenuDefaultCursorMoveFunc,
    .itemPrintFunc = NULL,
    .totalItems = 4,
    .maxShowed = 4,
    .windowId = 0,
    .header_X = 0,
    .item_X = 12,
    .cursor_X = 1,
    .upText_Y = 1,
    .cursorPal = 2,
    .fillValue = 1,
    .cursorShadowPal = 3,
    .lettersSpacing = 1,
    .itemVerticalPadding = 0,
    .scrollMultiple = LIST_NO_MULTIPLE_SCROLL,
    .fontId = FONT_NORMAL,
    .cursorKind = CURSOR_BLACK_ARROW,
};

static const struct WindowTemplate sWindowTemplate_RegisterForTrade UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 18,
    .tilemapTop = 7,
    .width = 11,
    .height = 6,
    .paletteNum = 15,
    .baseBlock = 0x0001,
};

static const struct ListMenuItem sRegisterForTradeListMenuItems[] UNION_ROOM_DATA = {
    { gText_Register, 1 },
    { sText_Info,     2 },
    { sText_Exit,     3 },
};

static const struct ListMenuTemplate sListMenuTemplate_RegisterForTrade UNION_ROOM_DATA = {
    .items = sRegisterForTradeListMenuItems,
    .moveCursorFunc = ListMenuDefaultCursorMoveFunc,
    .itemPrintFunc = NULL,
    .totalItems = 3,
    .maxShowed = 3,
    .windowId = 0,
    .header_X = 0,
    .item_X = 12,
    .cursor_X = 1,
    .upText_Y = 1,
    .cursorPal = 2,
    .fillValue = 1,
    .cursorShadowPal = 3,
    .lettersSpacing = 1,
    .itemVerticalPadding = 0,
    .scrollMultiple = LIST_NO_MULTIPLE_SCROLL,
    .fontId = FONT_NORMAL,
    .cursorKind = CURSOR_BLACK_ARROW,
};

static const struct WindowTemplate sWindowTemplate_TradingBoardRequestType UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 20,
    .tilemapTop = 1,
    .width = 9,
    .height = 12,
    .paletteNum = 15,
    .baseBlock = 0x0001,
};

static const struct ListMenuItem sTradingBoardTypes[NUMBER_OF_MON_TYPES] UNION_ROOM_DATA = {
    { gTypeNames[TYPE_NORMAL],   TYPE_NORMAL   },
    { gTypeNames[TYPE_FIRE],     TYPE_FIRE     },
    { gTypeNames[TYPE_WATER],    TYPE_WATER    },
    { gTypeNames[TYPE_ELECTRIC], TYPE_ELECTRIC },
    { gTypeNames[TYPE_GRASS],    TYPE_GRASS    },
    { gTypeNames[TYPE_ICE],      TYPE_ICE      },
    { gTypeNames[TYPE_GROUND],   TYPE_GROUND   },
    { gTypeNames[TYPE_ROCK],     TYPE_ROCK     },
    { gTypeNames[TYPE_FLYING],   TYPE_FLYING   },
    { gTypeNames[TYPE_PSYCHIC],  TYPE_PSYCHIC  },
    { gTypeNames[TYPE_FIGHTING], TYPE_FIGHTING },
    { gTypeNames[TYPE_POISON],   TYPE_POISON   },
    { gTypeNames[TYPE_BUG],      TYPE_BUG      },
    { gTypeNames[TYPE_GHOST],    TYPE_GHOST    },
    { gTypeNames[TYPE_DRAGON],   TYPE_DRAGON   },
    { gTypeNames[TYPE_STEEL],    TYPE_STEEL    },
    { gTypeNames[TYPE_DARK],     TYPE_DARK     },
    { sText_Exit,                NUMBER_OF_MON_TYPES },
};

static const struct ListMenuTemplate sMenuTemplate_TradingBoardRequestType UNION_ROOM_DATA = {
    .items = sTradingBoardTypes,
    .moveCursorFunc = ListMenuDefaultCursorMoveFunc,
    .itemPrintFunc = NULL,
    .totalItems = NUMBER_OF_MON_TYPES,
    .maxShowed = 6,
    .windowId = 0,
    .header_X = 0,
    .item_X = 12,
    .cursor_X = 1,
    .upText_Y = 1,
    .cursorPal = 2,
    .fillValue = 1,
    .cursorShadowPal = 3,
    .lettersSpacing = 1,
    .itemVerticalPadding = 0,
    .scrollMultiple = LIST_NO_MULTIPLE_SCROLL,
    .fontId = FONT_NORMAL,
    .cursorKind = CURSOR_BLACK_ARROW,
};

static const struct WindowTemplate sWindowTemplate_TradingBoardHeader UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 1,
    .width = 28,
    .height = 2,
    .paletteNum = 13,
    .baseBlock = 0x0001,
};

static const struct WindowTemplate sWindowTemplate_TradingBoardMain UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 5,
    .width = 28,
    .height = 12,
    .paletteNum = 13,
    .baseBlock = 0x0039,
};

static const struct ListMenuItem sTradeBoardListMenuItems[] UNION_ROOM_DATA = {
    { sText_EmptyString, LIST_HEADER },
    { sText_EmptyString, 0 },
    { sText_EmptyString, 1 },
    { sText_EmptyString, 2 },
    { sText_EmptyString, 3 },
    { sText_EmptyString, 4 },
    { sText_EmptyString, 5 },
    { sText_EmptyString, 6 },
    { sText_EmptyString, 7 },
    { sText_Exit2,       8 },
};

static const struct ListMenuTemplate sTradeBoardListMenuTemplate UNION_ROOM_DATA = {
    .items = sTradeBoardListMenuItems,
    .moveCursorFunc = ListMenuDefaultCursorMoveFunc,
    .itemPrintFunc = TradeBoardListMenuItemPrintFunc,
    .totalItems = 10,
    .maxShowed = 6,
    .windowId = 0,
    .header_X = 0,
    .item_X = 12,
    .cursor_X = 1,
    .upText_Y = 1,
    .cursorPal = 14,
    .fillValue = 15,
    .cursorShadowPal = 13,
    .lettersSpacing = 1,
    .itemVerticalPadding = 0,
    .scrollMultiple = LIST_NO_MULTIPLE_SCROLL,
    .fontId = FONT_NORMAL,
    .cursorKind = CURSOR_BLACK_ARROW,
};

static const struct WindowTemplate sWindowTemplate_Unused UNION_ROOM_DATA = {
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 5,
    .width = 28,
    .height = 12,
    .paletteNum = 13,
    .baseBlock = 0x0039,
};

static const struct ListMenuItem sEmptyListMenuItems[] UNION_ROOM_DATA = {
    { sText_EmptyString,  0 },
    { sText_EmptyString,  1 },
    { sText_EmptyString,  2 },
    { sText_EmptyString,  3 },
    { sText_EmptyString,  4 },
    { sText_EmptyString,  5 },
    { sText_EmptyString,  6 },
    { sText_EmptyString,  7 },
    { sText_EmptyString,  8 },
    { sText_EmptyString,  9 },
    { sText_EmptyString, 10 },
    { sText_EmptyString, 11 },
    { sText_EmptyString, 12 },
    { sText_EmptyString, 13 },
    { sText_EmptyString, 14 },
    { sText_EmptyString, 15 },
};

static const struct ListMenuTemplate sEmptyListMenuTemplate UNION_ROOM_DATA = {
    .items = sEmptyListMenuItems,
    .moveCursorFunc = ListMenuDefaultCursorMoveFunc,
    .itemPrintFunc = ItemPrintFunc_EmptyList,
    .totalItems = 16,
    .maxShowed = 4,
    .windowId = 0,
    .header_X = 0,
    .item_X = 8,
    .cursor_X = 1,
    .upText_Y = 0,
    .cursorPal = 2,
    .fillValue = 1,
    .cursorShadowPal = 3,
    .lettersSpacing = 1,
    .itemVerticalPadding = 0,
    .scrollMultiple = LIST_MULTIPLE_SCROLL_DPAD,
    .fontId = FONT_NORMAL,
    .cursorKind = CURSOR_BLACK_ARROW,
};

static const struct RfuPlayerData sUnionRoomPlayer_DummyRfu UNION_ROOM_DATA = {0};

ALIGNED(4) static const u8 sAcceptedActivityIds_SingleBattle[] UNION_ROOM_DATA = {ACTIVITY_BATTLE_SINGLE, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_DoubleBattle[] UNION_ROOM_DATA = {ACTIVITY_BATTLE_DOUBLE, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_MultiBattle[] UNION_ROOM_DATA = {ACTIVITY_BATTLE_MULTI, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_Trade[] UNION_ROOM_DATA = {ACTIVITY_TRADE, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_PokemonJump[] UNION_ROOM_DATA = {ACTIVITY_POKEMON_JUMP, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_BerryCrush[] UNION_ROOM_DATA = {ACTIVITY_BERRY_CRUSH, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_BerryPicking[] UNION_ROOM_DATA = {ACTIVITY_BERRY_PICK, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_WonderCard[] UNION_ROOM_DATA = {ACTIVITY_WONDER_CARD_DUP, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_WonderNews[] UNION_ROOM_DATA = {ACTIVITY_WONDER_NEWS_DUP, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_Resume[] UNION_ROOM_DATA = {
    IN_UNION_ROOM | ACTIVITY_NONE,
    IN_UNION_ROOM | ACTIVITY_BATTLE_SINGLE,
    IN_UNION_ROOM | ACTIVITY_TRADE,
    IN_UNION_ROOM | ACTIVITY_CHAT,
    IN_UNION_ROOM | ACTIVITY_CARD,
    IN_UNION_ROOM | ACTIVITY_ACCEPT,
    IN_UNION_ROOM | ACTIVITY_DECLINE,
    IN_UNION_ROOM | ACTIVITY_NPCTALK,
    IN_UNION_ROOM | ACTIVITY_PLYRTALK,
    0xff
};

ALIGNED(4) static const u8 sAcceptedActivityIds_Init[] UNION_ROOM_DATA = {ACTIVITY_SEARCH, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_Unk11[] UNION_ROOM_DATA = {
    ACTIVITY_BATTLE_SINGLE,
    ACTIVITY_BATTLE_DOUBLE,
    ACTIVITY_BATTLE_MULTI,
    ACTIVITY_TRADE,
    ACTIVITY_POKEMON_JUMP,
    ACTIVITY_BERRY_CRUSH,
    ACTIVITY_BERRY_PICK,
    ACTIVITY_WONDER_CARD_DUP,
    ACTIVITY_WONDER_NEWS_DUP,
    ACTIVITY_SPIN_TRADE,
    0xff
};

ALIGNED(4) static const u8 sAcceptedActivityIds_RecordCorner[] UNION_ROOM_DATA = {ACTIVITY_RECORD_CORNER, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_BerryBlender[] UNION_ROOM_DATA = {ACTIVITY_BERRY_BLENDER, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_CoolContest[] UNION_ROOM_DATA = {ACTIVITY_CONTEST_COOL, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_BeautyContest[] UNION_ROOM_DATA = {ACTIVITY_CONTEST_BEAUTY, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_CuteContest[] UNION_ROOM_DATA = {ACTIVITY_CONTEST_CUTE, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_SmartContest[] UNION_ROOM_DATA = {ACTIVITY_CONTEST_SMART, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_ToughContest[] UNION_ROOM_DATA = {ACTIVITY_CONTEST_TOUGH, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_BattleTower[] UNION_ROOM_DATA = {ACTIVITY_BATTLE_TOWER, 0xff};

ALIGNED(4) static const u8 sAcceptedActivityIds_BattleTowerOpen[] UNION_ROOM_DATA = {ACTIVITY_BATTLE_TOWER_OPEN, 0xff};

static const u8 *const sAcceptedActivityIds[NUM_LINK_GROUP_TYPES] UNION_ROOM_DATA = {
    [LINK_GROUP_SINGLE_BATTLE]     = sAcceptedActivityIds_SingleBattle,
    [LINK_GROUP_DOUBLE_BATTLE]     = sAcceptedActivityIds_DoubleBattle,
    [LINK_GROUP_MULTI_BATTLE]      = sAcceptedActivityIds_MultiBattle,
    [LINK_GROUP_TRADE]             = sAcceptedActivityIds_Trade,
    [LINK_GROUP_POKEMON_JUMP]      = sAcceptedActivityIds_PokemonJump,
    [LINK_GROUP_BERRY_CRUSH]       = sAcceptedActivityIds_BerryCrush,
    [LINK_GROUP_BERRY_PICKING]     = sAcceptedActivityIds_BerryPicking,
    [LINK_GROUP_WONDER_CARD]       = sAcceptedActivityIds_WonderCard,
    [LINK_GROUP_WONDER_NEWS]       = sAcceptedActivityIds_WonderNews,
    [LINK_GROUP_UNION_ROOM_RESUME] = sAcceptedActivityIds_Resume,
    [LINK_GROUP_UNION_ROOM_INIT]   = sAcceptedActivityIds_Init,
    [LINK_GROUP_UNK_11]            = sAcceptedActivityIds_Unk11,
    [LINK_GROUP_RECORD_CORNER]     = sAcceptedActivityIds_RecordCorner,
    [LINK_GROUP_BERRY_BLENDER]     = sAcceptedActivityIds_BerryBlender,
    [LINK_GROUP_UNK_14]            = NULL,
    [LINK_GROUP_COOL_CONTEST]      = sAcceptedActivityIds_CoolContest,
    [LINK_GROUP_BEAUTY_CONTEST]    = sAcceptedActivityIds_BeautyContest,
    [LINK_GROUP_CUTE_CONTEST]      = sAcceptedActivityIds_CuteContest,
    [LINK_GROUP_SMART_CONTEST]     = sAcceptedActivityIds_SmartContest,
    [LINK_GROUP_TOUGH_CONTEST]     = sAcceptedActivityIds_ToughContest,
    [LINK_GROUP_BATTLE_TOWER]      = sAcceptedActivityIds_BattleTower,
    [LINK_GROUP_BATTLE_TOWER_OPEN] = sAcceptedActivityIds_BattleTowerOpen,
};

static const u8 sLinkGroupToURoomActivity[NUM_LINK_GROUP_TYPES] UNION_ROOM_DATA = {
    [LINK_GROUP_SINGLE_BATTLE]     = ACTIVITY_BATTLE_SINGLE,
    [LINK_GROUP_DOUBLE_BATTLE]     = ACTIVITY_BATTLE_DOUBLE,
    [LINK_GROUP_MULTI_BATTLE]      = ACTIVITY_BATTLE_MULTI,
    [LINK_GROUP_TRADE]             = ACTIVITY_TRADE,
    [LINK_GROUP_POKEMON_JUMP]      = ACTIVITY_POKEMON_JUMP,
    [LINK_GROUP_BERRY_CRUSH]       = ACTIVITY_BERRY_CRUSH,
    [LINK_GROUP_BERRY_PICKING]     = ACTIVITY_BERRY_PICK,
    [LINK_GROUP_WONDER_CARD]       = ACTIVITY_WONDER_CARD_DUP,
    [LINK_GROUP_WONDER_NEWS]       = ACTIVITY_WONDER_NEWS_DUP,
    [LINK_GROUP_UNION_ROOM_RESUME] = ACTIVITY_NONE,
    [LINK_GROUP_UNION_ROOM_INIT]   = ACTIVITY_NONE,
    [LINK_GROUP_UNK_11]            = ACTIVITY_NONE,
    [LINK_GROUP_RECORD_CORNER]     = ACTIVITY_RECORD_CORNER,
    [LINK_GROUP_BERRY_BLENDER]     = ACTIVITY_BERRY_BLENDER,
    [LINK_GROUP_UNK_14]            = ACTIVITY_NONE,
    [LINK_GROUP_COOL_CONTEST]      = ACTIVITY_CONTEST_COOL,
    [LINK_GROUP_BEAUTY_CONTEST]    = ACTIVITY_CONTEST_BEAUTY,
    [LINK_GROUP_CUTE_CONTEST]      = ACTIVITY_CONTEST_CUTE,
    [LINK_GROUP_SMART_CONTEST]     = ACTIVITY_CONTEST_SMART,
    [LINK_GROUP_TOUGH_CONTEST]     = ACTIVITY_CONTEST_TOUGH,
    [LINK_GROUP_BATTLE_TOWER]      = ACTIVITY_BATTLE_TOWER,
    [LINK_GROUP_BATTLE_TOWER_OPEN] = ACTIVITY_BATTLE_TOWER_OPEN,
};

static const u8 sText_Unused[] UNION_ROOM_DATA = _("{DYNAMIC 0}·{DYNAMIC 1}");

#undef UNION_ROOM_DATA
