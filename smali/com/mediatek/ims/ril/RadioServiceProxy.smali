.class public abstract Lcom/mediatek/ims/ril/RadioServiceProxy;
.super Ljava/lang/Object;
.source "RadioServiceProxy.java"


# instance fields
.field mHalVersion:Lcom/android/internal/telephony/HalVersion;

.field mIsAidl:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    sget-object v0, Lcom/mediatek/ims/ril/ImsRILAdapter;->RADIO_HAL_VERSION_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/ims/ril/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 43
    sget-object v0, Lcom/mediatek/ims/ril/ImsRILAdapter;->RADIO_HAL_VERSION_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/ims/ril/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 44
    return-void
.end method

.method public isAidl()Z
    .locals 1

    .line 36
    iget-boolean v0, p0, Lcom/mediatek/ims/ril/RadioServiceProxy;->mIsAidl:Z

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 51
    const/4 v0, 0x1

    return v0
.end method

.method public responseAcknowledgement()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 59
    return-void
.end method
