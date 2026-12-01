.class Lcom/mediatek/wfo/impl/ImsLocationHandler$3;
.super Ljava/lang/Object;
.source "ImsLocationHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/wfo/impl/ImsLocationHandler;->pollLocationInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/wfo/impl/ImsLocationHandler;

.field final synthetic val$LocationInfoQueueCopy:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/mediatek/wfo/impl/ImsLocationHandler;Ljava/util/List;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mediatek/wfo/impl/ImsLocationHandler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1036
    iput-object p1, p0, Lcom/mediatek/wfo/impl/ImsLocationHandler$3;->this$0:Lcom/mediatek/wfo/impl/ImsLocationHandler;

    iput-object p2, p0, Lcom/mediatek/wfo/impl/ImsLocationHandler$3;->val$LocationInfoQueueCopy:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1038
    iget-object v0, p0, Lcom/mediatek/wfo/impl/ImsLocationHandler$3;->val$LocationInfoQueueCopy:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 1039
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pollLocationInfo: queue size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/wfo/impl/ImsLocationHandler$3;->val$LocationInfoQueueCopy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1040
    iget-object v0, p0, Lcom/mediatek/wfo/impl/ImsLocationHandler$3;->this$0:Lcom/mediatek/wfo/impl/ImsLocationHandler;

    invoke-static {v0}, Lcom/mediatek/wfo/impl/ImsLocationHandler;->-$$Nest$fgetmLocationInfoCache(Lcom/mediatek/wfo/impl/ImsLocationHandler;)Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;

    move-result-object v0

    .line 1041
    .local v0, "cacheInfo":Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;
    invoke-virtual {v0}, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->isEmpty()Z

    move-result v2

    .line 1042
    .local v2, "isCacheEmpty":Z
    iget-object v3, p0, Lcom/mediatek/wfo/impl/ImsLocationHandler$3;->val$LocationInfoQueueCopy:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;

    .line 1043
    .local v4, "locationInfo":Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;
    const/16 v5, 0xbbc

    const/4 v6, 0x0

    if-nez v2, :cond_0

    iget-wide v7, v0, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mLatitude:D

    iget-wide v9, v4, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mLatitude:D

    cmpl-double v7, v7, v9

    if-nez v7, :cond_0

    iget-wide v7, v0, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mLongitude:D

    iget-wide v9, v4, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mLongitude:D

    cmpl-double v7, v7, v9

    if-nez v7, :cond_0

    .line 1045
    const-string v7, "pollLocationInfo: no need Geocoder the same location"

    invoke-static {v1, v7}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1047
    iget v7, v4, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mSimIdx:I

    iput v7, v0, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mSimIdx:I

    .line 1048
    iget v7, v4, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mAccountId:I

    iput v7, v0, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mAccountId:I

    .line 1049
    iget v7, v4, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mBroadcastFlag:I

    iput v7, v0, Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;->mBroadcastFlag:I

    .line 1050
    iget-object v7, p0, Lcom/mediatek/wfo/impl/ImsLocationHandler$3;->this$0:Lcom/mediatek/wfo/impl/ImsLocationHandler;

    invoke-virtual {v7, v5, v6, v6, v0}, Lcom/mediatek/wfo/impl/ImsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    .line 1052
    :cond_0
    iget-object v7, p0, Lcom/mediatek/wfo/impl/ImsLocationHandler$3;->this$0:Lcom/mediatek/wfo/impl/ImsLocationHandler;

    invoke-static {v7, v4}, Lcom/mediatek/wfo/impl/ImsLocationHandler;->-$$Nest$mgetGeoLocationFromLatLong(Lcom/mediatek/wfo/impl/ImsLocationHandler;Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;)Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;

    move-result-object v7

    .line 1053
    .local v7, "res":Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;
    if-eqz v7, :cond_1

    .line 1054
    iget-object v8, p0, Lcom/mediatek/wfo/impl/ImsLocationHandler$3;->this$0:Lcom/mediatek/wfo/impl/ImsLocationHandler;

    invoke-virtual {v8, v5, v6, v6, v7}, Lcom/mediatek/wfo/impl/ImsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/Message;->sendToTarget()V

    .line 1057
    .end local v4    # "locationInfo":Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;
    .end local v7    # "res":Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;
    :cond_1
    :goto_1
    goto :goto_0

    .line 1059
    .end local v0    # "cacheInfo":Lcom/mediatek/wfo/impl/ImsLocationHandler$LocationInfo;
    .end local v2    # "isCacheEmpty":Z
    :cond_2
    return-void
.end method
