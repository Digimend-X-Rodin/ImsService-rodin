.class public abstract Lcom/mediatek/wfo/WifiOffloadManager$Listener;
.super Lcom/mediatek/wfo/IWifiOffloadListener$Stub;
.source "WifiOffloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/wfo/WifiOffloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Listener"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/mediatek/wfo/IWifiOffloadListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onHandover(III)V
    .locals 0
    .param p1, "simIdx"    # I
    .param p2, "stage"    # I
    .param p3, "ratType"    # I

    .line 32
    return-void
.end method

.method public onRoveOut(IZI)V
    .locals 0
    .param p1, "simIdx"    # I
    .param p2, "roveOut"    # Z
    .param p3, "rssi"    # I

    .line 34
    return-void
.end method

.method public onWfcStateChanged(II)V
    .locals 0
    .param p1, "simIdx"    # I
    .param p2, "state"    # I

    .line 38
    return-void
.end method

.method public onWifiPdnOOSStateChanged(II)V
    .locals 0
    .param p1, "simIdx"    # I
    .param p2, "oosState"    # I

    .line 36
    return-void
.end method
