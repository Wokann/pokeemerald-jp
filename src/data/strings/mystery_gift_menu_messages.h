#ifndef GUARD_DATA_STRINGS_MYSTERY_GIFT_MENU_MESSAGES_H
#define GUARD_DATA_STRINGS_MYSTERY_GIFT_MENU_MESSAGES_H

#include "global.h"
#include "strings.h"

// Shared definitions emitted once in the JP menu data stream.
const u8 gText_DontHaveCardNewOneInput[] ALIGNED(4) = _(
    "ふしぎなカードを　もっていないので\n"
    "あたらしく　カードを　よみこみます");

const u8 gText_DontHaveNewsNewOneInput[] ALIGNED(4) = _(
    "ふしぎなニュースを　もっていないので\n"
    "あたらしく　ニュースを　よみこみます");

const u8 gText_WhereShouldCardBeAccessed[] ALIGNED(4) = _(
    "どちらから　ふしぎなカードを\n"
    "よみこみ　ますか？");

const u8 gText_WhereShouldNewsBeAccessed[] ALIGNED(4) = _(
    "どちらから　ふしぎなニュースを\n"
    "よみこみ　ますか？$　　つうしん　たいき　ちゅう　です\n"
    ",,,Bボタンで　キャンセル　します");

const u8 gText_Communicating[] ALIGNED(4) = _("つうしん　しています,,,");

const u8 gText_CommunicationCompleted[] ALIGNED(4) = _("つうしんが　しゅうりょう　しました");

const u8 gText_CommunicationError[] ALIGNED(4) = _("つうしんに　しっぱい　しました");

const u8 gText_CommunicationCanceled[] ALIGNED(4) = _("つうしんを　キャンセル　しました");

const u8 gText_ThrowAwayWonderCard[] ALIGNED(4) = _(
    "いまの　ふしぎなカードを　すてて\n"
    "あたらしい　カードを　よみこみますか？");

const u8 gText_HaventReceivedCardsGift[] ALIGNED(4) = _(
    "まだ　カードの　おくりものを　もらって\n"
    "ませんが　ほんとうに　よみこみますか？");

const u8 gText_WonderCardReceivedFrom[] ALIGNED(4) = _(
    "{STR_VAR_1}から　ふしぎなカードが\n"
    "おくられて　きました！");

const u8 gText_WonderNewsReceivedFrom[] ALIGNED(4) = _(
    "{STR_VAR_1}から　ニュースが\n"
    "おくられて　きました！");

const u8 gText_WonderCardReceived[] ALIGNED(4) = _(
    "あたらしい　ふしぎなカードが\n"
    "おくられて　きました！");

const u8 gText_WonderNewsReceived[] ALIGNED(4) = _(
    "あたらしい　ニュースが\n"
    "おくられて　きました！");

const u8 gText_NewStampReceived[] ALIGNED(4) = _(
    "あたらしい　スタンプが\n"
    "おくられて　きました！");

const u8 gText_NewTrainerReceived[] ALIGNED(4) = _(
    "あたらしい　トレーナーが\n"
    "おくられて　きました！");

const u8 gText_AlreadyHadCard[] ALIGNED(4) = _(
    "おなじ　ふしぎなカードを\n"
    "すでに　もっています");

const u8 gText_AlreadyHadNews[] ALIGNED(4) = _(
    "おなじ　ニュースを\n"
    "すでに　もっています");

const u8 gText_AlreadyHadStamp[] ALIGNED(4) = _(
    "おなじ　スタンプを\n"
    "すでに　もっています");

const u8 gText_NoMoreRoomForStamps[] ALIGNED(4) = _(
    "スタンプが　いっぱい　なので\n"
    "もう　おせません！");

const u8 gText_RecordUploadedViaWireless[] ALIGNED(4) = _(
    "じぶんの　きろくを\n"
    "ジョイスポットに　よみこませ　ました！");

const u8 gText_CantAcceptCardFromTrainer[] ALIGNED(4) = _(
    "この　あいて　からは　ふしぎなカードを\n"
    "うけとれません！");

const u8 gText_CantAcceptNewsFromTrainer[] ALIGNED(4) = _(
    "この　あいて　からは　ニュースを\n"
    "うけとれません！");

const u8 gText_NothingSentOver[] ALIGNED(4) = _(
    "なにも　おくられて\n"
    "きません　でした");

const u8 gText_WhatToDoWithCards[] ALIGNED(4) = _("カードを　どうしますか？");

const u8 gText_WhatToDoWithNews[] ALIGNED(4) = _("ニュースを　どうしますか？");

const u8 gText_SendingWonderCard[] ALIGNED(4) = _(
    "ふしぎなカード　を\n"
    "おくって　います,,,");

const u8 gText_SendingWonderNews[] ALIGNED(4) = _(
    "ニュースを\n"
    "おくって　います,,,");

const u8 gText_WonderCardSentTo[] ALIGNED(4) = _(
    "{STR_VAR_1}に　ふしぎなカードを\n"
    "おくり　ました！");

const u8 gText_WonderNewsSentTo[] ALIGNED(4) = _(
    "{STR_VAR_1}に　ニュース　を\n"
    "おくり　ました！");

const u8 gText_StampSentTo[] ALIGNED(4) = _(
    "{STR_VAR_1}に　スタンプ　を\n"
    "おくり　ました！");

const u8 gText_GiftSentTo[] ALIGNED(4) = _("{STR_VAR_1}に　おくりものを　しました！");

const u8 gText_OtherTrainerHasCard[] ALIGNED(4) = _(
    "あいてが　おなじ\n"
    "ふしぎなカードを　もっています！");

const u8 gText_OtherTrainerHasNews[] ALIGNED(4) = _(
    "あいてが　おなじ\n"
    "ニュースを　もっています！");

const u8 gText_OtherTrainerHasStamp[] ALIGNED(4) = _(
    "あいてが　おなじ\n"
    "スタンプを　もっています！");

const u8 gText_OtherTrainerCanceled[] ALIGNED(4) = _(
    "あいてが　つうしんを　\n"
    "キャンセル　しました");

const u8 gText_CantSendGiftToTrainer[] ALIGNED(4) = _(
    "この　あいて　には\n"
    "ふしぎなおくりものを　わたせません");

const u8 gText_IfThrowAwayCardEventWontHappen[] ALIGNED(4) = _(
    "カードをすてると　できごとも\n"
    "なくなりますが　よいですか？");

const u8 gText_OkayToDiscardNews[] ALIGNED(4) = _(
    "ほんとうに　ニュースを\n"
    "すてても　よいですか？");

const u8 gText_HaventReceivedGiftOkayToDiscard[] ALIGNED(4) = _(
    "おくりものを　もらってません\n"
    "が　ほんとうに　すてますか？");

const u8 gText_DataWillBeSaved[] ALIGNED(4) = _(
    "レポートを　かいています\n"
    "しばらく　おまちください");

const u8 gText_SaveCompletedPressA[] ALIGNED(4) = _(
    "レポートを　かきこみました！\n"
    "Aボタンを　おしてください");

const u8 gText_WonderCardThrownAway[] ALIGNED(4) = _("ふしぎなカードを　すてました");

const u8 gText_WonderNewsThrownAway[] ALIGNED(4) = _("ニュースを　すてました");

const u8 gText_MysteryGift[] ALIGNED(4) = _("ふしぎなおくりもの");

const u8 gText_PickOKExit[20] ALIGNED(4) = _("{DPAD_UPDOWN}えらぶ　{A_BUTTON}けってい　{B_BUTTON}やめる");

#endif // GUARD_DATA_STRINGS_MYSTERY_GIFT_MENU_MESSAGES_H
