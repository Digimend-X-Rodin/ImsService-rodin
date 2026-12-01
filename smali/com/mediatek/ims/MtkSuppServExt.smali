.class public Lcom/mediatek/ims/MtkSuppServExt;
.super Landroid/os/Handler;
.source "MtkSuppServExt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;,
        Lcom/mediatek/ims/MtkSuppServExt$Task;
    }
.end annotation


# static fields
.field private static final DBG:Z = true

.field private static final EVENT_IMS_REGISTRATION_INFO:I = 0x1

.field private static final EVENT_IMS_UT_EVENT_QUERY_XCAP:I = 0x0

.field private static final EVENT_ON_VOLTE_SUBSCRIPTION:I = 0x5

.field private static final ICCID_KEY:Ljava/lang/String; = "iccid_key"

.field private static final LOG_TAG:Ljava/lang/String; = "SuppServExt"

.field private static final SETTING_UT_CAPABILITY:Ljava/lang/String; = "ut_capability"

.field private static final SYS_PROP_QUERY_VOLTE_SUB:Ljava/lang/String; = "persist.vendor.suppserv.query_volte_sub"

.field private static final TASK_QUERY_XCAP:I = 0x0

.field private static final TASK_RESET_AND_QUERY_XCAP:I = 0x1

.field private static final TASK_SET_UT_CAPABILITY:I = 0x3

.field private static final TASK_SET_VOLTE_SUBSCRIPTION_DIRECLY:I = 0x2

.field private static final UT_CAPABILITY_DISABLE:I = 0x2

.field private static final UT_CAPABILITY_ENABLE:I = 0x1

.field private static final UT_CAPABILITY_UNKNOWN:I

.field private static final VDBG:Z


# instance fields
.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mContext:Landroid/content/Context;

.field private mImsManager:Lcom/android/ims/ImsManager;

.field private mImsRILAdapter:Lcom/mediatek/ims/ril/ImsCommandsInterface;

.field private mImsService:Lcom/mediatek/ims/ImsService;

.field private mOldIccId:Ljava/lang/String;

.field private mPhoneId:I

.field private mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

.field private mQueryXcapDone:Z

.field private mRadioState:I

.field private mSimIsChangedAfterBoot:Z

.field private mSuppServTaskDriven:Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;


# direct methods
.method static bridge synthetic -$$Nest$fgetmSuppServTaskDriven(Lcom/mediatek/ims/MtkSuppServExt;)Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;
    .locals 0

    iget-object p0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSuppServTaskDriven:Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmQueryXcapDone(Lcom/mediatek/ims/MtkSuppServExt;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mQueryXcapDone:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetVolteSubscriptionFromSettings(Lcom/mediatek/ims/MtkSuppServExt;)I
    .locals 0

    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->getVolteSubscriptionFromSettings()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlogd(Lcom/mediatek/ims/MtkSuppServExt;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUtCapabilityToSettings(Lcom/mediatek/ims/MtkSuppServExt;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mediatek/ims/MtkSuppServExt;->setUtCapabilityToSettings(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetVolteSubscriptionToSettings(Lcom/mediatek/ims/MtkSuppServExt;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mediatek/ims/MtkSuppServExt;->setVolteSubscriptionToSettings(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartHandleXcapQueryProcess(Lcom/mediatek/ims/MtkSuppServExt;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mediatek/ims/MtkSuppServExt;->startHandleXcapQueryProcess(ZLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtaskDone(Lcom/mediatek/ims/MtkSuppServExt;)V
    .locals 0

    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->taskDone()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetVDBG()Z
    .locals 1

    sget-boolean v0, Lcom/mediatek/ims/MtkSuppServExt;->VDBG:Z

    return v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 100
    nop

    .line 99
    const-string v0, "ro.build.type"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    const-string v1, "eng"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/ims/MtkSuppServExt;->VDBG:Z

    .line 99
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILcom/mediatek/ims/ImsService;Landroid/os/Looper;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I
    .param p3, "imsService"    # Lcom/mediatek/ims/ImsService;
    .param p4, "looper"    # Landroid/os/Looper;

    .line 391
    invoke-direct {p0, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 106
    const/4 v0, 0x1

    iput v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    .line 109
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsManager:Lcom/android/ims/ImsManager;

    .line 111
    iput-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSuppServTaskDriven:Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;

    .line 112
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mQueryXcapDone:Z

    .line 113
    const-string v1, ""

    iput-object v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mOldIccId:Ljava/lang/String;

    .line 114
    iput-boolean v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSimIsChangedAfterBoot:Z

    .line 138
    sget-object v0, Lcom/mediatek/ims/ril/ImsCommandsInterface$RadioState;->RADIO_UNAVAILABLE:Lcom/mediatek/ims/ril/ImsCommandsInterface$RadioState;

    invoke-virtual {v0}, Lcom/mediatek/ims/ril/ImsCommandsInterface$RadioState;->ordinal()I

    move-result v0

    iput v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mRadioState:I

    .line 515
    new-instance v0, Lcom/mediatek/ims/MtkSuppServExt$1;

    invoke-direct {v0, p0}, Lcom/mediatek/ims/MtkSuppServExt$1;-><init>(Lcom/mediatek/ims/MtkSuppServExt;)V

    iput-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 393
    iput-object p1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    .line 396
    iput p2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    .line 397
    iput-object p3, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsService:Lcom/mediatek/ims/ImsService;

    .line 398
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsService:Lcom/mediatek/ims/ImsService;

    invoke-virtual {v0, p2}, Lcom/mediatek/ims/ImsService;->getImsRILAdapter(I)Lcom/mediatek/ims/ril/ImsCommandsInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsRILAdapter:Lcom/mediatek/ims/ril/ImsCommandsInterface;

    .line 400
    new-instance v0, Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;

    invoke-direct {v0, p0, p4}, Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;-><init>(Lcom/mediatek/ims/MtkSuppServExt;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSuppServTaskDriven:Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;

    .line 402
    invoke-static {p1, p2}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsManager:Lcom/android/ims/ImsManager;

    .line 404
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mediatek/ims/plugin/ExtensionFactory;->makeOemPluginFactory(Landroid/content/Context;)Lcom/mediatek/ims/plugin/OemPluginFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    invoke-interface {v0, v1}, Lcom/mediatek/ims/plugin/OemPluginFactory;->makeImsSSOemPlugin(Landroid/content/Context;)Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    .line 406
    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->checkImsInService()V

    .line 407
    const-string v0, "MtkSuppServExt init done."

    invoke-direct {p0, v0}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 408
    return-void
.end method

.method private checkImsInService()V
    .locals 2

    .line 411
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsService:Lcom/mediatek/ims/ImsService;

    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/mediatek/ims/ImsService;->getImsServiceState(I)I

    move-result v0

    if-nez v0, :cond_0

    .line 412
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mQueryXcapDone:Z

    .line 413
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v0}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubEnableConstant()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/MtkSuppServExt;->setVolteSubscriptionToSettings(I)V

    .line 415
    :cond_0
    return-void
.end method

.method private checkInitCriteria(Ljava/lang/StringBuilder;)Z
    .locals 1
    .param p1, "criteriaFailReason"    # Ljava/lang/StringBuilder;

    .line 435
    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->checkNeedQueryXcap()Z

    move-result v0

    if-nez v0, :cond_0

    .line 436
    const-string v0, "No need to support for this operator OR carrier config not ready, "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    const/4 v0, 0x0

    return v0

    .line 441
    :cond_0
    const-string v0, "All Criteria ready."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 442
    const/4 v0, 0x1

    return v0
.end method

.method private checkNeedQueryXcap()Z
    .locals 6

    .line 361
    const-string v0, "persist.vendor.suppserv.query_volte_sub"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 362
    return v1

    .line 367
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    const-string v2, "carrier_config"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 369
    .local v0, "configManager":Landroid/telephony/CarrierConfigManager;
    iget v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-static {v2}, Lcom/mediatek/ims/MtkSuppServExt;->getSubIdUsingPhoneId(I)I

    move-result v2

    .line 371
    .local v2, "subId":I
    const/4 v3, 0x0

    .line 372
    .local v3, "b":Landroid/os/PersistableBundle;
    if-eqz v0, :cond_1

    .line 373
    invoke-virtual {v0, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v3

    .line 376
    :cond_1
    if-eqz v3, :cond_2

    .line 377
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkNeedQueryXcap: carrier config is ready, config = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    .line 378
    invoke-interface {v5}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getXcapQueryCarrierConfigKey()Ljava/lang/String;

    move-result-object v5

    .line 377
    invoke-virtual {v3, v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 379
    iget-object v4, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v4}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getXcapQueryCarrierConfigKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    return v1

    .line 381
    :cond_2
    const-string v4, "checkNeedQueryXcap: carrier config not ready, return false"

    invoke-direct {p0, v4}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 382
    return v1
.end method

.method private commandExceptionToVolteServiceStatus(Lcom/android/internal/telephony/CommandException;)I
    .locals 4
    .param p1, "commandException"    # Lcom/android/internal/telephony/CommandException;

    .line 643
    const/4 v0, 0x0

    .line 644
    .local v0, "err":Lcom/android/internal/telephony/CommandException$Error;
    iget-object v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v1}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubUnknownConstant()I

    move-result v1

    .line 646
    .local v1, "status":I
    invoke-virtual {p1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v0

    .line 648
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "commandException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 650
    sget-object v2, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_2:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v2, :cond_0

    .line 651
    iget-object v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v2}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubDisableConstant()I

    move-result v1

    goto :goto_0

    .line 652
    :cond_0
    sget-object v2, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_4:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v2, :cond_1

    .line 653
    iget-object v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v2}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubEnableConstant()I

    move-result v1

    goto :goto_0

    .line 654
    :cond_1
    sget-object v2, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_25:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v2, :cond_2

    .line 655
    iget-object v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v2}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubEnableConstant()I

    move-result v1

    goto :goto_0

    .line 656
    :cond_2
    sget-object v2, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v2, :cond_3

    .line 657
    iget-object v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v2}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubDisableConstant()I

    move-result v1

    .line 660
    :cond_3
    :goto_0
    return v1
.end method

.method private static getSubIdUsingPhoneId(I)I
    .locals 2
    .param p0, "phoneId"    # I

    .line 702
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v0

    .line 703
    .local v0, "values":[I
    if-eqz v0, :cond_1

    array-length v1, v0

    if-gtz v1, :cond_0

    goto :goto_0

    .line 707
    :cond_0
    const/4 v1, 0x0

    aget v1, v0, v1

    return v1

    .line 704
    :cond_1
    :goto_0
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v1

    return v1
.end method

.method private getVolteSubscriptionFromSettings()I
    .locals 3

    .line 669
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    .line 670
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    .line 671
    invoke-interface {v2}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubscriptionKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    .line 672
    invoke-interface {v2}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubUnknownConstant()I

    move-result v2

    .line 669
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 673
    .local v0, "status":I
    return v0
.end method

.method private handleSubinfoUpdate()V
    .locals 1

    .line 536
    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->isSubInfoReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 537
    return-void

    .line 541
    :cond_0
    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->handleSuppServInit()V

    .line 542
    return-void
.end method

.method private handleSuppServInit()V
    .locals 4

    .line 545
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    .line 546
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 548
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-static {v1}, Lcom/mediatek/ims/MtkSuppServExt;->getSubIdUsingPhoneId(I)I

    move-result v1

    .line 549
    .local v1, "subId":I
    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->getSimSerialNumber(I)Ljava/lang/String;

    move-result-object v2

    .line 551
    .local v2, "iccid":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 552
    return-void

    .line 556
    :cond_0
    invoke-direct {p0, v2}, Lcom/mediatek/ims/MtkSuppServExt;->handleXcapQueryIfSimChangedOrBootup(Ljava/lang/String;)V

    .line 557
    return-void
.end method

.method private handleXcapQueryIfSimChangedOrBootup(Ljava/lang/String;)V
    .locals 4
    .param p1, "iccid"    # Ljava/lang/String;

    .line 562
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mOldIccId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 563
    sget-boolean v0, Lcom/mediatek/ims/MtkSuppServExt;->VDBG:Z

    if-eqz v0, :cond_0

    .line 564
    const-string v0, "handleXcapQueryIfSimChangedOrBootup: Same SIM."

    invoke-direct {p0, v0}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 566
    :cond_0
    return-void

    .line 569
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleXcapQueryIfSimChangedOrBootup mySubId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    .line 570
    invoke-static {v1}, Lcom/mediatek/ims/MtkSuppServExt;->getSubIdUsingPhoneId(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " old iccid : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mOldIccId:Ljava/lang/String;

    .line 571
    const-string v2, "SuppServExt"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " new iccid : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 572
    invoke-static {v2, p1}, Landroid/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 569
    invoke-direct {p0, v0}, Lcom/mediatek/ims/MtkSuppServExt;->logw(Ljava/lang/String;)V

    .line 574
    iput-object p1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mOldIccId:Ljava/lang/String;

    .line 575
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSimIsChangedAfterBoot:Z

    .line 578
    iget-object v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSuppServTaskDriven:Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;

    invoke-virtual {v1}, Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;->clearPendingTask()V

    .line 581
    iget-object v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v1}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubUnknownConstant()I

    move-result v1

    const-string v2, "Reset VoLTE subscription status"

    invoke-direct {p0, v1, v2}, Lcom/mediatek/ims/MtkSuppServExt;->setVolteSubscriptionDirectly(ILjava/lang/String;)V

    .line 582
    const-string v1, "Reset Ut capabatility status"

    const/4 v2, 0x0

    invoke-direct {p0, v2, v1}, Lcom/mediatek/ims/MtkSuppServExt;->setUtCapabilityDirectly(ILjava/lang/String;)V

    .line 583
    new-instance v1, Lcom/mediatek/ims/MtkSuppServExt$Task;

    const-string v3, "Sim Changed or Bootup"

    invoke-direct {v1, p0, v0, v2, v3}, Lcom/mediatek/ims/MtkSuppServExt$Task;-><init>(Lcom/mediatek/ims/MtkSuppServExt;IZLjava/lang/String;)V

    .line 584
    .local v1, "task":Lcom/mediatek/ims/MtkSuppServExt$Task;
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSuppServTaskDriven:Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;

    invoke-virtual {v0, v1}, Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;->appendTask(Lcom/mediatek/ims/MtkSuppServExt$Task;)V

    .line 585
    return-void
.end method

.method private isDataEnabled()Z
    .locals 3

    .line 482
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    .line 483
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 485
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-static {v1}, Lcom/mediatek/ims/MtkSuppServExt;->getSubIdUsingPhoneId(I)I

    move-result v1

    .line 487
    .local v1, "subId":I
    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->getDataEnabled(I)Z

    move-result v2

    return v2
.end method

.method private isDataRegStateInService()Z
    .locals 5

    .line 491
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    .line 492
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 494
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-static {v1}, Lcom/mediatek/ims/MtkSuppServExt;->getSubIdUsingPhoneId(I)I

    move-result v1

    .line 495
    .local v1, "subId":I
    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->getServiceStateForSubscriber(I)Landroid/telephony/ServiceState;

    move-result-object v2

    .line 497
    .local v2, "state":Landroid/telephony/ServiceState;
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 498
    const-string v4, "isDataRegStateInService, state is null "

    invoke-direct {p0, v4}, Lcom/mediatek/ims/MtkSuppServExt;->logi(Ljava/lang/String;)V

    .line 499
    return v3

    .line 502
    :cond_0
    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v4

    if-nez v4, :cond_1

    const/4 v3, 0x1

    :cond_1
    return v3
.end method

.method private isOp(Lcom/mediatek/ims/OperatorUtils$OPID;)Z
    .locals 1
    .param p1, "id"    # Lcom/mediatek/ims/OperatorUtils$OPID;

    .line 387
    iget v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-static {v0}, Lcom/mediatek/ims/OperatorUtils;->getSimOperatorNumericForPhone(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mediatek/ims/OperatorUtils;->isOperator(Ljava/lang/String;Lcom/mediatek/ims/OperatorUtils$OPID;)Z

    move-result v0

    return v0
.end method

.method private isSubInfoReady()Z
    .locals 4

    .line 468
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    .line 469
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 471
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-static {v1}, Lcom/mediatek/ims/MtkSuppServExt;->getSubIdUsingPhoneId(I)I

    move-result v1

    .line 472
    .local v1, "subId":I
    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->getSimSerialNumber(I)Ljava/lang/String;

    move-result-object v2

    .line 474
    .local v2, "iccid":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 475
    const/4 v3, 0x1

    return v3

    .line 478
    :cond_0
    const/4 v3, 0x0

    return v3
.end method

.method private logd(Ljava/lang/String;)V
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 739
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SuppServExt"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    return-void
.end method

.method private loge(Ljava/lang/String;)V
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 725
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SuppServExt"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 726
    return-void
.end method

.method private logi(Ljava/lang/String;)V
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SuppServExt"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    return-void
.end method

.method private logv(Ljava/lang/String;)V
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 743
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SuppServExt"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 744
    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 729
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SuppServExt"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 730
    return-void
.end method

.method private registerEvent()V
    .locals 3

    .line 419
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsRILAdapter:Lcom/mediatek/ims/ril/ImsCommandsInterface;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-interface {v0, p0, v1, v2}, Lcom/mediatek/ims/ril/ImsCommandsInterface;->registerForImsRegistrationInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 421
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsRILAdapter:Lcom/mediatek/ims/ril/ImsCommandsInterface;

    const/4 v1, 0x5

    invoke-interface {v0, p0, v1, v2}, Lcom/mediatek/ims/ril/ImsCommandsInterface;->registerForVolteSubscription(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 422
    return-void
.end method

.method private setUtCapabilityDirectly(ILjava/lang/String;)V
    .locals 2
    .param p1, "status"    # I
    .param p2, "msgStr"    # Ljava/lang/String;

    .line 593
    new-instance v0, Lcom/mediatek/ims/MtkSuppServExt$Task;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/mediatek/ims/MtkSuppServExt$Task;-><init>(Lcom/mediatek/ims/MtkSuppServExt;IILjava/lang/String;)V

    .line 594
    .local v0, "task":Lcom/mediatek/ims/MtkSuppServExt$Task;
    iget-object v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSuppServTaskDriven:Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;

    invoke-virtual {v1, v0}, Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;->appendTask(Lcom/mediatek/ims/MtkSuppServExt$Task;)V

    .line 595
    return-void
.end method

.method private setUtCapabilityToSettings(I)V
    .locals 3
    .param p1, "status"    # I

    .line 693
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setUtCapabilityToSettings: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 694
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    .line 695
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ut_capability"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 694
    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 698
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsService:Lcom/mediatek/ims/ImsService;

    iget v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/mediatek/ims/ImsService;->notifyUtCapabilityChange(I)V

    .line 699
    return-void
.end method

.method private setVolteSubscriptionDirectly(ILjava/lang/String;)V
    .locals 2
    .param p1, "status"    # I
    .param p2, "msgStr"    # Ljava/lang/String;

    .line 588
    new-instance v0, Lcom/mediatek/ims/MtkSuppServExt$Task;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/mediatek/ims/MtkSuppServExt$Task;-><init>(Lcom/mediatek/ims/MtkSuppServExt;IILjava/lang/String;)V

    .line 589
    .local v0, "task":Lcom/mediatek/ims/MtkSuppServExt$Task;
    iget-object v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSuppServTaskDriven:Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;

    invoke-virtual {v1, v0}, Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;->appendTask(Lcom/mediatek/ims/MtkSuppServExt$Task;)V

    .line 590
    return-void
.end method

.method private setVolteSubscriptionToSettings(I)V
    .locals 3
    .param p1, "status"    # I

    .line 677
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setVolteSubscriptionToSettings: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 678
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    .line 679
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    .line 680
    invoke-interface {v2}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubscriptionKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 678
    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 682
    return-void
.end method

.method private startHandleXcapQueryProcess(ZLjava/lang/String;)V
    .locals 4
    .param p1, "forceQuery"    # Z
    .param p2, "reason"    # Ljava/lang/String;

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 447
    .local v0, "criteriaFailReason":Ljava/lang/StringBuilder;
    invoke-direct {p0, v0}, Lcom/mediatek/ims/MtkSuppServExt;->checkInitCriteria(Ljava/lang/StringBuilder;)Z

    move-result v1

    .line 448
    .local v1, "checkCriteria":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startHandleXcapQueryProcess(), forceQuery: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", reason: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", checkCriteria: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", criteriaFailReason: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 451
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 448
    invoke-direct {p0, v2}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 452
    if-nez v1, :cond_0

    .line 453
    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->taskDone()V

    .line 454
    return-void

    .line 457
    :cond_0
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSimIsChangedAfterBoot:Z

    .line 459
    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->startXcapQuery()V

    .line 460
    return-void
.end method

.method private startXcapQuery()V
    .locals 2

    .line 507
    invoke-static {}, Lcom/mediatek/ims/ImsCommonUtil;->supportMdAutoSetupIms()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 508
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ims/MtkSuppServExt;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 509
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsRILAdapter:Lcom/mediatek/ims/ril/ImsCommandsInterface;

    invoke-interface {v1, v0}, Lcom/mediatek/ims/ril/ImsCommandsInterface;->getXcapStatus(Landroid/os/Message;)V

    .line 510
    .end local v0    # "msg":Landroid/os/Message;
    goto :goto_0

    .line 511
    :cond_0
    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->taskDone()V

    .line 513
    :goto_0
    return-void
.end method

.method private taskDone()V
    .locals 2

    .line 463
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mSuppServTaskDriven:Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mediatek/ims/MtkSuppServExt$SuppServTaskDriven;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 464
    .local v0, "ssmsg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 465
    return-void
.end method

.method private toEventString(I)Ljava/lang/String;
    .locals 1
    .param p1, "event"    # I

    .line 712
    sparse-switch p1, :sswitch_data_0

    .line 721
    const-string v0, "UNKNOWN_IMS_EVENT_ID"

    return-object v0

    .line 718
    :sswitch_0
    const-string v0, "EVENT_ON_VOLTE_SUBSCRIPTION"

    return-object v0

    .line 716
    :sswitch_1
    const-string v0, "EVENT_IMS_REGISTRATION_INFO"

    return-object v0

    .line 714
    :sswitch_2
    const-string v0, "EVENT_IMS_UT_EVENT_QUERY_XCAP"

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x1 -> :sswitch_1
        0x5 -> :sswitch_0
    .end sparse-switch
.end method

.method private unRegisterEvent()V
    .locals 1

    .line 426
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsRILAdapter:Lcom/mediatek/ims/ril/ImsCommandsInterface;

    invoke-interface {v0, p0}, Lcom/mediatek/ims/ril/ImsCommandsInterface;->unregisterForImsRegistrationInfo(Landroid/os/Handler;)V

    .line 427
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mImsRILAdapter:Lcom/mediatek/ims/ril/ImsCommandsInterface;

    invoke-interface {v0, p0}, Lcom/mediatek/ims/ril/ImsCommandsInterface;->unregisterForVolteSubscription(Landroid/os/Handler;)V

    .line 428
    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 0

    .line 432
    return-void
.end method

.method public getUtCapabilityFromSettings()I
    .locals 3

    .line 685
    iget-object v0, p0, Lcom/mediatek/ims/MtkSuppServExt;->mContext:Landroid/content/Context;

    .line 686
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ut_capability"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 685
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 689
    .local v0, "status":I
    return v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 599
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v1}, Lcom/mediatek/ims/MtkSuppServExt;->toEventString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 600
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 601
    .local v0, "ar":Landroid/os/AsyncResult;
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch v1, :sswitch_data_0

    .line 636
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unhandled msg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    goto :goto_0

    .line 619
    :sswitch_0
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [I

    aget v1, v1, v2

    .line 620
    .local v1, "volteSubstatus":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " EVENT_ON_VOLTE_SUBSCRIPTION, volteSubstatus = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 621
    const-string v2, "Receive VoLTE Subscription URC"

    if-ne v1, v3, :cond_0

    .line 622
    iget-object v4, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v4}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubEnableConstant()I

    move-result v4

    invoke-direct {p0, v4, v2}, Lcom/mediatek/ims/MtkSuppServExt;->setVolteSubscriptionDirectly(ILjava/lang/String;)V

    .line 624
    invoke-direct {p0, v3, v2}, Lcom/mediatek/ims/MtkSuppServExt;->setUtCapabilityDirectly(ILjava/lang/String;)V

    goto :goto_0

    .line 626
    :cond_0
    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 627
    iget-object v4, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v4}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubDisableConstant()I

    move-result v4

    invoke-direct {p0, v4, v2}, Lcom/mediatek/ims/MtkSuppServExt;->setVolteSubscriptionDirectly(ILjava/lang/String;)V

    .line 629
    invoke-direct {p0, v3, v2}, Lcom/mediatek/ims/MtkSuppServExt;->setUtCapabilityDirectly(ILjava/lang/String;)V

    goto :goto_0

    .line 609
    .end local v1    # "volteSubstatus":I
    :sswitch_1
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [I

    aget v1, v1, v2

    .line 610
    .local v1, "status":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_IMS_REGISTRATION_INFO: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/MtkSuppServExt;->logd(Ljava/lang/String;)V

    .line 611
    if-ne v1, v3, :cond_1

    .line 612
    iget-object v2, p0, Lcom/mediatek/ims/MtkSuppServExt;->mPluginBase:Lcom/mediatek/ims/plugin/ImsSSOemPlugin;

    invoke-interface {v2}, Lcom/mediatek/ims/plugin/ImsSSOemPlugin;->getVolteSubEnableConstant()I

    move-result v2

    const-string v3, "Ims registered."

    invoke-direct {p0, v2, v3}, Lcom/mediatek/ims/MtkSuppServExt;->setVolteSubscriptionDirectly(ILjava/lang/String;)V

    goto :goto_0

    .line 603
    .end local v1    # "status":I
    :sswitch_2
    iput-boolean v3, p0, Lcom/mediatek/ims/MtkSuppServExt;->mQueryXcapDone:Z

    .line 604
    invoke-direct {p0}, Lcom/mediatek/ims/MtkSuppServExt;->taskDone()V

    .line 605
    nop

    .line 640
    :cond_1
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x1 -> :sswitch_1
        0x5 -> :sswitch_0
    .end sparse-switch
.end method

.method public isSupportCFT()Z
    .locals 1

    .line 665
    const/4 v0, 0x0

    return v0
.end method
