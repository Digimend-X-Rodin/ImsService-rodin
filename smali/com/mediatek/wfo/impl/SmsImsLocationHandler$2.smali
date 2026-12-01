.class Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;
.super Ljava/lang/Object;
.source "SmsImsLocationHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->pollLocationInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

.field final synthetic val$LocationInfoQueueCopy:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Ljava/util/List;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mediatek/wfo/impl/SmsImsLocationHandler;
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

    .line 414
    iput-object p1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    iput-object p2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;->val$LocationInfoQueueCopy:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 416
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;->val$LocationInfoQueueCopy:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 417
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pollLocationInfo: queue size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;->val$LocationInfoQueueCopy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmsImsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;->val$LocationInfoQueueCopy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    .line 419
    .local v1, "locationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    const/4 v3, 0x1

    iget v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mSimIdx:I

    const-string v5, "mtk_carrier_need_geocoder_location"

    invoke-static {v2, v5, v3, v4}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->-$$Nest$mgetBooleanCarrierConfig(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Ljava/lang/String;ZI)Z

    move-result v2

    .line 423
    .local v2, "isNeedGeoCoder":Z
    if-eqz v2, :cond_0

    .line 424
    iget-object v3, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    invoke-static {v3, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->-$$Nest$mgetGeoLocationFromLatLong(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;)Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    move-result-object v3

    .local v3, "res":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    goto :goto_1

    .line 426
    .end local v3    # "res":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    :cond_0
    move-object v3, v1

    .line 428
    .restart local v3    # "res":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    :goto_1
    if-eqz v3, :cond_1

    .line 429
    iget-object v4, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    const/16 v5, 0xbbc

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v6, v3}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Message;->sendToTarget()V

    .line 431
    .end local v1    # "locationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    .end local v2    # "isNeedGeoCoder":Z
    .end local v3    # "res":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    :cond_1
    goto :goto_0

    .line 433
    :cond_2
    return-void
.end method
