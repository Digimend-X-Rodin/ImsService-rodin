.class public interface abstract Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication;
.super Ljava/lang/Object;
.source "IAssistModemIndication.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication$Stub;,
        Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;

.field public static final HASH:Ljava/lang/String; = "c6cd0b5b3ab776749a516a4b485a5fc00dbc165c"

.field public static final VERSION:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 175
    const/16 v0, 0x24

    const/16 v1, 0x2e

    const-string v2, "vendor$mediatek$hardware$mtkradioex$assist$IAssistModemIndication"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getInterfaceVersion()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract locSyncLocationInfoInd(ILvendor/mediatek/hardware/mtkradioex/assist/SyncLocationInfo;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
