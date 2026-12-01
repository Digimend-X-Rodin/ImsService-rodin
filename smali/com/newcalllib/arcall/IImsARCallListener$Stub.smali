.class public abstract Lcom/newcalllib/arcall/IImsARCallListener$Stub;
.super Landroid/os/Binder;
.source "IImsARCallListener.java"

# interfaces
.implements Lcom/newcalllib/arcall/IImsARCallListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/newcalllib/arcall/IImsARCallListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/newcalllib/arcall/IImsARCallListener$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onARCallParamsUpdate:I = 0x3

.field static final TRANSACTION_onGetSurface:I = 0x1

.field static final TRANSACTION_onGetSurfacePreview:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 42
    const-string v0, "com.newcalllib.arcall.IImsARCallListener"

    invoke-virtual {p0, p0, v0}, Lcom/newcalllib/arcall/IImsARCallListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 43
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/newcalllib/arcall/IImsARCallListener;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 50
    if-nez p0, :cond_0

    .line 51
    const/4 v0, 0x0

    return-object v0

    .line 53
    :cond_0
    const-string v0, "com.newcalllib.arcall.IImsARCallListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 54
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/newcalllib/arcall/IImsARCallListener;

    if-eqz v1, :cond_1

    .line 55
    move-object v1, v0

    check-cast v1, Lcom/newcalllib/arcall/IImsARCallListener;

    return-object v1

    .line 57
    :cond_1
    new-instance v1, Lcom/newcalllib/arcall/IImsARCallListener$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/newcalllib/arcall/IImsARCallListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 61
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 65
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const v1, 0xffffff

    if-gt p1, v1, :cond_0

    .line 66
    const-string v1, "com.newcalllib.arcall.IImsARCallListener"

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 68
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 98
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 91
    :pswitch_0
    sget-object v1, Lcom/newcalllib/arcall/ImsARCallParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, v1}, Lcom/newcalllib/arcall/IImsARCallListener$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/newcalllib/arcall/ImsARCallParams;

    .line 92
    .local v1, "_arg0":Lcom/newcalllib/arcall/ImsARCallParams;
    invoke-virtual {p0, v1}, Lcom/newcalllib/arcall/IImsARCallListener$Stub;->onARCallParamsUpdate(Lcom/newcalllib/arcall/ImsARCallParams;)V

    .line 93
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 94
    goto :goto_0

    .line 83
    .end local v1    # "_arg0":Lcom/newcalllib/arcall/ImsARCallParams;
    :pswitch_1
    sget-object v1, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, v1}, Lcom/newcalllib/arcall/IImsARCallListener$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/Surface;

    .line 84
    .local v1, "_arg0":Landroid/view/Surface;
    invoke-virtual {p0, v1}, Lcom/newcalllib/arcall/IImsARCallListener$Stub;->onGetSurfacePreview(Landroid/view/Surface;)V

    .line 85
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 86
    goto :goto_0

    .line 73
    .end local v1    # "_arg0":Landroid/view/Surface;
    :pswitch_2
    sget-object v1, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, v1}, Lcom/newcalllib/arcall/IImsARCallListener$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/Surface;

    .line 75
    .restart local v1    # "_arg0":Landroid/view/Surface;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 76
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Lcom/newcalllib/arcall/IImsARCallListener$Stub;->onGetSurface(Landroid/view/Surface;I)V

    .line 77
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 78
    nop

    .line 101
    .end local v1    # "_arg0":Landroid/view/Surface;
    .end local v2    # "_arg1":I
    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
