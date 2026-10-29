#include "global.h"
#include "link.h"
#include "link_rfu.h"
#include "malloc.h"
#include "mystery_gift.h"
#include "script.h"
#include "util.h"

// JP-only mevent server. The original source was mevent_server.c; the
// assert strings embedded in the ROM preserve its variable names
// (svr->mainseqno, cmd->parameter/cmd->flag, ME_SEND_BUF_SIZE,
// func_tbl).

extern const struct MysteryGiftServerCmd gMysteryGiftServerScript_SendWonderNews[];
extern const struct MysteryGiftServerCmd gMysteryGiftServerScript_SendWonderCard[];

static const char sAssertFile[];
static const char sAssertExprSize[];
static const char sAssertExprParameter[];
static const char sAssertExprFlag[];
static const char sAssertExprFlagAndParameter[];
static const char sAssertExprMainseq[];
static u32 (*const sServerFuncs[])(void *);
extern u16 gBlockRecvBuffer[MAX_RFU_PLAYERS][BLOCK_BUFFER_SIZE / 2];

#define ME_SEND_BUF_SIZE 0x400

struct MeventServerSub
{
    s32 unk0;                       // 0x00
    u8 unk4;                        // 0x04
    u8 unk5;                        // 0x05
    u16 unk6;                       // 0x06
    u16 unk8;                       // 0x08
    u16 unkA;                       // 0x0A
    u16 unkC;                       // 0x0C
    u16 unkE;                       // 0x0E
    u16 unk10;                      // 0x10
    u16 unk12;                      // 0x12
    u16 unk14;                      // 0x14
    u16 unk16;                      // 0x16
    void *unk18;                    // 0x18
    void *unk1C;                    // 0x1C
    u32 (*recvFunc)(void *sub);     // 0x20
    u32 (*sendFunc)(void *sub);     // 0x24
};

struct MeventServerData
{
    u32 unk0;         // 0x00
    u32 result;       // 0x04
    u32 mainseqno;    // 0x08
    u32 cmdIndex;     // 0x0C
    const u8 *script; // 0x10
    void *unk14;      // 0x14
    void *unk18;      // 0x18
    void *unk1C;      // 0x1C
    void *unk20;      // 0x20
    u32 unk24;        // 0x24
    u32 unk28;        // 0x28
    u32 unk2C;        // 0x2C
    u32 unk30;        // 0x30
    u32 unk34;        // 0x34
    struct MeventServerSub sub; // 0x38
};

struct MeventCmd
{
    u32 id;
    u32 flag;
    u32 parameter;
};

extern EWRAM_DATA struct MeventServerData *gUnknown_2022930;

void mevent_srv_init_common(void *data, const u8 *script, s32 a, s32 b);
u32 mevent_srv_exec_common(void *data);
u32 common_mainseq_4(void *data);
bool32 mevent_receive_func(void *data);
bool32 mevent_send_func(void *data);
u32 mevent_srv_sub_recv(struct MeventServerSub *sub);
u32 mevent_srv_sub_send(struct MeventServerSub *sub);
void mevent_srv_sub_init(struct MeventServerSub *sub, s32 a, s32 b);
void MysteryGiftLink_InitSend(struct MeventServerSub *sub, u32 size, void *buffer, u32 size2);
void MysteryGiftLink_InitRecv(struct MeventServerSub *sub, u32 a, void *buffer);

void mevent_srv_init_wnews(void)
{
    gUnknown_2022930 = AllocZeroed(0x60);
    mevent_srv_init_common(gUnknown_2022930, gMysteryGiftServerScript_SendWonderNews, 0, 1);
}

void mevent_srv_new_wcard(void)
{
    gUnknown_2022930 = AllocZeroed(0x60);
    mevent_srv_init_common(gUnknown_2022930, gMysteryGiftServerScript_SendWonderCard, 0, 1);
}

u32 mevent_srv_common_do_exec(u16 *result)
{
    u32 status;

    if (gUnknown_2022930 == NULL)
        return 3;
    status = mevent_srv_exec_common(gUnknown_2022930);
    if (status == 3)
    {
        *result = gUnknown_2022930->result;
        mevent_srv_free_resources(gUnknown_2022930);
        Free(gUnknown_2022930);
        gUnknown_2022930 = NULL;
    }
    return status;
}

void mevent_srv_init_common(void *data, const u8 *script, s32 a, s32 b)
{
    struct MeventServerData *svr = data;

    svr->unk0 = 0;
    svr->mainseqno = 0;
    svr->unk18 = AllocZeroed(0xA4);
    svr->unk1C = AllocZeroed(0xE0);
    svr->unk14 = AllocZeroed(0x400);
    svr->unk20 = AllocZeroed(0x64);
    svr->script = script;
    svr->cmdIndex = 0;
    mevent_srv_sub_init(&svr->sub, a, b);
}

void mevent_srv_free_resources(void *data)
{
    struct MeventServerData *svr = data;

    Free(svr->unk18);
    Free(svr->unk1C);
    Free(svr->unk14);
    Free(svr->unk20);
}

void mevent_srv_common_init_send(void *data, u32 size, void *buffer, u32 size2)
{
    if (size2 > ME_SEND_BUF_SIZE)
        AGBAssert(sAssertFile, 0x101, sAssertExprSize, TRUE);
    MysteryGiftLink_InitSend(&((struct MeventServerData *)data)->sub, size, buffer, size2);
}

void *MysteryGiftServer_GetSendData(void *a, void *b)
{
    if (a == NULL)
        return b;
    return a;
}

u32 MysteryGiftServer_Compare(u32 a, u32 b)
{
    if (b < a)
        return 0;
    if (b == a)
        return 1;
    return 2;
}

u32 Server_Init(void *data)
{
    ((struct MeventServerData *)data)->mainseqno = 4;
    return 0;
}

u32 Server_Done(void *data)
{
    return 3;
}

u32 common_mainseq_2(void *data)
{
    struct MeventServerData *svr = data;

    if (mevent_srv_sub_recv(&svr->sub))
        svr->mainseqno = 4;
    return 1;
}

u32 common_mainseq_3(void *data)
{
    struct MeventServerData *svr = data;

    if (mevent_srv_sub_send(&svr->sub))
        svr->mainseqno = 4;
    return 1;
}

u32 mevent_srv_exec_common(void *data)
{
    struct MeventServerData *svr = data;
    u32 status;

    if (svr->mainseqno > 4)
        AGBAssert(sAssertFile, 0x228, sAssertExprMainseq, TRUE);
    status = sServerFuncs[svr->mainseqno](svr);
    if (svr->mainseqno > 4)
        AGBAssert(sAssertFile, 0x22A, sAssertExprMainseq, TRUE);
    return status;
}

u32 common_mainseq_4(void *data)
{
    struct MeventServerData *svr = data;
    struct MeventCmd *cmd = (struct MeventCmd *)&svr->script[svr->cmdIndex * 12];
    void *buf;

    svr->cmdIndex++;
    switch (cmd->id)
    {
    case 0:
        if (cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x162, sAssertExprParameter, TRUE);
        svr->mainseqno = 1;
        svr->result = cmd->flag;
        break;
    case 1:
        svr->mainseqno = 3;
        break;
    case 2:
        if (cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x16C, sAssertExprParameter, TRUE);
        MysteryGiftLink_InitRecv(&svr->sub, cmd->flag, svr->unk14);
        svr->mainseqno = 2;
        break;
    case 3:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x172, sAssertExprFlag, TRUE);
        svr->cmdIndex = 0;
        svr->script = cmd->parameter;
        break;
    case 5:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x178, sAssertExprFlag, TRUE);
        if (cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x179, sAssertExprParameter, TRUE);
        memcpy(svr->unk20, svr->unk14, 0x64);
        break;
    case 6:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x17E, sAssertExprFlag, TRUE);
        if (cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x17F, sAssertExprParameter, TRUE);
        svr->result = MysteryGift_ValidateLinkGameData(svr->unk20, FALSE);
        break;
    case 30:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x184, sAssertExprFlag, TRUE);
        if (cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x185, sAssertExprParameter, TRUE);
        svr->result = MysteryGift_ValidateLinkGameData(svr->unk20, TRUE);
        break;
    case 4:
        if (svr->result == cmd->flag)
        {
            svr->cmdIndex = 0;
            svr->script = cmd->parameter;
        }
        break;
    case 7:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x192, sAssertExprFlag, TRUE);
        buf = MysteryGiftServer_GetSendData(cmd->parameter, svr->unk18);
        svr->result = MysteryGift_CompareCardFlags(buf, svr->unk20, buf);
        break;
    case 8:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x198, sAssertExprFlag, TRUE);
        if (cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x199, sAssertExprParameter, TRUE);
        svr->result = *(u32 *)svr->unk14;
        break;
    case 9:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x19E, sAssertExprFlag, TRUE);
        buf = MysteryGiftServer_GetSendData(cmd->parameter, &svr->unk34);
        svr->result = MysteryGift_CheckStamps(buf, svr->unk20, buf);
        break;
    case 10:
        if (cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x1A5, sAssertExprParameter, TRUE);
        svr->result = MysteryGift_GetCardStatFromLinkData(svr->unk20, cmd->flag);
        break;
    case 11:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x1AA, sAssertExprFlag, TRUE);
        svr->result = MysteryGift_DoesQuestionnaireMatch(svr->unk20, cmd->parameter);
        break;
    case 12:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x1B0, sAssertExprFlag, TRUE);
        svr->result = MysteryGiftServer_Compare(cmd->parameter, *(u32 *)svr->unk14);
        break;
    case 14:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x1B6, sAssertExprFlag, TRUE);
        buf = MysteryGiftServer_GetSendData(cmd->parameter, svr->unk1C);
        mevent_srv_common_init_send(svr, 0x17, buf, 0xE0);
        break;
    case 13:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x1BC, sAssertExprFlag, TRUE);
        buf = MysteryGiftServer_GetSendData(cmd->parameter, svr->unk18);
        mevent_srv_common_init_send(svr, 0x16, buf, 0xA4);
        break;
    case 16:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x1C2, sAssertExprFlag, TRUE);
        buf = MysteryGiftServer_GetSendData(cmd->parameter, &svr->unk34);
        mevent_srv_common_init_send(svr, 0x18, buf, 4);
        break;
    case 15:
        buf = cmd->parameter;
        if (buf == NULL)
            mevent_srv_common_init_send(svr, 0x19, svr->unk24, svr->unk28);
        else
            mevent_srv_common_init_send(svr, 0x19, cmd->parameter, cmd->flag);
        break;
    case 18:
        buf = cmd->parameter;
        if (buf == NULL)
            mevent_srv_common_init_send(svr, 0x10, svr->unk2C, svr->unk30);
        else
            mevent_srv_common_init_send(svr, 0x10, cmd->parameter, cmd->flag);
        break;
    case 19:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x1D8, sAssertExprFlag, TRUE);
        mevent_srv_common_init_send(svr, 0x1A, cmd->parameter, 0xBC);
        break;
    case 20:
        mevent_srv_common_init_send(svr, 0x15, cmd->parameter, cmd->flag);
        break;
    case 17:
        mevent_srv_common_init_send(svr, 0x1C, cmd->parameter, cmd->flag);
        break;
    case 22:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x1E7, sAssertExprFlag, TRUE);
        memcpy(svr->unk18, cmd->parameter, 0xA4);
        break;
    case 23:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x1EC, sAssertExprFlag, TRUE);
        memcpy(svr->unk1C, cmd->parameter, 0xE0);
        break;
    case 21:
        if (cmd->flag != FALSE)
            AGBAssert(sAssertFile, 0x1F1, sAssertExprFlag, TRUE);
        svr->unk34 = *(u32 *)cmd->parameter;
        break;
    case 24:
        svr->unk24 = cmd->parameter;
        svr->unk28 = cmd->flag;
        break;
    case 25:
        svr->unk2C = cmd->parameter;
        svr->unk30 = cmd->flag;
        break;
    case 26:
        if (cmd->flag != FALSE || cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x200, sAssertExprFlagAndParameter, TRUE);
        memcpy(svr->unk18, GetSavedWonderCard(), 0xA4);
        DisableWonderCardSending(svr->unk18);
        break;
    case 27:
        if (cmd->flag != FALSE || cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x206, sAssertExprFlagAndParameter, TRUE);
        memcpy(svr->unk1C, GetSavedWonderNews(), 0xE0);
        break;
    case 28:
        if (cmd->flag != FALSE || cmd->parameter != NULL)
            AGBAssert(sAssertFile, 0x20B, sAssertExprFlagAndParameter, TRUE);
        svr->unk24 = (u32)GetSavedRamScriptIfValid();
        break;
    case 29:
        mevent_srv_common_init_send(svr, 0x1B, cmd->parameter, cmd->flag);
        break;
    default:
        break;
    }
    return 1;
}

#define MYSTERY_GIFT_SERVER_DATA __attribute__((section(".rodata.mystery_gift_server"), aligned(4)))

static const char sAssertFile[] MYSTERY_GIFT_SERVER_DATA = "mevent_server.c";

static const char sAssertExprSize[] MYSTERY_GIFT_SERVER_DATA = "size <= ME_SEND_BUF_SIZE";

static const char sAssertExprParameter[] MYSTERY_GIFT_SERVER_DATA = "cmd->parameter == NULL";

static const char sAssertExprFlag[] MYSTERY_GIFT_SERVER_DATA = "cmd->flag == FALSE";

static const char sAssertExprFlagAndParameter[] MYSTERY_GIFT_SERVER_DATA = "cmd->flag == FALSE && cmd->parameter == NULL";

static u32 (*const sServerFuncs[])(void *) MYSTERY_GIFT_SERVER_DATA = {
    Server_Init,
    Server_Done,
    common_mainseq_2,
    common_mainseq_3,
    common_mainseq_4,
};

static const char sAssertExprMainseq[] MYSTERY_GIFT_SERVER_DATA = "svr->mainseqno < NELEMS(func_tbl)";

#undef MYSTERY_GIFT_SERVER_DATA
