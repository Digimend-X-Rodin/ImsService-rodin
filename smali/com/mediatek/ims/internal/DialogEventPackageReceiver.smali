.class public Lcom/mediatek/ims/internal/DialogEventPackageReceiver;
.super Ljava/lang/Object;
.source "DialogEventPackageReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ims/internal/DialogEventPackageReceiver$Listener;,
        Lcom/mediatek/ims/internal/DialogEventPackageReceiver$ListenerBase;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DialogEventPackageReceiver"


# instance fields
.field private mListener:Lcom/mediatek/ims/internal/DialogEventPackageReceiver$Listener;

.field private mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListener(Lcom/mediatek/ims/internal/DialogEventPackageReceiver;)Lcom/mediatek/ims/internal/DialogEventPackageReceiver$Listener;
    .locals 0

    iget-object p0, p0, Lcom/mediatek/ims/internal/DialogEventPackageReceiver;->mListener:Lcom/mediatek/ims/internal/DialogEventPackageReceiver$Listener;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mediatek/ims/internal/DialogEventPackageReceiver$Listener;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listener"    # Lcom/mediatek/ims/internal/DialogEventPackageReceiver$Listener;

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Lcom/mediatek/ims/internal/DialogEventPackageReceiver$1;

    invoke-direct {v0, p0}, Lcom/mediatek/ims/internal/DialogEventPackageReceiver$1;-><init>(Lcom/mediatek/ims/internal/DialogEventPackageReceiver;)V

    iput-object v0, p0, Lcom/mediatek/ims/internal/DialogEventPackageReceiver;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 60
    invoke-direct {p0, p1}, Lcom/mediatek/ims/internal/DialogEventPackageReceiver;->registerForBroadcast(Landroid/content/Context;)V

    .line 61
    iput-object p2, p0, Lcom/mediatek/ims/internal/DialogEventPackageReceiver;->mListener:Lcom/mediatek/ims/internal/DialogEventPackageReceiver$Listener;

    .line 62
    const-string v0, "DialogEventPackageReceiver"

    invoke-static {v0, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    return-void
.end method

.method private registerForBroadcast(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 66
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 67
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.mediatek.intent.action.ims.dialogEventPackage"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 68
    invoke-static {p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/ims/internal/DialogEventPackageReceiver;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 69
    return-void
.end method
