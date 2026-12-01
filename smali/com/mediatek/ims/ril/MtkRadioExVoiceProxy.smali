.class public Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;
.super Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;
.source "MtkRadioExVoiceProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MtkRadioExVoiceProxy"


# instance fields
.field private volatile mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 88
    invoke-super {p0}, Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;->clear()V

    .line 89
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    .line 90
    return-void
.end method

.method public getAidl()Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    return-object v0
.end method

.method public getColp(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 133
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 134
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 135
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->getColp(II)V

    .line 137
    :cond_1
    return-void
.end method

.method public getColr(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 146
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 147
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 148
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->getColr(II)V

    .line 150
    :cond_1
    return-void
.end method

.method public hangupAll(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 315
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 316
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 317
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->hangupAll(II)V

    .line 319
    :cond_1
    return-void
.end method

.method public hangupWithReason(III)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "callId"    # I
    .param p3, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 283
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 284
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 285
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->hangupWithReason(IIII)V

    .line 288
    :cond_1
    return-void
.end method

.method public isEmpty()Z
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public queryCallForwardInTimeSlotStatus(III)V
    .locals 6
    .param p1, "serial"    # I
    .param p2, "cfReason"    # I
    .param p3, "serviceClass"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 162
    const-string v0, ""

    .line 163
    .local v0, "number":Ljava/lang/String;
    const-string v1, ""

    .line 164
    .local v1, "timeSlotBegin":Ljava/lang/String;
    const-string v2, ""

    .line 166
    .local v2, "timeSlotEnd":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 167
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 168
    new-instance v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;

    invoke-direct {v3}, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;-><init>()V

    .line 170
    .local v3, "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;
    iput p2, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->reason:I

    .line 171
    iput p3, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->serviceClass:I

    .line 172
    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->toaFromString(Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->toa:I

    .line 173
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->number:Ljava/lang/String;

    .line 174
    const/4 v4, 0x0

    iput v4, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSeconds:I

    .line 175
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotBegin:Ljava/lang/String;

    .line 176
    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotEnd:Ljava/lang/String;

    .line 178
    iget-object v4, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v5, 0x1

    invoke-interface {v4, p1, v3, v5}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->queryCallForwardInTimeSlotStatus(ILvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;I)V

    .line 181
    .end local v3    # "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;
    :cond_1
    return-void
.end method

.method public resetSuppServ(I)V
    .locals 2
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 120
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 121
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 122
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->resetSuppServ(II)V

    .line 124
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

    .line 107
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->responseAcknowledgementMtk()V

    .line 111
    :cond_1
    return-void
.end method

.method public setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;)Lcom/android/internal/telephony/HalVersion;
    .locals 5
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "voice"    # Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    .line 50
    const-string v0, "MtkRadioExVoiceProxy"

    iput-object p1, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 51
    iput-object p2, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    .line 52
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mIsAidl:Z

    .line 55
    :try_start_0
    invoke-interface {p2}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->getInterfaceVersion()I

    move-result v1

    .line 56
    .local v1, "version":I
    packed-switch v1, :pswitch_data_0

    .line 62
    sget-object v2, Lcom/mediatek/ims/ril/ImsRILAdapter;->MTK_RADIO_HAL_VERSION_4_1:Lcom/android/internal/telephony/HalVersion;

    goto :goto_0

    .line 58
    :pswitch_0
    sget-object v2, Lcom/mediatek/ims/ril/ImsRILAdapter;->MTK_RADIO_HAL_VERSION_4_0:Lcom/android/internal/telephony/HalVersion;

    .line 59
    .local v2, "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    nop

    .line 65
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

    .line 66
    iget-object v3, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 67
    iput-object v2, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    .end local v1    # "version":I
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :cond_0
    goto :goto_1

    .line 69
    :catch_0
    move-exception v1

    .line 70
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

    .line 72
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_1
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public setCallForwardInTimeSlot(IIIILjava/lang/String;I[J)V
    .locals 6
    .param p1, "serial"    # I
    .param p2, "action"    # I
    .param p3, "cfReason"    # I
    .param p4, "serviceClass"    # I
    .param p5, "number"    # Ljava/lang/String;
    .param p6, "timeSeconds"    # I
    .param p7, "timeSlot"    # [J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 197
    const-string v0, ""

    .line 198
    .local v0, "timeSlotBegin":Ljava/lang/String;
    const-string v1, ""

    .line 201
    .local v1, "timeSlotEnd":Ljava/lang/String;
    if-eqz p7, :cond_1

    array-length v2, p7

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 202
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, p7

    if-ge v2, v3, :cond_1

    .line 203
    new-instance v3, Ljava/util/Date;

    aget-wide v4, p7, v2

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    .line 204
    .local v3, "date":Ljava/util/Date;
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "HH:mm"

    invoke-direct {v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 205
    .local v4, "dateFormat":Ljava/text/SimpleDateFormat;
    const-string v5, "GMT+8"

    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 207
    if-nez v2, :cond_0

    .line 208
    invoke-virtual {v4, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 210
    :cond_0
    invoke-virtual {v4, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 202
    .end local v3    # "date":Ljava/util/Date;
    .end local v4    # "dateFormat":Ljava/text/SimpleDateFormat;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 215
    .end local v2    # "i":I
    :cond_1
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    return-void

    .line 216
    :cond_2
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 217
    new-instance v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;

    invoke-direct {v2}, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;-><init>()V

    .line 219
    .local v2, "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;
    iput p2, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->status:I

    .line 220
    iput p3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->reason:I

    .line 221
    iput p4, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->serviceClass:I

    .line 222
    invoke-static {p5}, Landroid/telephony/PhoneNumberUtils;->toaFromString(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->toa:I

    .line 223
    invoke-static {p5}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->number:Ljava/lang/String;

    .line 224
    iput p6, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSeconds:I

    .line 225
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotBegin:Ljava/lang/String;

    .line 226
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotEnd:Ljava/lang/String;

    .line 228
    iget-object v3, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v4, 0x1

    invoke-interface {v3, p1, v2, v4}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setCallForwardInTimeSlot(ILvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;I)V

    .line 231
    .end local v2    # "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;
    :cond_3
    return-void
.end method

.method public setCallIndication(IIIII)V
    .locals 8
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "callId"    # I
    .param p4, "seqNumber"    # I
    .param p5, "cause"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 302
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 303
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 304
    iget-object v1, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v7, 0x1

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "callId":I
    .end local p4    # "seqNumber":I
    .end local p5    # "cause":I
    .local v2, "serial":I
    .local v3, "mode":I
    .local v4, "callId":I
    .local v5, "seqNumber":I
    .local v6, "cause":I
    invoke-interface/range {v1 .. v7}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setCallIndication(IIIIII)V

    goto :goto_0

    .line 303
    .end local v2    # "serial":I
    .end local v3    # "mode":I
    .end local v4    # "callId":I
    .end local v5    # "seqNumber":I
    .end local v6    # "cause":I
    .restart local p1    # "serial":I
    .restart local p2    # "mode":I
    .restart local p3    # "callId":I
    .restart local p4    # "seqNumber":I
    .restart local p5    # "cause":I
    :cond_1
    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 307
    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "callId":I
    .end local p4    # "seqNumber":I
    .end local p5    # "cause":I
    .restart local v2    # "serial":I
    .restart local v3    # "mode":I
    .restart local v4    # "callId":I
    .restart local v5    # "seqNumber":I
    .restart local v6    # "cause":I
    :goto_0
    return-void
.end method

.method public setClip(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "enable"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 241
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 242
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 243
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setClip(III)V

    .line 245
    :cond_1
    return-void
.end method

.method public setColp(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "enable"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 255
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 256
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 257
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setColp(III)V

    .line 259
    :cond_1
    return-void
.end method

.method public setColr(II)V
    .locals 2
    .param p1, "serial"    # I
    .param p2, "enable"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 269
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 270
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 271
    iget-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setColr(III)V

    .line 273
    :cond_1
    return-void
.end method
