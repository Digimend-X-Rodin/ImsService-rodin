.class public Lcom/mediatek/ims/ril/RadioVoiceProxy;
.super Lcom/mediatek/ims/ril/RadioServiceProxy;
.source "RadioVoiceProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RadioVoiceProxy"


# instance fields
.field private volatile mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lcom/mediatek/ims/ril/RadioServiceProxy;-><init>()V

    .line 37
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    return-void
.end method

.method static synthetic lambda$emergencyDial$0(I)[Ljava/lang/String;
    .locals 1
    .param p0, "x$0"    # I

    .line 144
    new-array v0, p0, [Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public acceptCall(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 91
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 92
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 93
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->acceptCall(I)V

    .line 95
    :cond_1
    return-void
.end method

.method public clear()V
    .locals 1

    .line 72
    invoke-super {p0}, Lcom/mediatek/ims/ril/RadioServiceProxy;->clear()V

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    .line 74
    return-void
.end method

.method public conference(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 105
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->conference(I)V

    .line 107
    :cond_1
    return-void
.end method

.method public dial(ILjava/lang/String;ILcom/android/internal/telephony/UUSInfo;)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "address"    # Ljava/lang/String;
    .param p3, "clirMode"    # I
    .param p4, "uusInfo"    # Lcom/android/internal/telephony/UUSInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 120
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 121
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-static {p2, p3, p4}, Lcom/android/internal/telephony/RILUtils;->convertToHalDialAidl(Ljava/lang/String;ILcom/android/internal/telephony/UUSInfo;)Landroid/hardware/radio/voice/Dial;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/hardware/radio/voice/IRadioVoice;->dial(ILandroid/hardware/radio/voice/Dial;)V

    .line 123
    :cond_1
    return-void
.end method

.method public emergencyDial(ILjava/lang/String;Landroid/telephony/ims/ImsCallProfile;ILcom/android/internal/telephony/UUSInfo;)V
    .locals 9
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

    .line 138
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/mediatek/ims/ril/ImsRILAdapter;->RADIO_HAL_VERSION_1_4:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v2, p1

    goto :goto_2

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 140
    iget-object v1, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    .line 141
    invoke-static {p2, p4, p5}, Lcom/android/internal/telephony/RILUtils;->convertToHalDialAidl(Ljava/lang/String;ILcom/android/internal/telephony/UUSInfo;)Landroid/hardware/radio/voice/Dial;

    move-result-object v3

    .line 142
    invoke-virtual {p3}, Landroid/telephony/ims/ImsCallProfile;->getEmergencyServiceCategories()I

    move-result v4

    .line 143
    invoke-virtual {p3}, Landroid/telephony/ims/ImsCallProfile;->getEmergencyUrns()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 144
    invoke-virtual {p3}, Landroid/telephony/ims/ImsCallProfile;->getEmergencyUrns()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/mediatek/ims/ril/RadioVoiceProxy$$0;

    invoke-direct {v2}, Lcom/mediatek/ims/ril/RadioVoiceProxy$$0;-><init>()V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    move-object v5, v0

    goto :goto_0

    .line 145
    :cond_1
    const/4 v0, 0x0

    move-object v5, v0

    .line 146
    :goto_0
    invoke-virtual {p3}, Landroid/telephony/ims/ImsCallProfile;->getEmergencyCallRouting()I

    move-result v6

    .line 149
    invoke-virtual {p3}, Landroid/telephony/ims/ImsCallProfile;->isEmergencyCallTesting()Z

    move-result v8

    .line 140
    const/4 v7, 0x0

    move v2, p1

    .end local p1    # "serial":I
    .local v2, "serial":I
    invoke-interface/range {v1 .. v8}, Landroid/hardware/radio/voice/IRadioVoice;->emergencyDial(ILandroid/hardware/radio/voice/Dial;I[Ljava/lang/String;IZZ)V

    goto :goto_1

    .line 139
    .end local v2    # "serial":I
    .restart local p1    # "serial":I
    :cond_2
    move v2, p1

    .line 151
    .end local p1    # "serial":I
    .restart local v2    # "serial":I
    :goto_1
    return-void

    .line 138
    .end local v2    # "serial":I
    .restart local p1    # "serial":I
    :cond_3
    move v2, p1

    .end local p1    # "serial":I
    .restart local v2    # "serial":I
    :goto_2
    return-void
.end method

.method public exitEmergencyCallbackMode(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 159
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 160
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 161
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->exitEmergencyCallbackMode(I)V

    .line 163
    :cond_1
    return-void
.end method

.method public explicitCallTransfer(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 171
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 172
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 173
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->explicitCallTransfer(I)V

    .line 175
    :cond_1
    return-void
.end method

.method public getAidl()Landroid/hardware/radio/voice/IRadioVoice;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    return-object v0
.end method

.method public getCallForwardStatus(IIILjava/lang/String;)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "cfReason"    # I
    .param p3, "serviceClass"    # I
    .param p4, "number"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 187
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 188
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 189
    new-instance v0, Landroid/hardware/radio/voice/CallForwardInfo;

    invoke-direct {v0}, Landroid/hardware/radio/voice/CallForwardInfo;-><init>()V

    .line 191
    .local v0, "cfInfo":Landroid/hardware/radio/voice/CallForwardInfo;
    iput p2, v0, Landroid/hardware/radio/voice/CallForwardInfo;->reason:I

    .line 192
    iput p3, v0, Landroid/hardware/radio/voice/CallForwardInfo;->serviceClass:I

    .line 193
    invoke-static {p4}, Landroid/telephony/PhoneNumberUtils;->toaFromString(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/voice/CallForwardInfo;->toa:I

    .line 194
    invoke-static {p4}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/voice/CallForwardInfo;->number:Ljava/lang/String;

    .line 195
    const/4 v1, 0x0

    iput v1, v0, Landroid/hardware/radio/voice/CallForwardInfo;->timeSeconds:I

    .line 196
    iget-object v1, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v1, p1, v0}, Landroid/hardware/radio/voice/IRadioVoice;->getCallForwardStatus(ILandroid/hardware/radio/voice/CallForwardInfo;)V

    .line 198
    .end local v0    # "cfInfo":Landroid/hardware/radio/voice/CallForwardInfo;
    :cond_1
    return-void
.end method

.method public getCallWaiting(II)V
    .locals 1
    .param p1, "serial"    # I
    .param p2, "serviceClass"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 207
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 208
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 209
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1, p2}, Landroid/hardware/radio/voice/IRadioVoice;->getCallWaiting(II)V

    .line 211
    :cond_1
    return-void
.end method

.method public getClip(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 219
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 220
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 221
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->getClip(I)V

    .line 223
    :cond_1
    return-void
.end method

.method public getClir(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 231
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 232
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 233
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->getClir(I)V

    .line 235
    :cond_1
    return-void
.end method

.method public getLastCallFailCause(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 243
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 244
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 245
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->getLastCallFailCause(I)V

    .line 247
    :cond_1
    return-void
.end method

.method public getPreferredVoicePrivacy(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 255
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 256
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 257
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->getPreferredVoicePrivacy(I)V

    .line 259
    :cond_1
    return-void
.end method

.method public getTtyMode(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 267
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 268
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 269
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->getTtyMode(I)V

    .line 271
    :cond_1
    return-void
.end method

.method public hangup(II)V
    .locals 1
    .param p1, "serial"    # I
    .param p2, "gsmIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 280
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 281
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 282
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1, p2}, Landroid/hardware/radio/voice/IRadioVoice;->hangup(II)V

    .line 284
    :cond_1
    return-void
.end method

.method public isEmpty()Z
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public responseAcknowledgement()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 304
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 305
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 306
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0}, Landroid/hardware/radio/voice/IRadioVoice;->responseAcknowledgement()V

    .line 308
    :cond_1
    return-void
.end method

.method public sendDtmf(ILjava/lang/String;)V
    .locals 1
    .param p1, "serial"    # I
    .param p2, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 317
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 318
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 319
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1, p2}, Landroid/hardware/radio/voice/IRadioVoice;->sendDtmf(ILjava/lang/String;)V

    .line 321
    :cond_1
    return-void
.end method

.method public separateConnection(II)V
    .locals 1
    .param p1, "serial"    # I
    .param p2, "gsmIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 330
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 331
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 332
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1, p2}, Landroid/hardware/radio/voice/IRadioVoice;->separateConnection(II)V

    .line 334
    :cond_1
    return-void
.end method

.method public setAidl(Lcom/android/internal/telephony/HalVersion;Landroid/hardware/radio/voice/IRadioVoice;)Lcom/android/internal/telephony/HalVersion;
    .locals 4
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "voice"    # Landroid/hardware/radio/voice/IRadioVoice;

    .line 47
    move-object v0, p1

    .line 49
    .local v0, "version":Lcom/android/internal/telephony/HalVersion;
    :try_start_0
    invoke-interface {p2}, Landroid/hardware/radio/voice/IRadioVoice;->getInterfaceVersion()I

    move-result v1

    invoke-static {v1}, Lcom/mediatek/ims/ril/ImsRILAdapter;->getAospServiceHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 52
    goto :goto_0

    .line 50
    :catch_0
    move-exception v1

    .line 51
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

    const-string v3, "RadioVoiceProxy"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    iput-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 54
    iput-object p2, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    .line 55
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mIsAidl:Z

    .line 56
    iget-object v1, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object v1
.end method

.method public setCallForward(IIIILjava/lang/String;I)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "action"    # I
    .param p3, "cfReason"    # I
    .param p4, "serviceClass"    # I
    .param p5, "number"    # Ljava/lang/String;
    .param p6, "timeSeconds"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 348
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 349
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 350
    new-instance v0, Landroid/hardware/radio/voice/CallForwardInfo;

    invoke-direct {v0}, Landroid/hardware/radio/voice/CallForwardInfo;-><init>()V

    .line 352
    .local v0, "cfInfo":Landroid/hardware/radio/voice/CallForwardInfo;
    iput p2, v0, Landroid/hardware/radio/voice/CallForwardInfo;->status:I

    .line 353
    iput p3, v0, Landroid/hardware/radio/voice/CallForwardInfo;->reason:I

    .line 354
    iput p4, v0, Landroid/hardware/radio/voice/CallForwardInfo;->serviceClass:I

    .line 355
    invoke-static {p5}, Landroid/telephony/PhoneNumberUtils;->toaFromString(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/voice/CallForwardInfo;->toa:I

    .line 356
    invoke-static {p5}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/voice/CallForwardInfo;->number:Ljava/lang/String;

    .line 357
    iput p6, v0, Landroid/hardware/radio/voice/CallForwardInfo;->timeSeconds:I

    .line 358
    iget-object v1, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v1, p1, v0}, Landroid/hardware/radio/voice/IRadioVoice;->setCallForward(ILandroid/hardware/radio/voice/CallForwardInfo;)V

    .line 360
    .end local v0    # "cfInfo":Landroid/hardware/radio/voice/CallForwardInfo;
    :cond_1
    return-void
.end method

.method public setCallWaiting(IZI)V
    .locals 1
    .param p1, "serial"    # I
    .param p2, "enable"    # Z
    .param p3, "serviceClass"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 371
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 372
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 373
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1, p2, p3}, Landroid/hardware/radio/voice/IRadioVoice;->setCallWaiting(IZI)V

    .line 375
    :cond_1
    return-void
.end method

.method public setClir(II)V
    .locals 1
    .param p1, "serial"    # I
    .param p2, "status"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 384
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 385
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 386
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1, p2}, Landroid/hardware/radio/voice/IRadioVoice;->setClir(II)V

    .line 388
    :cond_1
    return-void
.end method

.method public setMute(IZ)V
    .locals 1
    .param p1, "serial"    # I
    .param p2, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 397
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 398
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 399
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1, p2}, Landroid/hardware/radio/voice/IRadioVoice;->setMute(IZ)V

    .line 401
    :cond_1
    return-void
.end method

.method public startDtmf(ILjava/lang/String;)V
    .locals 1
    .param p1, "serial"    # I
    .param p2, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 423
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 424
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 425
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1, p2}, Landroid/hardware/radio/voice/IRadioVoice;->startDtmf(ILjava/lang/String;)V

    .line 427
    :cond_1
    return-void
.end method

.method public stopDtmf(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 435
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 436
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 437
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->stopDtmf(I)V

    .line 439
    :cond_1
    return-void
.end method

.method public switchWaitingOrHoldingAndActive(I)V
    .locals 1
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 447
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 448
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/RadioVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 449
    iget-object v0, p0, Lcom/mediatek/ims/ril/RadioVoiceProxy;->mVoiceProxy:Landroid/hardware/radio/voice/IRadioVoice;

    invoke-interface {v0, p1}, Landroid/hardware/radio/voice/IRadioVoice;->switchWaitingOrHoldingAndActive(I)V

    .line 451
    :cond_1
    return-void
.end method
