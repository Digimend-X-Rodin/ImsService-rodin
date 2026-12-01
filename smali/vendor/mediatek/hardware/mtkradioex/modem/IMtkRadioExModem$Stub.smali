.class public abstract Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExModem.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_abortCertificate:I = 0x1

.field static final TRANSACTION_enableCapability:I = 0x2

.field static final TRANSACTION_getEngineeringModeInfo:I = 0x3

.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final TRANSACTION_modifyModemType:I = 0x4

.field static final TRANSACTION_registerCellQltyReport:I = 0x18

.field static final TRANSACTION_responseAcknowledgementMtk:I = 0x19

.field static final TRANSACTION_restartRILD:I = 0x5

.field static final TRANSACTION_routeAuthMessage:I = 0x6

.field static final TRANSACTION_routeCertificate:I = 0x7

.field static final TRANSACTION_runGbaAuthentication:I = 0x14

.field static final TRANSACTION_sendAtciRequest:I = 0x8

.field static final TRANSACTION_sendEmbmsAtCommand:I = 0x9

.field static final TRANSACTION_sendRequestRaw:I = 0xa

.field static final TRANSACTION_sendRequestStrings:I = 0xb

.field static final TRANSACTION_sendSarIndicator:I = 0xc

.field static final TRANSACTION_sendWifiAssociated:I = 0x15

.field static final TRANSACTION_sendWifiEnabled:I = 0x16

.field static final TRANSACTION_sendWifiIpAddress:I = 0x17

.field static final TRANSACTION_setGnssMcc:I = 0x24

.field static final TRANSACTION_setIndicationFunctionsAssist:I = 0x22

.field static final TRANSACTION_setMaxUlSpeed:I = 0xd

.field static final TRANSACTION_setModemPower:I = 0xe

.field static final TRANSACTION_setResponseFunctionsAssist:I = 0x20

.field static final TRANSACTION_setResponseFunctionsCap:I = 0x1c

.field static final TRANSACTION_setResponseFunctionsEm:I = 0x1e

.field static final TRANSACTION_setResponseFunctionsForAtci:I = 0x1d

.field static final TRANSACTION_setResponseFunctionsGba:I = 0x1f

.field static final TRANSACTION_setResponseFunctionsMtk:I = 0x1a

.field static final TRANSACTION_setResponseFunctionsMtkIms:I = 0x1b

.field static final TRANSACTION_setTrm:I = 0xf

.field static final TRANSACTION_setTxPower:I = 0x10

.field static final TRANSACTION_setTxPowerStatus:I = 0x11

.field static final TRANSACTION_setVendorSetting:I = 0x12

.field static final TRANSACTION_syncAppEventStatus:I = 0x21

.field static final TRANSACTION_syncLocationInfo:I = 0x23

.field static final TRANSACTION_triggerModeSwitchByEcc:I = 0x13


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 150
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 151
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->markVintfStability()V

    .line 152
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 153
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 160
    if-nez p0, :cond_0

    .line 161
    const/4 v0, 0x0

    return-object v0

    .line 163
    :cond_0
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 164
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    if-eqz v1, :cond_1

    .line 165
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    return-object v1

    .line 167
    :cond_1
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 171
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 26
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 175
    move/from16 v6, p1

    move-object/from16 v7, p3

    const v0, 0xffffff

    const/4 v8, 0x1

    if-lt v6, v8, :cond_0

    if-gt v6, v0, :cond_0

    .line 176
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->DESCRIPTOR:Ljava/lang/String;

    move-object/from16 v9, p2

    invoke-virtual {v9, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    goto :goto_0

    .line 175
    :cond_0
    move-object/from16 v9, p2

    .line 178
    :goto_0
    if-ne v6, v0, :cond_1

    .line 179
    invoke-virtual {v7}, Landroid/os/Parcel;->writeNoException()V

    .line 180
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 181
    return v8

    .line 183
    :cond_1
    const v0, 0xfffffe

    if-ne v6, v0, :cond_2

    .line 184
    invoke-virtual {v7}, Landroid/os/Parcel;->writeNoException()V

    .line 185
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 186
    return v8

    .line 188
    :cond_2
    packed-switch v6, :pswitch_data_0

    .line 685
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 670
    :pswitch_0
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 672
    .local v1, "_arg0":I
    invoke-virtual {v9}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 674
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {v9}, Landroid/os/Parcel;->readByte()B

    move-result v3

    .line 676
    .local v3, "_arg2":B
    invoke-virtual {v9}, Landroid/os/Parcel;->readByte()B

    move-result v4

    .line 678
    .local v4, "_arg3":B
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 679
    .local v5, "_arg4":I
    invoke-virtual {v9}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 680
    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setGnssMcc(ILjava/lang/String;BBI)V

    .line 681
    move/from16 v25, v8

    goto/16 :goto_1

    .line 626
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":B
    .end local v4    # "_arg3":B
    .end local v5    # "_arg4":I
    :pswitch_1
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 628
    .restart local v1    # "_arg0":I
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 630
    .local v2, "_arg1":I
    invoke-virtual {v9}, Landroid/os/Parcel;->readByte()B

    move-result v3

    .line 632
    .restart local v3    # "_arg2":B
    invoke-virtual {v9}, Landroid/os/Parcel;->readByte()B

    move-result v4

    .line 634
    .restart local v4    # "_arg3":B
    invoke-virtual {v9}, Landroid/os/Parcel;->readByte()B

    move-result v5

    .line 636
    .local v5, "_arg4":B
    invoke-virtual {v9}, Landroid/os/Parcel;->readLong()J

    move-result-wide v6

    .line 638
    .local v6, "_arg5":J
    move v0, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v8

    .line 640
    .local v8, "_arg6":D
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v10

    .line 642
    .local v10, "_arg7":D
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v12

    .line 644
    .local v12, "_arg8":D
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v14

    .line 646
    .local v14, "_arg9":D
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readFloat()F

    move-result v16

    .line 648
    .local v16, "_arg10":F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readFloat()F

    move-result v17

    .line 650
    .local v17, "_arg11":F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readFloat()F

    move-result v18

    .line 652
    .local v18, "_arg12":F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readFloat()F

    move-result v19

    .line 654
    .local v19, "_arg13":F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readFloat()F

    move-result v20

    .line 656
    .local v20, "_arg14":F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readFloat()F

    move-result v21

    .line 658
    .local v21, "_arg15":F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readFloat()F

    move-result v22

    .line 660
    .local v22, "_arg16":F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readByte()B

    move-result v23

    .line 662
    .local v23, "_arg17":B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v24

    .line 663
    .local v24, "_arg18":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 664
    move/from16 v25, v0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v24}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->syncLocationInfo(IIBBBJDDDDFFFFFFFBI)V

    .line 665
    goto/16 :goto_1

    .line 618
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":B
    .end local v4    # "_arg3":B
    .end local v5    # "_arg4":B
    .end local v6    # "_arg5":J
    .end local v8    # "_arg6":D
    .end local v10    # "_arg7":D
    .end local v12    # "_arg8":D
    .end local v14    # "_arg9":D
    .end local v16    # "_arg10":F
    .end local v17    # "_arg11":F
    .end local v18    # "_arg12":F
    .end local v19    # "_arg13":F
    .end local v20    # "_arg14":F
    .end local v21    # "_arg15":F
    .end local v22    # "_arg16":F
    .end local v23    # "_arg17":B
    .end local v24    # "_arg18":I
    :pswitch_2
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication;

    move-result-object v1

    .line 619
    .local v1, "_arg0":Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 620
    invoke-virtual {v0, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setIndicationFunctionsAssist(Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication;)V

    .line 621
    goto/16 :goto_1

    .line 604
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemIndication;
    :pswitch_3
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 606
    .local v1, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 608
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 610
    .local v3, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 611
    .local v4, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 612
    invoke-virtual {v0, v1, v2, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->syncAppEventStatus(IIII)V

    .line 613
    goto/16 :goto_1

    .line 596
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":I
    :pswitch_4
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemResponse;

    move-result-object v1

    .line 597
    .local v1, "_arg0":Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 598
    invoke-virtual {v0, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setResponseFunctionsAssist(Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemResponse;)V

    .line 599
    goto/16 :goto_1

    .line 588
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/assist/IAssistModemResponse;
    :pswitch_5
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;

    move-result-object v1

    .line 589
    .local v1, "_arg0":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 590
    invoke-virtual {v0, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setResponseFunctionsGba(Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;)V

    .line 591
    goto/16 :goto_1

    .line 578
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;
    :pswitch_6
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioResponse;

    move-result-object v1

    .line 580
    .local v1, "_arg0":Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioIndication;

    move-result-object v2

    .line 581
    .local v2, "_arg1":Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 582
    invoke-virtual {v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setResponseFunctionsEm(Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioResponse;Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioIndication;)V

    .line 583
    goto/16 :goto_1

    .line 568
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioResponse;
    .end local v2    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/em/IEmRadioIndication;
    :pswitch_7
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/atci/IAtciResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/atci/IAtciResponse;

    move-result-object v1

    .line 570
    .local v1, "_arg0":Lvendor/mediatek/hardware/mtkradioex/atci/IAtciResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lvendor/mediatek/hardware/mtkradioex/atci/IAtciIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/atci/IAtciIndication;

    move-result-object v2

    .line 571
    .local v2, "_arg1":Lvendor/mediatek/hardware/mtkradioex/atci/IAtciIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 572
    invoke-virtual {v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setResponseFunctionsForAtci(Lvendor/mediatek/hardware/mtkradioex/atci/IAtciResponse;Lvendor/mediatek/hardware/mtkradioex/atci/IAtciIndication;)V

    .line 573
    goto/16 :goto_1

    .line 560
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/atci/IAtciResponse;
    .end local v2    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/atci/IAtciIndication;
    :pswitch_8
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/cap/IMtkRadioExCapRadioResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/cap/IMtkRadioExCapRadioResponse;

    move-result-object v1

    .line 561
    .local v1, "_arg0":Lvendor/mediatek/hardware/mtkradioex/cap/IMtkRadioExCapRadioResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 562
    invoke-virtual {v0, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setResponseFunctionsCap(Lvendor/mediatek/hardware/mtkradioex/cap/IMtkRadioExCapRadioResponse;)V

    .line 563
    goto/16 :goto_1

    .line 550
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/cap/IMtkRadioExCapRadioResponse;
    :pswitch_9
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;

    move-result-object v1

    .line 552
    .local v1, "_arg0":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication;

    move-result-object v2

    .line 553
    .local v2, "_arg1":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 554
    invoke-virtual {v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setResponseFunctionsMtkIms(Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication;)V

    .line 555
    goto/16 :goto_1

    .line 540
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;
    .end local v2    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication;
    :pswitch_a
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;

    move-result-object v1

    .line 542
    .restart local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication;

    move-result-object v2

    .line 543
    .restart local v2    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 544
    invoke-virtual {v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setResponseFunctionsMtk(Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication;)V

    .line 545
    goto/16 :goto_1

    .line 534
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse;
    .end local v2    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication;
    :pswitch_b
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual {v0}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->responseAcknowledgementMtk()V

    .line 535
    goto/16 :goto_1

    .line 517
    :pswitch_c
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 519
    .local v1, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 521
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 523
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 525
    .local v4, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 527
    .local v5, "_arg4":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 528
    .local v6, "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 529
    invoke-virtual/range {v0 .. v6}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->registerCellQltyReport(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 530
    goto/16 :goto_1

    .line 489
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_arg4":Ljava/lang/String;
    .end local v6    # "_arg5":I
    :pswitch_d
    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 491
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 493
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 495
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 497
    .restart local v4    # "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 499
    .local v5, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 501
    .restart local v6    # "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 503
    .local v7, "_arg6":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    .line 505
    .local v8, "_arg7":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 507
    .local v9, "_arg8":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v10

    .line 509
    .local v10, "_arg9":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v11

    .line 510
    .local v11, "_arg10":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 511
    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v11}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->sendWifiIpAddress(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 512
    goto/16 :goto_1

    .line 475
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_arg4":I
    .end local v6    # "_arg5":I
    .end local v7    # "_arg6":Ljava/lang/String;
    .end local v8    # "_arg7":Ljava/lang/String;
    .end local v9    # "_arg8":I
    .end local v10    # "_arg9":Ljava/lang/String;
    .end local v11    # "_arg10":I
    :pswitch_e
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 477
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 479
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 481
    .local v3, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 482
    .local v4, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 483
    invoke-virtual {v0, v1, v2, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->sendWifiEnabled(ILjava/lang/String;II)V

    .line 484
    goto/16 :goto_1

    .line 453
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":I
    :pswitch_f
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 455
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 457
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 459
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 461
    .local v4, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 463
    .local v5, "_arg4":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 465
    .restart local v6    # "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 467
    .restart local v7    # "_arg6":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 468
    .local v8, "_arg7":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 469
    invoke-virtual/range {v0 .. v8}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->sendWifiAssociated(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 470
    goto/16 :goto_1

    .line 435
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_arg4":Ljava/lang/String;
    .end local v6    # "_arg5":I
    .end local v7    # "_arg6":Ljava/lang/String;
    .end local v8    # "_arg7":I
    :pswitch_10
    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 437
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 439
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 441
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v4

    .line 443
    .local v4, "_arg3":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 445
    .local v5, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 446
    .restart local v6    # "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 447
    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->runGbaAuthentication(ILjava/lang/String;Ljava/lang/String;ZII)V

    .line 448
    goto/16 :goto_1

    .line 423
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Z
    .end local v5    # "_arg4":I
    .end local v6    # "_arg5":I
    :pswitch_11
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 425
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 427
    .local v2, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 428
    .local v3, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 429
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->triggerModeSwitchByEcc(III)V

    .line 430
    goto/16 :goto_1

    .line 409
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :pswitch_12
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 411
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 413
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 415
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 416
    .local v4, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 417
    invoke-virtual {v0, v1, v2, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setVendorSetting(IILjava/lang/String;I)V

    .line 418
    goto/16 :goto_1

    .line 397
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":I
    :pswitch_13
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 399
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 401
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 402
    .local v3, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 403
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setTxPowerStatus(III)V

    .line 404
    goto/16 :goto_1

    .line 385
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :pswitch_14
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 387
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 389
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 390
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 391
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setTxPower(III)V

    .line 392
    goto/16 :goto_1

    .line 373
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :pswitch_15
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 375
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 377
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 378
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 379
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setTrm(III)V

    .line 380
    goto/16 :goto_1

    .line 361
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :pswitch_16
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 363
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 365
    .local v2, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 366
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 367
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setModemPower(IZI)V

    .line 368
    goto/16 :goto_1

    .line 349
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":I
    :pswitch_17
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 351
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 353
    .local v2, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 354
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 355
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->setMaxUlSpeed(III)V

    .line 356
    goto/16 :goto_1

    .line 335
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :pswitch_18
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 337
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 339
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 341
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 342
    .restart local v4    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 343
    invoke-virtual {v0, v1, v2, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->sendSarIndicator(IILjava/lang/String;I)V

    .line 344
    goto/16 :goto_1

    .line 323
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":I
    :pswitch_19
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 325
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    .line 327
    .local v2, "_arg1":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 328
    .local v3, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 329
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->sendRequestStrings(I[Ljava/lang/String;I)V

    .line 330
    goto/16 :goto_1

    .line 311
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":[Ljava/lang/String;
    .end local v3    # "_arg2":I
    :pswitch_1a
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 313
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 315
    .local v2, "_arg1":[B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 316
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 317
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->sendRequestRaw(I[BI)V

    .line 318
    goto/16 :goto_1

    .line 299
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":[B
    .end local v3    # "_arg2":I
    :pswitch_1b
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 301
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 303
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 304
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 305
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->sendEmbmsAtCommand(ILjava/lang/String;I)V

    .line 306
    goto/16 :goto_1

    .line 287
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    :pswitch_1c
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 289
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 291
    .local v2, "_arg1":[B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 292
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 293
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->sendAtciRequest(I[BI)V

    .line 294
    goto/16 :goto_1

    .line 271
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":[B
    .end local v3    # "_arg2":I
    :pswitch_1d
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 273
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 275
    .local v2, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 277
    .local v3, "_arg2":[B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 279
    .local v4, "_arg3":[B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 280
    .restart local v5    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 281
    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->routeCertificate(II[B[BI)V

    .line 282
    goto/16 :goto_1

    .line 257
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":[B
    .end local v4    # "_arg3":[B
    .end local v5    # "_arg4":I
    :pswitch_1e
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 259
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 261
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 263
    .restart local v3    # "_arg2":[B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 264
    .local v4, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 265
    invoke-virtual {v0, v1, v2, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->routeAuthMessage(II[BI)V

    .line 266
    goto/16 :goto_1

    .line 247
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":[B
    .end local v4    # "_arg3":I
    :pswitch_1f
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 249
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 250
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 251
    invoke-virtual {v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->restartRILD(II)V

    .line 252
    goto :goto_1

    .line 233
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_20
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 235
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 237
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 239
    .local v3, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 240
    .restart local v4    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 241
    invoke-virtual {v0, v1, v2, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->modifyModemType(IIII)V

    .line 242
    goto :goto_1

    .line 221
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":I
    :pswitch_21
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 223
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 225
    .restart local v2    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 226
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 227
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->getEngineeringModeInfo(III)V

    .line 228
    goto :goto_1

    .line 205
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :pswitch_22
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 207
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 209
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 211
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 213
    .restart local v4    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 214
    .restart local v5    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 215
    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->enableCapability(ILjava/lang/String;III)V

    .line 216
    goto :goto_1

    .line 193
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":I
    .end local v5    # "_arg4":I
    :pswitch_23
    move-object/from16 v0, p0

    move/from16 v25, v8

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 195
    .restart local v1    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 197
    .local v2, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 198
    .restart local v3    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 199
    invoke-virtual {v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem$Stub;->abortCertificate(III)V

    .line 200
    nop

    .line 688
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :goto_1
    return v25

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
