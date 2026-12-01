.class public Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication$Default;
.super Ljava/lang/Object;
.source "IAssistModemIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 36
    const/4 v0, 0x0

    return-object v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .locals 1

    .line 32
    const-string v0, ""

    return-object v0
.end method

.method public getInterfaceVersion()I
    .locals 1

    .line 28
    const/4 v0, 0x0

    return v0
.end method

.method public locSyncLocationInfoInd(ILvendor/mediatek/hardware/mtkradioex/assist/SyncLocationInfo;)V
    .locals 0
    .param p1, "type"    # I
    .param p2, "data"    # Lvendor/mediatek/hardware/mtkradioex/assist/SyncLocationInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    return-void
.end method
