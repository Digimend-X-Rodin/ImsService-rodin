.class public Lcom/mediatek/wfo/impl/SmsImsLocationHandler;
.super Landroid/os/Handler;
.source "SmsImsLocationHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;,
        Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    }
.end annotation


# static fields
.field private static final BASE:I = 0xbb8

.field private static final BROADCAST_FLAG_ENABLE:I = 0x1

.field private static final COUNTRY_CODE_HK:Ljava/lang/String; = "HK"

.field private static final DEFAULT_CONFIDENCE_LEVEL:I = 0x44

.field private static final ENGLOAD:Z

.field private static final EVENT_HANDLE_LAST_KNOWN_LOCATION_RESPONSE:I = 0xbbb

.field private static final EVENT_HANDLE_LOCATION_RESPONSE:I = 0xbba

.field private static final EVENT_REQUEST_GEOLOCATION_TIMEOUT:I = 0xbb9

.field private static final EVENT_SET_LOCATION_INFO:I = 0xbbc

.field private static final EXPIRATION_DATE:J = 0x1b7740L

.field private static final LOCATION_UPDATE_TIME:I = 0x3e8

.field private static final METHOD_FUSED:Ljava/lang/String; = "Fused"

.field private static final METHOD_GPS:Ljava/lang/String; = "GPS"

.field public static final MTK_KEY_NEED_GEOCODER_LOCATION_BOOL:Ljava/lang/String; = "mtk_carrier_need_geocoder_location"

.field public static final MTK_KEY_SMS_SUPPORTS_T911_LOCATION:Ljava/lang/String; = "mtk_carrier_sms_supports_t911_location_bool"

.field public static final MTK_KEY_SMS_TEST_EMERGENCY_NUMBER:Ljava/lang/String; = "mtk_carrier_sms_test_emergency_number_string"

.field public static final MTK_KEY_WFC_GET_CONFIDENCE_LEVEL:Ljava/lang/String; = "mtk_carrier_wfc_get_confidence_level"

.field private static final NA_CONFIDENCE_LEVEL:I = 0x5a

.field private static final REQUEST_GEOLOCATION_TIMEOUT:I = 0x15f90

.field private static final STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

.field private static final TAG:Ljava/lang/String; = "SmsImsLocationHandler"

.field private static sInstance:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;


# instance fields
.field private mConfigManager:Landroid/telephony/CarrierConfigManager;

.field private mContext:Landroid/content/Context;

.field private final mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private mGeoCoder:Landroid/location/Geocoder;

.field private mLastKnownLocationTasks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mLocationInfoQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mLocationListener:Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;

.field private mLocationManager:Landroid/location/LocationManager;

.field private mLocationRequestRegistered:Z

.field private mLocationTasks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mMwiRil:[Lcom/mediatek/wfo/ril/MwiRIL;

.field private mNumber:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mPlmnCountryCode:Ljava/lang/String;

.field private mSimCount:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmNumber(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    iget-object p0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcancelLocationRequest(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->cancelLocationRequest()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetBooleanCarrierConfig(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Ljava/lang/String;ZI)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getBooleanCarrierConfig(Ljava/lang/String;ZI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetGeoLocationFromLatLong(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;)Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getGeoLocationFromLatLong(Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;)Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmaskString(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->maskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 83
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->ENGLOAD:Z

    .line 85
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->sInstance:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    .line 96
    const/16 v0, 0x20

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x3f0a3055    # 0.5398f
        0x3f144d01    # 0.5793f
        0x3f1e2eb2    # 0.6179f
        0x3f27c84b    # 0.6554f
        0x3f310625    # 0.6915f
        0x3f39c77a    # 0.7257f
        0x3f420c4a    # 0.758f
        0x3f49c0ec    # 0.7881f
        0x3f50ded3    # 0.8159f
        0x3f575f70    # 0.8413f
        0x3f5d42c4    # 0.8643f
        0x3f6288ce    # 0.8849f
        0x3f67381d    # 0.9032f
        0x3f6b50b1    # 0.9192f
        0x3f6ee632    # 0.9332f
        0x3f71f8a1    # 0.9452f
        0x3f749518    # 0.9554f
        0x3f76cf42    # 0.9641f
        0x3f78a71e    # 0.9713f
        0x3f7a29c7    # 0.9772f
        0x3f7b6ae8    # 0.9821f
        0x3f7c710d    # 0.9861f
        0x3f7d42c4    # 0.9893f
        0x3f7de69b    # 0.9918f
        0x3f7e69ad    # 0.9938f
        0x3f7ecbfb    # 0.9953f
        0x3f7f1aa0    # 0.9965f
        0x3f7f559b    # 0.9974f
        0x3f7f837b    # 0.9981f
        0x3f7faace    # 0.9987f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;

    .line 192
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 132
    new-instance v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;-><init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Lcom/mediatek/wfo/impl/SmsImsLocationHandler-IA;)V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationListener:Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;

    .line 133
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationRequestRegistered:Z

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    .line 136
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    .line 142
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLastKnownLocationTasks:Ljava/util/ArrayList;

    .line 145
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 146
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v0, 0xa

    invoke-direct {v7, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$1;

    invoke-direct {v8, p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$1;-><init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;)V

    const/4 v2, 0x1

    const/4 v3, 0x2

    const-wide/16 v4, 0xf

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 193
    iput-object p1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mContext:Landroid/content/Context;

    .line 194
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;[Lcom/mediatek/wfo/ril/MwiRIL;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "mwiRil"    # [Lcom/mediatek/wfo/ril/MwiRIL;

    .line 175
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 132
    new-instance v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;-><init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Lcom/mediatek/wfo/impl/SmsImsLocationHandler-IA;)V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationListener:Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;

    .line 133
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationRequestRegistered:Z

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    .line 136
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    .line 142
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLastKnownLocationTasks:Ljava/util/ArrayList;

    .line 145
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 146
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v0, 0xa

    invoke-direct {v7, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$1;

    invoke-direct {v8, p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$1;-><init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;)V

    const/4 v2, 0x1

    const/4 v3, 0x2

    const-wide/16 v4, 0xf

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 176
    iput-object p1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mContext:Landroid/content/Context;

    .line 177
    iput-object p3, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mMwiRil:[Lcom/mediatek/wfo/ril/MwiRIL;

    .line 179
    new-instance v0, Landroid/location/Geocoder;

    iget-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mContext:Landroid/content/Context;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mGeoCoder:Landroid/location/Geocoder;

    .line 180
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mContext:Landroid/content/Context;

    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    .line 182
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v0

    iput v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mSimCount:I

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SmsImsLocationHandler mSimCount = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mSimCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmsImsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mContext:Landroid/content/Context;

    .line 186
    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 187
    return-void
.end method

.method private adjustAccuracyForConfidence(FFF)F
    .locals 2
    .param p1, "srcAccuracy"    # F
    .param p2, "srcConf"    # F
    .param p3, "destConf"    # F

    .line 748
    invoke-direct {p0, p2}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getSigmaFromConf(F)F

    move-result v0

    .line 749
    .local v0, "srcSigma":F
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-nez v1, :cond_0

    .line 750
    return p1

    .line 752
    :cond_0
    invoke-direct {p0, p3}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getSigmaFromConf(F)F

    move-result v1

    div-float/2addr v1, v0

    mul-float/2addr v1, p1

    return v1
.end method

.method private cancelLocationRequest()V
    .locals 4

    .line 699
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const-string v1, "SmsImsLocationHandler"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 700
    iput-boolean v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationRequestRegistered:Z

    .line 701
    const-string v0, "cancelLocationRequest: empty locationManager, return"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    return-void

    .line 704
    :cond_0
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    iget-object v3, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationListener:Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;

    invoke-virtual {v0, v3}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 705
    iput-boolean v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationRequestRegistered:Z

    .line 706
    const-string v0, "cancelLocationRequest"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    return-void
.end method

.method private getBooleanCarrierConfig(Ljava/lang/String;ZI)Z
    .locals 5
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "def"    # Z
    .param p3, "simIdx"    # I

    .line 944
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    const-string v1, "SmsImsLocationHandler"

    if-nez v0, :cond_0

    .line 945
    const-string v0, "getIntCarrierConfig: Carrier Config service is NOT ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 946
    return p2

    .line 949
    :cond_0
    invoke-direct {p0, p3}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getSubIdBySlot(I)I

    move-result v0

    .line 950
    .local v0, "subId":I
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 951
    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v2, v0}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 952
    .local v2, "configs":Landroid/os/PersistableBundle;
    :goto_0
    if-nez v2, :cond_2

    .line 953
    const-string v3, "getIntCarrierConfig: SIM not ready, use default carrier config"

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 954
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v2

    .line 957
    :cond_2
    invoke-virtual {v2, p1, p2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 958
    .local v1, "ret":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getIntCarrierConfig sub: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " key: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 959
    return v1
.end method

.method private getGeoLocationFromLatLong(Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;)Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    .locals 11
    .param p1, "location"    # Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    .line 444
    const-string v1, "SmsImsLocationHandler"

    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mGeoCoder:Landroid/location/Geocoder;

    if-nez v0, :cond_0

    .line 445
    const-string v0, "getGeoLocationFromLatLong: empty geoCoder, return an empty location"

    invoke-virtual {p0, v0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 446
    return-object p1

    .line 449
    :cond_0
    invoke-static {}, Landroid/location/Geocoder;->isPresent()Z

    move-result v0

    if-nez v0, :cond_1

    .line 450
    const-string v0, "getGeoLocationFromLatLong: this system has no GeoCoder implementation!!"

    invoke-virtual {p0, v0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 451
    return-object p1

    .line 454
    :cond_1
    iget-wide v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLatitude:D

    .line 455
    .local v3, "lat":D
    iget-wide v5, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLongitude:D

    .line 457
    .local v5, "lng":D
    const/4 v8, 0x0

    .line 459
    .local v8, "lstAddress":Ljava/util/List;, "Ljava/util/List<Landroid/location/Address;>;"
    :try_start_0
    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mGeoCoder:Landroid/location/Geocoder;

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v8, v0

    .line 464
    :goto_0
    goto :goto_1

    .line 462
    :catch_0
    move-exception v0

    .line 463
    .local v0, "e2":Ljava/lang/IllegalArgumentException;
    const-string v2, "mGeoCoder.getFromLocation throw IllegalArgumentException"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 460
    .end local v0    # "e2":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v0

    .line 461
    .local v0, "e":Ljava/io/IOException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mGeoCoder.getFromLocation throw IOException:"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_0

    .line 466
    :goto_1
    if-eqz v8, :cond_5

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 472
    :cond_2
    const/4 v0, 0x0

    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getLocality()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCity:Ljava/lang/String;

    .line 473
    iget-object v1, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCity:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 474
    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getSubAdminArea()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCity:Ljava/lang/String;

    .line 476
    :cond_3
    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getAdminArea()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    .line 477
    iget-object v1, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 478
    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getCountryName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    .line 480
    :cond_4
    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getPostalCode()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mZip:Ljava/lang/String;

    .line 481
    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Address;

    invoke-virtual {v0}, Landroid/location/Address;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getGeoLocationFromLatLong: location="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 485
    return-object p1

    .line 467
    :cond_5
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getGeoLocationFromLatLong: get empty address, time = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v9, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mTime:J

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    return-object p1
.end method

.method public static getInstance()Lcom/mediatek/wfo/impl/SmsImsLocationHandler;
    .locals 2

    .line 161
    const-class v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    monitor-enter v0

    .line 162
    :try_start_0
    sget-object v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->sInstance:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    monitor-exit v0

    return-object v1

    .line 163
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private getIntCarrierConfigEx(Ljava/lang/String;II)I
    .locals 8
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "def"    # I
    .param p3, "phoneId"    # I

    .line 909
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    const-string v1, "SmsImsLocationHandler"

    if-nez v0, :cond_0

    .line 910
    const-string v0, "getIntCarrierConfigEx: Carrier Config service is NOT ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    return p2

    .line 914
    :cond_0
    move v0, p2

    .line 915
    .local v0, "ret":I
    invoke-static {p3}, Landroid/telephony/TelephonyManager;->getSimStateForSlotIndex(I)I

    move-result v2

    .line 916
    .local v2, "simState":I
    const/4 v3, 0x1

    if-eq v2, v3, :cond_3

    .line 917
    invoke-static {p3}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v3

    .line 918
    .local v3, "subId":I
    const/4 v4, 0x0

    .line 919
    .local v4, "configs":Landroid/os/PersistableBundle;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 921
    .local v5, "token":J
    :try_start_0
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 922
    iget-object v7, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v7, v3}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    .line 924
    .end local v4    # "configs":Landroid/os/PersistableBundle;
    .local v7, "configs":Landroid/os/PersistableBundle;
    :goto_0
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 925
    nop

    .line 926
    if-nez v7, :cond_2

    .line 927
    const-string v4, "getIntCarrierConfigEx: SIM not ready, use default carrier config"

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 928
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v7

    .line 930
    :cond_2
    invoke-virtual {v7, p1, p2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_1

    .line 924
    .end local v7    # "configs":Landroid/os/PersistableBundle;
    .restart local v4    # "configs":Landroid/os/PersistableBundle;
    :catchall_0
    move-exception v1

    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 925
    throw v1

    .line 933
    .end local v3    # "subId":I
    .end local v4    # "configs":Landroid/os/PersistableBundle;
    .end local v5    # "token":J
    :cond_3
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIntCarrierConfigEx phoneId: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " key: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ret: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " simState: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 935
    return v0
.end method

.method private getLastKnownLocation(Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;Z)Z
    .locals 11
    .param p1, "info"    # Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    .param p2, "needGeoCoder"    # Z

    .line 506
    const-string v0, "getLastKnownLocation"

    const-string v1, "SmsImsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mContext:Landroid/content/Context;

    const-string v2, "location"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    .line 509
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 510
    const-string v0, "getLastKnownLocation: empty locationManager, return"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    return v2

    .line 514
    :cond_0
    invoke-direct {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->isCtaNotAllow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 515
    const-string v0, "getLastKnownLocation: CTA not allow"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 516
    return v2

    .line 519
    :cond_1
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v0}, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;

    move-result-object v0

    .line 520
    .local v0, "providers":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v3, 0x0

    .line 521
    .local v3, "bestLocation":Landroid/location/Location;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 522
    .local v5, "provider":Ljava/lang/String;
    iget-object v7, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    new-instance v8, Landroid/location/LastLocationRequest$Builder;

    invoke-direct {v8}, Landroid/location/LastLocationRequest$Builder;-><init>()V

    .line 523
    invoke-virtual {v8, v6}, Landroid/location/LastLocationRequest$Builder;->setLocationSettingsIgnored(Z)Landroid/location/LastLocationRequest$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/location/LastLocationRequest$Builder;->build()Landroid/location/LastLocationRequest;

    move-result-object v6

    .line 522
    invoke-virtual {v7, v5, v6}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;Landroid/location/LastLocationRequest;)Landroid/location/Location;

    move-result-object v6

    .line 524
    .local v6, "lastLocation":Landroid/location/Location;
    if-eqz v6, :cond_3

    .line 525
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getLastKnownLocation: cache location provider:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 526
    invoke-virtual {v6}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", time: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6}, Landroid/location/Location;->getTime()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 525
    invoke-static {v1, v7}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/location/Location;->getTime()J

    move-result-wide v7

    invoke-virtual {v6}, Landroid/location/Location;->getTime()J

    move-result-wide v9

    cmp-long v7, v7, v9

    if-ltz v7, :cond_2

    .line 528
    invoke-virtual {v3}, Landroid/location/Location;->getTime()J

    move-result-wide v7

    invoke-virtual {v6}, Landroid/location/Location;->getTime()J

    move-result-wide v9

    cmp-long v7, v7, v9

    if-nez v7, :cond_3

    .line 529
    invoke-virtual {v6}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v7

    const-string v8, "Fused"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 530
    :cond_2
    move-object v3, v6

    .line 533
    .end local v5    # "provider":Ljava/lang/String;
    .end local v6    # "lastLocation":Landroid/location/Location;
    :cond_3
    goto :goto_0

    .line 535
    :cond_4
    if-eqz v3, :cond_6

    .line 536
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3}, Landroid/location/Location;->getTime()J

    move-result-wide v7

    sub-long/2addr v4, v7

    const-wide/32 v7, 0x1b7740

    cmp-long v4, v4, v7

    if-gez v4, :cond_6

    .line 537
    if-eqz p2, :cond_5

    .line 538
    const/16 v1, 0xbbb

    invoke-virtual {p0, v1, v2, v2, v3}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 540
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    .line 542
    :cond_5
    invoke-direct {p0, v3, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->handleLastKnownLocation(Landroid/location/Location;Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;)V

    .line 544
    :goto_1
    return v6

    .line 547
    :cond_6
    const-string v4, "getLastKnownLocation: no last known location"

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    iget-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLastKnownLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 549
    return v2
.end method

.method private getMwiRil(I)Lcom/mediatek/wfo/ril/MwiRIL;
    .locals 1
    .param p1, "phoneId"    # I

    .line 809
    if-ltz p1, :cond_0

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    if-lt p1, v0, :cond_1

    .line 810
    :cond_0
    const/4 p1, 0x0

    .line 812
    :cond_1
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mMwiRil:[Lcom/mediatek/wfo/ril/MwiRIL;

    aget-object v0, v0, p1

    return-object v0
.end method

.method private getSigmaFromConf(F)F
    .locals 10
    .param p1, "conf"    # F

    .line 710
    const/4 v0, 0x0

    .line 713
    .local v0, "index":I
    const/high16 v1, 0x42c80000    # 100.0f

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_0

    .line 715
    const/high16 v1, 0x40c00000    # 6.0f

    return v1

    .line 718
    :cond_0
    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    const/high16 v3, 0x3f800000    # 1.0f

    if-gtz v2, :cond_1

    .line 720
    return v3

    .line 723
    :cond_1
    const/high16 v2, 0x42860000    # 67.0f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_2

    .line 724
    return v3

    .line 725
    :cond_2
    const/high16 v2, 0x42880000    # 68.0f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_3

    .line 726
    return v3

    .line 727
    :cond_3
    const/high16 v2, 0x42b40000    # 90.0f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_4

    .line 728
    const v1, 0x3fd33333    # 1.65f

    return v1

    .line 729
    :cond_4
    const/high16 v2, 0x42be0000    # 95.0f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_5

    .line 730
    const v1, 0x3ffae148    # 1.96f

    return v1

    .line 732
    :cond_5
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    float-to-double v4, p1

    add-double/2addr v4, v2

    const-wide/high16 v2, 0x4069000000000000L    # 200.0

    div-double/2addr v4, v2

    double-to-float v2, v4

    .line 733
    .local v2, "distribution":F
    const/4 v0, 0x0

    :goto_0
    sget-object v3, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    array-length v3, v3

    if-ge v0, v3, :cond_8

    .line 734
    sget-object v3, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    aget v3, v3, v0

    cmpl-float v3, v3, v2

    const-wide v4, 0x3fb999999999999aL    # 0.1

    if-nez v3, :cond_6

    .line 735
    int-to-double v6, v0

    mul-double/2addr v6, v4

    double-to-float v1, v6

    return v1

    .line 737
    :cond_6
    const/4 v3, 0x1

    if-lt v0, v3, :cond_7

    sget-object v3, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    aget v3, v3, v0

    cmpl-float v3, v3, v2

    if-lez v3, :cond_7

    .line 738
    add-int/lit8 v1, v0, -0x1

    int-to-double v6, v1

    mul-double/2addr v6, v4

    sget-object v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    add-int/lit8 v3, v0, -0x1

    aget v1, v1, v3

    sub-float v1, v2, v1

    float-to-double v8, v1

    mul-double/2addr v8, v4

    sget-object v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    aget v1, v1, v0

    sget-object v3, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    add-int/lit8 v4, v0, -0x1

    aget v3, v3, v4

    sub-float/2addr v1, v3

    float-to-double v3, v1

    div-double/2addr v8, v3

    add-double/2addr v6, v8

    double-to-float v1, v6

    .line 740
    .local v1, "RetVal":F
    return v1

    .line 733
    .end local v1    # "RetVal":F
    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 744
    :cond_8
    return v1
.end method

.method private getSimCountryCode()Ljava/lang/String;
    .locals 3

    .line 837
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 839
    .local v0, "simCountryCode":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSimCountryCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 840
    return-object v0
.end method

.method private getSubIdBySlot(I)I
    .locals 2
    .param p1, "slot"    # I

    .line 939
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v0

    .line 940
    .local v0, "subId":[I
    if-eqz v0, :cond_0

    const/4 v1, 0x0

    aget v1, v0, v1

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    :goto_0
    return v1
.end method

.method private handleLastKnownLocation(Landroid/location/Location;Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;)V
    .locals 4
    .param p1, "location"    # Landroid/location/Location;
    .param p2, "info"    # Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    .line 490
    const-string v0, "SmsImsLocationHandler"

    if-nez p1, :cond_0

    .line 491
    const-string v1, "location get null, unexpected result"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    return-void

    .line 494
    :cond_0
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    iput-wide v1, p2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLatitude:D

    .line 495
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    iput-wide v1, p2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLongitude:D

    .line 496
    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v1

    iput-wide v1, p2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAltitude:D

    .line 497
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v1

    iput v1, p2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccuracy:F

    .line 498
    invoke-virtual {p1}, Landroid/location/Location;->getVerticalAccuracyMeters()F

    move-result v1

    iput v1, p2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mVericalAxisAccuracy:F

    .line 499
    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v1

    iput-wide v1, p2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mTime:J

    .line 500
    invoke-virtual {p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    .line 501
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleLastKnownLocation time: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    const/16 v0, 0xbbc

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1, p2}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 503
    return-void
.end method

.method private handleLocationUpdate(Landroid/location/Location;Z)V
    .locals 17
    .param p1, "location"    # Landroid/location/Location;
    .param p2, "lastKnown"    # Z

    .line 365
    move-object/from16 v1, p0

    if-nez p1, :cond_0

    .line 366
    const-string v0, "SmsImsLocationHandler"

    const-string v2, "location get null, unexpected result"

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    return-void

    .line 370
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v5

    .line 371
    .local v5, "latitude":D
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v7

    .line 372
    .local v7, "longitude":D
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v11

    .line 373
    .local v11, "altitude":D
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getAccuracy()F

    move-result v9

    .line 374
    .local v9, "accuracy":F
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getVerticalAccuracyMeters()F

    move-result v13

    .line 375
    .local v13, "verticalAccuracy":F
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getTime()J

    move-result-wide v14

    .line 376
    .local v14, "time":J
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v0

    .line 377
    .local v0, "provider":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "update all LocationInfo with  time: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " provider: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " accuracy: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " verticalAccuracy: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 384
    move-object v2, v0

    .end local v0    # "provider":Ljava/lang/String;
    .local v2, "provider":Ljava/lang/String;
    new-instance v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v16, v2

    .end local v2    # "provider":Ljava/lang/String;
    .local v16, "provider":Ljava/lang/String;
    const/4 v2, 0x0

    move-object/from16 v10, v16

    .end local v16    # "provider":Ljava/lang/String;
    .local v10, "provider":Ljava/lang/String;
    invoke-direct/range {v0 .. v9}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;-><init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;IIIDDF)V

    .line 385
    .local v0, "locationinfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    iput-wide v11, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAltitude:D

    .line 386
    iput v13, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mVericalAxisAccuracy:F

    .line 387
    iput-wide v14, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mTime:J

    .line 388
    iput-object v10, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    .line 390
    move/from16 v2, p2

    invoke-direct {v1, v0, v2}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->updateLocationInfoQueue(Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;Z)V

    .line 391
    invoke-direct {v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->pollLocationInfo()V

    .line 393
    if-eqz v2, :cond_1

    .line 394
    iget-object v3, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLastKnownLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 395
    iget-object v3, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    iget-object v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLastKnownLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 396
    iget-object v3, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLastKnownLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    goto :goto_0

    .line 399
    :cond_1
    iget-object v3, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 401
    :cond_2
    :goto_0
    return-void
.end method

.method public static init(Landroid/content/Context;Landroid/os/Looper;[Lcom/mediatek/wfo/ril/MwiRIL;)Lcom/mediatek/wfo/impl/SmsImsLocationHandler;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "mwiRil"    # [Lcom/mediatek/wfo/ril/MwiRIL;

    .line 167
    const-class v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    monitor-enter v0

    .line 168
    :try_start_0
    sget-object v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->sInstance:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    if-nez v1, :cond_0

    .line 169
    new-instance v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    invoke-direct {v1, p0, p1, p2}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;-><init>(Landroid/content/Context;Landroid/os/Looper;[Lcom/mediatek/wfo/ril/MwiRIL;)V

    sput-object v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->sInstance:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    .line 171
    :cond_0
    sget-object v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->sInstance:Lcom/mediatek/wfo/impl/SmsImsLocationHandler;

    monitor-exit v0

    return-object v1

    .line 172
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private isCtaNotAllow()Z
    .locals 7

    .line 571
    const/4 v0, 0x0

    .line 574
    .local v0, "isCtaNotAllow":Z
    const-string v1, "ro.vendor.mtk_cta_set"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    .line 576
    .local v1, "isCtaSet":Z
    :goto_0
    const-string v4, "ro.vendor.mtk_mobile_management"

    invoke-static {v4, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_1

    move v2, v3

    .line 578
    .local v2, "isCtaSecurity":Z
    :cond_1
    iget-object v3, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    .line 579
    const-string v4, "fused"

    invoke-virtual {v3, v4}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v3

    .line 580
    .local v3, "isFlpEnabled":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isCtaNotAllow: isCtaSet:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", isCtaSecurity:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", isFlpEnabled:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "SmsImsLocationHandler"

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    if-eqz v1, :cond_2

    if-eqz v2, :cond_2

    if-nez v3, :cond_2

    .line 584
    const/4 v0, 0x1

    .line 585
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isCtaNotAllow: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    :cond_2
    return v0
.end method

.method private isPackageInLocationSettingsWhitelist()Z
    .locals 5

    .line 844
    const/4 v0, 0x0

    .line 845
    .local v0, "result":Z
    iget-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 846
    .local v1, "packageName":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v2}, Landroid/location/LocationManager;->getIgnoreSettingsAllowlist()Landroid/os/PackageTagsList;

    move-result-object v2

    .line 847
    .local v2, "whitelist":Landroid/os/PackageTagsList;
    invoke-virtual {v2, v1}, Landroid/os/PackageTagsList;->containsPackage(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 848
    const/4 v0, 0x1

    .line 851
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "location setting whitelist:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", result:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 853
    return v0
.end method

.method private maskString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "s"    # Ljava/lang/String;

    .line 821
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 822
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 823
    return-object p1

    .line 825
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 826
    .local v1, "maskLength":I
    const-string v2, "*"

    const/4 v3, 0x1

    if-ge v1, v3, :cond_1

    .line 827
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 828
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 830
    :cond_1
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_2

    .line 831
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 830
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 833
    .end local v3    # "i":I
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private messageToString(Landroid/os/Message;)Ljava/lang/String;
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 317
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 327
    const-string v0, "UNKNOWN"

    return-object v0

    .line 321
    :pswitch_0
    const-string v0, "EVENT_SET_LOCATION_INFO"

    return-object v0

    .line 325
    :pswitch_1
    const-string v0, "EVENT_HANDLE_LAST_KNOWN_LOCATION_RESPONSE"

    return-object v0

    .line 319
    :pswitch_2
    const-string v0, "EVENT_HANDLE_LOCATION_RESPONSE"

    return-object v0

    .line 323
    :pswitch_3
    const-string v0, "EVENT_REQUEST_GEOLOCATION_TIMEOUT"

    return-object v0

    :pswitch_data_0
    .packed-switch 0xbb9
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private pollLocationInfo()V
    .locals 5

    .line 404
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const-string v1, "SmsImsLocationHandler"

    if-eqz v0, :cond_0

    .line 405
    const-string v0, "No GeoLocation task"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    return-void

    .line 410
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 411
    .local v0, "LocationInfoQueueCopy":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;>;"
    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 414
    :try_start_0
    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v3, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;

    invoke-direct {v3, p0, v0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$2;-><init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 437
    goto :goto_0

    .line 435
    :catch_0
    move-exception v2

    .line 436
    .local v2, "e":Ljava/util/concurrent/RejectedExecutionException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pollLocationInfo: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    .end local v2    # "e":Ljava/util/concurrent/RejectedExecutionException;
    :goto_0
    return-void
.end method

.method private requestLocationFromFLP()Z
    .locals 7

    .line 622
    const-string v0, "requestLocationFromFLP"

    const-string v1, "SmsImsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 624
    const-string v0, "requestLocationFromFLP failed: empty locationManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    return v2

    .line 629
    :cond_0
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const-string v3, "fused"

    invoke-virtual {v0, v3}, Landroid/location/LocationManager;->getProvider(Ljava/lang/String;)Landroid/location/LocationProvider;

    move-result-object v0

    if-nez v0, :cond_1

    .line 630
    const-string v0, "requestLocationFromFLP failed: FUSED_PROVIDER not ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 632
    return v2

    .line 635
    :cond_1
    invoke-direct {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->isCtaNotAllow()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 636
    const-string v0, "requestLocationFromFLP failed: CTA not allow"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    return v2

    .line 641
    :cond_2
    invoke-direct {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->isPackageInLocationSettingsWhitelist()Z

    .line 643
    iget-boolean v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationRequestRegistered:Z

    const/4 v3, 0x1

    if-nez v0, :cond_3

    .line 644
    const-string v0, "fused"

    .line 645
    .local v0, "method":Ljava/lang/String;
    const-wide/16 v4, 0x3e8

    const/4 v6, 0x0

    invoke-static {v0, v4, v5, v6, v2}, Landroid/location/LocationRequest;->createFromDeprecatedProvider(Ljava/lang/String;JFZ)Landroid/location/LocationRequest;

    move-result-object v2

    .line 648
    .local v2, "request":Landroid/location/LocationRequest;
    invoke-virtual {v2, v3}, Landroid/location/LocationRequest;->setHideFromAppOps(Z)V

    .line 649
    const/16 v4, 0x64

    invoke-virtual {v2, v4}, Landroid/location/LocationRequest;->setQuality(I)Landroid/location/LocationRequest;

    .line 650
    invoke-virtual {v2, v3}, Landroid/location/LocationRequest;->setLocationSettingsIgnored(Z)Landroid/location/LocationRequest;

    .line 651
    iget-object v4, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    iget-object v5, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationListener:Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;

    .line 652
    invoke-virtual {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getLooper()Landroid/os/Looper;

    move-result-object v6

    .line 651
    invoke-virtual {v4, v2, v5, v6}, Landroid/location/LocationManager;->requestLocationUpdates(Landroid/location/LocationRequest;Landroid/location/LocationListener;Landroid/os/Looper;)V

    .line 653
    iput-boolean v3, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationRequestRegistered:Z

    .line 654
    const-string v4, "requestLocationFromFLP: success"

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    .end local v0    # "method":Ljava/lang/String;
    .end local v2    # "request":Landroid/location/LocationRequest;
    :cond_3
    return v3
.end method

.method private requestLocationFromGPS()Z
    .locals 7

    .line 660
    const-string v0, "requestLocationFromGPS"

    const-string v1, "SmsImsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 662
    const-string v0, "requestLocationFromGPS failed: empty locationManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 663
    return v2

    .line 667
    :cond_0
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const-string v3, "gps"

    invoke-virtual {v0, v3}, Landroid/location/LocationManager;->getProvider(Ljava/lang/String;)Landroid/location/LocationProvider;

    move-result-object v0

    if-nez v0, :cond_1

    .line 668
    const-string v0, "requestLocationFromGPS failed: GPS_PROVIDER not ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    return v2

    .line 673
    :cond_1
    invoke-direct {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->isCtaNotAllow()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 674
    const-string v0, "requestLocationFromGPS failed: CTA not allow"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    return v2

    .line 679
    :cond_2
    invoke-direct {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->isPackageInLocationSettingsWhitelist()Z

    .line 681
    iget-boolean v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationRequestRegistered:Z

    const/4 v3, 0x1

    if-nez v0, :cond_3

    .line 682
    const-string v0, "gps"

    .line 683
    .local v0, "method":Ljava/lang/String;
    const-wide/16 v4, 0x3e8

    const/4 v6, 0x0

    invoke-static {v0, v4, v5, v6, v2}, Landroid/location/LocationRequest;->createFromDeprecatedProvider(Ljava/lang/String;JFZ)Landroid/location/LocationRequest;

    move-result-object v2

    .line 686
    .local v2, "request":Landroid/location/LocationRequest;
    invoke-virtual {v2, v3}, Landroid/location/LocationRequest;->setHideFromAppOps(Z)V

    .line 687
    const/16 v4, 0x64

    invoke-virtual {v2, v4}, Landroid/location/LocationRequest;->setQuality(I)Landroid/location/LocationRequest;

    .line 688
    invoke-virtual {v2, v3}, Landroid/location/LocationRequest;->setLocationSettingsIgnored(Z)Landroid/location/LocationRequest;

    .line 689
    iget-object v4, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    iget-object v5, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationListener:Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationListenerImp;

    .line 690
    invoke-virtual {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getLooper()Landroid/os/Looper;

    move-result-object v6

    .line 689
    invoke-virtual {v4, v2, v5, v6}, Landroid/location/LocationManager;->requestLocationUpdates(Landroid/location/LocationRequest;Landroid/location/LocationListener;Landroid/os/Looper;)V

    .line 691
    iput-boolean v3, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationRequestRegistered:Z

    .line 692
    const-string v4, "requestLocationFromGPS: success"

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 694
    .end local v0    # "method":Ljava/lang/String;
    .end local v2    # "request":Landroid/location/LocationRequest;
    :cond_3
    return v3
.end method

.method private setLocationInfo(Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;)V
    .locals 25
    .param p1, "info"    # Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    .line 757
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 758
    const-string v2, "Unknown"

    iput-object v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    .line 761
    :cond_0
    iget-object v2, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x2

    if-nez v2, :cond_1

    iget-object v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->length(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v3, :cond_2

    :cond_1
    iget-object v2, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    .line 762
    const-string v4, "HK"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 763
    :cond_2
    iget-object v2, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    iput-object v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    goto :goto_0

    .line 764
    :cond_3
    iget-object v2, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    .line 765
    invoke-static {v2}, Landroid/text/TextUtils;->length(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_4

    .line 767
    invoke-direct {v0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getSimCountryCode()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    goto :goto_0

    .line 768
    :cond_4
    iget-object v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->length(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v3, :cond_5

    .line 770
    iget-object v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    iput-object v2, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    .line 773
    :cond_5
    :goto_0
    iget v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mConfidence:I

    .line 774
    .local v2, "destConf":I
    if-nez v2, :cond_6

    .line 775
    const/16 v3, 0x5a

    iget v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mSimIdx:I

    const-string v5, "mtk_carrier_wfc_get_confidence_level"

    invoke-direct {v0, v5, v3, v4}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getIntCarrierConfigEx(Ljava/lang/String;II)I

    move-result v2

    .line 778
    :cond_6
    iget v3, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccuracy:F

    const/high16 v4, 0x42880000    # 68.0f

    int-to-float v5, v2

    invoke-direct {v0, v3, v4, v5}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->adjustAccuracyForConfidence(FFF)F

    move-result v3

    .line 779
    .local v3, "destAccuracy":F
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setGeoLocation new accuracy:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", new confidence:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->log(Ljava/lang/String;)V

    .line 781
    iput v3, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccuracy:F

    .line 783
    iget v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccuracy:F

    iput v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMajorAxisAccuracy:F

    .line 784
    iget v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccuracy:F

    iput v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMinorAxisAccuracy:F

    .line 786
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setLocationInfo info="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", mPlmnCountryCode:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "SmsImsLocationHandler"

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 787
    iget v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mSimIdx:I

    invoke-direct {v0, v4}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getMwiRil(I)Lcom/mediatek/wfo/ril/MwiRIL;

    move-result-object v5

    iget v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccountId:I

    .line 788
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    iget v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mBroadcastFlag:I

    .line 789
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    iget-wide v8, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLatitude:D

    .line 790
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v8

    iget-wide v9, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLongitude:D

    .line 791
    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v9

    iget v4, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccuracy:F

    .line 792
    invoke-static {v4}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v10

    iget-object v11, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    iget-object v12, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCity:Ljava/lang/String;

    iget-object v13, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    iget-object v14, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mZip:Ljava/lang/String;

    iget-object v15, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    .line 799
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v17

    move v4, v2

    move/from16 v24, v3

    .end local v2    # "destConf":I
    .end local v3    # "destAccuracy":F
    .local v4, "destConf":I
    .local v24, "destAccuracy":F
    iget-wide v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAltitude:D

    .line 800
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v18

    iget v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMajorAxisAccuracy:F

    .line 801
    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v19

    iget v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMinorAxisAccuracy:F

    .line 802
    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v20

    iget v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mVericalAxisAccuracy:F

    .line 803
    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v21

    iget-wide v2, v1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mTime:J

    .line 804
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v22

    .line 787
    const/16 v16, 0x0

    const/16 v23, 0x0

    invoke-virtual/range {v5 .. v23}, Lcom/mediatek/wfo/ril/MwiRIL;->setLocationInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 806
    return-void
.end method

.method private updateLocationInfoQueue(Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;Z)V
    .locals 7
    .param p1, "location"    # Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    .param p2, "lastKnown"    # Z

    .line 332
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 334
    .local v0, "duplicatedInfo":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;>;"
    if-eqz p2, :cond_0

    iget-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLastKnownLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 335
    iget-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLastKnownLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 337
    :cond_0
    iget-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    .line 338
    .local v2, "locationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    iget-wide v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLatitude:D

    iput-wide v3, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLatitude:D

    .line 339
    iget-wide v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLongitude:D

    iput-wide v3, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mLongitude:D

    .line 340
    iget-wide v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAltitude:D

    iput-wide v3, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAltitude:D

    .line 341
    iget v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccuracy:F

    iput v3, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccuracy:F

    .line 344
    iget v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMajorAxisAccuracy:F

    iput v3, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMajorAxisAccuracy:F

    .line 345
    iget v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMinorAxisAccuracy:F

    iput v3, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMinorAxisAccuracy:F

    .line 346
    iget v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mVericalAxisAccuracy:F

    iput v3, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mVericalAxisAccuracy:F

    .line 347
    iget-wide v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mTime:J

    iput-wide v3, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mTime:J

    .line 348
    iget-object v3, p1, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    iput-object v3, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    .line 349
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 351
    iget-object v3, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    .line 352
    .local v4, "gpsLocationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    iget v5, v4, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccountId:I

    iget v6, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mAccountId:I

    if-ne v5, v6, :cond_1

    iget v5, v4, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mSimIdx:I

    iget v6, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mSimIdx:I

    if-ne v5, v6, :cond_1

    .line 354
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 356
    .end local v4    # "gpsLocationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    :cond_1
    goto :goto_1

    .line 357
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    .line 358
    .restart local v4    # "gpsLocationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    iget-object v5, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 359
    .end local v4    # "gpsLocationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    goto :goto_2

    .line 360
    :cond_3
    iget-object v3, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 361
    .end local v2    # "locationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    goto :goto_0

    .line 362
    :cond_4
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: msg= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->messageToString(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmsImsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 304
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    .line 305
    .local v0, "locationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->setLocationInfo(Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;)V

    .line 306
    goto :goto_0

    .line 299
    .end local v0    # "locationInfo":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/location/Location;

    .line 300
    .local v0, "location":Landroid/location/Location;
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->handleLocationUpdate(Landroid/location/Location;Z)V

    .line 301
    goto :goto_0

    .line 294
    .end local v0    # "location":Landroid/location/Location;
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/location/Location;

    .line 295
    .restart local v0    # "location":Landroid/location/Location;
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->handleLocationUpdate(Landroid/location/Location;Z)V

    .line 296
    goto :goto_0

    .line 309
    .end local v0    # "location":Landroid/location/Location;
    :pswitch_3
    invoke-direct {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->cancelLocationRequest()V

    .line 310
    nop

    .line 314
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xbb9
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isSupportT911Location(I)Z
    .locals 8
    .param p1, "phoneId"    # I

    .line 857
    iget-object v0, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    const-string v1, "SmsImsLocationHandler"

    if-nez v0, :cond_0

    .line 858
    const-string v0, "isSupportT911Location: Carrier Config service is NOT ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 859
    const/4 v0, 0x0

    return v0

    .line 861
    :cond_0
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v0

    .line 862
    .local v0, "subId":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 863
    .local v2, "token":J
    const/4 v4, 0x0

    .line 865
    .local v4, "configs":Landroid/os/PersistableBundle;
    :try_start_0
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 866
    iget-object v5, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v5, v0}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    .line 868
    .end local v4    # "configs":Landroid/os/PersistableBundle;
    .local v5, "configs":Landroid/os/PersistableBundle;
    :goto_0
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 869
    nop

    .line 870
    if-nez v5, :cond_2

    .line 871
    const-string v4, "isSupportT911Location: SIM not ready, use default carrier config"

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 872
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v5

    .line 874
    :cond_2
    nop

    .line 875
    const-string v4, "mtk_carrier_sms_supports_t911_location_bool"

    invoke-virtual {v5, v4}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 876
    .local v4, "supportT911Location":Z
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "supportT911Location: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    return v4

    .line 868
    .end local v5    # "configs":Landroid/os/PersistableBundle;
    .local v4, "configs":Landroid/os/PersistableBundle;
    :catchall_0
    move-exception v1

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 869
    throw v1
.end method

.method public isTestEmergencyNumber(ILjava/lang/String;)Z
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "destAddress"    # Ljava/lang/String;

    .line 882
    invoke-virtual {p0, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->isSupportT911Location(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 883
    const/4 v0, 0x0

    return v0

    .line 885
    :cond_0
    const/4 v0, 0x0

    .line 886
    .local v0, "isTestEmergencyNumber":Z
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v1

    .line 887
    .local v1, "subId":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 888
    .local v2, "token":J
    const/4 v4, 0x0

    .line 890
    .local v4, "configs":Landroid/os/PersistableBundle;
    :try_start_0
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 891
    iget-object v5, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v5, v1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    .line 893
    .end local v4    # "configs":Landroid/os/PersistableBundle;
    .local v5, "configs":Landroid/os/PersistableBundle;
    :goto_0
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 894
    nop

    .line 895
    const-string v4, "SmsImsLocationHandler"

    if-nez v5, :cond_2

    .line 896
    const-string v6, "isTestEmergencyNumber: SIM not ready, use default carrier config"

    invoke-static {v4, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 897
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v5

    .line 899
    :cond_2
    const-string v6, "mtk_carrier_sms_test_emergency_number_string"

    invoke-virtual {v5, v6}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 900
    .local v6, "testEmergencyNumber":Ljava/lang/String;
    if-eqz v6, :cond_3

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 901
    invoke-virtual {p2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 903
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isTestEmergencyNumber: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 904
    return v0

    .line 893
    .end local v5    # "configs":Landroid/os/PersistableBundle;
    .end local v6    # "testEmergencyNumber":Ljava/lang/String;
    .restart local v4    # "configs":Landroid/os/PersistableBundle;
    :catchall_0
    move-exception v5

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 894
    throw v5
.end method

.method protected log(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 816
    sget-boolean v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->ENGLOAD:Z

    if-eqz v0, :cond_0

    .line 817
    const-string v0, "SmsImsLocationHandler"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 819
    :cond_0
    return-void
.end method

.method protected notifyMultiSimConfigChanged([Lcom/mediatek/wfo/ril/MwiRIL;)V
    .locals 0
    .param p1, "mwiRil"    # [Lcom/mediatek/wfo/ril/MwiRIL;

    .line 963
    iput-object p1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mMwiRil:[Lcom/mediatek/wfo/ril/MwiRIL;

    .line 964
    return-void
.end method

.method public requestLastKnownLocation(I)V
    .locals 10
    .param p1, "phoneId"    # I

    .line 553
    new-instance v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    move-object v1, p0

    move v2, p1

    .end local p1    # "phoneId":I
    .local v2, "phoneId":I
    invoke-direct/range {v0 .. v9}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;-><init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;IIIDDF)V

    .line 555
    .local v0, "info":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    nop

    .line 556
    const-string p1, "Fused"

    iput-object p1, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    .line 558
    const/4 p1, 0x1

    iget v1, v0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mSimIdx:I

    const-string v3, "mtk_carrier_need_geocoder_location"

    invoke-direct {p0, v3, p1, v1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getBooleanCarrierConfig(Ljava/lang/String;ZI)Z

    move-result p1

    .line 560
    .local p1, "isNeedGeoCoder":Z
    if-eqz p1, :cond_0

    .line 561
    iget-object v1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLastKnownLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 563
    :cond_0
    invoke-direct {p0, v0, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->getLastKnownLocation(Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;Z)Z

    .line 564
    return-void
.end method

.method public requestLocation(I)V
    .locals 12
    .param p1, "phoneId"    # I

    .line 591
    const-string v0, "requestLocation"

    const-string v1, "SmsImsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    invoke-virtual {p0, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->requestLastKnownLocation(I)V

    .line 597
    new-instance v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-wide/16 v7, 0x0

    move-object v3, p0

    move v4, p1

    .end local p1    # "phoneId":I
    .local v4, "phoneId":I
    invoke-direct/range {v2 .. v11}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;-><init>(Lcom/mediatek/wfo/impl/SmsImsLocationHandler;IIIDDF)V

    .line 599
    .local v2, "info":Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;
    const-string p1, "Fused"

    iput-object p1, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    .line 600
    iget-object p1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 601
    invoke-direct {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->requestLocationFromFLP()Z

    move-result p1

    if-nez p1, :cond_0

    .line 602
    const-string p1, "requestLocationFromFLP failed"

    invoke-static {v1, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 603
    iget-object p1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 605
    const-string p1, "GPS"

    iput-object p1, v2, Lcom/mediatek/wfo/impl/SmsImsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    .line 606
    iget-object p1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 607
    invoke-direct {p0}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->requestLocationFromGPS()Z

    move-result p1

    if-nez p1, :cond_0

    .line 608
    const-string p1, "requestLocationFromGPS failed"

    invoke-static {v1, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    iget-object p1, p0, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 614
    :cond_0
    const/16 p1, 0xbb9

    invoke-virtual {p0, p1}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 615
    const v0, 0x15f90

    .line 616
    .local v0, "timeout":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Add delayed message: EVENT_REQUEST_GEOLOCATION_TIMEOUT: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v1, v2}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    int-to-long v5, v0

    invoke-virtual {p0, p1, v5, v6}, Lcom/mediatek/wfo/impl/SmsImsLocationHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 619
    .end local v0    # "timeout":I
    :cond_1
    return-void
.end method
