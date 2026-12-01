.class public Lcom/mediatek/ims/feature/MtkImsSmsImpl;
.super Landroid/telephony/ims/stub/ImsSmsImplBase;
.source "MtkImsSmsImpl.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field private static final ENG:Z

.field private static final LOG_TAG:Ljava/lang/String; = "MtkImsSmsImpl"

.field private static sMtkImsSmsImpltances:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/mediatek/ims/feature/MtkImsSmsImpl;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mContext:Landroid/content/Context;

.field private mImsServiceImpl:Lcom/mediatek/ims/ImsService;

.field private mInboundSmsFormat:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mIsReady:Z

.field private mNextToken:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mPhoneId:I

.field private mToken:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 77
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->ENG:Z

    .line 83
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->sMtkImsSmsImpltances:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 104
    invoke-direct {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;-><init>()V

    .line 79
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    .line 80
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    .line 82
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mIsReady:Z

    .line 85
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mToken:Ljava/util/concurrent/ConcurrentHashMap;

    .line 86
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mNextToken:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 87
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mInboundSmsFormat:Ljava/util/concurrent/ConcurrentHashMap;

    .line 105
    invoke-virtual {p0, v0, p1, v0}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->configure(Landroid/content/Context;ILcom/mediatek/ims/ImsService;)V

    .line 106
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILcom/mediatek/ims/ImsService;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I
    .param p3, "service"    # Lcom/mediatek/ims/ImsService;

    .line 100
    invoke-direct {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;-><init>()V

    .line 79
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    .line 80
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    .line 82
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mIsReady:Z

    .line 85
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mToken:Ljava/util/concurrent/ConcurrentHashMap;

    .line 86
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mNextToken:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 87
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mInboundSmsFormat:Ljava/util/concurrent/ConcurrentHashMap;

    .line 101
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->configure(Landroid/content/Context;ILcom/mediatek/ims/ImsService;)V

    .line 102
    return-void
.end method

.method public static getInstance(Landroid/content/Context;ILcom/mediatek/ims/ImsService;)Lcom/mediatek/ims/feature/MtkImsSmsImpl;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I
    .param p2, "service"    # Lcom/mediatek/ims/ImsService;

    .line 91
    sget-object v0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->sMtkImsSmsImpltances:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    sget-object v0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->sMtkImsSmsImpltances:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;

    .line 93
    .local v0, "m":Lcom/mediatek/ims/feature/MtkImsSmsImpl;
    return-object v0

    .line 95
    .end local v0    # "m":Lcom/mediatek/ims/feature/MtkImsSmsImpl;
    :cond_0
    sget-object v0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->sMtkImsSmsImpltances:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/mediatek/ims/feature/MtkImsSmsImpl;

    invoke-direct {v2, p0, p1, p2}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;-><init>(Landroid/content/Context;ILcom/mediatek/ims/ImsService;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->sMtkImsSmsImpltances:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;

    return-object v0
.end method

.method private log(Ljava/lang/String;)V
    .locals 2
    .param p1, "msg"    # Ljava/lang/String;

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsSmsImpl"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    return-void
.end method

.method private loge(Ljava/lang/String;)V
    .locals 2
    .param p1, "msg"    # Ljava/lang/String;

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsSmsImpl"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    return-void
.end method

.method private static resultToCauseForCdma(I)I
    .locals 1
    .param p0, "rc"    # I

    .line 319
    packed-switch p0, :pswitch_data_0

    .line 329
    :pswitch_0
    const/16 v0, 0x27

    return v0

    .line 326
    :pswitch_1
    const/4 v0, 0x4

    return v0

    .line 324
    :pswitch_2
    const/16 v0, 0x23

    return v0

    .line 322
    :pswitch_3
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static resultToCauseForGsm(I)I
    .locals 1
    .param p0, "rc"    # I

    .line 334
    packed-switch p0, :pswitch_data_0

    .line 342
    :pswitch_0
    const/16 v0, 0xff

    return v0

    .line 339
    :pswitch_1
    const/16 v0, 0xd3

    return v0

    .line 337
    :pswitch_2
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public acknowledgeSms(III)V
    .locals 5
    .param p1, "token"    # I
    .param p2, "messageRef"    # I
    .param p3, "result"    # I

    .line 245
    iget-boolean v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mIsReady:Z

    if-eqz v0, :cond_3

    .line 248
    iget-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mInboundSmsFormat:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 249
    .local v0, "format":Ljava/lang/String;
    const/4 v1, 0x1

    if-ne p3, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 250
    .local v1, "ok":Z
    :goto_0
    const-string v2, "3gpp"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 251
    invoke-static {p3}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->resultToCauseForGsm(I)I

    move-result v2

    .line 252
    .local v2, "cause":I
    iget-object v3, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    iget v4, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    invoke-virtual {v3, v4, v1, v2}, Lcom/mediatek/ims/ImsService;->acknowledgeLastIncomingGsmSms(IZI)V

    .line 253
    .end local v2    # "cause":I
    goto :goto_1

    :cond_1
    const-string v2, "3gpp2"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 254
    invoke-static {p3}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->resultToCauseForCdma(I)I

    move-result v2

    .line 255
    .restart local v2    # "cause":I
    iget-object v3, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    iget v4, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    invoke-virtual {v3, v4, v1, v2}, Lcom/mediatek/ims/ImsService;->acknowledgeLastIncomingCdmaSms(IZI)V

    .line 257
    .end local v2    # "cause":I
    goto :goto_1

    .line 258
    :cond_2
    const-string v2, "SMS format error."

    invoke-direct {p0, v2}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->loge(Ljava/lang/String;)V

    .line 260
    :goto_1
    return-void

    .line 246
    .end local v0    # "format":Ljava/lang/String;
    .end local v1    # "ok":Z
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "onReady is not called yet"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public acknowledgeSmsReport(III)V
    .locals 2
    .param p1, "token"    # I
    .param p2, "messageRef"    # I
    .param p3, "result"    # I

    .line 232
    iget-boolean v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mIsReady:Z

    if-eqz v0, :cond_0

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "acknowledgeSmsReport toke="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",messageRef="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->log(Ljava/lang/String;)V

    .line 239
    iget-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mToken:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->acknowledgeSms(III)V

    .line 241
    return-void

    .line 233
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "onReady is not called yet"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public configure(Landroid/content/Context;ILcom/mediatek/ims/ImsService;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I
    .param p3, "service"    # Lcom/mediatek/ims/ImsService;

    .line 109
    iput-object p3, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    .line 110
    iput p2, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    .line 111
    iput-object p1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mContext:Landroid/content/Context;

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "configure phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->log(Ljava/lang/String;)V

    .line 113
    return-void
.end method

.method public getSmsFormat()Ljava/lang/String;
    .locals 8

    .line 270
    iget-boolean v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mIsReady:Z

    if-eqz v0, :cond_4

    .line 273
    const/4 v0, 0x0

    .line 274
    .local v0, "is3GPP2Format":Z
    sget-object v1, Lcom/mediatek/ims/OperatorUtils$OPID;->OP236:Lcom/mediatek/ims/OperatorUtils$OPID;

    iget v2, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    invoke-static {v1, v2}, Lcom/mediatek/ims/OperatorUtils;->isMatched(Lcom/mediatek/ims/OperatorUtils$OPID;I)Z

    move-result v1

    .line 275
    .local v1, "isOp236":Z
    const-string v2, ""

    const/4 v3, 0x1

    if-ne v3, v1, :cond_0

    .line 276
    iget v4, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    add-int/2addr v4, v3

    .line 277
    .local v4, "slotId":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "vendor.ril.no.smsc."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 278
    .local v5, "smscName":Ljava/lang/String;
    invoke-static {v5, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 279
    .local v6, "smscValue":Ljava/lang/String;
    const-string v7, "1"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 280
    const/4 v0, 0x1

    .line 283
    .end local v4    # "slotId":I
    .end local v5    # "smscName":Ljava/lang/String;
    .end local v6    # "smscValue":Ljava/lang/String;
    :cond_0
    const-string v4, "persist.vendor.radio.smsformat"

    invoke-static {v4, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 284
    .local v2, "smsFormat":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mPhoneId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",is3GPP2Format:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",format:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->log(Ljava/lang/String;)V

    .line 285
    const-string v4, "3gpp2"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 286
    const-string v2, "3gpp2"

    goto :goto_0

    .line 287
    :cond_1
    const-string v4, "3gpp"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 288
    const-string v2, "3gpp"

    goto :goto_0

    .line 290
    :cond_2
    if-ne v3, v0, :cond_3

    .line 291
    const-string v2, "3gpp2"

    goto :goto_0

    .line 293
    :cond_3
    const-string v2, "3gpp"

    .line 296
    :goto_0
    return-object v2

    .line 271
    .end local v0    # "is3GPP2Format":Z
    .end local v1    # "isOp236":Z
    .end local v2    # "smsFormat":Ljava/lang/String;
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "onReady is not called yet"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public newImsSmsInd([BLjava/lang/String;)V
    .locals 3
    .param p1, "pdu"    # [B
    .param p2, "format"    # Ljava/lang/String;

    .line 214
    iget-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mNextToken:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 215
    .local v0, "token":I
    iget-object v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mInboundSmsFormat:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    invoke-virtual {p0, v0, p2, p1}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->onSmsReceived(ILjava/lang/String;[B)V

    .line 217
    return-void
.end method

.method public newStatusReportInd([BLjava/lang/String;)V
    .locals 8
    .param p1, "pdu"    # [B
    .param p2, "format"    # Ljava/lang/String;

    .line 176
    const/4 v0, 0x0

    .line 177
    .local v0, "sms":Lcom/android/internal/telephony/SmsMessageBase;
    const-string v1, "3gpp"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "3gpp2"

    if-eqz v2, :cond_0

    .line 178
    nop

    .line 179
    invoke-static {p1}, Lcom/android/internal/telephony/gsm/SmsMessage;->createFromPdu([B)Lcom/android/internal/telephony/gsm/SmsMessage;

    move-result-object v0

    goto :goto_0

    .line 180
    :cond_0
    invoke-virtual {v3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 181
    nop

    .line 182
    invoke-static {p1}, Lcom/android/internal/telephony/cdma/SmsMessage;->createFromPdu([B)Lcom/android/internal/telephony/cdma/SmsMessage;

    move-result-object v0

    .line 184
    :cond_1
    :goto_0
    const/4 v2, 0x1

    .line 185
    .local v2, "mayAckHere":Z
    if-eqz v0, :cond_3

    .line 186
    iget v4, v0, Lcom/android/internal/telephony/SmsMessageBase;->mMessageRef:I

    .line 188
    .local v4, "messageRef":I
    iget-object v5, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mToken:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, -0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 189
    .local v5, "token":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "newStatusReportInd token="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", messageRef="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", pdu: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 190
    invoke-static {p1}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 189
    invoke-direct {p0, v6}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->log(Ljava/lang/String;)V

    .line 191
    if-ltz v5, :cond_2

    .line 192
    const/4 v2, 0x0

    .line 193
    iget-object v6, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mInboundSmsFormat:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    invoke-virtual {p0, v5, v4, p2, p1}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->onSmsStatusReportReceived(IILjava/lang/String;[B)V

    goto :goto_1

    .line 196
    :cond_2
    const-string v6, "newStatusReportInd, token < 0, shouldn\'t be here"

    invoke-direct {p0, v6}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->loge(Ljava/lang/String;)V

    .line 198
    .end local v4    # "messageRef":I
    .end local v5    # "token":I
    :goto_1
    goto :goto_2

    .line 199
    :cond_3
    const-string v4, "newStatusReportInd, sms is null, shouldn\'t be here"

    invoke-direct {p0, v4}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->loge(Ljava/lang/String;)V

    .line 201
    :goto_2
    if-eqz v2, :cond_6

    .line 202
    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_4

    .line 203
    iget-object v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    iget v3, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    const/4 v5, 0x1

    invoke-virtual {v1, v3, v4, v5}, Lcom/mediatek/ims/ImsService;->acknowledgeLastIncomingGsmSms(IZI)V

    goto :goto_3

    .line 204
    :cond_4
    invoke-virtual {v3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 205
    iget-object v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    iget v3, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    .line 206
    const/4 v5, 0x2

    invoke-virtual {v1, v3, v4, v5}, Lcom/mediatek/ims/ImsService;->acknowledgeLastIncomingCdmaSms(IZI)V

    goto :goto_3

    .line 208
    :cond_5
    const-string v1, "SMS format error."

    invoke-direct {p0, v1}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->loge(Ljava/lang/String;)V

    .line 211
    :cond_6
    :goto_3
    return-void
.end method

.method public onReady()V
    .locals 1

    .line 306
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mIsReady:Z

    .line 307
    const-string v0, "onReady"

    invoke-direct {p0, v0}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->log(Ljava/lang/String;)V

    .line 308
    return-void
.end method

.method public sendSms(IILjava/lang/String;Ljava/lang/String;Z[B)V
    .locals 10
    .param p1, "token"    # I
    .param p2, "messageRef"    # I
    .param p3, "format"    # Ljava/lang/String;
    .param p4, "smsc"    # Ljava/lang/String;
    .param p5, "isRetry"    # Z
    .param p6, "pdu"    # [B

    .line 131
    iget-boolean v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mIsReady:Z

    if-eqz v0, :cond_6

    .line 135
    const/4 v0, 0x0

    .line 136
    .local v0, "sms":Lcom/android/internal/telephony/SmsMessageBase;
    const-string v1, "3gpp"

    invoke-virtual {v1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 137
    move-object v1, p4

    .line 138
    .local v1, "rawSmsc":Ljava/lang/String;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 139
    :cond_0
    const-string v1, "00"

    .line 141
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {p6 .. p6}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 142
    .local v2, "rawPduStr":Ljava/lang/String;
    nop

    .line 144
    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 143
    invoke-static {v3}, Lcom/android/internal/telephony/gsm/SmsMessage;->createFromPdu([B)Lcom/android/internal/telephony/gsm/SmsMessage;

    move-result-object v0

    .end local v1    # "rawSmsc":Ljava/lang/String;
    .end local v2    # "rawPduStr":Ljava/lang/String;
    goto :goto_0

    .line 145
    :cond_2
    const-string v1, "3gpp2"

    invoke-virtual {v1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 146
    nop

    .line 147
    invoke-static/range {p6 .. p6}, Lcom/android/internal/telephony/cdma/SmsMessage;->createFromPdu([B)Lcom/android/internal/telephony/cdma/SmsMessage;

    move-result-object v0

    move-object v9, v0

    goto :goto_1

    .line 145
    :cond_3
    :goto_0
    move-object v9, v0

    .line 149
    .end local v0    # "sms":Lcom/android/internal/telephony/SmsMessageBase;
    .local v9, "sms":Lcom/android/internal/telephony/SmsMessageBase;
    :goto_1
    if-eqz v9, :cond_5

    .line 150
    invoke-virtual {v9}, Lcom/android/internal/telephony/SmsMessageBase;->getRecipientAddress()Ljava/lang/String;

    move-result-object v1

    .line 152
    .local v1, "destAddress":Ljava/lang/String;
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    invoke-virtual {v0}, Lcom/mediatek/ims/ImsService;->getMwiService()Lcom/mediatek/wfo/IMwiService;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 153
    iget-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    invoke-virtual {v0}, Lcom/mediatek/ims/ImsService;->getMwiService()Lcom/mediatek/wfo/IMwiService;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    invoke-interface {v0, v2, v1}, Lcom/mediatek/wfo/IMwiService;->requestSmsLocation(ILjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 157
    :cond_4
    goto :goto_2

    .line 155
    :catch_0
    move-exception v0

    .line 156
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "can\'t requestSmsLocation "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->log(Ljava/lang/String;)V

    .line 160
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "destAddress":Ljava/lang/String;
    :cond_5
    :goto_2
    iget-object v1, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mImsServiceImpl:Lcom/mediatek/ims/ImsService;

    iget v2, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mPhoneId:I

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    move-object/from16 v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/mediatek/ims/ImsService;->sendSms(IIILjava/lang/String;Ljava/lang/String;Z[B)V

    .line 161
    return-void

    .line 132
    .end local v9    # "sms":Lcom/android/internal/telephony/SmsMessageBase;
    :cond_6
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "onReady is not called yet"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public sendSmsRsp(IIII)V
    .locals 3
    .param p1, "token"    # I
    .param p2, "messageRef"    # I
    .param p3, "status"    # I
    .param p4, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendSmsRsp toke="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",messageRef="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->log(Ljava/lang/String;)V

    .line 168
    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    .line 169
    iget-object v0, p0, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->mToken:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/ims/feature/MtkImsSmsImpl;->onSendSmsResult(IIII)V

    .line 173
    return-void
.end method
