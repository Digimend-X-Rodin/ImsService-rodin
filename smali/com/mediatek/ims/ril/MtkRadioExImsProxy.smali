.class public Lcom/mediatek/ims/ril/MtkRadioExImsProxy;
.super Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;
.source "MtkRadioExImsProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MtkRadioExImsProxy"


# instance fields
.field private volatile mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;-><init>()V

    .line 44
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    return-void
.end method

.method static synthetic lambda$vtEmergencyDial$0(I)[Ljava/lang/String;
    .locals 1
    .param p0, "x$0"    # I

    .line 550
    new-array v0, p0, [Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public acknowledgeLastIncomingCdmaSmsEx(IZI)V
    .locals 3
    .param p1, "serial"    # I
    .param p2, "success"    # Z
    .param p3, "cause"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 158
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 159
    new-instance v0, Landroid/hardware/radio/messaging/CdmaSmsAck;

    invoke-direct {v0}, Landroid/hardware/radio/messaging/CdmaSmsAck;-><init>()V

    .line 161
    .local v0, "msg":Landroid/hardware/radio/messaging/CdmaSmsAck;
    iput-boolean p2, v0, Landroid/hardware/radio/messaging/CdmaSmsAck;->errorClass:Z

    .line 162
    iput p3, v0, Landroid/hardware/radio/messaging/CdmaSmsAck;->smsCauseCode:I

    .line 163
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v2, 0x1

    invoke-interface {v1, p1, v0, v2}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->acknowledgeLastIncomingCdmaSmsEx(ILandroid/hardware/radio/messaging/CdmaSmsAck;I)V

    .line 166
    .end local v0    # "msg":Landroid/hardware/radio/messaging/CdmaSmsAck;
    :cond_1
    return-void
.end method

.method public acknowledgeLastIncomingGsmSmsEx(IZI)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "success"    # Z
    .param p3, "cause"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 184
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 185
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 186
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->acknowledgeLastIncomingGsmSmsEx(IZII)V

    .line 189
    :cond_1
    return-void
.end method

.method public cancelUssi(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 373
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 374
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 375
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->cancelUssi(II)V

    .line 377
    :cond_1
    return-void
.end method

.method public clear()V
    .locals 1

    .line 96
    invoke-super {p0}, Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;->clear()V

    .line 97
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    .line 98
    return-void
.end method

.method public conferenceDial(I[Ljava/lang/String;IZ)V
    .locals 3
    .param p1, "serial"    # I
    .param p2, "participants"    # [Ljava/lang/String;
    .param p3, "clirMode"    # I
    .param p4, "isVideoCall"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 574
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 576
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 577
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/voice/ConferenceDial;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/voice/ConferenceDial;-><init>()V

    .line 579
    .local v0, "dialInfo":Lvendor/mediatek/hardware/mtkradioex/voice/ConferenceDial;
    iput p3, v0, Lvendor/mediatek/hardware/mtkradioex/voice/ConferenceDial;->clir:I

    .line 580
    iput-boolean p4, v0, Lvendor/mediatek/hardware/mtkradioex/voice/ConferenceDial;->isVideoCall:Z

    .line 581
    iput-object p2, v0, Lvendor/mediatek/hardware/mtkradioex/voice/ConferenceDial;->dialNumbers:[Ljava/lang/String;

    .line 583
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v2, 0x1

    invoke-interface {v1, p1, v0, v2}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->conferenceDial(ILvendor/mediatek/hardware/mtkradioex/voice/ConferenceDial;I)V

    .line 586
    .end local v0    # "dialInfo":Lvendor/mediatek/hardware/mtkradioex/voice/ConferenceDial;
    :cond_1
    return-void
.end method

.method public controlCall(III)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "controlType"    # I
    .param p3, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 597
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 599
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 600
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->controlCall(IIII)V

    .line 603
    :cond_1
    return-void
.end method

.method public controlImsConferenceCallMember(IIILjava/lang/String;I)V
    .locals 8
    .param p1, "serial"    # I
    .param p2, "controlType"    # I
    .param p3, "confCallId"    # I
    .param p4, "address"    # Ljava/lang/String;
    .param p5, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 616
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 618
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 619
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v7, 0x1

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    .end local p1    # "serial":I
    .end local p2    # "controlType":I
    .end local p3    # "confCallId":I
    .end local p4    # "address":Ljava/lang/String;
    .end local p5    # "callId":I
    .local v2, "serial":I
    .local v3, "controlType":I
    .local v4, "confCallId":I
    .local v5, "address":Ljava/lang/String;
    .local v6, "callId":I
    invoke-interface/range {v1 .. v7}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->controlImsConferenceCallMember(IIILjava/lang/String;II)V

    goto :goto_0

    .line 618
    .end local v2    # "serial":I
    .end local v3    # "controlType":I
    .end local v4    # "confCallId":I
    .end local v5    # "address":Ljava/lang/String;
    .end local v6    # "callId":I
    .restart local p1    # "serial":I
    .restart local p2    # "controlType":I
    .restart local p3    # "confCallId":I
    .restart local p4    # "address":Ljava/lang/String;
    .restart local p5    # "callId":I
    :cond_1
    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    .line 622
    .end local p1    # "serial":I
    .end local p2    # "controlType":I
    .end local p3    # "confCallId":I
    .end local p4    # "address":Ljava/lang/String;
    .end local p5    # "callId":I
    .restart local v2    # "serial":I
    .restart local v3    # "controlType":I
    .restart local v4    # "confCallId":I
    .restart local v5    # "address":Ljava/lang/String;
    .restart local v6    # "callId":I
    :goto_0
    return-void
.end method

.method public dialWithSipUri(ILjava/lang/String;)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "address"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 632
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 634
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 635
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->dialWithSipUri(ILjava/lang/String;I)V

    .line 638
    :cond_1
    return-void
.end method

.method public eccRedialApprove(III)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "approve"    # I
    .param p3, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 649
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 651
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 652
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->eccRedialApprove(IIII)V

    .line 655
    :cond_1
    return-void
.end method

.method public forceReleaseCall(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 663
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 665
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 666
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->forceReleaseCall(III)V

    .line 669
    :cond_1
    return-void
.end method

.method public getAidl()Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    return-object v0
.end method

.method public getBarringCalls(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "serviceClass"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 427
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 428
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 429
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->getBarringCalls(III)V

    .line 432
    :cond_1
    return-void
.end method

.method public getImsCfgFeatureValue(III)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "featureId"    # I
    .param p3, "network"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 801
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 803
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 804
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->getImsCfgFeatureValue(IIII)V

    .line 807
    :cond_1
    return-void
.end method

.method public getImsCfgProvisionValue(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "configId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 817
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 819
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 820
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->getImsCfgProvisionValue(III)V

    .line 823
    :cond_1
    return-void
.end method

.method public getImsCfgResourceCapValue(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "featureId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 833
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 835
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 836
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->getImsCfgResourceCapValue(III)V

    .line 839
    :cond_1
    return-void
.end method

.method public getVoiceDomainPreference(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 851
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 853
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 854
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->getVoiceDomainPreference(II)V

    .line 857
    :cond_1
    return-void
.end method

.method public getXcapStatus(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 385
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 386
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 387
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->getXcapStatus(II)V

    .line 389
    :cond_1
    return-void
.end method

.method public imsBearerStateConfirm(IIII)V
    .locals 7
    .param p1, "serial"    # I
    .param p2, "aid"    # I
    .param p3, "action"    # I
    .param p4, "status"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 121
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 122
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v6, 0x1

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .end local p1    # "serial":I
    .end local p2    # "aid":I
    .end local p3    # "action":I
    .end local p4    # "status":I
    .local v2, "serial":I
    .local v3, "aid":I
    .local v4, "action":I
    .local v5, "status":I
    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->imsBearerStateConfirm(IIIII)V

    goto :goto_0

    .line 121
    .end local v2    # "serial":I
    .end local v3    # "aid":I
    .end local v4    # "action":I
    .end local v5    # "status":I
    .restart local p1    # "serial":I
    .restart local p2    # "aid":I
    .restart local p3    # "action":I
    .restart local p4    # "status":I
    :cond_1
    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .line 125
    .end local p1    # "serial":I
    .end local p2    # "aid":I
    .end local p3    # "action":I
    .end local p4    # "status":I
    .restart local v2    # "serial":I
    .restart local v3    # "aid":I
    .restart local v4    # "action":I
    .restart local v5    # "status":I
    :goto_0
    return-void
.end method

.method public imsEctCommand(ILjava/lang/String;I)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "number"    # Ljava/lang/String;
    .param p3, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 680
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 682
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 683
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->imsEctCommand(ILjava/lang/String;II)V

    .line 686
    :cond_1
    return-void
.end method

.method public isEmpty()Z
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public pullCall(ILjava/lang/String;Z)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "target"    # Ljava/lang/String;
    .param p3, "isVideoCall"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 697
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 699
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 700
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->pullCall(ILjava/lang/String;ZI)V

    .line 703
    :cond_1
    return-void
.end method

.method public querySsacStatus(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 983
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 985
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 986
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->querySsacStatus(II)V

    .line 989
    :cond_1
    return-void
.end method

.method public queryVopsStatus(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 341
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 343
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 344
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->queryVopsStatus(II)V

    .line 347
    :cond_1
    return-void
.end method

.method public responseAcknowledgementMtk()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 999
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1001
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1002
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->responseAcknowledgementMtk()V

    .line 1004
    :cond_1
    return-void
.end method

.method public rttModifyRequestResponse(III)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "callId"    # I
    .param p3, "result"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 252
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 254
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 255
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->rttModifyRequestResponse(IIII)V

    .line 258
    :cond_1
    return-void
.end method

.method public sendImsSmsEx(ILjava/lang/String;Ljava/lang/String;[BZI)V
    .locals 5
    .param p1, "serial"    # I
    .param p2, "smscPdu"    # Ljava/lang/String;
    .param p3, "gsmPdu"    # Ljava/lang/String;
    .param p4, "cdmaPdu"    # [B
    .param p5, "retry"    # Z
    .param p6, "messageRef"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 211
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 212
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 213
    new-instance v0, Landroid/hardware/radio/messaging/ImsSmsMessage;

    invoke-direct {v0}, Landroid/hardware/radio/messaging/ImsSmsMessage;-><init>()V

    .line 215
    .local v0, "msg":Landroid/hardware/radio/messaging/ImsSmsMessage;
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p3, :cond_1

    .line 216
    iput v2, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->tech:I

    goto :goto_0

    .line 217
    :cond_1
    if-eqz p4, :cond_4

    .line 218
    iput v1, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->tech:I

    .line 223
    :goto_0
    iput-boolean p5, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->retry:Z

    .line 224
    iput p6, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->messageRef:I

    .line 225
    if-eqz p3, :cond_2

    .line 226
    new-array v3, v2, [Landroid/hardware/radio/messaging/CdmaSmsMessage;

    iput-object v3, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->cdmaMessage:[Landroid/hardware/radio/messaging/CdmaSmsMessage;

    .line 227
    new-array v3, v1, [Landroid/hardware/radio/messaging/GsmSmsMessage;

    .line 228
    invoke-static {p2, p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalGsmSmsMessageAidl(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/messaging/GsmSmsMessage;

    move-result-object v4

    aput-object v4, v3, v2

    iput-object v3, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->gsmMessage:[Landroid/hardware/radio/messaging/GsmSmsMessage;

    .line 230
    :cond_2
    if-eqz p4, :cond_3

    .line 231
    new-array v3, v1, [Landroid/hardware/radio/messaging/CdmaSmsMessage;

    .line 232
    invoke-static {p4}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessageAidl([B)Landroid/hardware/radio/messaging/CdmaSmsMessage;

    move-result-object v4

    aput-object v4, v3, v2

    iput-object v3, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->cdmaMessage:[Landroid/hardware/radio/messaging/CdmaSmsMessage;

    .line 233
    new-array v2, v2, [Landroid/hardware/radio/messaging/GsmSmsMessage;

    iput-object v2, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->gsmMessage:[Landroid/hardware/radio/messaging/GsmSmsMessage;

    .line 235
    :cond_3
    iget-object v2, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    invoke-interface {v2, p1, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->sendImsSmsEx(ILandroid/hardware/radio/messaging/ImsSmsMessage;I)V

    goto :goto_1

    .line 220
    :cond_4
    return-void

    .line 237
    .end local v0    # "msg":Landroid/hardware/radio/messaging/ImsSmsMessage;
    :cond_5
    :goto_1
    return-void
.end method

.method public sendRttModifyRequest(III)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "callId"    # I
    .param p3, "newMode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 270
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 271
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 272
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->sendRttModifyRequest(IIII)V

    .line 275
    :cond_1
    return-void
.end method

.method public sendRttText(IIILjava/lang/String;)V
    .locals 7
    .param p1, "serial"    # I
    .param p2, "callId"    # I
    .param p3, "lenOfString"    # I
    .param p4, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 288
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 289
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 290
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v6, 0x1

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    .end local p1    # "serial":I
    .end local p2    # "callId":I
    .end local p3    # "lenOfString":I
    .end local p4    # "text":Ljava/lang/String;
    .local v2, "serial":I
    .local v3, "callId":I
    .local v4, "lenOfString":I
    .local v5, "text":Ljava/lang/String;
    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->sendRttText(IIILjava/lang/String;I)V

    goto :goto_0

    .line 289
    .end local v2    # "serial":I
    .end local v3    # "callId":I
    .end local v4    # "lenOfString":I
    .end local v5    # "text":Ljava/lang/String;
    .restart local p1    # "serial":I
    .restart local p2    # "callId":I
    .restart local p3    # "lenOfString":I
    .restart local p4    # "text":Ljava/lang/String;
    :cond_1
    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    .line 293
    .end local p1    # "serial":I
    .end local p2    # "callId":I
    .end local p3    # "lenOfString":I
    .end local p4    # "text":Ljava/lang/String;
    .restart local v2    # "serial":I
    .restart local v3    # "callId":I
    .restart local v4    # "lenOfString":I
    .restart local v5    # "text":Ljava/lang/String;
    :goto_0
    return-void
.end method

.method public sendUssi(ILjava/lang/String;)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "ussiString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 398
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 399
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 400
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->sendUssi(ILjava/lang/String;I)V

    .line 402
    :cond_1
    return-void
.end method

.method public setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;)Lcom/android/internal/telephony/HalVersion;
    .locals 5
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "ims"    # Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    .line 55
    const-string v0, "MtkRadioExImsProxy"

    iput-object p1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 56
    iput-object p2, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    .line 57
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mIsAidl:Z

    .line 60
    :try_start_0
    invoke-interface {p2}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->getInterfaceVersion()I

    move-result v1

    .line 61
    .local v1, "version":I
    packed-switch v1, :pswitch_data_0

    .line 70
    sget-object v2, Lcom/mediatek/ims/ril/ImsRILAdapter;->MTK_RADIO_HAL_VERSION_4_2:Lcom/android/internal/telephony/HalVersion;

    goto :goto_0

    .line 66
    :pswitch_0
    sget-object v2, Lcom/mediatek/ims/ril/ImsRILAdapter;->MTK_RADIO_HAL_VERSION_4_1:Lcom/android/internal/telephony/HalVersion;

    .line 67
    .local v2, "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    goto :goto_0

    .line 63
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :pswitch_1
    sget-object v2, Lcom/mediatek/ims/ril/ImsRILAdapter;->MTK_RADIO_HAL_VERSION_4_0:Lcom/android/internal/telephony/HalVersion;

    .line 64
    .restart local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    nop

    .line 73
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AIDL version="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", halVersion="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    iget-object v3, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 75
    iput-object v2, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    .end local v1    # "version":I
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :cond_0
    goto :goto_1

    .line 77
    :catch_0
    move-exception v1

    .line 78
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_1
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setBarringCalls(I[Lcom/mediatek/ims/MtkImsBarringCall;)V
    .locals 4
    .param p1, "serial"    # I
    .param p2, "calls"    # [Lcom/mediatek/ims/MtkImsBarringCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 442
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 443
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 444
    array-length v0, p2

    new-array v0, v0, [Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;

    .line 447
    .local v0, "bCalls":[Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_2

    .line 448
    new-instance v2, Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;

    invoke-direct {v2}, Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;-><init>()V

    aput-object v2, v0, v1

    .line 449
    aget-object v2, v0, v1

    aget-object v3, p2, v1

    iget v3, v3, Lcom/mediatek/ims/MtkImsBarringCall;->status:I

    iput v3, v2, Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;->status:I

    .line 450
    aget-object v2, v0, v1

    aget-object v3, p2, v1

    iget v3, v3, Lcom/mediatek/ims/MtkImsBarringCall;->serviceClass:I

    iput v3, v2, Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;->serviceClass:I

    .line 451
    aget-object v2, v0, v1

    aget-object v3, p2, v1

    iget v3, v3, Lcom/mediatek/ims/MtkImsBarringCall;->toa:I

    iput v3, v2, Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;->toa:I

    .line 452
    aget-object v2, v0, v1

    aget-object v3, p2, v1

    iget-object v3, v3, Lcom/mediatek/ims/MtkImsBarringCall;->number:Ljava/lang/String;

    if-eqz v3, :cond_1

    aget-object v3, p2, v1

    iget-object v3, v3, Lcom/mediatek/ims/MtkImsBarringCall;->number:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v3, ""

    :goto_1
    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;->number:Ljava/lang/String;

    .line 447
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 455
    .end local v1    # "i":I
    :cond_2
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v2, 0x1

    invoke-interface {v1, p1, v0, v2}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setBarringCalls(I[Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;I)V

    .line 458
    .end local v0    # "bCalls":[Lvendor/mediatek/hardware/mtkradioex/ims/ImsBarringCall;
    :cond_3
    return-void
.end method

.method public setCallAdditionalInfo(ILjava/util/ArrayList;)V
    .locals 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 716
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 718
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 719
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    .line 720
    .local v0, "data":[Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v0, v1

    .line 721
    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v0, v1

    .line 722
    const/4 v2, 0x2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    .line 723
    const/4 v2, 0x3

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    .line 724
    const/4 v2, 0x4

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    .line 725
    const/4 v2, 0x5

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    .line 727
    iget-object v2, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    invoke-interface {v2, p1, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setCallAdditionalInfo(I[Ljava/lang/String;I)V

    .line 730
    .end local v0    # "data":[Ljava/lang/String;
    :cond_1
    return-void
.end method

.method public setImsBearerNotification(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "enable"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 137
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 138
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setImsBearerNotification(III)V

    .line 141
    :cond_1
    return-void
.end method

.method public setImsCallMode(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 740
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 742
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 743
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setImsCallMode(III)V

    .line 746
    :cond_1
    return-void
.end method

.method public setImsCfgFeatureValue(IIIII)V
    .locals 8
    .param p1, "serial"    # I
    .param p2, "featureId"    # I
    .param p3, "network"    # I
    .param p4, "value"    # I
    .param p5, "isLast"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 873
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 874
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 875
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v7, 0x1

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .end local p1    # "serial":I
    .end local p2    # "featureId":I
    .end local p3    # "network":I
    .end local p4    # "value":I
    .end local p5    # "isLast":I
    .local v2, "serial":I
    .local v3, "featureId":I
    .local v4, "network":I
    .local v5, "value":I
    .local v6, "isLast":I
    invoke-interface/range {v1 .. v7}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setImsCfgFeatureValue(IIIIII)V

    goto :goto_0

    .line 874
    .end local v2    # "serial":I
    .end local v3    # "featureId":I
    .end local v4    # "network":I
    .end local v5    # "value":I
    .end local v6    # "isLast":I
    .restart local p1    # "serial":I
    .restart local p2    # "featureId":I
    .restart local p3    # "network":I
    .restart local p4    # "value":I
    .restart local p5    # "isLast":I
    :cond_1
    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 878
    .end local p1    # "serial":I
    .end local p2    # "featureId":I
    .end local p3    # "network":I
    .end local p4    # "value":I
    .end local p5    # "isLast":I
    .restart local v2    # "serial":I
    .restart local v3    # "featureId":I
    .restart local v4    # "network":I
    .restart local v5    # "value":I
    .restart local v6    # "isLast":I
    :goto_0
    return-void
.end method

.method public setImsCfgProvisionValue(IILjava/lang/String;)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "configId"    # I
    .param p3, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 889
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 891
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 892
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setImsCfgProvisionValue(IILjava/lang/String;I)V

    .line 895
    :cond_1
    return-void
.end method

.method public setImsRegistrationReport(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 356
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 358
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 359
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setImsRegistrationReport(II)V

    .line 362
    :cond_1
    return-void
.end method

.method public setImscfg(IZZZZZZ)V
    .locals 10
    .param p1, "serial"    # I
    .param p2, "volteEnable"    # Z
    .param p3, "vilteEnable"    # Z
    .param p4, "vowifiEnable"    # Z
    .param p5, "viwifiEnable"    # Z
    .param p6, "smsEnable"    # Z
    .param p7, "eimsEnable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 911
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 913
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 914
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v9, 0x1

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-interface/range {v1 .. v9}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setImscfg(IZZZZZZI)V

    .line 918
    :cond_1
    return-void
.end method

.method public setModemImsCfg(ILjava/lang/String;Ljava/lang/String;I)V
    .locals 7
    .param p1, "serial"    # I
    .param p2, "keys"    # Ljava/lang/String;
    .param p3, "values"    # Ljava/lang/String;
    .param p4, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 966
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 968
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 969
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v6, 0x1

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .end local p1    # "serial":I
    .end local p2    # "keys":Ljava/lang/String;
    .end local p3    # "values":Ljava/lang/String;
    .end local p4    # "type":I
    .local v2, "serial":I
    .local v3, "keys":Ljava/lang/String;
    .local v4, "values":Ljava/lang/String;
    .local v5, "type":I
    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setModemImsCfg(ILjava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 968
    .end local v2    # "serial":I
    .end local v3    # "keys":Ljava/lang/String;
    .end local v4    # "values":Ljava/lang/String;
    .end local v5    # "type":I
    .restart local p1    # "serial":I
    .restart local p2    # "keys":Ljava/lang/String;
    .restart local p3    # "values":Ljava/lang/String;
    .restart local p4    # "type":I
    :cond_1
    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 972
    .end local p1    # "serial":I
    .end local p2    # "keys":Ljava/lang/String;
    .end local p3    # "values":Ljava/lang/String;
    .end local p4    # "type":I
    .restart local v2    # "serial":I
    .restart local v3    # "keys":Ljava/lang/String;
    .restart local v4    # "values":Ljava/lang/String;
    .restart local v5    # "type":I
    :goto_0
    return-void
.end method

.method public setRttMode(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 306
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 307
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 308
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setRttMode(III)V

    .line 311
    :cond_1
    return-void
.end method

.method public setSipHeader(ILjava/util/ArrayList;)V
    .locals 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 756
    .local p2, "arrListData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 758
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 759
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    .line 760
    .local v0, "data":[Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v0, v1

    .line 761
    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v0, v1

    .line 762
    const/4 v2, 0x2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    .line 763
    const/4 v2, 0x3

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    .line 765
    iget-object v2, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    invoke-interface {v2, p1, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setSipHeader(I[Ljava/lang/String;I)V

    .line 768
    .end local v0    # "data":[Ljava/lang/String;
    :cond_1
    return-void
.end method

.method public setSipHeaderReport(ILjava/util/ArrayList;)V
    .locals 3
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 778
    .local p2, "arrListData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 780
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 781
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 782
    .local v0, "data":[Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v0, v1

    .line 783
    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v0, v1

    .line 785
    iget-object v2, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    invoke-interface {v2, p1, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setSipHeaderReport(I[Ljava/lang/String;I)V

    .line 788
    .end local v0    # "data":[Ljava/lang/String;
    :cond_1
    return-void
.end method

.method public setVoiceDomainPreference(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "vdp"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 928
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 930
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 931
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setVoiceDomainPreference(III)V

    .line 934
    :cond_1
    return-void
.end method

.method public setWfcProfile(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "wfcPreference"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 945
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 947
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 948
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setWfcProfile(III)V

    .line 951
    :cond_1
    return-void
.end method

.method public setupXcapUserAgentString(ILjava/lang/String;)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "userAgent"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 412
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 413
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 414
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setupXcapUserAgentString(ILjava/lang/String;I)V

    .line 417
    :cond_1
    return-void
.end method

.method public toggleRttAudioIndication(III)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "callId"    # I
    .param p3, "audio"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 323
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 324
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 325
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->toggleRttAudioIndication(IIII)V

    .line 328
    :cond_1
    return-void
.end method

.method public videoCallAccept(III)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "videoMode"    # I
    .param p3, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 471
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 472
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 473
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->videoCallAccept(IIII)V

    .line 476
    :cond_1
    return-void
.end method

.method public videoRingtoneEventRequest(ILjava/util/ArrayList;)V
    .locals 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 489
    .local p2, "event":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 490
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 491
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 492
    .local v0, "length":I
    new-array v1, v0, [Ljava/lang/String;

    .line 493
    .local v1, "data":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_1

    .line 494
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v1, v2

    .line 493
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 497
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v3, 0x1

    invoke-interface {v2, p1, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->videoRingtoneEventRequest(I[Ljava/lang/String;I)V

    .line 500
    .end local v0    # "length":I
    .end local v1    # "data":[Ljava/lang/String;
    :cond_2
    return-void
.end method

.method public vtDial(ILjava/lang/String;ILcom/android/internal/telephony/UUSInfo;)V
    .locals 3
    .param p1, "serial"    # I
    .param p2, "address"    # Ljava/lang/String;
    .param p3, "clirMode"    # I
    .param p4, "uusInfo"    # Lcom/android/internal/telephony/UUSInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 511
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 512
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 513
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    invoke-static {p2, p3, p4}, Lcom/android/internal/telephony/RILUtils;->convertToHalDialAidl(Ljava/lang/String;ILcom/android/internal/telephony/UUSInfo;)Landroid/hardware/radio/voice/Dial;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, p1, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->vtDial(ILandroid/hardware/radio/voice/Dial;I)V

    .line 516
    :cond_1
    return-void
.end method

.method public vtDialWithSipUri(ILjava/lang/String;)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "address"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 526
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 527
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 528
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->vtDialWithSipUri(ILjava/lang/String;I)V

    .line 531
    :cond_1
    return-void
.end method

.method public vtEmergencyDial(ILjava/lang/String;Landroid/telephony/ims/ImsCallProfile;ILcom/android/internal/telephony/UUSInfo;)V
    .locals 13
    .param p1, "serial"    # I
    .param p2, "address"    # Ljava/lang/String;
    .param p3, "callprofile"    # Landroid/telephony/ims/ImsCallProfile;
    .param p4, "clirMode"    # I
    .param p5, "uusInfo"    # Lcom/android/internal/telephony/UUSInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 544
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 545
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 546
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExImsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    .line 547
    move/from16 v11, p4

    move-object/from16 v12, p5

    invoke-static {p2, v11, v12}, Lcom/android/internal/telephony/RILUtils;->convertToHalDialAidl(Ljava/lang/String;ILcom/android/internal/telephony/UUSInfo;)Landroid/hardware/radio/voice/Dial;

    move-result-object v3

    .line 548
    invoke-virtual/range {p3 .. p3}, Landroid/telephony/ims/ImsCallProfile;->getEmergencyServiceCategories()I

    move-result v4

    .line 549
    invoke-virtual/range {p3 .. p3}, Landroid/telephony/ims/ImsCallProfile;->getEmergencyUrns()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 550
    invoke-virtual/range {p3 .. p3}, Landroid/telephony/ims/ImsCallProfile;->getEmergencyUrns()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v5, Lcom/mediatek/ims/ril/MtkRadioExImsProxy$$0;

    invoke-direct {v5}, Lcom/mediatek/ims/ril/MtkRadioExImsProxy$$0;-><init>()V

    invoke-interface {v2, v5}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    move-object v5, v2

    goto :goto_0

    .line 551
    :cond_1
    const/4 v2, 0x0

    move-object v5, v2

    .line 552
    :goto_0
    invoke-virtual/range {p3 .. p3}, Landroid/telephony/ims/ImsCallProfile;->getEmergencyCallRouting()I

    move-result v6

    .line 554
    invoke-virtual/range {p3 .. p3}, Landroid/telephony/ims/ImsCallProfile;->isEmergencyCallTesting()Z

    move-result v8

    .line 546
    const/4 v7, 0x0

    const/4 v9, 0x3

    const/4 v10, 0x1

    move v2, p1

    invoke-interface/range {v1 .. v10}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->vtEmergencyDial(ILandroid/hardware/radio/voice/Dial;I[Ljava/lang/String;IZZII)V

    goto :goto_1

    .line 559
    :cond_2
    move/from16 v11, p4

    move-object/from16 v12, p5

    const-string v1, "MtkRadioExImsProxy"

    const-string v2, "vtEmergencyDial support on aidl only"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    :goto_1
    return-void
.end method
