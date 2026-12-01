.class public Lcom/mediatek/ims/internal/ImsXuiManager;
.super Ljava/lang/Object;
.source "ImsXuiManager.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ImsXuiManager"

.field private static final MAX_PPHONE_NUM:I = 0x4

.field static sInstance:Lcom/mediatek/ims/internal/ImsXuiManager;


# instance fields
.field public mXui:[Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/mediatek/ims/internal/ImsXuiManager;->mXui:[Ljava/lang/String;

    .line 27
    return-void
.end method

.method public static getInstance()Lcom/mediatek/ims/internal/ImsXuiManager;
    .locals 1

    .line 35
    sget-object v0, Lcom/mediatek/ims/internal/ImsXuiManager;->sInstance:Lcom/mediatek/ims/internal/ImsXuiManager;

    if-nez v0, :cond_0

    .line 36
    new-instance v0, Lcom/mediatek/ims/internal/ImsXuiManager;

    invoke-direct {v0}, Lcom/mediatek/ims/internal/ImsXuiManager;-><init>()V

    sput-object v0, Lcom/mediatek/ims/internal/ImsXuiManager;->sInstance:Lcom/mediatek/ims/internal/ImsXuiManager;

    .line 39
    :cond_0
    sget-object v0, Lcom/mediatek/ims/internal/ImsXuiManager;->sInstance:Lcom/mediatek/ims/internal/ImsXuiManager;

    return-object v0
.end method


# virtual methods
.method public getSelfIdentifyUri(I)[Landroid/net/Uri;
    .locals 11
    .param p1, "phoneId"    # I

    .line 88
    const/4 v0, 0x0

    const-string v1, "ImsXuiManager"

    if-ltz p1, :cond_5

    iget-object v2, p0, Lcom/mediatek/ims/internal/ImsXuiManager;->mXui:[Ljava/lang/String;

    array-length v2, v2

    if-lt p1, v2, :cond_0

    goto :goto_2

    .line 92
    :cond_0
    iget-object v2, p0, Lcom/mediatek/ims/internal/ImsXuiManager;->mXui:[Ljava/lang/String;

    aget-object v2, v2, p1

    .line 93
    .local v2, "xui":Ljava/lang/String;
    if-nez v2, :cond_1

    .line 94
    return-object v0

    .line 96
    :cond_1
    const-string v0, ","

    invoke-virtual {v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 97
    .local v0, "ids":[Ljava/lang/String;
    array-length v3, v0

    .line 98
    .local v3, "len":I
    new-array v4, v3, [Landroid/net/Uri;

    .line 100
    .local v4, "uris":[Landroid/net/Uri;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    if-ge v5, v3, :cond_4

    .line 101
    aget-object v6, v0, v5

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 102
    .local v6, "uri":Landroid/net/Uri;
    invoke-virtual {v6}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v7

    .line 103
    .local v7, "number":Ljava/lang/String;
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 104
    const-string v8, "empty XUI"

    invoke-static {v1, v8}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    goto :goto_1

    .line 107
    :cond_2
    const-string v8, "[@;:]"

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 108
    .local v8, "numberParts":[Ljava/lang/String;
    array-length v9, v8

    if-nez v9, :cond_3

    .line 109
    const-string v9, "no number in XUI handle"

    invoke-static {v1, v9}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    goto :goto_1

    .line 113
    :cond_3
    aput-object v6, v4, v5

    .line 115
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "IMS: getSelfIdentifyUri() uri = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    aget-object v10, v4, v5

    invoke-static {v1, v10}, Landroid/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    .end local v6    # "uri":Landroid/net/Uri;
    .end local v7    # "number":Ljava/lang/String;
    .end local v8    # "numberParts":[Ljava/lang/String;
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 117
    .end local v5    # "i":I
    :cond_4
    return-object v4

    .line 89
    .end local v0    # "ids":[Ljava/lang/String;
    .end local v2    # "xui":Ljava/lang/String;
    .end local v3    # "len":I
    .end local v4    # "uris":[Landroid/net/Uri;
    :cond_5
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IMS: getSelfIdentifyUri() invalid phone Id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    return-object v0
.end method

.method public getXui(I)Ljava/lang/String;
    .locals 1
    .param p1, "phoneId"    # I

    .line 48
    iget-object v0, p0, Lcom/mediatek/ims/internal/ImsXuiManager;->mXui:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public setXui(ILjava/lang/String;)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "xui"    # Ljava/lang/String;

    .line 79
    iget-object v0, p0, Lcom/mediatek/ims/internal/ImsXuiManager;->mXui:[Ljava/lang/String;

    aput-object p2, v0, p1

    .line 81
    return-void
.end method
