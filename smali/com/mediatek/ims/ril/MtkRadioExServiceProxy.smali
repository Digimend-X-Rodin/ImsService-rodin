.class public abstract Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;
.super Ljava/lang/Object;
.source "MtkRadioExServiceProxy.java"


# instance fields
.field mHalVersion:Lcom/android/internal/telephony/HalVersion;

.field mIsAidl:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    sget-object v0, Lcom/mediatek/ims/ril/ImsRILAdapter;->RADIO_HAL_VERSION_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 44
    sget-object v0, Lcom/mediatek/ims/ril/ImsRILAdapter;->RADIO_HAL_VERSION_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 45
    return-void
.end method

.method public isAidl()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Lcom/mediatek/ims/ril/MtkRadioExServiceProxy;->mIsAidl:Z

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 52
    const/4 v0, 0x1

    return v0
.end method

.method public responseAcknowledgementMtk()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 60
    return-void
.end method
