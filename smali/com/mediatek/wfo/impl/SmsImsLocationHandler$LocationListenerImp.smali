.class Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;
.super Ljava/lang/Object;
.source "SmsImsLocationHandler.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/wfo/impl/SmsImsLocationHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LocationListenerImp"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;


# direct methods
.method private constructor <init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 196
    iput-object p1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Lcom/mediatek/wfo/impl/SmsImsLocationHandler-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;-><init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;)V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .locals 5
    .param p1, "location"    # Landroid/location/Location;

    .line 201
    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v0

    .line 202
    .local v0, "newFlpTime":J
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onLocationChanged newFlpTime: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SmsImsLocationHandler"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    invoke-static {v2}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->-$$Nest$mcancelLocationRequest(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;)V

    .line 207
    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    const/16 v3, 0xbb9

    invoke-virtual {v2, v3}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->removeMessages(I)V

    .line 209
    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    const/16 v3, 0xbba

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v4, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 210
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 211
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 3
    .param p1, "provider"    # Ljava/lang/String;

    .line 215
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProviderDisabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 216
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 3
    .param p1, "provider"    # Ljava/lang/String;

    .line 220
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProviderEnabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 221
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "provider"    # Ljava/lang/String;
    .param p2, "status"    # I
    .param p3, "extras"    # Landroid/os/Bundle;

    .line 225
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onStatusChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 226
    return-void
.end method
