.class public Lcom/com2us/wrapper/WrapperJinterface;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"


# static fields
.field private static final AMAZON_KINDLE:Ljava/lang/String; = "Kindle Fire"

.field private static DISPLAY_HEIGHT:I = 0x0

.field private static DISPLAY_WIDTH:I = 0x0

.field public static IsShowInputControls:Z = false

.field private static MIN:Ljava/lang/String; = null

.field public static final NetworkServiceType_Max:I = 0x4

.field public static final NetworkServiceType_NotSupport:I = 0x1

.field public static final NetworkServiceType_Unknown:I = 0x0

.field public static final NetworkServiceType_WWAN:I = 0x2

.field public static final NetworkServiceType_WiFi:I = 0x3

.field private static ORIGIN_SOURCE_HEIGHT:I = 0x0

.field private static ORIGIN_SOURCE_WIDTH:I = 0x0

.field private static PHONENUMBER:Ljava/lang/String; = null

.field private static REAL_DISPLAY_HEIGHT:I = 0x0

.field private static REAL_DISPLAY_WIDTH:I = 0x0

.field private static SYSTEMVERSION:Ljava/lang/String; = null

.field private static final TEXTVIEW_DEFAULT_HEIGHT:I = 0x80

.field private static final TEXTVIEW_DEFAULT_WIDTH:I = 0x200

.field private static TEXTVIEW_HEIGHT:I

.field private static TEXTVIEW_WIDTH:I

.field private static UDID:Ljava/lang/String;

.field private static ZOOM_RATE:D

.field private static activity:Lcom/com2us/wrapper/WrapperActivity;

.field private static bitmap:Landroid/graphics/Bitmap;

.field private static canvas:Landroid/graphics/Canvas;

.field public static cbUserInput:I

.field private static connectivityManager:Landroid/net/ConnectivityManager;

.field static fd:Ljava/io/FileDescriptor;

.field private static jinterface:Lcom/com2us/wrapper/WrapperJinterface;

.field public static layoutparams:Landroid/view/ViewGroup$LayoutParams;

.field private static localeMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static lowSpecDeviceList:[Ljava/lang/String;

.field private static mMacAddress:Ljava/lang/String;

.field private static mMacAddressEx:Ljava/lang/String;

.field private static mResultDialog:Landroid/app/AlertDialog;

.field static myFD:Landroid/content/res/AssetFileDescriptor;

.field public static oldIsShowInputControls:Z

.field private static paint:Landroid/graphics/Paint;

.field private static pixel:[I

.field private static serviceState:Landroid/telephony/ServiceState;

.field private static soundManager:Lcom/com2us/wrapper/SoundManager;

.field private static telephonyManager:Landroid/telephony/TelephonyManager;

.field private static texStoreEnable:Z

.field public static textView:Landroid/widget/TextView;

.field private static textViewAdditionalLine:I

.field public static userInputString:Ljava/lang/String;

.field public static userInputStringOrigin:Ljava/lang/String;

.field private static vibrator:Landroid/os/Vibrator;

.field private static wifiManager:Landroid/net/wifi/WifiManager;

.field private static wrapperData:Lcom/com2us/wrapper/WrapperData;

.field private static wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

.field private static wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

.field private static wrapperView:Landroid/opengl/GLSurfaceView;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 75
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->vibrator:Landroid/os/Vibrator;

    .line 76
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->wifiManager:Landroid/net/wifi/WifiManager;

    .line 77
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->connectivityManager:Landroid/net/ConnectivityManager;

    .line 79
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->localeMap:Ljava/util/HashMap;

    .line 81
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->SYSTEMVERSION:Ljava/lang/String;

    .line 82
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->UDID:Ljava/lang/String;

    .line 83
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    .line 84
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->MIN:Ljava/lang/String;

    .line 86
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "LG-LU3700"

    aput-object v1, v0, v4

    const-string v1, "end"

    aput-object v1, v0, v5

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->lowSpecDeviceList:[Ljava/lang/String;

    .line 87
    sput v3, Lcom/com2us/wrapper/WrapperJinterface;->textViewAdditionalLine:I

    .line 95
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->textView:Landroid/widget/TextView;

    .line 96
    sput v3, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    .line 97
    sput v3, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_HEIGHT:I

    .line 109
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddress:Ljava/lang/String;

    .line 110
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddressEx:Ljava/lang/String;

    .line 112
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->mResultDialog:Landroid/app/AlertDialog;

    .line 115
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->bitmap:Landroid/graphics/Bitmap;

    .line 116
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    .line 117
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    .line 118
    sput-boolean v5, Lcom/com2us/wrapper/WrapperJinterface;->texStoreEnable:Z

    .line 121
    sput-boolean v4, Lcom/com2us/wrapper/WrapperJinterface;->IsShowInputControls:Z

    .line 122
    sput-boolean v4, Lcom/com2us/wrapper/WrapperJinterface;->oldIsShowInputControls:Z

    .line 123
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->userInputString:Ljava/lang/String;

    .line 124
    const-string v0, ""

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->userInputStringOrigin:Ljava/lang/String;

    .line 127
    invoke-static {}, Lcom/com2us/wrapper/WrapperData;->getInstance()Lcom/com2us/wrapper/WrapperData;

    move-result-object v0

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    .line 129
    invoke-static {}, Lcom/com2us/wrapper/WrapperEventHandler;->getInstance()Lcom/com2us/wrapper/WrapperEventHandler;

    move-result-object v0

    .line 128
    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    .line 130
    invoke-static {}, Lcom/com2us/wrapper/SoundManager;->getInstance()Lcom/com2us/wrapper/SoundManager;

    move-result-object v0

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    .line 131
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->telephonyManager:Landroid/telephony/TelephonyManager;

    .line 132
    new-instance v0, Landroid/telephony/ServiceState;

    invoke-direct {v0}, Landroid/telephony/ServiceState;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->serviceState:Landroid/telephony/ServiceState;

    .line 136
    new-instance v0, Lcom/com2us/wrapper/WrapperJinterface;

    invoke-direct {v0}, Lcom/com2us/wrapper/WrapperJinterface;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->jinterface:Lcom/com2us/wrapper/WrapperJinterface;

    .line 884
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->fd:Ljava/io/FileDescriptor;

    .line 885
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->myFD:Landroid/content/res/AssetFileDescriptor;

    .line 49
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static CC_MD5([B)Ljava/lang/Object;
    .locals 1
    .param p0, "data"    # [B

    .prologue
    .line 1691
    invoke-static {p0}, Lcom/com2us/wrapper/WrapperUtility;->CC_MD5([B)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static CloseFileDescriptor()V
    .locals 2

    .prologue
    .line 889
    :try_start_0
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->myFD:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 893
    .local v0, "e":Ljava/lang/Exception;
    :goto_0
    const/4 v1, 0x0

    sput-object v1, Lcom/com2us/wrapper/WrapperJinterface;->myFD:Landroid/content/res/AssetFileDescriptor;

    .line 894
    return-void

    .line 890
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_0
    move-exception v0

    .line 891
    .restart local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public static CreateUserInput(II)V
    .locals 1
    .param p0, "cb"    # I
    .param p1, "type"    # I

    .prologue
    .line 787
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p1}, Lcom/com2us/wrapper/WrapperActivity;->setEditTextInputType(I)V

    .line 788
    sput p0, Lcom/com2us/wrapper/WrapperJinterface;->cbUserInput:I

    .line 789
    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/wrapper/WrapperJinterface;->IsShowInputControls:Z

    .line 790
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->showInputControls()V

    .line 791
    return-void
.end method

.method public static CreateUserInputEx(II[B)V
    .locals 4
    .param p0, "cb"    # I
    .param p1, "type"    # I
    .param p2, "s"    # [B

    .prologue
    .line 794
    const/4 v1, 0x0

    .line 796
    .local v1, "str":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v3, v3, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-direct {v2, p2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 801
    .end local v1    # "str":Ljava/lang/String;
    .local v2, "str":Ljava/lang/String;
    sput-object v2, Lcom/com2us/wrapper/WrapperJinterface;->userInputStringOrigin:Ljava/lang/String;

    .line 802
    invoke-static {p0, p1}, Lcom/com2us/wrapper/WrapperJinterface;->CreateUserInput(II)V

    move-object v1, v2

    .line 803
    .end local v2    # "str":Ljava/lang/String;
    .restart local v1    # "str":Ljava/lang/String;
    :goto_0
    return-void

    .line 797
    :catch_0
    move-exception v0

    .line 798
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public static DestroyUserInput()V
    .locals 1

    .prologue
    .line 806
    const-string v0, ""

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->userInputStringOrigin:Ljava/lang/String;

    .line 807
    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/wrapper/WrapperJinterface;->IsShowInputControls:Z

    .line 808
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->showInputControls()V

    .line 809
    return-void
.end method

.method public static DownloadViewStatus(II)V
    .locals 2
    .param p0, "cursize"    # I
    .param p1, "totalsize"    # I

    .prologue
    .line 479
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$4;

    invoke-direct {v1, p0, p1}, Lcom/com2us/wrapper/WrapperJinterface$4;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 484
    return-void
.end method

.method public static DrawText([BII)I
    .locals 27
    .param p0, "s"    # [B
    .param p1, "fontSize"    # I
    .param p2, "fontStyle"    # I

    .prologue
    .line 1405
    const/16 v24, 0x0

    .line 1409
    .local v24, "str":Ljava/lang/String;
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xff

    const/16 v5, 0xff

    const/16 v7, 0xff

    const/16 v8, 0xff

    invoke-virtual {v3, v4, v5, v7, v8}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 1410
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move/from16 v0, p1

    int-to-float v4, v0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1411
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1412
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setLinearText(Z)V

    .line 1414
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v17

    .line 1415
    .local v17, "fm":Landroid/graphics/Paint$FontMetricsInt;
    move-object/from16 v0, v17

    iget v3, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    neg-int v15, v3

    .line 1416
    .local v15, "baseline":I
    move-object/from16 v0, v17

    iget v3, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    move-object/from16 v0, v17

    iget v4, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    move-object/from16 v0, v17

    iget v5, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr v4, v5

    add-int/2addr v3, v4

    add-int/lit8 v19, v3, 0x2

    .line 1417
    .local v19, "linegap":I
    add-int v3, v15, v19

    rem-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_0

    .line 1418
    add-int/lit8 v19, v19, 0x1

    .line 1421
    :cond_0
    :try_start_0
    new-instance v25, Ljava/lang/String;

    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v3, v3, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1428
    .end local v24    # "str":Ljava/lang/String;
    .local v25, "str":Ljava/lang/String;
    :try_start_1
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->bitmap:Landroid/graphics/Bitmap;

    if-nez v3, :cond_1

    .line 1429
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->initTexture()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1434
    :cond_1
    move-object/from16 v0, v25

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-static {v0, v1, v2}, Lcom/com2us/wrapper/WrapperJinterface;->GetStringWidth(Ljava/lang/String;II)I

    move-result v6

    .line 1435
    .local v6, "w1":I
    const/16 v26, 0x0

    .line 1436
    .local v26, "w2":I
    sget v3, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    if-lt v6, v3, :cond_2

    sget v3, Lcom/com2us/wrapper/WrapperJinterface;->textViewAdditionalLine:I

    if-nez v3, :cond_3

    .line 1437
    :cond_2
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    const/4 v4, 0x0

    move/from16 v0, p1

    int-to-float v5, v0

    sget-object v7, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, v25

    invoke-virtual {v3, v0, v4, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1439
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->bitmap:Landroid/graphics/Bitmap;

    sget-object v4, Lcom/com2us/wrapper/WrapperJinterface;->pixel:[I

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move/from16 v0, p1

    int-to-double v11, v0

    const-wide v13, 0x3ff4cccccccccccdL    # 1.3

    mul-double/2addr v11, v13

    double-to-int v10, v11

    move v9, v6

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1480
    :goto_0
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    const/4 v4, 0x0

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1482
    const v3, 0xffff

    and-int v3, v3, v26

    shl-int/lit8 v3, v3, 0x10

    const v4, 0xffff

    and-int/2addr v4, v6

    or-int/2addr v3, v4

    move-object/from16 v24, v25

    .end local v6    # "w1":I
    .end local v25    # "str":Ljava/lang/String;
    .end local v26    # "w2":I
    .restart local v24    # "str":Ljava/lang/String;
    :goto_1
    return v3

    .line 1422
    :catch_0
    move-exception v16

    .line 1423
    .local v16, "e":Ljava/lang/Exception;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Exception;->printStackTrace()V

    .line 1424
    const/4 v3, 0x0

    goto :goto_1

    .line 1430
    .end local v16    # "e":Ljava/lang/Exception;
    .end local v24    # "str":Ljava/lang/String;
    .restart local v25    # "str":Ljava/lang/String;
    :catch_1
    move-exception v16

    .line 1431
    .restart local v16    # "e":Ljava/lang/Exception;
    const/4 v3, 0x0

    move-object/from16 v24, v25

    .end local v25    # "str":Ljava/lang/String;
    .restart local v24    # "str":Ljava/lang/String;
    goto :goto_1

    .line 1443
    .end local v16    # "e":Ljava/lang/Exception;
    .end local v24    # "str":Ljava/lang/String;
    .restart local v6    # "w1":I
    .restart local v25    # "str":Ljava/lang/String;
    .restart local v26    # "w2":I
    :cond_3
    const/16 v18, 0x0

    .local v18, "left":I
    invoke-virtual/range {v25 .. v25}, Ljava/lang/String;->length()I

    move-result v23

    .line 1444
    .local v23, "right":I
    shr-int/lit8 v20, v23, 0x1

    .line 1447
    .local v20, "mid":I
    :cond_4
    const/4 v3, 0x0

    move-object/from16 v0, v25

    move/from16 v1, v20

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v21

    .line 1448
    .local v21, "new_str":Ljava/lang/String;
    move-object/from16 v0, v21

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-static {v0, v1, v2}, Lcom/com2us/wrapper/WrapperJinterface;->GetStringWidth(Ljava/lang/String;II)I

    move-result v6

    .line 1449
    sget v3, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    if-ge v6, v3, :cond_8

    .line 1450
    move/from16 v18, v20

    .line 1453
    :goto_2
    add-int v3, v18, v23

    shr-int/lit8 v20, v3, 0x1

    .line 1454
    move/from16 v0, v20

    move/from16 v1, v18

    if-eq v0, v1, :cond_5

    move/from16 v0, v20

    move/from16 v1, v23

    if-ne v0, v1, :cond_4

    .line 1458
    :cond_5
    const/4 v3, 0x0

    move-object/from16 v0, v25

    move/from16 v1, v20

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v21

    .line 1459
    move-object/from16 v0, v21

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-static {v0, v1, v2}, Lcom/com2us/wrapper/WrapperJinterface;->GetStringWidth(Ljava/lang/String;II)I

    move-result v6

    .line 1460
    sget v3, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    if-le v6, v3, :cond_7

    .line 1462
    :cond_6
    add-int/lit8 v20, v20, -0x1

    .line 1463
    const/4 v3, 0x0

    move-object/from16 v0, v25

    move/from16 v1, v20

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v21

    .line 1464
    move-object/from16 v0, v21

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-static {v0, v1, v2}, Lcom/com2us/wrapper/WrapperJinterface;->GetStringWidth(Ljava/lang/String;II)I

    move-result v6

    .line 1465
    sget v3, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    if-gt v6, v3, :cond_6

    .line 1468
    :cond_7
    move-object/from16 v0, v25

    move/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v22

    .line 1469
    .local v22, "new_str2":Ljava/lang/String;
    move-object/from16 v0, v22

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-static {v0, v1, v2}, Lcom/com2us/wrapper/WrapperJinterface;->GetStringWidth(Ljava/lang/String;II)I

    move-result v26

    .line 1471
    move/from16 v0, v26

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 1472
    .local v10, "bitmapWidth":I
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    const/4 v4, 0x0

    int-to-float v5, v15

    sget-object v7, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, v21

    invoke-virtual {v3, v0, v4, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1473
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    const/4 v4, 0x0

    int-to-float v5, v15

    const v7, 0x40133333    # 2.3f

    mul-float/2addr v5, v7

    float-to-int v5, v5

    int-to-float v5, v5

    sget-object v7, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, v22

    invoke-virtual {v3, v0, v4, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1475
    sget-object v7, Lcom/com2us/wrapper/WrapperJinterface;->bitmap:Landroid/graphics/Bitmap;

    sget-object v8, Lcom/com2us/wrapper/WrapperJinterface;->pixel:[I

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move/from16 v0, p1

    int-to-double v3, v0

    const-wide v13, 0x3ff4cccccccccccdL    # 1.3

    mul-double/2addr v3, v13

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v13

    double-to-int v14, v3

    move v13, v10

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    goto/16 :goto_0

    .line 1452
    .end local v10    # "bitmapWidth":I
    .end local v22    # "new_str2":Ljava/lang/String;
    :cond_8
    move/from16 v23, v20

    goto/16 :goto_2
.end method

.method public static DrawTextInRect([BIIIII)I
    .locals 29
    .param p0, "s"    # [B
    .param p1, "fontSize_"    # I
    .param p2, "fontStyle"    # I
    .param p3, "align"    # I
    .param p4, "rectWidth"    # I
    .param p5, "isBreak"    # I

    .prologue
    .line 1256
    const/16 v26, 0x0

    .line 1257
    .local v26, "str":Ljava/lang/String;
    const/16 v23, 0x0

    .local v23, "nPosX":I
    const/4 v13, 0x0

    .line 1258
    .local v13, "nPosY":I
    const/4 v4, 0x0

    .local v4, "nInd":I
    const/16 v19, 0x0

    .local v19, "nBreakInd":I
    const/16 v20, 0x0

    .line 1259
    .local v20, "nBreakIndTmp":I
    const/16 v25, 0x0

    .local v25, "nWidthTmp":I
    const/16 v22, 0x0

    .line 1260
    .local v22, "nHeightTmp":I
    const/16 v24, 0x0

    .local v24, "nWidth":I
    const/16 v21, 0x0

    .line 1265
    .local v21, "nHeight":I
    and-int/lit8 v2, p2, 0x4

    if-eqz v2, :cond_2

    const/16 v17, 0x1

    .line 1266
    .local v17, "isUnderline":Z
    :goto_0
    and-int/lit8 p2, p2, -0x5

    .line 1269
    :try_start_0
    new-instance v27, Ljava/lang/String;

    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v2, v2, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    move-object/from16 v0, v27

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1275
    .end local v26    # "str":Ljava/lang/String;
    .local v27, "str":Ljava/lang/String;
    invoke-virtual/range {v27 .. v27}, Ljava/lang/String;->length()I

    move-result v5

    .line 1276
    .local v5, "nLength":I
    const/4 v2, 0x0

    move-object/from16 v0, v27

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    .line 1279
    .local v3, "strSeq":Ljava/lang/CharSequence;
    :try_start_1
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->bitmap:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    .line 1280
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->initTexture()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1287
    :cond_0
    sget-object v2, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    move/from16 v0, p2

    invoke-static {v2, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v28

    .line 1288
    .local v28, "typeface":Landroid/graphics/Typeface;
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xff

    const/16 v7, 0xff

    const/16 v8, 0xff

    const/16 v9, 0xff

    invoke-virtual {v2, v6, v7, v8, v9}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 1289
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move/from16 v0, p1

    int-to-float v6, v0

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1290
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, v28

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1291
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move/from16 v0, v17

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    .line 1292
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1293
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setLinearText(Z)V

    .line 1294
    packed-switch p3, :pswitch_data_0

    .line 1309
    :goto_1
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v16

    .line 1310
    .local v16, "fm":Landroid/graphics/Paint$FontMetricsInt;
    move-object/from16 v0, v16

    iget v2, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    neg-int v14, v2

    .line 1311
    .local v14, "baseline":I
    move-object/from16 v0, v16

    iget v2, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    move-object/from16 v0, v16

    iget v6, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    move-object/from16 v0, v16

    iget v7, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr v6, v7

    add-int/2addr v2, v6

    add-int/lit8 v18, v2, 0x2

    .line 1312
    .local v18, "linegap":I
    add-int v2, v14, v18

    rem-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_1

    .line 1313
    add-int/lit8 v18, v18, 0x1

    .line 1316
    :cond_1
    packed-switch p5, :pswitch_data_1

    .line 1395
    :goto_2
    sget-object v6, Lcom/com2us/wrapper/WrapperJinterface;->bitmap:Landroid/graphics/Bitmap;

    sget-object v7, Lcom/com2us/wrapper/WrapperJinterface;->pixel:[I

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move/from16 v9, p4

    move/from16 v12, p4

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1399
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v6, v7}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1401
    const/4 v2, 0x0

    move-object/from16 v26, v27

    .end local v3    # "strSeq":Ljava/lang/CharSequence;
    .end local v5    # "nLength":I
    .end local v14    # "baseline":I
    .end local v16    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v18    # "linegap":I
    .end local v27    # "str":Ljava/lang/String;
    .end local v28    # "typeface":Landroid/graphics/Typeface;
    .restart local v26    # "str":Ljava/lang/String;
    :goto_3
    return v2

    .line 1265
    .end local v17    # "isUnderline":Z
    :cond_2
    const/16 v17, 0x0

    goto/16 :goto_0

    .line 1270
    .restart local v17    # "isUnderline":Z
    :catch_0
    move-exception v15

    .line 1271
    .local v15, "e":Ljava/lang/Exception;
    invoke-virtual {v15}, Ljava/lang/Exception;->printStackTrace()V

    .line 1272
    const/4 v2, 0x0

    goto :goto_3

    .line 1281
    .end local v15    # "e":Ljava/lang/Exception;
    .end local v26    # "str":Ljava/lang/String;
    .restart local v3    # "strSeq":Ljava/lang/CharSequence;
    .restart local v5    # "nLength":I
    .restart local v27    # "str":Ljava/lang/String;
    :catch_1
    move-exception v15

    .line 1282
    .restart local v15    # "e":Ljava/lang/Exception;
    const/4 v2, 0x0

    move-object/from16 v26, v27

    .end local v27    # "str":Ljava/lang/String;
    .restart local v26    # "str":Ljava/lang/String;
    goto :goto_3

    .line 1296
    .end local v15    # "e":Ljava/lang/Exception;
    .end local v26    # "str":Ljava/lang/String;
    .restart local v27    # "str":Ljava/lang/String;
    .restart local v28    # "typeface":Landroid/graphics/Typeface;
    :pswitch_0
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1297
    const/16 v23, 0x0

    .line 1298
    goto :goto_1

    .line 1300
    :pswitch_1
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1301
    div-int/lit8 v23, p4, 0x2

    .line 1302
    goto :goto_1

    .line 1304
    :pswitch_2
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1305
    move/from16 v23, p4

    goto :goto_1

    .line 1319
    .restart local v14    # "baseline":I
    .restart local v16    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v18    # "linegap":I
    :cond_3
    add-int/2addr v13, v14

    .line 1321
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    .line 1322
    move/from16 v0, p4

    int-to-float v7, v0

    const/4 v8, 0x0

    .line 1321
    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Paint;->breakText(Ljava/lang/CharSequence;IIZF[F)I

    move-result v19

    .line 1324
    const/16 v20, 0x0

    .line 1325
    :goto_4
    move/from16 v0, v20

    move/from16 v1, v19

    if-lt v0, v1, :cond_5

    .line 1331
    :cond_4
    move/from16 v0, v20

    move/from16 v1, v19

    if-ge v0, v1, :cond_6

    .line 1332
    add-int/lit8 v19, v20, 0x1

    .line 1335
    :goto_5
    if-nez v19, :cond_7

    .line 1336
    sget-object v6, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    const/4 v8, 0x0

    const/4 v9, 0x1

    move/from16 v0, v23

    int-to-float v10, v0

    move-object/from16 v0, v16

    iget v2, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    sub-int v2, v13, v2

    add-int/lit8 v2, v2, 0x1

    int-to-float v11, v2

    .line 1337
    sget-object v12, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move-object/from16 v7, v27

    .line 1336
    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 1326
    :cond_5
    const/16 v2, 0xa

    add-int v6, v4, v20

    invoke-interface {v3, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    if-eq v2, v6, :cond_4

    .line 1329
    add-int/lit8 v20, v20, 0x1

    goto :goto_4

    .line 1334
    :cond_6
    move/from16 v20, v19

    goto :goto_5

    .line 1340
    :cond_7
    sget-object v6, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    add-int v9, v4, v20

    move/from16 v0, v23

    int-to-float v10, v0

    .line 1341
    move-object/from16 v0, v16

    iget v2, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    sub-int v2, v13, v2

    add-int/lit8 v2, v2, 0x1

    int-to-float v11, v2

    sget-object v12, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move-object v7, v3

    move v8, v4

    .line 1340
    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 1346
    add-int v4, v4, v19

    .line 1347
    add-int v13, v13, v18

    .line 1318
    :pswitch_3
    if-lt v4, v5, :cond_3

    goto/16 :goto_2

    .line 1352
    :cond_8
    add-int/2addr v13, v14

    .line 1354
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    .line 1355
    move/from16 v0, p4

    int-to-float v7, v0

    const/4 v8, 0x0

    .line 1354
    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Paint;->breakText(Ljava/lang/CharSequence;IIZF[F)I

    move-result v19

    .line 1357
    :goto_6
    const/4 v2, 0x1

    move/from16 v0, v19

    if-le v0, v2, :cond_9

    .line 1358
    add-int v2, v4, v19

    if-ge v2, v5, :cond_9

    .line 1359
    add-int v2, v4, v19

    invoke-interface {v3, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperJinterface;->isLatin(Ljava/lang/Character;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1361
    add-int v2, v4, v19

    .line 1360
    invoke-interface {v3, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    .line 1357
    if-eqz v2, :cond_c

    .line 1364
    :cond_9
    add-int v2, v4, v19

    if-ge v2, v5, :cond_a

    .line 1366
    add-int v2, v4, v19

    .line 1365
    invoke-interface {v3, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1367
    add-int/lit8 v19, v19, 0x1

    .line 1369
    :cond_a
    const/16 v20, 0x0

    .line 1370
    :goto_7
    move/from16 v0, v20

    move/from16 v1, v19

    if-lt v0, v1, :cond_d

    .line 1376
    :cond_b
    move/from16 v0, v20

    move/from16 v1, v19

    if-ge v0, v1, :cond_e

    .line 1377
    add-int/lit8 v19, v20, 0x1

    .line 1380
    :goto_8
    if-nez v19, :cond_f

    .line 1381
    sget-object v6, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    const/4 v8, 0x0

    const/4 v9, 0x1

    move/from16 v0, v23

    int-to-float v10, v0

    move-object/from16 v0, v16

    iget v2, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    sub-int v2, v13, v2

    add-int/lit8 v2, v2, 0x1

    int-to-float v11, v2

    .line 1382
    sget-object v12, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move-object/from16 v7, v27

    .line 1381
    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 1362
    :cond_c
    add-int/lit8 v19, v19, -0x1

    goto :goto_6

    .line 1371
    :cond_d
    const/16 v2, 0xa

    add-int v6, v4, v20

    invoke-interface {v3, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    if-eq v2, v6, :cond_b

    .line 1374
    add-int/lit8 v20, v20, 0x1

    goto :goto_7

    .line 1379
    :cond_e
    move/from16 v20, v19

    goto :goto_8

    .line 1385
    :cond_f
    sget-object v6, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    add-int v9, v4, v20

    move/from16 v0, v23

    int-to-float v10, v0

    .line 1386
    move-object/from16 v0, v16

    iget v2, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    sub-int v2, v13, v2

    add-int/lit8 v2, v2, 0x1

    int-to-float v11, v2

    sget-object v12, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move-object v7, v3

    move v8, v4

    .line 1385
    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 1388
    add-int v4, v4, v19

    .line 1389
    add-int v13, v13, v18

    .line 1351
    :pswitch_4
    if-lt v4, v5, :cond_8

    goto/16 :goto_2

    .line 1294
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch

    .line 1316
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public static Finish()V
    .locals 2

    .prologue
    .line 1623
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperRenderer;->onDestroy()V

    .line 1624
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperActivity;->finish()V

    .line 1626
    new-instance v0, Lcom/com2us/wrapper/WrapperJinterface$13;

    invoke-direct {v0}, Lcom/com2us/wrapper/WrapperJinterface$13;-><init>()V

    .line 1636
    .local v0, "delayedThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1637
    return-void
.end method

.method public static Flush()V
    .locals 1

    .prologue
    .line 447
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperRenderer;->Flush()V

    .line 448
    return-void
.end method

.method public static GetActiveAirplaneMode()C
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 1596
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 1597
    const-string v3, "airplane_mode_on"

    .line 1596
    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v1, :cond_0

    .line 1599
    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public static GetActiveNetwork()I
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 1576
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->connectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 1578
    .local v0, "networkInfo":Landroid/net/NetworkInfo;
    if-nez v0, :cond_1

    .line 1591
    :cond_0
    :goto_0
    return v1

    .line 1582
    :cond_1
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1583
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v2

    if-ne v2, v1, :cond_2

    .line 1585
    const/4 v1, 0x3

    goto :goto_0

    .line 1588
    :cond_2
    const/4 v1, 0x2

    goto :goto_0
.end method

.method public static GetActiveUSIM()C
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 1603
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimState()I

    move-result v1

    if-ne v1, v0, :cond_0

    .line 1604
    const/4 v0, 0x0

    .line 1605
    :cond_0
    return v0
.end method

.method public static GetActiveWifi()C
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 1562
    sget-object v4, Lcom/com2us/wrapper/WrapperJinterface;->connectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 1563
    .local v0, "networkInfo":Landroid/net/NetworkInfo;
    const/4 v1, 0x0

    .line 1565
    .local v1, "ret":Z
    if-nez v0, :cond_0

    .line 1571
    :goto_0
    return v3

    .line 1568
    :cond_0
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1569
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v4

    if-ne v4, v2, :cond_1

    move v1, v2

    .line 1571
    :goto_1
    if-eqz v1, :cond_2

    :goto_2
    int-to-char v3, v2

    goto :goto_0

    :cond_1
    move v1, v3

    .line 1569
    goto :goto_1

    :cond_2
    move v2, v3

    .line 1571
    goto :goto_2
.end method

.method public static GetApkFilePath()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 873
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperData;->getApkFilePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static GetAppProperty([B)[B
    .locals 6
    .param p0, "propName"    # [B

    .prologue
    const/4 v4, 0x0

    .line 1641
    const/4 v1, 0x0

    .local v1, "propNameStr":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1643
    .local v3, "retStr":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v5, v5, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-direct {v2, p0, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1649
    .end local v1    # "propNameStr":Ljava/lang/String;
    .local v2, "propNameStr":Ljava/lang/String;
    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-static {v2, v5}, Lcom/com2us/wrapper/WrapperUtility;->GetAppProperty(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 1652
    if-nez v3, :cond_0

    move-object v1, v2

    .line 1658
    .end local v2    # "propNameStr":Ljava/lang/String;
    .restart local v1    # "propNameStr":Ljava/lang/String;
    :goto_0
    return-object v4

    .line 1644
    :catch_0
    move-exception v0

    .line 1645
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 1655
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "propNameStr":Ljava/lang/String;
    .restart local v2    # "propNameStr":Ljava/lang/String;
    :cond_0
    :try_start_1
    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v5, v5, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v4

    move-object v1, v2

    .end local v2    # "propNameStr":Ljava/lang/String;
    .restart local v1    # "propNameStr":Ljava/lang/String;
    goto :goto_0

    .line 1656
    .end local v1    # "propNameStr":Ljava/lang/String;
    .restart local v2    # "propNameStr":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 1657
    .restart local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    move-object v1, v2

    .line 1658
    .end local v2    # "propNameStr":Ljava/lang/String;
    .restart local v1    # "propNameStr":Ljava/lang/String;
    goto :goto_0
.end method

.method public static GetAvailable3gNetwork()Z
    .locals 4

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1613
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->connectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 1615
    .local v0, "networkInfo":Landroid/net/NetworkInfo;
    if-nez v0, :cond_1

    .line 1619
    :cond_0
    :goto_0
    return v1

    .line 1618
    :cond_1
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1619
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v3

    if-eq v3, v2, :cond_0

    move v1, v2

    goto :goto_0
.end method

.method public static GetCom2usUDID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1699
    invoke-static {}, Lcom/com2us/wrapper/WrapperUtility;->GetCom2usUDID()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static GetCountry()Ljava/lang/String;
    .locals 3

    .prologue
    .line 979
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->localeMap:Ljava/util/HashMap;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getISO3Country()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 980
    .local v0, "result":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 981
    :cond_0
    const-string v0, "US"

    .line 984
    :cond_1
    return-object v0
.end method

.method public static GetCountryName()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 1018
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayCountry()Ljava/lang/String;

    move-result-object v0

    .line 1019
    .local v0, "result":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 1021
    :cond_0
    const-string v0, "United States"

    .line 1023
    :cond_1
    return-object v0
.end method

.method public static GetCurrentPlaying(Z)I
    .locals 1
    .param p0, "isStreaming"    # Z

    .prologue
    .line 563
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->GetCurrentPlaying(Z)I

    move-result v0

    return v0
.end method

.method public static GetFileDescriptor(Ljava/lang/String;[IZ)Ljava/lang/Object;
    .locals 9
    .param p0, "filename"    # Ljava/lang/String;
    .param p1, "value"    # [I
    .param p2, "closeFDdirectly"    # Z

    .prologue
    .line 899
    const-wide/16 v3, 0x0

    .line 900
    .local v3, "offset":J
    const-wide/16 v1, 0x0

    .line 903
    .local v1, "fileSize":J
    move-object v8, p0

    const-string v5, "HGAssetProbe"

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v5}, Lcom/com2us/wrapper/WrapperData;->getAssetManager()Landroid/content/res/AssetManager;

    move-result-object v5

    .line 904
    new-instance v6, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/com2us/wrapper/WrapperData;->GAME_ASSETS_PATH:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 905
    sget-object v7, Lcom/com2us/wrapper/WrapperData;->RES_NAME_APPEND:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 904
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v8, v6

    .line 903
    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v5

    sput-object v5, Lcom/com2us/wrapper/WrapperJinterface;->myFD:Landroid/content/res/AssetFileDescriptor;

    const-string v5, "HGAssetProbe"

    invoke-static {v5, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 907
    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->myFD:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v5}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v3

    .line 908
    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->myFD:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v5}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v1

    .line 910
    if-eqz p2, :cond_0

    .line 911
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->CloseFileDescriptor()V

    .line 912
    const/4 v5, 0x0

    sput-object v5, Lcom/com2us/wrapper/WrapperJinterface;->fd:Ljava/io/FileDescriptor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 921
    :goto_0
    const/4 v5, 0x0

    long-to-int v6, v3

    aput v6, p1, v5

    .line 922
    const/4 v5, 0x1

    long-to-int v6, v1

    aput v6, p1, v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "offset="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x0

    aget v7, p1, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " length="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x1

    aget v7, p1, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "HGAssetProbe"

    invoke-static {v7, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 924
    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->fd:Ljava/io/FileDescriptor;

    return-object v5

    .line 914
    :cond_0
    :try_start_1
    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->myFD:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v5}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    sput-object v5, Lcom/com2us/wrapper/WrapperJinterface;->fd:Ljava/io/FileDescriptor;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 916
    :catch_0
    move-exception v0

    .line 918
    .local v0, "e":Ljava/lang/Exception;
    const-string v5, "HGAssetProbe"

    invoke-static {v5, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result v5

    const-wide/16 v1, -0x1

    move-wide v3, v1

    goto :goto_0
.end method

.method public static GetFileOffsetAndLength(Ljava/lang/String;[I)V
    .locals 1
    .param p0, "filename"    # Ljava/lang/String;
    .param p1, "value"    # [I

    .prologue
    .line 878
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/com2us/wrapper/WrapperJinterface;->GetFileDescriptor(Ljava/lang/String;[IZ)Ljava/lang/Object;

    .line 879
    return-void
.end method

.method public static GetFreeMemory()I
    .locals 4

    .prologue
    .line 608
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 609
    const-string v3, "activity"

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/WrapperActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 608
    check-cast v0, Landroid/app/ActivityManager;

    .line 610
    .local v0, "activityManager":Landroid/app/ActivityManager;
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 611
    .local v1, "mi":Landroid/app/ActivityManager$MemoryInfo;
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 612
    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    long-to-int v2, v2

    return v2
.end method

.method public static GetLanguage()Ljava/lang/String;
    .locals 2

    .prologue
    .line 988
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 990
    .local v0, "result":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 991
    :cond_0
    const-string v0, "en"

    .line 994
    :cond_1
    return-object v0
.end method

.method public static GetLanguageName()Ljava/lang/Object;
    .locals 5

    .prologue
    .line 998
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    .line 999
    new-instance v3, Ljava/util/Locale;

    const-string v4, "en"

    invoke-direct {v3, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1000
    .local v1, "result":Ljava/lang/String;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    .line 1002
    :cond_0
    const-string v1, "English"

    .line 1006
    :cond_1
    const-string v2, "Chinese"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1007
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    .line 1008
    .local v0, "country":Ljava/lang/String;
    const-string v2, "CN"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1009
    const-string v1, "Chinese Simplified"

    .line 1014
    .end local v0    # "country":Ljava/lang/String;
    :cond_2
    :goto_0
    return-object v1

    .line 1010
    .restart local v0    # "country":Ljava/lang/String;
    :cond_3
    const-string v2, "TW"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1011
    const-string v1, "Chinese Traditional"

    goto :goto_0
.end method

.method public static GetMIN()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 954
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->MIN:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->MIN:Ljava/lang/String;

    const-string v1, "1000000000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 955
    :cond_0
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetPhoneNumber()Ljava/lang/Object;

    .line 956
    :cond_1
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->MIN:Ljava/lang/String;

    return-object v0
.end method

.method public static GetModel()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 960
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method public static GetOriginSourceHeight()I
    .locals 1

    .prologue
    .line 1051
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->ORIGIN_SOURCE_HEIGHT:I

    return v0
.end method

.method public static GetOriginSourceWidth()I
    .locals 1

    .prologue
    .line 1047
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->ORIGIN_SOURCE_WIDTH:I

    return v0
.end method

.method public static GetPackageName()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 869
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperData;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static GetPhoneNumber()Ljava/lang/Object;
    .locals 3

    .prologue
    .line 928
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    const-string v2, "01000000000"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 929
    :cond_0
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getLine1Number()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    .line 930
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 931
    :cond_1
    const-string v1, "01000000000"

    sput-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    .line 932
    const-string v1, "1000000000"

    sput-object v1, Lcom/com2us/wrapper/WrapperJinterface;->MIN:Ljava/lang/String;

    .line 941
    .local v0, "str_len":I
    :cond_2
    :goto_0
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    return-object v1

    .line 934
    .end local v0    # "str_len":I
    :cond_3
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    .line 935
    .restart local v0    # "str_len":I
    const/16 v1, 0xa

    if-le v0, v1, :cond_4

    .line 936
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    add-int/lit8 v2, v0, -0xa

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/com2us/wrapper/WrapperJinterface;->MIN:Ljava/lang/String;

    goto :goto_0

    .line 938
    :cond_4
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->PHONENUMBER:Ljava/lang/String;

    sput-object v1, Lcom/com2us/wrapper/WrapperJinterface;->MIN:Ljava/lang/String;

    goto :goto_0
.end method

.method public static GetRealScreenHeight()I
    .locals 1

    .prologue
    .line 1043
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_HEIGHT:I

    return v0
.end method

.method public static GetRealScreenWidth()I
    .locals 1

    .prologue
    .line 1039
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_WIDTH:I

    return v0
.end method

.method public static GetRoaming()C
    .locals 1

    .prologue
    .line 1556
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->serviceState:Landroid/telephony/ServiceState;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getRoaming()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1557
    const/4 v0, 0x0

    .line 1558
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static GetScreenHeight()I
    .locals 1

    .prologue
    .line 1035
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_HEIGHT:I

    return v0
.end method

.method public static GetScreenWidth()I
    .locals 1

    .prologue
    .line 1031
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_WIDTH:I

    return v0
.end method

.method public static GetSimCountryIso()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1609
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static GetStringWidth(Ljava/lang/String;II)I
    .locals 5
    .param p0, "str"    # Ljava/lang/String;
    .param p1, "fontSize"    # I
    .param p2, "fontStyle"    # I

    .prologue
    const/4 v2, 0x1

    const/16 v4, 0xff

    .line 1242
    and-int/lit8 v3, p2, 0x4

    if-eqz v3, :cond_0

    move v0, v2

    .line 1243
    .local v0, "isUnderline":Z
    :goto_0
    and-int/lit8 p2, p2, -0x5

    .line 1244
    sget-object v3, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    invoke-static {v3, p2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    .line 1245
    .local v1, "typeface":Landroid/graphics/Typeface;
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 1246
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    int-to-float v4, p1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1247
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1248
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    .line 1249
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1250
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setLinearText(Z)V

    .line 1251
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v2, v3

    float-to-int v2, v2

    return v2

    .line 1242
    .end local v0    # "isUnderline":Z
    .end local v1    # "typeface":Landroid/graphics/Typeface;
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static GetStringWidthHeightInRect(Ljava/lang/String;IIII[I)I
    .locals 22
    .param p0, "str"    # Ljava/lang/String;
    .param p1, "fontSize_"    # I
    .param p2, "fontStyle"    # I
    .param p3, "rectWidth"    # I
    .param p4, "isBreak"    # I
    .param p5, "value"    # [I

    .prologue
    .line 1134
    and-int/lit8 v2, p2, 0x4

    if-eqz v2, :cond_1

    const/4 v11, 0x1

    .line 1135
    .local v11, "isUnderline":Z
    :goto_0
    const/4 v4, 0x0

    .local v4, "nInd":I
    const/4 v13, 0x0

    .local v13, "nBreakInd":I
    const/4 v14, 0x0

    .line 1136
    .local v14, "nBreakIndTmp":I
    const/16 v19, 0x0

    .local v19, "nWidthTmp":I
    const/16 v16, 0x0

    .line 1137
    .local v16, "nHeightTmp":I
    const/16 v18, 0x0

    .local v18, "nWidth":I
    const/4 v15, 0x0

    .line 1138
    .local v15, "nHeight":I
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v5

    .line 1139
    .local v5, "nLength":I
    const/16 v17, 0x0

    .line 1142
    .local v17, "nPosY":I
    const/4 v2, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    .line 1144
    .local v3, "strSeq":Ljava/lang/CharSequence;
    and-int/lit8 p2, p2, -0x5

    .line 1147
    sget-object v2, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    move/from16 v0, p2

    invoke-static {v2, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v20

    .line 1148
    .local v20, "typeface":Landroid/graphics/Typeface;
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xff

    const/16 v7, 0xff

    const/16 v8, 0xff

    const/16 v21, 0xff

    move/from16 v0, v21

    invoke-virtual {v2, v6, v7, v8, v0}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 1149
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move/from16 v0, p1

    int-to-float v6, v0

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1150
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, v20

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1151
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    .line 1152
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1153
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setLinearText(Z)V

    .line 1155
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v10

    .line 1156
    .local v10, "fm":Landroid/graphics/Paint$FontMetricsInt;
    iget v2, v10, Landroid/graphics/Paint$FontMetricsInt;->top:I

    neg-int v9, v2

    .line 1157
    .local v9, "baseline":I
    iget v2, v10, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget v6, v10, Landroid/graphics/Paint$FontMetricsInt;->top:I

    iget v7, v10, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr v6, v7

    add-int/2addr v2, v6

    add-int/lit8 v12, v2, 0x2

    .line 1158
    .local v12, "linegap":I
    add-int v2, v9, v12

    rem-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_0

    .line 1159
    add-int/lit8 v12, v12, 0x1

    .line 1162
    :cond_0
    packed-switch p4, :pswitch_data_0

    .line 1235
    :goto_1
    const/4 v2, 0x0

    aput v18, p5, v2

    .line 1236
    const/4 v2, 0x1

    aput v17, p5, v2

    .line 1238
    const/4 v2, 0x0

    aget v2, p5, v2

    return v2

    .line 1134
    .end local v3    # "strSeq":Ljava/lang/CharSequence;
    .end local v4    # "nInd":I
    .end local v5    # "nLength":I
    .end local v9    # "baseline":I
    .end local v10    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v11    # "isUnderline":Z
    .end local v12    # "linegap":I
    .end local v13    # "nBreakInd":I
    .end local v14    # "nBreakIndTmp":I
    .end local v15    # "nHeight":I
    .end local v16    # "nHeightTmp":I
    .end local v17    # "nPosY":I
    .end local v18    # "nWidth":I
    .end local v19    # "nWidthTmp":I
    .end local v20    # "typeface":Landroid/graphics/Typeface;
    :cond_1
    const/4 v11, 0x0

    goto :goto_0

    .line 1165
    .restart local v3    # "strSeq":Ljava/lang/CharSequence;
    .restart local v4    # "nInd":I
    .restart local v5    # "nLength":I
    .restart local v9    # "baseline":I
    .restart local v10    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v11    # "isUnderline":Z
    .restart local v12    # "linegap":I
    .restart local v13    # "nBreakInd":I
    .restart local v14    # "nBreakIndTmp":I
    .restart local v15    # "nHeight":I
    .restart local v16    # "nHeightTmp":I
    .restart local v17    # "nPosY":I
    .restart local v18    # "nWidth":I
    .restart local v19    # "nWidthTmp":I
    .restart local v20    # "typeface":Landroid/graphics/Typeface;
    :cond_2
    add-int v17, v17, v9

    .line 1167
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    .line 1168
    move/from16 v0, p3

    int-to-float v7, v0

    const/4 v8, 0x0

    .line 1167
    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Paint;->breakText(Ljava/lang/CharSequence;IIZF[F)I

    move-result v13

    .line 1170
    const/4 v14, 0x0

    .line 1171
    :goto_2
    if-lt v14, v13, :cond_5

    .line 1177
    :cond_3
    if-ge v14, v13, :cond_6

    .line 1178
    add-int/lit8 v13, v14, 0x1

    .line 1182
    :goto_3
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    .line 1183
    add-int v6, v4, v14

    .line 1182
    move-object/from16 v0, p0

    invoke-virtual {v2, v0, v4, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v2

    float-to-int v0, v2

    move/from16 v19, v0

    .line 1184
    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_4

    .line 1185
    move/from16 v18, v19

    .line 1187
    :cond_4
    add-int/2addr v4, v13

    .line 1188
    add-int v17, v17, v12

    .line 1164
    :pswitch_0
    if-lt v4, v5, :cond_2

    goto :goto_1

    .line 1172
    :cond_5
    const/16 v2, 0xa

    add-int v6, v4, v14

    invoke-interface {v3, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    if-eq v2, v6, :cond_3

    .line 1175
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 1180
    :cond_6
    move v14, v13

    goto :goto_3

    .line 1193
    :cond_7
    add-int v17, v17, v9

    .line 1195
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    .line 1196
    move/from16 v0, p3

    int-to-float v7, v0

    const/4 v8, 0x0

    .line 1195
    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Paint;->breakText(Ljava/lang/CharSequence;IIZF[F)I

    move-result v13

    .line 1198
    :goto_4
    const/4 v2, 0x1

    if-le v13, v2, :cond_8

    .line 1199
    add-int v2, v4, v13

    if-ge v2, v5, :cond_8

    .line 1200
    add-int v2, v4, v13

    invoke-interface {v3, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperJinterface;->isLatin(Ljava/lang/Character;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1202
    add-int v2, v4, v13

    .line 1201
    invoke-interface {v3, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    .line 1198
    if-eqz v2, :cond_d

    .line 1205
    :cond_8
    add-int v2, v4, v13

    if-ge v2, v5, :cond_9

    .line 1207
    add-int v2, v4, v13

    .line 1206
    invoke-interface {v3, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1208
    add-int/lit8 v13, v13, 0x1

    .line 1210
    :cond_9
    const/4 v14, 0x0

    .line 1211
    :goto_5
    if-lt v14, v13, :cond_e

    .line 1217
    :cond_a
    if-ge v14, v13, :cond_f

    .line 1218
    add-int/lit8 v13, v14, 0x1

    .line 1222
    :goto_6
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->paint:Landroid/graphics/Paint;

    .line 1223
    add-int v6, v4, v14

    .line 1222
    move-object/from16 v0, p0

    invoke-virtual {v2, v0, v4, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v2

    float-to-int v0, v2

    move/from16 v19, v0

    .line 1224
    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_b

    .line 1225
    move/from16 v18, v19

    .line 1226
    :cond_b
    move/from16 v0, v18

    move/from16 v1, p3

    if-le v0, v1, :cond_c

    .line 1227
    move/from16 v18, p3

    .line 1229
    :cond_c
    add-int/2addr v4, v13

    .line 1230
    add-int v17, v17, v12

    .line 1192
    :pswitch_1
    if-lt v4, v5, :cond_7

    goto/16 :goto_1

    .line 1203
    :cond_d
    add-int/lit8 v13, v13, -0x1

    goto :goto_4

    .line 1212
    :cond_e
    const/16 v2, 0xa

    add-int v6, v4, v14

    invoke-interface {v3, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    if-eq v2, v6, :cond_a

    .line 1215
    add-int/lit8 v14, v14, 0x1

    goto :goto_5

    .line 1220
    :cond_f
    move v14, v13

    goto :goto_6

    .line 1162
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static GetSystemversion()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 973
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->SYSTEMVERSION:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 974
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "A "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->SYSTEMVERSION:Ljava/lang/String;

    .line 975
    :cond_0
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->SYSTEMVERSION:Ljava/lang/String;

    return-object v0
.end method

.method public static GetTexStoreEnable()Z
    .locals 1

    .prologue
    .line 1524
    sget-boolean v0, Lcom/com2us/wrapper/WrapperJinterface;->texStoreEnable:Z

    return v0
.end method

.method public static GetTotalMemory()I
    .locals 1

    .prologue
    .line 602
    const/4 v0, 0x0

    return v0
.end method

.method public static GetTouchCount()I
    .locals 1

    .prologue
    .line 1027
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->GetPointCount()I

    move-result v0

    return v0
.end method

.method public static GetUDID()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 945
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->UDID:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->UDID:Ljava/lang/String;

    const-string v1, "NULLERROR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 946
    :cond_0
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->UDID:Ljava/lang/String;

    .line 947
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->UDID:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 948
    const-string v0, "NULLERROR"

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->UDID:Ljava/lang/String;

    .line 950
    :cond_1
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->UDID:Ljava/lang/String;

    return-object v0
.end method

.method public static GetVolume(Z)I
    .locals 1
    .param p0, "isStreaming"    # Z

    .prologue
    .line 575
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->GetVolume(Z)I

    move-result v0

    return v0
.end method

.method public static GetZoomRate()D
    .locals 2

    .prologue
    .line 1055
    sget-wide v0, Lcom/com2us/wrapper/WrapperJinterface;->ZOOM_RATE:D

    return-wide v0
.end method

.method public static IsCracked()Z
    .locals 1

    .prologue
    .line 1695
    invoke-static {}, Lcom/com2us/wrapper/WrapperUtility;->IsCracked()Z

    move-result v0

    return v0
.end method

.method public static PhnCallPlace([B)V
    .locals 7
    .param p0, "phonenumber"    # [B

    .prologue
    .line 1536
    const/4 v0, 0x0

    .line 1538
    .local v0, "Number":Ljava/lang/String;
    :try_start_0
    new-instance v1, Ljava/lang/String;

    sget-object v4, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v4, v4, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-direct {v1, p0, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1543
    .end local v0    # "Number":Ljava/lang/String;
    .local v1, "Number":Ljava/lang/String;
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.CALL"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "tel:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1544
    .local v3, "i":Landroid/content/Intent;
    sget-object v4, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v4, v3}, Lcom/com2us/wrapper/WrapperActivity;->startActivity(Landroid/content/Intent;)V

    move-object v0, v1

    .line 1545
    .end local v1    # "Number":Ljava/lang/String;
    .end local v3    # "i":Landroid/content/Intent;
    .restart local v0    # "Number":Ljava/lang/String;
    :goto_0
    return-void

    .line 1539
    :catch_0
    move-exception v2

    .line 1540
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public static RemoveAppProperty([B)Z
    .locals 4
    .param p0, "propName"    # [B

    .prologue
    .line 1677
    const/4 v1, 0x0

    .line 1679
    .local v1, "propNameStr":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v3, v3, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1685
    .end local v1    # "propNameStr":Ljava/lang/String;
    .local v2, "propNameStr":Ljava/lang/String;
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-static {v2, v3}, Lcom/com2us/wrapper/WrapperUtility;->RemoveAppProperty(Ljava/lang/String;Landroid/content/Context;)V

    .line 1686
    const/4 v3, 0x1

    move-object v1, v2

    .end local v2    # "propNameStr":Ljava/lang/String;
    .restart local v1    # "propNameStr":Ljava/lang/String;
    :goto_0
    return v3

    .line 1680
    :catch_0
    move-exception v0

    .line 1681
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1682
    const/4 v3, 0x0

    goto :goto_0
.end method

.method public static SetAppProperty([B[B)Z
    .locals 6
    .param p0, "propName"    # [B
    .param p1, "value"    # [B

    .prologue
    .line 1663
    const/4 v1, 0x0

    .local v1, "propNameStr":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1665
    .local v3, "valueStr":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v5, v5, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-direct {v2, p0, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1666
    .end local v1    # "propNameStr":Ljava/lang/String;
    .local v2, "propNameStr":Ljava/lang/String;
    :try_start_1
    new-instance v4, Ljava/lang/String;

    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v5, v5, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-direct {v4, p1, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1672
    .end local v3    # "valueStr":Ljava/lang/String;
    .local v4, "valueStr":Ljava/lang/String;
    sget-object v5, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-static {v2, v4, v5}, Lcom/com2us/wrapper/WrapperUtility;->SetAppProperty(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    .line 1673
    const/4 v5, 0x1

    move-object v3, v4

    .end local v4    # "valueStr":Ljava/lang/String;
    .restart local v3    # "valueStr":Ljava/lang/String;
    move-object v1, v2

    .end local v2    # "propNameStr":Ljava/lang/String;
    .restart local v1    # "propNameStr":Ljava/lang/String;
    :goto_0
    return v5

    .line 1667
    :catch_0
    move-exception v0

    .line 1668
    .local v0, "e":Ljava/lang/Exception;
    :goto_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1669
    const/4 v5, 0x0

    goto :goto_0

    .line 1667
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "propNameStr":Ljava/lang/String;
    .restart local v2    # "propNameStr":Ljava/lang/String;
    :catch_1
    move-exception v0

    move-object v1, v2

    .end local v2    # "propNameStr":Ljava/lang/String;
    .restart local v1    # "propNameStr":Ljava/lang/String;
    goto :goto_1
.end method

.method public static SetSourceSize(IIZ)V
    .locals 8
    .param p0, "_ORIGIN_SOURCE_WIDTH"    # I
    .param p1, "_ORIGIN_SOURCE_HEIGHT"    # I
    .param p2, "isStretched"    # Z

    .prologue
    .line 1060
    sput p0, Lcom/com2us/wrapper/WrapperJinterface;->ORIGIN_SOURCE_WIDTH:I

    .line 1061
    sput p1, Lcom/com2us/wrapper/WrapperJinterface;->ORIGIN_SOURCE_HEIGHT:I

    .line 1062
    sget v4, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_WIDTH:I

    int-to-double v4, v4

    sget v6, Lcom/com2us/wrapper/WrapperJinterface;->ORIGIN_SOURCE_WIDTH:I

    int-to-double v6, v6

    div-double v2, v4, v6

    .line 1063
    .local v2, "WIDTH_RATE":D
    sget v4, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_HEIGHT:I

    int-to-double v4, v4

    .line 1064
    sget v6, Lcom/com2us/wrapper/WrapperJinterface;->ORIGIN_SOURCE_HEIGHT:I

    int-to-double v6, v6

    .line 1063
    div-double v0, v4, v6

    .line 1065
    .local v0, "HEIGHT_RATE":D
    cmpl-double v4, v0, v2

    if-lez v4, :cond_1

    .line 1066
    sput-wide v2, Lcom/com2us/wrapper/WrapperJinterface;->ZOOM_RATE:D

    .line 1067
    if-nez p2, :cond_0

    .line 1068
    sget v4, Lcom/com2us/wrapper/WrapperJinterface;->ORIGIN_SOURCE_HEIGHT:I

    int-to-double v4, v4

    mul-double/2addr v4, v2

    double-to-int v4, v4

    sput v4, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_HEIGHT:I

    .line 1074
    :cond_0
    :goto_0
    return-void

    .line 1070
    :cond_1
    sput-wide v0, Lcom/com2us/wrapper/WrapperJinterface;->ZOOM_RATE:D

    .line 1071
    if-nez p2, :cond_0

    .line 1072
    sget v4, Lcom/com2us/wrapper/WrapperJinterface;->ORIGIN_SOURCE_WIDTH:I

    int-to-double v4, v4

    mul-double/2addr v4, v0

    double-to-int v4, v4

    sput v4, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_WIDTH:I

    goto :goto_0
.end method

.method public static SetTexStoreEnable(Z)V
    .locals 0
    .param p0, "flag"    # Z

    .prologue
    .line 1528
    sput-boolean p0, Lcom/com2us/wrapper/WrapperJinterface;->texStoreEnable:Z

    .line 1529
    return-void
.end method

.method public static SetTimer(IJJ)V
    .locals 6
    .param p0, "timerID"    # I
    .param p1, "firetime"    # J
    .param p3, "intervaltime"    # J

    .prologue
    .line 528
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    move v1, p0

    move-wide v2, p1

    move-wide v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/wrapper/WrapperRenderer;->SetTimer(IJJ)V

    .line 529
    return-void
.end method

.method public static SetViewPort(I)V
    .locals 3
    .param p0, "flag"    # I

    .prologue
    const/4 v2, -0x1

    .line 1077
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$12;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/WrapperJinterface$12;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1084
    packed-switch p0, :pswitch_data_0

    .line 1108
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v0, v2}, Lcom/com2us/wrapper/WrapperEventHandler;->setViewPortWay(I)V

    .line 1111
    :goto_0
    return-void

    .line 1086
    :pswitch_0
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_HEIGHT:I

    sget v1, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_HEIGHT:I

    if-le v0, v1, :cond_0

    .line 1087
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperEventHandler;->setViewPortWay(I)V

    goto :goto_0

    .line 1089
    :cond_0
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v0, v2}, Lcom/com2us/wrapper/WrapperEventHandler;->setViewPortWay(I)V

    goto :goto_0

    .line 1092
    :pswitch_1
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_WIDTH:I

    sget v1, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_WIDTH:I

    if-le v0, v1, :cond_1

    .line 1094
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperEventHandler;->setViewPortWay(I)V

    goto :goto_0

    .line 1095
    :cond_1
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_HEIGHT:I

    sget v1, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_HEIGHT:I

    if-le v0, v1, :cond_2

    .line 1097
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperEventHandler;->setViewPortWay(I)V

    goto :goto_0

    .line 1099
    :cond_2
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v0, v2}, Lcom/com2us/wrapper/WrapperEventHandler;->setViewPortWay(I)V

    goto :goto_0

    .line 1102
    :pswitch_2
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_HEIGHT:I

    sget v1, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_HEIGHT:I

    if-le v0, v1, :cond_3

    .line 1103
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperEventHandler;->setViewPortWay(I)V

    goto :goto_0

    .line 1105
    :cond_3
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v0, v2}, Lcom/com2us/wrapper/WrapperEventHandler;->setViewPortWay(I)V

    goto :goto_0

    .line 1084
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public static SetVolume(IZ)I
    .locals 1
    .param p0, "level"    # I
    .param p1, "isStreaming"    # Z

    .prologue
    .line 579
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/SoundManager;->SetVolume(IZ)I

    move-result v0

    return v0
.end method

.method public static ShowDialogBeforeExit()V
    .locals 2

    .prologue
    .line 1712
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->mResultDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 1713
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$14;

    invoke-direct {v1}, Lcom/com2us/wrapper/WrapperJinterface$14;-><init>()V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1750
    :cond_0
    return-void
.end method

.method public static ShowDownloadError()V
    .locals 2

    .prologue
    .line 471
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$3;

    invoke-direct {v1}, Lcom/com2us/wrapper/WrapperJinterface$3;-><init>()V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 476
    return-void
.end method

.method public static ShowLicense()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 452
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperRenderer;->setPaused(Z)V

    .line 453
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperEventHandler;->setHoldEvent(Z)V

    .line 454
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$2;

    invoke-direct {v1}, Lcom/com2us/wrapper/WrapperJinterface$2;-><init>()V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 468
    return-void
.end method

.method public static SoundCreate(Ljava/lang/String;Z)I
    .locals 1
    .param p0, "soundName"    # Ljava/lang/String;
    .param p1, "isStreaming"    # Z

    .prologue
    .line 539
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/SoundManager;->SoundCreate(Ljava/lang/String;Z)I

    move-result v0

    return v0
.end method

.method public static SoundDestroy(I)I
    .locals 1
    .param p0, "sound"    # I

    .prologue
    .line 543
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->SoundDestroy(I)I

    move-result v0

    return v0
.end method

.method public static SoundGetVolume(I)I
    .locals 1
    .param p0, "sound"    # I

    .prologue
    .line 583
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->SoundGetVolume(I)I

    move-result v0

    return v0
.end method

.method public static SoundPause(I)I
    .locals 1
    .param p0, "sound"    # I

    .prologue
    .line 551
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->SoundPause(I)I

    move-result v0

    return v0
.end method

.method public static SoundPlay(IZ)I
    .locals 1
    .param p0, "sound"    # I
    .param p1, "repeat"    # Z

    .prologue
    .line 547
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/SoundManager;->SoundPlay(IZ)I

    move-result v0

    return v0
.end method

.method public static SoundPrepare(I)I
    .locals 1
    .param p0, "sound"    # I

    .prologue
    .line 591
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->SoundPrepare(I)I

    move-result v0

    return v0
.end method

.method public static SoundResume(I)I
    .locals 1
    .param p0, "sound"    # I

    .prologue
    .line 555
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->SoundResume(I)I

    move-result v0

    return v0
.end method

.method public static SoundSetVolume(II)I
    .locals 1
    .param p0, "sound"    # I
    .param p1, "level"    # I

    .prologue
    .line 587
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/SoundManager;->SoundSetVolume(II)I

    move-result v0

    return v0
.end method

.method public static SoundStop(I)I
    .locals 1
    .param p0, "sound"    # I

    .prologue
    .line 559
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->SoundStop(I)I

    move-result v0

    return v0
.end method

.method public static StopAll(Z)V
    .locals 1
    .param p0, "isStreaming"    # Z

    .prologue
    .line 571
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->StopAll(Z)V

    .line 572
    return-void
.end method

.method public static StopCurrent(Z)V
    .locals 1
    .param p0, "isStreaming"    # Z

    .prologue
    .line 567
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->soundManager:Lcom/com2us/wrapper/SoundManager;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/SoundManager;->StopCurrent(Z)V

    .line 568
    return-void
.end method

.method public static StopVibrate()V
    .locals 1

    .prologue
    .line 1552
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->vibrator:Landroid/os/Vibrator;

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V

    .line 1553
    return-void
.end method

.method public static UicCreateTextInput(IIIIII)I
    .locals 7
    .param p0, "x"    # I
    .param p1, "y"    # I
    .param p2, "w"    # I
    .param p3, "h"    # I
    .param p4, "type"    # I
    .param p5, "cb"    # I

    .prologue
    .line 620
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/com2us/wrapper/WrapperActivity;->UicCreateTextInput(IIIIII)I

    move-result v0

    return v0
.end method

.method public static UicDestroyTextInput(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 624
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicDestroyTextInput(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_BACK_COLOR(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 762
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_BACK_COLOR(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_FOCUS(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 779
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_FOCUS(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_FRAME(I)Ljava/lang/Object;
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 754
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_FRAME(I)[I

    move-result-object v0

    return-object v0
.end method

.method public static UicGetTextInputProperty_KEYBOARD_CAPITALIZATION(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 771
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_KEYBOARD_CAPITALIZATION(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_KEYBOARD_TYPE(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 766
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_KEYBOARD_TYPE(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_PLACEHOLDER(I)Ljava/lang/Object;
    .locals 5
    .param p0, "handle"    # I

    .prologue
    const/4 v3, 0x0

    .line 722
    move-object v1, v3

    check-cast v1, [B

    .line 724
    .local v1, "ret":[B
    :try_start_0
    sget-object v4, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v4, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_PLACEHOLDER(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 725
    .local v2, "textInput":Ljava/lang/String;
    sget-object v4, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v4, v4, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 730
    .end local v2    # "textInput":Ljava/lang/String;
    :goto_0
    return-object v1

    .line 726
    :catch_0
    move-exception v0

    .line 727
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    move-object v1, v3

    .line 728
    check-cast v1, [B

    goto :goto_0
.end method

.method public static UicGetTextInputProperty_RETURN_KEY_TYPE(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 736
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_RETURN_KEY_TYPE(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_SECURE(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 775
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_SECURE(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_TEXT(I)Ljava/lang/Object;
    .locals 5
    .param p0, "handle"    # I

    .prologue
    const/4 v3, 0x0

    .line 707
    move-object v1, v3

    check-cast v1, [B

    .line 709
    .local v1, "ret":[B
    :try_start_0
    sget-object v4, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 710
    invoke-virtual {v4, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_TEXT(I)Ljava/lang/Object;

    move-result-object v2

    .line 709
    check-cast v2, Ljava/lang/String;

    .line 711
    .local v2, "textInput":Ljava/lang/String;
    sget-object v4, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v4, v4, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 716
    .end local v2    # "textInput":Ljava/lang/String;
    :goto_0
    return-object v1

    .line 712
    :catch_0
    move-exception v0

    .line 713
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    move-object v1, v3

    .line 714
    check-cast v1, [B

    goto :goto_0
.end method

.method public static UicGetTextInputProperty_TEXT_ALIGNMENT_HORIZONTAL(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 745
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 746
    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_TEXT_ALIGNMENT_HORIZONTAL(I)I

    move-result v0

    .line 745
    return v0
.end method

.method public static UicGetTextInputProperty_TEXT_ALIGNMENT_VERTICAL(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 750
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_TEXT_ALIGNMENT_VERTICAL(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_TEXT_COLOR(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 758
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_TEXT_COLOR(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_TEXT_LENGTH(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 740
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_TEXT_LENGTH(I)I

    move-result v0

    return v0
.end method

.method public static UicGetTextInputProperty_TEXT_SIZE(I)I
    .locals 1
    .param p0, "handle"    # I

    .prologue
    .line 783
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperActivity;->UicGetTextInputProperty_TEXT_SIZE(I)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_BACK_COLOR(II)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "color"    # I

    .prologue
    .line 679
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_BACK_COLOR(II)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_FOCUS(IZ)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "isFocused"    # Z

    .prologue
    .line 698
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_FOCUS(IZ)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_FRAME(I[I)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "frame"    # [I

    .prologue
    .line 671
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_FRAME(I[I)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_KEYBOARD_CAPITALIZATION(II)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "type"    # I

    .prologue
    .line 688
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_KEYBOARD_CAPITALIZATION(II)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_KEYBOARD_TYPE(II)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "type"    # I

    .prologue
    .line 683
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_KEYBOARD_TYPE(II)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_PLACEHOLDER(I[B)I
    .locals 4
    .param p0, "handle"    # I
    .param p1, "s"    # [B

    .prologue
    .line 642
    const/4 v1, 0x0

    .line 644
    .local v1, "str":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v3, v3, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 649
    .end local v1    # "str":Ljava/lang/String;
    .local v2, "str":Ljava/lang/String;
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v3, p0, v2}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_PLACEHOLDER(ILjava/lang/String;)I

    move-result v3

    move-object v1, v2

    .end local v2    # "str":Ljava/lang/String;
    .restart local v1    # "str":Ljava/lang/String;
    :goto_0
    return v3

    .line 645
    :catch_0
    move-exception v0

    .line 646
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 647
    const/4 v3, -0x1

    goto :goto_0
.end method

.method public static UicSetTextInputProperty_RETURN_KEY_TYPE(II)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "type"    # I

    .prologue
    .line 655
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_RETURN_KEY_TYPE(II)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_SECURE(IZ)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "isPassword"    # Z

    .prologue
    .line 693
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_SECURE(IZ)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_TEXT(I[B)I
    .locals 4
    .param p0, "handle"    # I
    .param p1, "s"    # [B

    .prologue
    .line 629
    const/4 v1, 0x0

    .line 631
    .local v1, "str":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v3, v3, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 636
    .end local v1    # "str":Ljava/lang/String;
    .local v2, "str":Ljava/lang/String;
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v3, p0, v2}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_TEXT(ILjava/lang/String;)I

    move-result v3

    move-object v1, v2

    .end local v2    # "str":Ljava/lang/String;
    .restart local v1    # "str":Ljava/lang/String;
    :goto_0
    return v3

    .line 632
    :catch_0
    move-exception v0

    .line 633
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 634
    const/4 v3, -0x1

    goto :goto_0
.end method

.method public static UicSetTextInputProperty_TEXT_ALIGNMENT_HORIZONTAL(II)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "align"    # I

    .prologue
    .line 660
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_TEXT_ALIGNMENT_HORIZONTAL(II)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_TEXT_ALIGNMENT_VERTICAL(II)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "align"    # I

    .prologue
    .line 666
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_TEXT_ALIGNMENT_VERTICAL(II)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_TEXT_COLOR(II)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "color"    # I

    .prologue
    .line 675
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_TEXT_COLOR(II)I

    move-result v0

    return v0
.end method

.method public static UicSetTextInputProperty_TEXT_SIZE(II)I
    .locals 1
    .param p0, "handle"    # I
    .param p1, "size"    # I

    .prologue
    .line 702
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v0, p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->UicSetTextInputProperty_TEXT_SIZE(II)I

    move-result v0

    return v0
.end method

.method public static UninitializeDownloadView()V
    .locals 2

    .prologue
    .line 487
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperRenderer;->setPaused(Z)V

    .line 488
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$5;

    invoke-direct {v1}, Lcom/com2us/wrapper/WrapperJinterface$5;-><init>()V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 495
    return-void
.end method

.method public static UnsetTimer(I)V
    .locals 1
    .param p0, "timerID"    # I

    .prologue
    .line 532
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperRenderer;->UnsetTimer(I)V

    .line 533
    return-void
.end method

.method public static UpdateCurTime()V
    .locals 1

    .prologue
    .line 1532
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperRenderer;->UpdateCurTime()V

    .line 1533
    return-void
.end method

.method static synthetic access$0()I
    .locals 1

    .prologue
    .line 96
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    return v0
.end method

.method static synthetic access$1()I
    .locals 1

    .prologue
    .line 97
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_HEIGHT:I

    return v0
.end method

.method static synthetic access$2()Lcom/com2us/wrapper/WrapperActivity;
    .locals 1

    .prologue
    .line 126
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    return-object v0
.end method

.method static synthetic access$3()Lcom/com2us/wrapper/WrapperEventHandler;
    .locals 1

    .prologue
    .line 128
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    return-object v0
.end method

.method static synthetic access$4()V
    .locals 0

    .prologue
    .line 58
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->nativeDownloadProcess()V

    return-void
.end method

.method static synthetic access$5(I[BI)V
    .locals 0

    .prologue
    .line 52
    invoke-static {p0, p1, p2}, Lcom/com2us/wrapper/WrapperJinterface;->nativeDefaultUserInput(I[BI)V

    return-void
.end method

.method static synthetic access$6(III)V
    .locals 0

    .prologue
    .line 55
    invoke-static {p0, p1, p2}, Lcom/com2us/wrapper/WrapperJinterface;->nativeUserInput(III)V

    return-void
.end method

.method static synthetic access$7(Landroid/app/AlertDialog;)V
    .locals 0

    .prologue
    .line 112
    sput-object p0, Lcom/com2us/wrapper/WrapperJinterface;->mResultDialog:Landroid/app/AlertDialog;

    return-void
.end method

.method static synthetic access$8()Landroid/app/AlertDialog;
    .locals 1

    .prologue
    .line 112
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->mResultDialog:Landroid/app/AlertDialog;

    return-object v0
.end method

.method public static native clickAdWidget(I)V
.end method

.method public static confirmQueueEvent()V
    .locals 1

    .prologue
    .line 1818
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperRenderer;->confirmQueueEvent()V

    .line 1819
    return-void
.end method

.method public static getInstance()Lcom/com2us/wrapper/WrapperJinterface;
    .locals 1

    .prologue
    .line 139
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->jinterface:Lcom/com2us/wrapper/WrapperJinterface;

    return-object v0
.end method

.method public static getMacAddress()Ljava/lang/String;
    .locals 1

    .prologue
    .line 965
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddress:Ljava/lang/String;

    return-object v0
.end method

.method public static getMacAddressEx()Ljava/lang/String;
    .locals 1

    .prologue
    .line 969
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddressEx:Ljava/lang/String;

    return-object v0
.end method

.method public static getTextViewAdditionalLine()I
    .locals 1

    .prologue
    .line 1497
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->textViewAdditionalLine:I

    return v0
.end method

.method public static getTextViewHeight()I
    .locals 1

    .prologue
    .line 1520
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_HEIGHT:I

    return v0
.end method

.method public static getTextViewWidth()I
    .locals 1

    .prologue
    .line 1516
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    return v0
.end method

.method public static hlpNoticeModuleBannerState()Z
    .locals 1

    .prologue
    .line 1809
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->bannerState()Z

    move-result v0

    return v0
.end method

.method public static hlpNoticeModuleDestroy()V
    .locals 1

    .prologue
    .line 1779
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->destroyNotice()V

    .line 1780
    return-void
.end method

.method public static hlpNoticeModuleGetReward()I
    .locals 1

    .prologue
    .line 1813
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->getReward()I

    move-result v0

    return v0
.end method

.method public static hlpNoticeModuleHide()V
    .locals 1

    .prologue
    .line 1775
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->hideNotice()V

    .line 1776
    return-void
.end method

.method public static hlpNoticeModuleInitialize(III)V
    .locals 1
    .param p0, "orientation"    # I
    .param p1, "positon"    # I
    .param p2, "offsetVal"    # I

    .prologue
    .line 1759
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    .line 1760
    invoke-virtual {v0, p0, p1, p2}, Lcom/com2us/wrapper/module/Notice;->initializeNotice(III)V

    .line 1761
    return-void
.end method

.method public static hlpNoticeModuleInitializeEx(IIIIII)V
    .locals 7
    .param p0, "orientation"    # I
    .param p1, "positon"    # I
    .param p2, "offsetVal"    # I
    .param p3, "bannerOrientation"    # I
    .param p4, "bannerWidth"    # I
    .param p5, "bannerHeight"    # I

    .prologue
    .line 1766
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/com2us/wrapper/module/Notice;->initializeNoticeEx(IIIIII)V

    .line 1768
    return-void
.end method

.method public static hlpNoticeModuleReset()V
    .locals 1

    .prologue
    .line 1797
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->reset()V

    .line 1798
    return-void
.end method

.method public static hlpNoticeModuleResume()V
    .locals 1

    .prologue
    .line 1805
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->resume()V

    .line 1806
    return-void
.end method

.method public static hlpNoticeModuleRotate(III)V
    .locals 1
    .param p0, "theOrientation"    # I
    .param p1, "bannerWidth"    # I
    .param p2, "bannerHeight"    # I

    .prologue
    .line 1784
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0, p0, p1, p2}, Lcom/com2us/wrapper/module/Notice;->setLotate(III)V

    .line 1786
    return-void
.end method

.method public static hlpNoticeModuleShow()V
    .locals 1

    .prologue
    .line 1771
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->showNotice()V

    .line 1772
    return-void
.end method

.method public static hlpNoticeModuleSuspend()V
    .locals 1

    .prologue
    .line 1801
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->suspend()V

    .line 1802
    return-void
.end method

.method public static hlpNoticeModuleUseTestServer()V
    .locals 1

    .prologue
    .line 1789
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->useTestServer()V

    .line 1790
    return-void
.end method

.method public static hlpNoticeModuleUseTestServerEx(Ljava/lang/String;)V
    .locals 1
    .param p0, "strAppID"    # Ljava/lang/String;

    .prologue
    .line 1793
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/module/Notice;->useTestServerEx(Ljava/lang/String;)V

    .line 1794
    return-void
.end method

.method private static initTexture()V
    .locals 3

    .prologue
    .line 1114
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    sget v1, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_HEIGHT:I

    .line 1115
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 1114
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->bitmap:Landroid/graphics/Bitmap;

    .line 1116
    new-instance v0, Landroid/graphics/Canvas;

    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->bitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    .line 1117
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->canvas:Landroid/graphics/Canvas;

    const/16 v1, 0xa0

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setDensity(I)V

    .line 1118
    return-void
.end method

.method private initializeCommonData(II)V
    .locals 15
    .param p1, "tryCount"    # I
    .param p2, "tryDelay"    # I

    .prologue
    .line 169
    new-instance v2, Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "/data/data/"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 170
    sget-object v14, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v14}, Lcom/com2us/wrapper/WrapperActivity;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 171
    const-string v14, "CommonData.dat"

    invoke-virtual {v14}, Ljava/lang/String;->hashCode()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 169
    invoke-direct {v2, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 173
    .local v2, "commonDataFile":Ljava/io/File;
    invoke-direct {p0, v2}, Lcom/com2us/wrapper/WrapperJinterface;->loadCommonData(Ljava/io/File;)Ljava/util/Properties;

    move-result-object v8

    .line 174
    .local v8, "loadedCommonProperties":Ljava/util/Properties;
    const-string v13, "Non-Modified-MacAddress"

    invoke-virtual {v8, v13}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sput-object v13, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddress:Ljava/lang/String;

    .line 175
    const-string v13, "MacAddress"

    invoke-virtual {v8, v13}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sput-object v13, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddressEx:Ljava/lang/String;

    .line 177
    sget-object v13, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddressEx:Ljava/lang/String;

    if-eqz v13, :cond_6

    sget-object v13, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddress:Ljava/lang/String;

    if-eqz v13, :cond_6

    .line 179
    const/4 v7, 0x1

    .line 180
    .local v7, "isValid":Z
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    sget-object v13, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddressEx:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-lt v6, v13, :cond_1

    .line 191
    :goto_1
    if-eqz v7, :cond_6

    sget-object v13, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddressEx:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    const/16 v14, 0x11

    if-ne v13, v14, :cond_6

    .line 255
    .end local v6    # "i":I
    .end local v7    # "isValid":Z
    :cond_0
    :goto_2
    return-void

    .line 181
    .restart local v6    # "i":I
    .restart local v7    # "isValid":Z
    :cond_1
    sget-object v13, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddressEx:Ljava/lang/String;

    invoke-virtual {v13, v6}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 182
    .local v3, "currentChar":C
    add-int/lit8 v13, v6, 0x1

    rem-int/lit8 v13, v13, 0x3

    if-nez v13, :cond_2

    const/16 v13, 0x3a

    if-eq v3, v13, :cond_5

    .line 183
    :cond_2
    const/16 v13, 0x30

    if-lt v3, v13, :cond_3

    const/16 v13, 0x39

    if-le v3, v13, :cond_5

    .line 184
    :cond_3
    const/16 v13, 0x61

    if-lt v3, v13, :cond_4

    const/16 v13, 0x66

    if-le v3, v13, :cond_5

    .line 186
    :cond_4
    const/4 v7, 0x0

    .line 187
    goto :goto_1

    .line 180
    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 196
    .end local v3    # "currentChar":C
    .end local v6    # "i":I
    .end local v7    # "isValid":Z
    :cond_6
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v13

    if-eqz v13, :cond_7

    .line 198
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 202
    :cond_7
    sget-object v13, Lcom/com2us/wrapper/WrapperJinterface;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v13}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v13

    invoke-virtual {v13}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v9

    .line 204
    .local v9, "macAddress":Ljava/lang/String;
    if-nez v9, :cond_9

    .line 205
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetActiveWifi()C

    move-result v13

    const/4 v14, 0x1

    if-ne v13, v14, :cond_a

    const/4 v4, 0x1

    .line 206
    .local v4, "currentState":Z
    :goto_3
    sget-object v13, Lcom/com2us/wrapper/WrapperJinterface;->wifiManager:Landroid/net/wifi/WifiManager;

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 208
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_4
    move/from16 v0, p1

    if-lt v6, v0, :cond_b

    .line 221
    :cond_8
    sget-object v13, Lcom/com2us/wrapper/WrapperJinterface;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v13, v4}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 224
    .end local v4    # "currentState":Z
    .end local v6    # "i":I
    :cond_9
    if-eqz v9, :cond_0

    .line 226
    move-object v12, v9

    .line 227
    .local v12, "tempOriginal":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    .line 228
    .local v11, "temp":Ljava/lang/String;
    const-string v9, ""

    .line 229
    const/4 v1, 0x0

    .line 231
    .local v1, "cnt":I
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_5
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    if-lt v6, v13, :cond_c

    .line 244
    new-instance v10, Ljava/util/Properties;

    invoke-direct {v10}, Ljava/util/Properties;-><init>()V

    .line 245
    .local v10, "saveCommonProperties":Ljava/util/Properties;
    const-string v13, "Non-Modified-MacAddress"

    invoke-virtual {v10, v13, v12}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 246
    const-string v13, "MacAddress"

    invoke-virtual {v10, v13, v9}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 250
    invoke-direct {p0, v10, v2}, Lcom/com2us/wrapper/WrapperJinterface;->saveCommonData(Ljava/util/Properties;Ljava/io/File;)Z

    move-result v13

    if-eqz v13, :cond_0

    .line 251
    sput-object v9, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddressEx:Ljava/lang/String;

    .line 252
    sput-object v12, Lcom/com2us/wrapper/WrapperJinterface;->mMacAddress:Ljava/lang/String;

    goto :goto_2

    .line 205
    .end local v1    # "cnt":I
    .end local v6    # "i":I
    .end local v10    # "saveCommonProperties":Ljava/util/Properties;
    .end local v11    # "temp":Ljava/lang/String;
    .end local v12    # "tempOriginal":Ljava/lang/String;
    :cond_a
    const/4 v4, 0x0

    goto :goto_3

    .line 210
    .restart local v4    # "currentState":Z
    .restart local v6    # "i":I
    :cond_b
    move/from16 v0, p2

    int-to-long v13, v0

    :try_start_0
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 215
    :goto_6
    sget-object v13, Lcom/com2us/wrapper/WrapperJinterface;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v13}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v13

    invoke-virtual {v13}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v9

    .line 216
    if-nez v9, :cond_8

    .line 208
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 211
    :catch_0
    move-exception v5

    .line 212
    .local v5, "e":Ljava/lang/Exception;
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_6

    .line 232
    .end local v4    # "currentState":Z
    .end local v5    # "e":Ljava/lang/Exception;
    .restart local v1    # "cnt":I
    .restart local v11    # "temp":Ljava/lang/String;
    .restart local v12    # "tempOriginal":Ljava/lang/String;
    :cond_c
    invoke-virtual {v11, v6}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 233
    .restart local v3    # "currentChar":C
    const/16 v13, 0x30

    if-lt v3, v13, :cond_d

    const/16 v13, 0x39

    if-le v3, v13, :cond_e

    .line 234
    :cond_d
    const/16 v13, 0x61

    if-lt v3, v13, :cond_f

    const/16 v13, 0x66

    if-gt v3, v13, :cond_f

    .line 235
    :cond_e
    add-int/lit8 v1, v1, 0x1

    .line 236
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 237
    rem-int/lit8 v13, v1, 0x2

    if-nez v13, :cond_f

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    add-int/lit8 v13, v13, -0x1

    if-ge v6, v13, :cond_f

    .line 238
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v14, ":"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 231
    :cond_f
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_5
.end method

.method public static isExitAppIfCracked()Z
    .locals 1

    .prologue
    .line 1753
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-boolean v0, v0, Lcom/com2us/wrapper/WrapperActivity;->isExitAppIfCracked:Z

    return v0
.end method

.method public static isLatin(Ljava/lang/Character;)Z
    .locals 4
    .param p0, "c"    # Ljava/lang/Character;

    .prologue
    const/4 v1, 0x0

    .line 1121
    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    move-result v0

    .line 1122
    .local v0, "code":I
    const/16 v2, 0x2d

    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    move-result v3

    if-ne v2, v3, :cond_1

    .line 1129
    :cond_0
    :goto_0
    return v1

    .line 1124
    :cond_1
    if-ltz v0, :cond_2

    const/16 v2, 0x24f

    if-le v0, v2, :cond_5

    :cond_2
    const/16 v2, 0x1e00

    if-gt v2, v0, :cond_3

    .line 1125
    const/16 v2, 0x1eff

    if-le v0, v2, :cond_5

    :cond_3
    const/16 v2, 0x2c60

    if-gt v2, v0, :cond_4

    const/16 v2, 0x2c7f

    if-le v0, v2, :cond_5

    .line 1126
    :cond_4
    const v2, 0xa720

    if-gt v2, v0, :cond_0

    const v2, 0xa7ff

    if-gt v0, v2, :cond_0

    .line 1127
    :cond_5
    const/4 v1, 0x1

    goto :goto_0
.end method

.method public static isUsableNetwork()Z
    .locals 2

    .prologue
    .line 1703
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->connectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 1705
    .local v0, "networkInfo":Landroid/net/NetworkInfo;
    if-nez v0, :cond_0

    .line 1706
    const/4 v1, 0x0

    .line 1708
    :goto_0
    return v1

    :cond_0
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    goto :goto_0
.end method

.method private loadCommonData(Ljava/io/File;)Ljava/util/Properties;
    .locals 13
    .param p1, "file"    # Ljava/io/File;

    .prologue
    .line 258
    new-instance v8, Ljava/util/Properties;

    invoke-direct {v8}, Ljava/util/Properties;-><init>()V

    .line 260
    .local v8, "properties":Ljava/util/Properties;
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 261
    const/4 v6, 0x0

    .line 264
    .local v6, "fis":Ljava/io/FileInputStream;
    const/16 v9, 0x8

    :try_start_0
    new-array v2, v9, [B

    .line 265
    .local v2, "crc32":[B
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v9

    long-to-int v9, v9

    add-int/lit8 v9, v9, -0x8

    new-array v5, v9, [B

    .line 267
    .local v5, "encryptedData":[B
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 268
    .end local v6    # "fis":Ljava/io/FileInputStream;
    .local v7, "fis":Ljava/io/FileInputStream;
    const/4 v9, 0x0

    const/16 v10, 0x8

    :try_start_1
    invoke-virtual {v7, v2, v9, v10}, Ljava/io/FileInputStream;->read([BII)I

    .line 269
    invoke-virtual {v7, v5}, Ljava/io/FileInputStream;->read([B)I

    .line 273
    sget-object v9, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v9}, Lcom/com2us/wrapper/WrapperActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    const-string v10, "android_id"

    .line 272
    invoke-static {v9, v10}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 274
    .local v0, "androidId":Ljava/lang/String;
    if-eqz v0, :cond_2

    .line 276
    :goto_0
    const-string v9, "AES"

    invoke-static {v9, v0, v5}, Lcom/com2us/wrapper/WrapperUtility;->decrypt(Ljava/lang/String;Ljava/lang/String;[B)[B

    move-result-object v3

    .line 278
    .local v3, "decryptedData":[B
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 280
    .local v1, "bytebuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v9

    .line 281
    invoke-static {v3}, Lcom/com2us/wrapper/WrapperUtility;->generateCRC32([B)J

    move-result-wide v11

    .line 280
    cmp-long v9, v9, v11

    if-nez v9, :cond_0

    .line 282
    new-instance v9, Ljava/io/ByteArrayInputStream;

    invoke-direct {v9, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v8, v9}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 291
    :cond_0
    :try_start_2
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    .line 299
    .end local v0    # "androidId":Ljava/lang/String;
    .end local v1    # "bytebuffer":Ljava/nio/ByteBuffer;
    .end local v2    # "crc32":[B
    .end local v3    # "decryptedData":[B
    .end local v5    # "encryptedData":[B
    .end local v7    # "fis":Ljava/io/FileInputStream;
    :cond_1
    :goto_1
    return-object v8

    .line 274
    .restart local v0    # "androidId":Ljava/lang/String;
    .restart local v2    # "crc32":[B
    .restart local v5    # "encryptedData":[B
    .restart local v7    # "fis":Ljava/io/FileInputStream;
    :cond_2
    :try_start_3
    const-string v0, "CommonData.dat"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    .line 284
    .end local v0    # "androidId":Ljava/lang/String;
    .end local v2    # "crc32":[B
    .end local v5    # "encryptedData":[B
    .end local v7    # "fis":Ljava/io/FileInputStream;
    .restart local v6    # "fis":Ljava/io/FileInputStream;
    :catch_0
    move-exception v4

    .line 285
    .local v4, "e":Ljava/lang/Exception;
    :goto_2
    :try_start_4
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    .line 287
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 291
    :try_start_5
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_1

    .line 292
    :catch_1
    move-exception v4

    .line 293
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 289
    .end local v4    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v9

    .line 291
    :goto_3
    :try_start_6
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    .line 295
    :goto_4
    throw v9

    .line 292
    :catch_2
    move-exception v4

    .line 293
    .restart local v4    # "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_4

    .line 292
    .end local v4    # "e":Ljava/lang/Exception;
    .end local v6    # "fis":Ljava/io/FileInputStream;
    .restart local v0    # "androidId":Ljava/lang/String;
    .restart local v1    # "bytebuffer":Ljava/nio/ByteBuffer;
    .restart local v2    # "crc32":[B
    .restart local v3    # "decryptedData":[B
    .restart local v5    # "encryptedData":[B
    .restart local v7    # "fis":Ljava/io/FileInputStream;
    :catch_3
    move-exception v4

    .line 293
    .restart local v4    # "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 289
    .end local v0    # "androidId":Ljava/lang/String;
    .end local v1    # "bytebuffer":Ljava/nio/ByteBuffer;
    .end local v3    # "decryptedData":[B
    .end local v4    # "e":Ljava/lang/Exception;
    :catchall_1
    move-exception v9

    move-object v6, v7

    .end local v7    # "fis":Ljava/io/FileInputStream;
    .restart local v6    # "fis":Ljava/io/FileInputStream;
    goto :goto_3

    .line 284
    .end local v6    # "fis":Ljava/io/FileInputStream;
    .restart local v7    # "fis":Ljava/io/FileInputStream;
    :catch_4
    move-exception v4

    move-object v6, v7

    .end local v7    # "fis":Ljava/io/FileInputStream;
    .restart local v6    # "fis":Ljava/io/FileInputStream;
    goto :goto_2
.end method

.method private static native nativeBillCB(II)V
.end method

.method private static native nativeDefaultUserInput(I[BI)V
.end method

.method private static native nativeDownloadProcess()V
.end method

.method private static native nativeForceStopDownload()V
.end method

.method private static native nativeUserInput(III)V
.end method

.method public static native resultPostNotice(I)V
.end method

.method private saveCommonData(Ljava/util/Properties;Ljava/io/File;)Z
    .locals 10
    .param p1, "properties"    # Ljava/util/Properties;
    .param p2, "file"    # Ljava/io/File;

    .prologue
    .line 303
    const/4 v6, 0x0

    .line 306
    .local v6, "fos":Ljava/io/FileOutputStream;
    :try_start_0
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 307
    .local v3, "data":Ljava/io/ByteArrayOutputStream;
    const/4 v8, 0x0

    invoke-virtual {p1, v3, v8}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 310
    const/16 v8, 0x8

    new-array v2, v8, [B

    .line 311
    .local v2, "crc32":[B
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 313
    .local v1, "bytebuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v8

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperUtility;->generateCRC32([B)J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 315
    sget-object v8, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v8}, Lcom/com2us/wrapper/WrapperActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    .line 316
    const-string v9, "android_id"

    .line 315
    invoke-static {v8, v9}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 317
    .local v0, "androidId":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 319
    :goto_0
    const-string v8, "AES"

    .line 320
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v9

    .line 319
    invoke-static {v8, v0, v9}, Lcom/com2us/wrapper/WrapperUtility;->encrypt(Ljava/lang/String;Ljava/lang/String;[B)[B

    move-result-object v5

    .line 323
    .local v5, "encryptData":[B
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 324
    .end local v6    # "fos":Ljava/io/FileOutputStream;
    .local v7, "fos":Ljava/io/FileOutputStream;
    :try_start_1
    invoke-virtual {v7, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 325
    invoke-virtual {v7, v5}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 332
    :try_start_2
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 327
    :goto_1
    const/4 v8, 0x1

    move-object v6, v7

    .line 338
    .end local v0    # "androidId":Ljava/lang/String;
    .end local v1    # "bytebuffer":Ljava/nio/ByteBuffer;
    .end local v2    # "crc32":[B
    .end local v3    # "data":Ljava/io/ByteArrayOutputStream;
    .end local v5    # "encryptData":[B
    .end local v7    # "fos":Ljava/io/FileOutputStream;
    .restart local v6    # "fos":Ljava/io/FileOutputStream;
    :goto_2
    return v8

    .line 317
    .restart local v0    # "androidId":Ljava/lang/String;
    .restart local v1    # "bytebuffer":Ljava/nio/ByteBuffer;
    .restart local v2    # "crc32":[B
    .restart local v3    # "data":Ljava/io/ByteArrayOutputStream;
    :cond_0
    :try_start_3
    const-string v0, "CommonData.dat"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 333
    .end local v6    # "fos":Ljava/io/FileOutputStream;
    .restart local v5    # "encryptData":[B
    .restart local v7    # "fos":Ljava/io/FileOutputStream;
    :catch_0
    move-exception v4

    .line 334
    .local v4, "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 328
    .end local v0    # "androidId":Ljava/lang/String;
    .end local v1    # "bytebuffer":Ljava/nio/ByteBuffer;
    .end local v2    # "crc32":[B
    .end local v3    # "data":Ljava/io/ByteArrayOutputStream;
    .end local v4    # "e":Ljava/lang/Exception;
    .end local v5    # "encryptData":[B
    .end local v7    # "fos":Ljava/io/FileOutputStream;
    .restart local v6    # "fos":Ljava/io/FileOutputStream;
    :catch_1
    move-exception v4

    .line 329
    .restart local v4    # "e":Ljava/lang/Exception;
    :goto_3
    :try_start_4
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 332
    :try_start_5
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    .line 338
    :goto_4
    const/4 v8, 0x0

    goto :goto_2

    .line 333
    :catch_2
    move-exception v4

    .line 334
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_4

    .line 330
    .end local v4    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v8

    .line 332
    :goto_5
    :try_start_6
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    .line 336
    :goto_6
    throw v8

    .line 333
    :catch_3
    move-exception v4

    .line 334
    .restart local v4    # "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_6

    .line 330
    .end local v4    # "e":Ljava/lang/Exception;
    .end local v6    # "fos":Ljava/io/FileOutputStream;
    .restart local v0    # "androidId":Ljava/lang/String;
    .restart local v1    # "bytebuffer":Ljava/nio/ByteBuffer;
    .restart local v2    # "crc32":[B
    .restart local v3    # "data":Ljava/io/ByteArrayOutputStream;
    .restart local v5    # "encryptData":[B
    .restart local v7    # "fos":Ljava/io/FileOutputStream;
    :catchall_1
    move-exception v8

    move-object v6, v7

    .end local v7    # "fos":Ljava/io/FileOutputStream;
    .restart local v6    # "fos":Ljava/io/FileOutputStream;
    goto :goto_5

    .line 328
    .end local v6    # "fos":Ljava/io/FileOutputStream;
    .restart local v7    # "fos":Ljava/io/FileOutputStream;
    :catch_4
    move-exception v4

    move-object v6, v7

    .end local v7    # "fos":Ljava/io/FileOutputStream;
    .restart local v6    # "fos":Ljava/io/FileOutputStream;
    goto :goto_3
.end method

.method public static showInputControls()V
    .locals 2

    .prologue
    .line 812
    sget-boolean v0, Lcom/com2us/wrapper/WrapperJinterface;->IsShowInputControls:Z

    if-eqz v0, :cond_1

    .line 813
    sget-boolean v0, Lcom/com2us/wrapper/WrapperJinterface;->oldIsShowInputControls:Z

    if-nez v0, :cond_0

    .line 814
    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/wrapper/WrapperJinterface;->oldIsShowInputControls:Z

    .line 815
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$8;

    invoke-direct {v1}, Lcom/com2us/wrapper/WrapperJinterface$8;-><init>()V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 831
    :cond_0
    :goto_0
    return-void

    .line 822
    :cond_1
    sget-boolean v0, Lcom/com2us/wrapper/WrapperJinterface;->oldIsShowInputControls:Z

    if-eqz v0, :cond_0

    .line 823
    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/wrapper/WrapperJinterface;->oldIsShowInputControls:Z

    .line 824
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$9;

    invoke-direct {v1}, Lcom/com2us/wrapper/WrapperJinterface$9;-><init>()V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static vibrate(J)V
    .locals 1
    .param p0, "seconds"    # J

    .prologue
    .line 1548
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->vibrator:Landroid/os/Vibrator;

    invoke-virtual {v0, p0, p1}, Landroid/os/Vibrator;->vibrate(J)V

    .line 1549
    return-void
.end method


# virtual methods
.method public callNativeDefaultUserInput()V
    .locals 2

    .prologue
    .line 834
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$10;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/WrapperJinterface$10;-><init>(Lcom/com2us/wrapper/WrapperJinterface;)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    .line 848
    return-void
.end method

.method public callNativeDownloadProcess()V
    .locals 2

    .prologue
    .line 498
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$6;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/WrapperJinterface$6;-><init>(Lcom/com2us/wrapper/WrapperJinterface;)V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 504
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$7;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/WrapperJinterface$7;-><init>(Lcom/com2us/wrapper/WrapperJinterface;)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    .line 510
    return-void
.end method

.method public callNativeForceStopDownload()V
    .locals 0

    .prologue
    .line 513
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->UpdateCurTime()V

    .line 514
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->nativeForceStopDownload()V

    .line 515
    return-void
.end method

.method public callNativeUserInput(III)V
    .locals 2
    .param p1, "cb"    # I
    .param p2, "handle"    # I
    .param p3, "message"    # I

    .prologue
    .line 858
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$11;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/com2us/wrapper/WrapperJinterface$11;-><init>(Lcom/com2us/wrapper/WrapperJinterface;III)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    .line 864
    return-void
.end method

.method public getPixel()[I
    .locals 1

    .prologue
    .line 443
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->pixel:[I

    return-object v0
.end method

.method public initTextView(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 366
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v1, Lcom/com2us/wrapper/WrapperJinterface$1;

    invoke-direct {v1, p0, p1}, Lcom/com2us/wrapper/WrapperJinterface$1;-><init>(Lcom/com2us/wrapper/WrapperJinterface;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 375
    return-void
.end method

.method public initialize()V
    .locals 10

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 379
    const/16 v3, 0xf7

    new-array v0, v3, [Ljava/lang/String;

    const-string v3, "AD"

    aput-object v3, v0, v5

    const-string v3, "AE"

    aput-object v3, v0, v6

    const-string v3, "AF"

    aput-object v3, v0, v7

    const-string v3, "AG"

    aput-object v3, v0, v8

    const-string v3, "AI"

    aput-object v3, v0, v9

    const/4 v3, 0x5

    const-string v4, "AL"

    aput-object v4, v0, v3

    const/4 v3, 0x6

    const-string v4, "AM"

    aput-object v4, v0, v3

    const/4 v3, 0x7

    const-string v4, "AN"

    aput-object v4, v0, v3

    const/16 v3, 0x8

    const-string v4, "AO"

    aput-object v4, v0, v3

    const/16 v3, 0x9

    const-string v4, "AQ"

    aput-object v4, v0, v3

    const/16 v3, 0xa

    const-string v4, "AR"

    aput-object v4, v0, v3

    const/16 v3, 0xb

    .line 380
    const-string v4, "AS"

    aput-object v4, v0, v3

    const/16 v3, 0xc

    const-string v4, "AT"

    aput-object v4, v0, v3

    const/16 v3, 0xd

    const-string v4, "AU"

    aput-object v4, v0, v3

    const/16 v3, 0xe

    const-string v4, "AW"

    aput-object v4, v0, v3

    const/16 v3, 0xf

    const-string v4, "AX"

    aput-object v4, v0, v3

    const/16 v3, 0x10

    const-string v4, "AZ"

    aput-object v4, v0, v3

    const/16 v3, 0x11

    const-string v4, "BA"

    aput-object v4, v0, v3

    const/16 v3, 0x12

    const-string v4, "BB"

    aput-object v4, v0, v3

    const/16 v3, 0x13

    const-string v4, "BD"

    aput-object v4, v0, v3

    const/16 v3, 0x14

    const-string v4, "BE"

    aput-object v4, v0, v3

    const/16 v3, 0x15

    .line 381
    const-string v4, "BF"

    aput-object v4, v0, v3

    const/16 v3, 0x16

    const-string v4, "BG"

    aput-object v4, v0, v3

    const/16 v3, 0x17

    const-string v4, "BH"

    aput-object v4, v0, v3

    const/16 v3, 0x18

    const-string v4, "BI"

    aput-object v4, v0, v3

    const/16 v3, 0x19

    const-string v4, "BJ"

    aput-object v4, v0, v3

    const/16 v3, 0x1a

    const-string v4, "BL"

    aput-object v4, v0, v3

    const/16 v3, 0x1b

    const-string v4, "BM"

    aput-object v4, v0, v3

    const/16 v3, 0x1c

    const-string v4, "BN"

    aput-object v4, v0, v3

    const/16 v3, 0x1d

    const-string v4, "BO"

    aput-object v4, v0, v3

    const/16 v3, 0x1e

    const-string v4, "BR"

    aput-object v4, v0, v3

    const/16 v3, 0x1f

    .line 382
    const-string v4, "BS"

    aput-object v4, v0, v3

    const/16 v3, 0x20

    const-string v4, "BT"

    aput-object v4, v0, v3

    const/16 v3, 0x21

    const-string v4, "BV"

    aput-object v4, v0, v3

    const/16 v3, 0x22

    const-string v4, "BW"

    aput-object v4, v0, v3

    const/16 v3, 0x23

    const-string v4, "BY"

    aput-object v4, v0, v3

    const/16 v3, 0x24

    const-string v4, "BZ"

    aput-object v4, v0, v3

    const/16 v3, 0x25

    const-string v4, "CA"

    aput-object v4, v0, v3

    const/16 v3, 0x26

    const-string v4, "CC"

    aput-object v4, v0, v3

    const/16 v3, 0x27

    const-string v4, "CD"

    aput-object v4, v0, v3

    const/16 v3, 0x28

    const-string v4, "CF"

    aput-object v4, v0, v3

    const/16 v3, 0x29

    .line 383
    const-string v4, "CG"

    aput-object v4, v0, v3

    const/16 v3, 0x2a

    const-string v4, "CH"

    aput-object v4, v0, v3

    const/16 v3, 0x2b

    const-string v4, "CI"

    aput-object v4, v0, v3

    const/16 v3, 0x2c

    const-string v4, "CK"

    aput-object v4, v0, v3

    const/16 v3, 0x2d

    const-string v4, "CL"

    aput-object v4, v0, v3

    const/16 v3, 0x2e

    const-string v4, "CM"

    aput-object v4, v0, v3

    const/16 v3, 0x2f

    const-string v4, "CN"

    aput-object v4, v0, v3

    const/16 v3, 0x30

    const-string v4, "CO"

    aput-object v4, v0, v3

    const/16 v3, 0x31

    const-string v4, "CR"

    aput-object v4, v0, v3

    const/16 v3, 0x32

    const-string v4, "CU"

    aput-object v4, v0, v3

    const/16 v3, 0x33

    .line 384
    const-string v4, "CV"

    aput-object v4, v0, v3

    const/16 v3, 0x34

    const-string v4, "CX"

    aput-object v4, v0, v3

    const/16 v3, 0x35

    const-string v4, "CY"

    aput-object v4, v0, v3

    const/16 v3, 0x36

    const-string v4, "CZ"

    aput-object v4, v0, v3

    const/16 v3, 0x37

    const-string v4, "DE"

    aput-object v4, v0, v3

    const/16 v3, 0x38

    const-string v4, "DJ"

    aput-object v4, v0, v3

    const/16 v3, 0x39

    const-string v4, "DK"

    aput-object v4, v0, v3

    const/16 v3, 0x3a

    const-string v4, "DM"

    aput-object v4, v0, v3

    const/16 v3, 0x3b

    const-string v4, "DO"

    aput-object v4, v0, v3

    const/16 v3, 0x3c

    const-string v4, "DZ"

    aput-object v4, v0, v3

    const/16 v3, 0x3d

    .line 385
    const-string v4, "EC"

    aput-object v4, v0, v3

    const/16 v3, 0x3e

    const-string v4, "EE"

    aput-object v4, v0, v3

    const/16 v3, 0x3f

    const-string v4, "EG"

    aput-object v4, v0, v3

    const/16 v3, 0x40

    const-string v4, "EH"

    aput-object v4, v0, v3

    const/16 v3, 0x41

    const-string v4, "ER"

    aput-object v4, v0, v3

    const/16 v3, 0x42

    const-string v4, "ES"

    aput-object v4, v0, v3

    const/16 v3, 0x43

    const-string v4, "ET"

    aput-object v4, v0, v3

    const/16 v3, 0x44

    const-string v4, "FI"

    aput-object v4, v0, v3

    const/16 v3, 0x45

    const-string v4, "FJ"

    aput-object v4, v0, v3

    const/16 v3, 0x46

    const-string v4, "FK"

    aput-object v4, v0, v3

    const/16 v3, 0x47

    .line 386
    const-string v4, "FM"

    aput-object v4, v0, v3

    const/16 v3, 0x48

    const-string v4, "FO"

    aput-object v4, v0, v3

    const/16 v3, 0x49

    const-string v4, "FR"

    aput-object v4, v0, v3

    const/16 v3, 0x4a

    const-string v4, "GA"

    aput-object v4, v0, v3

    const/16 v3, 0x4b

    const-string v4, "GB"

    aput-object v4, v0, v3

    const/16 v3, 0x4c

    const-string v4, "GD"

    aput-object v4, v0, v3

    const/16 v3, 0x4d

    const-string v4, "GE"

    aput-object v4, v0, v3

    const/16 v3, 0x4e

    const-string v4, "GF"

    aput-object v4, v0, v3

    const/16 v3, 0x4f

    const-string v4, "GG"

    aput-object v4, v0, v3

    const/16 v3, 0x50

    const-string v4, "GH"

    aput-object v4, v0, v3

    const/16 v3, 0x51

    .line 387
    const-string v4, "GI"

    aput-object v4, v0, v3

    const/16 v3, 0x52

    const-string v4, "GL"

    aput-object v4, v0, v3

    const/16 v3, 0x53

    const-string v4, "GM"

    aput-object v4, v0, v3

    const/16 v3, 0x54

    const-string v4, "GN"

    aput-object v4, v0, v3

    const/16 v3, 0x55

    const-string v4, "GP"

    aput-object v4, v0, v3

    const/16 v3, 0x56

    const-string v4, "GQ"

    aput-object v4, v0, v3

    const/16 v3, 0x57

    const-string v4, "GR"

    aput-object v4, v0, v3

    const/16 v3, 0x58

    const-string v4, "GS"

    aput-object v4, v0, v3

    const/16 v3, 0x59

    const-string v4, "GT"

    aput-object v4, v0, v3

    const/16 v3, 0x5a

    const-string v4, "GU"

    aput-object v4, v0, v3

    const/16 v3, 0x5b

    .line 388
    const-string v4, "GW"

    aput-object v4, v0, v3

    const/16 v3, 0x5c

    const-string v4, "GY"

    aput-object v4, v0, v3

    const/16 v3, 0x5d

    const-string v4, "HK"

    aput-object v4, v0, v3

    const/16 v3, 0x5e

    const-string v4, "HM"

    aput-object v4, v0, v3

    const/16 v3, 0x5f

    const-string v4, "HN"

    aput-object v4, v0, v3

    const/16 v3, 0x60

    const-string v4, "HR"

    aput-object v4, v0, v3

    const/16 v3, 0x61

    const-string v4, "HT"

    aput-object v4, v0, v3

    const/16 v3, 0x62

    const-string v4, "HU"

    aput-object v4, v0, v3

    const/16 v3, 0x63

    const-string v4, "ID"

    aput-object v4, v0, v3

    const/16 v3, 0x64

    const-string v4, "IE"

    aput-object v4, v0, v3

    const/16 v3, 0x65

    .line 389
    const-string v4, "IL"

    aput-object v4, v0, v3

    const/16 v3, 0x66

    const-string v4, "IM"

    aput-object v4, v0, v3

    const/16 v3, 0x67

    const-string v4, "IN"

    aput-object v4, v0, v3

    const/16 v3, 0x68

    const-string v4, "IO"

    aput-object v4, v0, v3

    const/16 v3, 0x69

    const-string v4, "IQ"

    aput-object v4, v0, v3

    const/16 v3, 0x6a

    const-string v4, "IR"

    aput-object v4, v0, v3

    const/16 v3, 0x6b

    const-string v4, "IS"

    aput-object v4, v0, v3

    const/16 v3, 0x6c

    const-string v4, "IT"

    aput-object v4, v0, v3

    const/16 v3, 0x6d

    const-string v4, "JE"

    aput-object v4, v0, v3

    const/16 v3, 0x6e

    const-string v4, "JM"

    aput-object v4, v0, v3

    const/16 v3, 0x6f

    .line 390
    const-string v4, "JO"

    aput-object v4, v0, v3

    const/16 v3, 0x70

    const-string v4, "JP"

    aput-object v4, v0, v3

    const/16 v3, 0x71

    const-string v4, "KE"

    aput-object v4, v0, v3

    const/16 v3, 0x72

    const-string v4, "KG"

    aput-object v4, v0, v3

    const/16 v3, 0x73

    const-string v4, "KH"

    aput-object v4, v0, v3

    const/16 v3, 0x74

    const-string v4, "KI"

    aput-object v4, v0, v3

    const/16 v3, 0x75

    const-string v4, "KM"

    aput-object v4, v0, v3

    const/16 v3, 0x76

    const-string v4, "KN"

    aput-object v4, v0, v3

    const/16 v3, 0x77

    const-string v4, "KP"

    aput-object v4, v0, v3

    const/16 v3, 0x78

    const-string v4, "KR"

    aput-object v4, v0, v3

    const/16 v3, 0x79

    .line 391
    const-string v4, "KW"

    aput-object v4, v0, v3

    const/16 v3, 0x7a

    const-string v4, "KY"

    aput-object v4, v0, v3

    const/16 v3, 0x7b

    const-string v4, "KZ"

    aput-object v4, v0, v3

    const/16 v3, 0x7c

    const-string v4, "LA"

    aput-object v4, v0, v3

    const/16 v3, 0x7d

    const-string v4, "LB"

    aput-object v4, v0, v3

    const/16 v3, 0x7e

    const-string v4, "LC"

    aput-object v4, v0, v3

    const/16 v3, 0x7f

    const-string v4, "LI"

    aput-object v4, v0, v3

    const/16 v3, 0x80

    const-string v4, "LK"

    aput-object v4, v0, v3

    const/16 v3, 0x81

    const-string v4, "LR"

    aput-object v4, v0, v3

    const/16 v3, 0x82

    const-string v4, "LS"

    aput-object v4, v0, v3

    const/16 v3, 0x83

    .line 392
    const-string v4, "LT"

    aput-object v4, v0, v3

    const/16 v3, 0x84

    const-string v4, "LU"

    aput-object v4, v0, v3

    const/16 v3, 0x85

    const-string v4, "LV"

    aput-object v4, v0, v3

    const/16 v3, 0x86

    const-string v4, "LY"

    aput-object v4, v0, v3

    const/16 v3, 0x87

    const-string v4, "MA"

    aput-object v4, v0, v3

    const/16 v3, 0x88

    const-string v4, "MC"

    aput-object v4, v0, v3

    const/16 v3, 0x89

    const-string v4, "MD"

    aput-object v4, v0, v3

    const/16 v3, 0x8a

    const-string v4, "ME"

    aput-object v4, v0, v3

    const/16 v3, 0x8b

    const-string v4, "MF"

    aput-object v4, v0, v3

    const/16 v3, 0x8c

    const-string v4, "MG"

    aput-object v4, v0, v3

    const/16 v3, 0x8d

    .line 393
    const-string v4, "MH"

    aput-object v4, v0, v3

    const/16 v3, 0x8e

    const-string v4, "MK"

    aput-object v4, v0, v3

    const/16 v3, 0x8f

    const-string v4, "ML"

    aput-object v4, v0, v3

    const/16 v3, 0x90

    const-string v4, "MM"

    aput-object v4, v0, v3

    const/16 v3, 0x91

    const-string v4, "MN"

    aput-object v4, v0, v3

    const/16 v3, 0x92

    const-string v4, "MO"

    aput-object v4, v0, v3

    const/16 v3, 0x93

    const-string v4, "MP"

    aput-object v4, v0, v3

    const/16 v3, 0x94

    const-string v4, "MQ"

    aput-object v4, v0, v3

    const/16 v3, 0x95

    const-string v4, "MR"

    aput-object v4, v0, v3

    const/16 v3, 0x96

    const-string v4, "MS"

    aput-object v4, v0, v3

    const/16 v3, 0x97

    .line 394
    const-string v4, "MT"

    aput-object v4, v0, v3

    const/16 v3, 0x98

    const-string v4, "MU"

    aput-object v4, v0, v3

    const/16 v3, 0x99

    const-string v4, "MV"

    aput-object v4, v0, v3

    const/16 v3, 0x9a

    const-string v4, "MW"

    aput-object v4, v0, v3

    const/16 v3, 0x9b

    const-string v4, "MX"

    aput-object v4, v0, v3

    const/16 v3, 0x9c

    const-string v4, "MY"

    aput-object v4, v0, v3

    const/16 v3, 0x9d

    const-string v4, "MZ"

    aput-object v4, v0, v3

    const/16 v3, 0x9e

    const-string v4, "NA"

    aput-object v4, v0, v3

    const/16 v3, 0x9f

    const-string v4, "NC"

    aput-object v4, v0, v3

    const/16 v3, 0xa0

    const-string v4, "NE"

    aput-object v4, v0, v3

    const/16 v3, 0xa1

    .line 395
    const-string v4, "NF"

    aput-object v4, v0, v3

    const/16 v3, 0xa2

    const-string v4, "NG"

    aput-object v4, v0, v3

    const/16 v3, 0xa3

    const-string v4, "NI"

    aput-object v4, v0, v3

    const/16 v3, 0xa4

    const-string v4, "NL"

    aput-object v4, v0, v3

    const/16 v3, 0xa5

    const-string v4, "NO"

    aput-object v4, v0, v3

    const/16 v3, 0xa6

    const-string v4, "NP"

    aput-object v4, v0, v3

    const/16 v3, 0xa7

    const-string v4, "NR"

    aput-object v4, v0, v3

    const/16 v3, 0xa8

    const-string v4, "NU"

    aput-object v4, v0, v3

    const/16 v3, 0xa9

    const-string v4, "NZ"

    aput-object v4, v0, v3

    const/16 v3, 0xaa

    const-string v4, "OM"

    aput-object v4, v0, v3

    const/16 v3, 0xab

    .line 396
    const-string v4, "PA"

    aput-object v4, v0, v3

    const/16 v3, 0xac

    const-string v4, "PE"

    aput-object v4, v0, v3

    const/16 v3, 0xad

    const-string v4, "PF"

    aput-object v4, v0, v3

    const/16 v3, 0xae

    const-string v4, "PG"

    aput-object v4, v0, v3

    const/16 v3, 0xaf

    const-string v4, "PH"

    aput-object v4, v0, v3

    const/16 v3, 0xb0

    const-string v4, "PK"

    aput-object v4, v0, v3

    const/16 v3, 0xb1

    const-string v4, "PL"

    aput-object v4, v0, v3

    const/16 v3, 0xb2

    const-string v4, "PM"

    aput-object v4, v0, v3

    const/16 v3, 0xb3

    const-string v4, "PN"

    aput-object v4, v0, v3

    const/16 v3, 0xb4

    const-string v4, "PR"

    aput-object v4, v0, v3

    const/16 v3, 0xb5

    .line 397
    const-string v4, "PS"

    aput-object v4, v0, v3

    const/16 v3, 0xb6

    const-string v4, "PT"

    aput-object v4, v0, v3

    const/16 v3, 0xb7

    const-string v4, "PW"

    aput-object v4, v0, v3

    const/16 v3, 0xb8

    const-string v4, "PY"

    aput-object v4, v0, v3

    const/16 v3, 0xb9

    const-string v4, "QA"

    aput-object v4, v0, v3

    const/16 v3, 0xba

    const-string v4, "RE"

    aput-object v4, v0, v3

    const/16 v3, 0xbb

    const-string v4, "RO"

    aput-object v4, v0, v3

    const/16 v3, 0xbc

    const-string v4, "RS"

    aput-object v4, v0, v3

    const/16 v3, 0xbd

    const-string v4, "RU"

    aput-object v4, v0, v3

    const/16 v3, 0xbe

    const-string v4, "RW"

    aput-object v4, v0, v3

    const/16 v3, 0xbf

    .line 398
    const-string v4, "SA"

    aput-object v4, v0, v3

    const/16 v3, 0xc0

    const-string v4, "SB"

    aput-object v4, v0, v3

    const/16 v3, 0xc1

    const-string v4, "SC"

    aput-object v4, v0, v3

    const/16 v3, 0xc2

    const-string v4, "SD"

    aput-object v4, v0, v3

    const/16 v3, 0xc3

    const-string v4, "SE"

    aput-object v4, v0, v3

    const/16 v3, 0xc4

    const-string v4, "SG"

    aput-object v4, v0, v3

    const/16 v3, 0xc5

    const-string v4, "SH"

    aput-object v4, v0, v3

    const/16 v3, 0xc6

    const-string v4, "SI"

    aput-object v4, v0, v3

    const/16 v3, 0xc7

    const-string v4, "SJ"

    aput-object v4, v0, v3

    const/16 v3, 0xc8

    const-string v4, "SK"

    aput-object v4, v0, v3

    const/16 v3, 0xc9

    .line 399
    const-string v4, "SL"

    aput-object v4, v0, v3

    const/16 v3, 0xca

    const-string v4, "SM"

    aput-object v4, v0, v3

    const/16 v3, 0xcb

    const-string v4, "SN"

    aput-object v4, v0, v3

    const/16 v3, 0xcc

    const-string v4, "SO"

    aput-object v4, v0, v3

    const/16 v3, 0xcd

    const-string v4, "SR"

    aput-object v4, v0, v3

    const/16 v3, 0xce

    const-string v4, "ST"

    aput-object v4, v0, v3

    const/16 v3, 0xcf

    const-string v4, "SV"

    aput-object v4, v0, v3

    const/16 v3, 0xd0

    const-string v4, "SY"

    aput-object v4, v0, v3

    const/16 v3, 0xd1

    const-string v4, "SZ"

    aput-object v4, v0, v3

    const/16 v3, 0xd2

    const-string v4, "TC"

    aput-object v4, v0, v3

    const/16 v3, 0xd3

    .line 400
    const-string v4, "TD"

    aput-object v4, v0, v3

    const/16 v3, 0xd4

    const-string v4, "TF"

    aput-object v4, v0, v3

    const/16 v3, 0xd5

    const-string v4, "TG"

    aput-object v4, v0, v3

    const/16 v3, 0xd6

    const-string v4, "TH"

    aput-object v4, v0, v3

    const/16 v3, 0xd7

    const-string v4, "TJ"

    aput-object v4, v0, v3

    const/16 v3, 0xd8

    const-string v4, "TK"

    aput-object v4, v0, v3

    const/16 v3, 0xd9

    const-string v4, "TL"

    aput-object v4, v0, v3

    const/16 v3, 0xda

    const-string v4, "TM"

    aput-object v4, v0, v3

    const/16 v3, 0xdb

    const-string v4, "TN"

    aput-object v4, v0, v3

    const/16 v3, 0xdc

    const-string v4, "TO"

    aput-object v4, v0, v3

    const/16 v3, 0xdd

    .line 401
    const-string v4, "TR"

    aput-object v4, v0, v3

    const/16 v3, 0xde

    const-string v4, "TT"

    aput-object v4, v0, v3

    const/16 v3, 0xdf

    const-string v4, "TV"

    aput-object v4, v0, v3

    const/16 v3, 0xe0

    const-string v4, "TW"

    aput-object v4, v0, v3

    const/16 v3, 0xe1

    const-string v4, "TZ"

    aput-object v4, v0, v3

    const/16 v3, 0xe2

    const-string v4, "UA"

    aput-object v4, v0, v3

    const/16 v3, 0xe3

    const-string v4, "UG"

    aput-object v4, v0, v3

    const/16 v3, 0xe4

    const-string v4, "UM"

    aput-object v4, v0, v3

    const/16 v3, 0xe5

    const-string v4, "US"

    aput-object v4, v0, v3

    const/16 v3, 0xe6

    const-string v4, "UY"

    aput-object v4, v0, v3

    const/16 v3, 0xe7

    .line 402
    const-string v4, "UZ"

    aput-object v4, v0, v3

    const/16 v3, 0xe8

    const-string v4, "VA"

    aput-object v4, v0, v3

    const/16 v3, 0xe9

    const-string v4, "VC"

    aput-object v4, v0, v3

    const/16 v3, 0xea

    const-string v4, "VE"

    aput-object v4, v0, v3

    const/16 v3, 0xeb

    const-string v4, "VG"

    aput-object v4, v0, v3

    const/16 v3, 0xec

    const-string v4, "VI"

    aput-object v4, v0, v3

    const/16 v3, 0xed

    const-string v4, "VN"

    aput-object v4, v0, v3

    const/16 v3, 0xee

    const-string v4, "VU"

    aput-object v4, v0, v3

    const/16 v3, 0xef

    const-string v4, "WF"

    aput-object v4, v0, v3

    const/16 v3, 0xf0

    const-string v4, "WS"

    aput-object v4, v0, v3

    const/16 v3, 0xf1

    .line 403
    const-string v4, "YE"

    aput-object v4, v0, v3

    const/16 v3, 0xf2

    const-string v4, "YT"

    aput-object v4, v0, v3

    const/16 v3, 0xf3

    const-string v4, "ZA"

    aput-object v4, v0, v3

    const/16 v3, 0xf4

    const-string v4, "ZM"

    aput-object v4, v0, v3

    const/16 v3, 0xf5

    const-string v4, "ZW"

    aput-object v4, v0, v3

    const/16 v3, 0xf6

    const-string v4, "--"

    aput-object v4, v0, v3

    .line 405
    .local v0, "country2code_SortedByFlagIndex":[Ljava/lang/String;
    const/16 v3, 0xf7

    new-array v1, v3, [Ljava/lang/String;

    const-string v3, "AND"

    aput-object v3, v1, v5

    const-string v3, "ARE"

    aput-object v3, v1, v6

    const-string v3, "AFG"

    aput-object v3, v1, v7

    const-string v3, "ATG"

    aput-object v3, v1, v8

    const-string v3, "AIA"

    aput-object v3, v1, v9

    const/4 v3, 0x5

    const-string v4, "ALB"

    aput-object v4, v1, v3

    const/4 v3, 0x6

    const-string v4, "ARM"

    aput-object v4, v1, v3

    const/4 v3, 0x7

    const-string v4, "ANT"

    aput-object v4, v1, v3

    const/16 v3, 0x8

    const-string v4, "AGO"

    aput-object v4, v1, v3

    const/16 v3, 0x9

    .line 406
    const-string v4, "ATA"

    aput-object v4, v1, v3

    const/16 v3, 0xa

    const-string v4, "ARG"

    aput-object v4, v1, v3

    const/16 v3, 0xb

    const-string v4, "ASM"

    aput-object v4, v1, v3

    const/16 v3, 0xc

    const-string v4, "AUT"

    aput-object v4, v1, v3

    const/16 v3, 0xd

    const-string v4, "AUS"

    aput-object v4, v1, v3

    const/16 v3, 0xe

    const-string v4, "ABW"

    aput-object v4, v1, v3

    const/16 v3, 0xf

    const-string v4, "ALA"

    aput-object v4, v1, v3

    const/16 v3, 0x10

    const-string v4, "AZE"

    aput-object v4, v1, v3

    const/16 v3, 0x11

    const-string v4, "BIH"

    aput-object v4, v1, v3

    const/16 v3, 0x12

    .line 407
    const-string v4, "BRB"

    aput-object v4, v1, v3

    const/16 v3, 0x13

    const-string v4, "BGD"

    aput-object v4, v1, v3

    const/16 v3, 0x14

    const-string v4, "BEL"

    aput-object v4, v1, v3

    const/16 v3, 0x15

    const-string v4, "BFA"

    aput-object v4, v1, v3

    const/16 v3, 0x16

    const-string v4, "BGR"

    aput-object v4, v1, v3

    const/16 v3, 0x17

    const-string v4, "BHR"

    aput-object v4, v1, v3

    const/16 v3, 0x18

    const-string v4, "BDI"

    aput-object v4, v1, v3

    const/16 v3, 0x19

    const-string v4, "BEN"

    aput-object v4, v1, v3

    const/16 v3, 0x1a

    const-string v4, "BLM"

    aput-object v4, v1, v3

    const/16 v3, 0x1b

    .line 408
    const-string v4, "BMU"

    aput-object v4, v1, v3

    const/16 v3, 0x1c

    const-string v4, "BRN"

    aput-object v4, v1, v3

    const/16 v3, 0x1d

    const-string v4, "BOL"

    aput-object v4, v1, v3

    const/16 v3, 0x1e

    const-string v4, "BRA"

    aput-object v4, v1, v3

    const/16 v3, 0x1f

    const-string v4, "BHS"

    aput-object v4, v1, v3

    const/16 v3, 0x20

    const-string v4, "BTN"

    aput-object v4, v1, v3

    const/16 v3, 0x21

    const-string v4, "BVT"

    aput-object v4, v1, v3

    const/16 v3, 0x22

    const-string v4, "BWA"

    aput-object v4, v1, v3

    const/16 v3, 0x23

    const-string v4, "BLR"

    aput-object v4, v1, v3

    const/16 v3, 0x24

    .line 409
    const-string v4, "BLZ"

    aput-object v4, v1, v3

    const/16 v3, 0x25

    const-string v4, "CAN"

    aput-object v4, v1, v3

    const/16 v3, 0x26

    const-string v4, "CCK"

    aput-object v4, v1, v3

    const/16 v3, 0x27

    const-string v4, "COD"

    aput-object v4, v1, v3

    const/16 v3, 0x28

    const-string v4, "CAF"

    aput-object v4, v1, v3

    const/16 v3, 0x29

    const-string v4, "COG"

    aput-object v4, v1, v3

    const/16 v3, 0x2a

    const-string v4, "CHE"

    aput-object v4, v1, v3

    const/16 v3, 0x2b

    const-string v4, "CIV"

    aput-object v4, v1, v3

    const/16 v3, 0x2c

    const-string v4, "COK"

    aput-object v4, v1, v3

    const/16 v3, 0x2d

    .line 410
    const-string v4, "CHL"

    aput-object v4, v1, v3

    const/16 v3, 0x2e

    const-string v4, "CMR"

    aput-object v4, v1, v3

    const/16 v3, 0x2f

    const-string v4, "CHN"

    aput-object v4, v1, v3

    const/16 v3, 0x30

    const-string v4, "COL"

    aput-object v4, v1, v3

    const/16 v3, 0x31

    const-string v4, "CRI"

    aput-object v4, v1, v3

    const/16 v3, 0x32

    const-string v4, "CUB"

    aput-object v4, v1, v3

    const/16 v3, 0x33

    const-string v4, "CPV"

    aput-object v4, v1, v3

    const/16 v3, 0x34

    const-string v4, "CXR"

    aput-object v4, v1, v3

    const/16 v3, 0x35

    const-string v4, "CYP"

    aput-object v4, v1, v3

    const/16 v3, 0x36

    .line 411
    const-string v4, "CZE"

    aput-object v4, v1, v3

    const/16 v3, 0x37

    const-string v4, "DEU"

    aput-object v4, v1, v3

    const/16 v3, 0x38

    const-string v4, "DJI"

    aput-object v4, v1, v3

    const/16 v3, 0x39

    const-string v4, "DNK"

    aput-object v4, v1, v3

    const/16 v3, 0x3a

    const-string v4, "DMA"

    aput-object v4, v1, v3

    const/16 v3, 0x3b

    const-string v4, "DOM"

    aput-object v4, v1, v3

    const/16 v3, 0x3c

    const-string v4, "DZA"

    aput-object v4, v1, v3

    const/16 v3, 0x3d

    const-string v4, "ECU"

    aput-object v4, v1, v3

    const/16 v3, 0x3e

    const-string v4, "EST"

    aput-object v4, v1, v3

    const/16 v3, 0x3f

    .line 412
    const-string v4, "EGY"

    aput-object v4, v1, v3

    const/16 v3, 0x40

    const-string v4, "ESH"

    aput-object v4, v1, v3

    const/16 v3, 0x41

    const-string v4, "ERI"

    aput-object v4, v1, v3

    const/16 v3, 0x42

    const-string v4, "ESP"

    aput-object v4, v1, v3

    const/16 v3, 0x43

    const-string v4, "ETH"

    aput-object v4, v1, v3

    const/16 v3, 0x44

    const-string v4, "FIN"

    aput-object v4, v1, v3

    const/16 v3, 0x45

    const-string v4, "FJI"

    aput-object v4, v1, v3

    const/16 v3, 0x46

    const-string v4, "FLK"

    aput-object v4, v1, v3

    const/16 v3, 0x47

    const-string v4, "FSM"

    aput-object v4, v1, v3

    const/16 v3, 0x48

    .line 413
    const-string v4, "FRO"

    aput-object v4, v1, v3

    const/16 v3, 0x49

    const-string v4, "FRA"

    aput-object v4, v1, v3

    const/16 v3, 0x4a

    const-string v4, "GAB"

    aput-object v4, v1, v3

    const/16 v3, 0x4b

    const-string v4, "GBR"

    aput-object v4, v1, v3

    const/16 v3, 0x4c

    const-string v4, "GRD"

    aput-object v4, v1, v3

    const/16 v3, 0x4d

    const-string v4, "GEO"

    aput-object v4, v1, v3

    const/16 v3, 0x4e

    const-string v4, "GUF"

    aput-object v4, v1, v3

    const/16 v3, 0x4f

    const-string v4, "GGY"

    aput-object v4, v1, v3

    const/16 v3, 0x50

    const-string v4, "GHA"

    aput-object v4, v1, v3

    const/16 v3, 0x51

    .line 414
    const-string v4, "GIB"

    aput-object v4, v1, v3

    const/16 v3, 0x52

    const-string v4, "GRL"

    aput-object v4, v1, v3

    const/16 v3, 0x53

    const-string v4, "GMB"

    aput-object v4, v1, v3

    const/16 v3, 0x54

    const-string v4, "GIN"

    aput-object v4, v1, v3

    const/16 v3, 0x55

    const-string v4, "GLP"

    aput-object v4, v1, v3

    const/16 v3, 0x56

    const-string v4, "GNQ"

    aput-object v4, v1, v3

    const/16 v3, 0x57

    const-string v4, "GRC"

    aput-object v4, v1, v3

    const/16 v3, 0x58

    const-string v4, "SGS"

    aput-object v4, v1, v3

    const/16 v3, 0x59

    const-string v4, "GTM"

    aput-object v4, v1, v3

    const/16 v3, 0x5a

    .line 415
    const-string v4, "GUM"

    aput-object v4, v1, v3

    const/16 v3, 0x5b

    const-string v4, "GNB"

    aput-object v4, v1, v3

    const/16 v3, 0x5c

    const-string v4, "GUY"

    aput-object v4, v1, v3

    const/16 v3, 0x5d

    const-string v4, "HKG"

    aput-object v4, v1, v3

    const/16 v3, 0x5e

    const-string v4, "HMD"

    aput-object v4, v1, v3

    const/16 v3, 0x5f

    const-string v4, "HND"

    aput-object v4, v1, v3

    const/16 v3, 0x60

    const-string v4, "HRV"

    aput-object v4, v1, v3

    const/16 v3, 0x61

    const-string v4, "HTI"

    aput-object v4, v1, v3

    const/16 v3, 0x62

    const-string v4, "HUN"

    aput-object v4, v1, v3

    const/16 v3, 0x63

    .line 416
    const-string v4, "IDN"

    aput-object v4, v1, v3

    const/16 v3, 0x64

    const-string v4, "IRL"

    aput-object v4, v1, v3

    const/16 v3, 0x65

    const-string v4, "ISR"

    aput-object v4, v1, v3

    const/16 v3, 0x66

    const-string v4, "IMN"

    aput-object v4, v1, v3

    const/16 v3, 0x67

    const-string v4, "IND"

    aput-object v4, v1, v3

    const/16 v3, 0x68

    const-string v4, "IOT"

    aput-object v4, v1, v3

    const/16 v3, 0x69

    const-string v4, "IRQ"

    aput-object v4, v1, v3

    const/16 v3, 0x6a

    const-string v4, "IRN"

    aput-object v4, v1, v3

    const/16 v3, 0x6b

    const-string v4, "ISL"

    aput-object v4, v1, v3

    const/16 v3, 0x6c

    .line 417
    const-string v4, "ITA"

    aput-object v4, v1, v3

    const/16 v3, 0x6d

    const-string v4, "JEY"

    aput-object v4, v1, v3

    const/16 v3, 0x6e

    const-string v4, "JAM"

    aput-object v4, v1, v3

    const/16 v3, 0x6f

    const-string v4, "JOR"

    aput-object v4, v1, v3

    const/16 v3, 0x70

    const-string v4, "JPN"

    aput-object v4, v1, v3

    const/16 v3, 0x71

    const-string v4, "KEN"

    aput-object v4, v1, v3

    const/16 v3, 0x72

    const-string v4, "KGZ"

    aput-object v4, v1, v3

    const/16 v3, 0x73

    const-string v4, "KHM"

    aput-object v4, v1, v3

    const/16 v3, 0x74

    const-string v4, "KIR"

    aput-object v4, v1, v3

    const/16 v3, 0x75

    .line 418
    const-string v4, "COM"

    aput-object v4, v1, v3

    const/16 v3, 0x76

    const-string v4, "KNA"

    aput-object v4, v1, v3

    const/16 v3, 0x77

    const-string v4, "PRK"

    aput-object v4, v1, v3

    const/16 v3, 0x78

    const-string v4, "KOR"

    aput-object v4, v1, v3

    const/16 v3, 0x79

    const-string v4, "KWT"

    aput-object v4, v1, v3

    const/16 v3, 0x7a

    const-string v4, "CYM"

    aput-object v4, v1, v3

    const/16 v3, 0x7b

    const-string v4, "KAZ"

    aput-object v4, v1, v3

    const/16 v3, 0x7c

    const-string v4, "LAO"

    aput-object v4, v1, v3

    const/16 v3, 0x7d

    const-string v4, "LBN"

    aput-object v4, v1, v3

    const/16 v3, 0x7e

    .line 419
    const-string v4, "LCA"

    aput-object v4, v1, v3

    const/16 v3, 0x7f

    const-string v4, "LIE"

    aput-object v4, v1, v3

    const/16 v3, 0x80

    const-string v4, "LKA"

    aput-object v4, v1, v3

    const/16 v3, 0x81

    const-string v4, "LBR"

    aput-object v4, v1, v3

    const/16 v3, 0x82

    const-string v4, "LSO"

    aput-object v4, v1, v3

    const/16 v3, 0x83

    const-string v4, "LTU"

    aput-object v4, v1, v3

    const/16 v3, 0x84

    const-string v4, "LUX"

    aput-object v4, v1, v3

    const/16 v3, 0x85

    const-string v4, "LVA"

    aput-object v4, v1, v3

    const/16 v3, 0x86

    const-string v4, "LBY"

    aput-object v4, v1, v3

    const/16 v3, 0x87

    .line 420
    const-string v4, "MAR"

    aput-object v4, v1, v3

    const/16 v3, 0x88

    const-string v4, "MCO"

    aput-object v4, v1, v3

    const/16 v3, 0x89

    const-string v4, "MDA"

    aput-object v4, v1, v3

    const/16 v3, 0x8a

    const-string v4, "MNE"

    aput-object v4, v1, v3

    const/16 v3, 0x8b

    const-string v4, "MAF"

    aput-object v4, v1, v3

    const/16 v3, 0x8c

    const-string v4, "MDG"

    aput-object v4, v1, v3

    const/16 v3, 0x8d

    const-string v4, "MHL"

    aput-object v4, v1, v3

    const/16 v3, 0x8e

    const-string v4, "MKD"

    aput-object v4, v1, v3

    const/16 v3, 0x8f

    const-string v4, "MLI"

    aput-object v4, v1, v3

    const/16 v3, 0x90

    .line 421
    const-string v4, "MMR"

    aput-object v4, v1, v3

    const/16 v3, 0x91

    const-string v4, "MNG"

    aput-object v4, v1, v3

    const/16 v3, 0x92

    const-string v4, "MAC"

    aput-object v4, v1, v3

    const/16 v3, 0x93

    const-string v4, "MNP"

    aput-object v4, v1, v3

    const/16 v3, 0x94

    const-string v4, "MTQ"

    aput-object v4, v1, v3

    const/16 v3, 0x95

    const-string v4, "MRT"

    aput-object v4, v1, v3

    const/16 v3, 0x96

    const-string v4, "MSR"

    aput-object v4, v1, v3

    const/16 v3, 0x97

    const-string v4, "MLT"

    aput-object v4, v1, v3

    const/16 v3, 0x98

    const-string v4, "MUS"

    aput-object v4, v1, v3

    const/16 v3, 0x99

    .line 422
    const-string v4, "MDV"

    aput-object v4, v1, v3

    const/16 v3, 0x9a

    const-string v4, "MWI"

    aput-object v4, v1, v3

    const/16 v3, 0x9b

    const-string v4, "MEX"

    aput-object v4, v1, v3

    const/16 v3, 0x9c

    const-string v4, "MYS"

    aput-object v4, v1, v3

    const/16 v3, 0x9d

    const-string v4, "MOZ"

    aput-object v4, v1, v3

    const/16 v3, 0x9e

    const-string v4, "NAM"

    aput-object v4, v1, v3

    const/16 v3, 0x9f

    const-string v4, "NCL"

    aput-object v4, v1, v3

    const/16 v3, 0xa0

    const-string v4, "NER"

    aput-object v4, v1, v3

    const/16 v3, 0xa1

    const-string v4, "NFK"

    aput-object v4, v1, v3

    const/16 v3, 0xa2

    .line 423
    const-string v4, "NGA"

    aput-object v4, v1, v3

    const/16 v3, 0xa3

    const-string v4, "NIC"

    aput-object v4, v1, v3

    const/16 v3, 0xa4

    const-string v4, "NLD"

    aput-object v4, v1, v3

    const/16 v3, 0xa5

    const-string v4, "NOR"

    aput-object v4, v1, v3

    const/16 v3, 0xa6

    const-string v4, "NPL"

    aput-object v4, v1, v3

    const/16 v3, 0xa7

    const-string v4, "NRU"

    aput-object v4, v1, v3

    const/16 v3, 0xa8

    const-string v4, "NIU"

    aput-object v4, v1, v3

    const/16 v3, 0xa9

    const-string v4, "NZL"

    aput-object v4, v1, v3

    const/16 v3, 0xaa

    const-string v4, "OMN"

    aput-object v4, v1, v3

    const/16 v3, 0xab

    .line 424
    const-string v4, "PAN"

    aput-object v4, v1, v3

    const/16 v3, 0xac

    const-string v4, "PER"

    aput-object v4, v1, v3

    const/16 v3, 0xad

    const-string v4, "PYF"

    aput-object v4, v1, v3

    const/16 v3, 0xae

    const-string v4, "PNG"

    aput-object v4, v1, v3

    const/16 v3, 0xaf

    const-string v4, "PHL"

    aput-object v4, v1, v3

    const/16 v3, 0xb0

    const-string v4, "PAK"

    aput-object v4, v1, v3

    const/16 v3, 0xb1

    const-string v4, "POL"

    aput-object v4, v1, v3

    const/16 v3, 0xb2

    const-string v4, "SPM"

    aput-object v4, v1, v3

    const/16 v3, 0xb3

    const-string v4, "PCN"

    aput-object v4, v1, v3

    const/16 v3, 0xb4

    .line 425
    const-string v4, "PRI"

    aput-object v4, v1, v3

    const/16 v3, 0xb5

    const-string v4, "PSE"

    aput-object v4, v1, v3

    const/16 v3, 0xb6

    const-string v4, "PRT"

    aput-object v4, v1, v3

    const/16 v3, 0xb7

    const-string v4, "PLW"

    aput-object v4, v1, v3

    const/16 v3, 0xb8

    const-string v4, "PRY"

    aput-object v4, v1, v3

    const/16 v3, 0xb9

    const-string v4, "QAT"

    aput-object v4, v1, v3

    const/16 v3, 0xba

    const-string v4, "REU"

    aput-object v4, v1, v3

    const/16 v3, 0xbb

    const-string v4, "ROU"

    aput-object v4, v1, v3

    const/16 v3, 0xbc

    const-string v4, "SRB"

    aput-object v4, v1, v3

    const/16 v3, 0xbd

    .line 426
    const-string v4, "RUS"

    aput-object v4, v1, v3

    const/16 v3, 0xbe

    const-string v4, "RWA"

    aput-object v4, v1, v3

    const/16 v3, 0xbf

    const-string v4, "SAU"

    aput-object v4, v1, v3

    const/16 v3, 0xc0

    const-string v4, "SLB"

    aput-object v4, v1, v3

    const/16 v3, 0xc1

    const-string v4, "SYC"

    aput-object v4, v1, v3

    const/16 v3, 0xc2

    const-string v4, "SDN"

    aput-object v4, v1, v3

    const/16 v3, 0xc3

    const-string v4, "SWE"

    aput-object v4, v1, v3

    const/16 v3, 0xc4

    const-string v4, "SGP"

    aput-object v4, v1, v3

    const/16 v3, 0xc5

    const-string v4, "SHN"

    aput-object v4, v1, v3

    const/16 v3, 0xc6

    .line 427
    const-string v4, "SVN"

    aput-object v4, v1, v3

    const/16 v3, 0xc7

    const-string v4, "SJM"

    aput-object v4, v1, v3

    const/16 v3, 0xc8

    const-string v4, "SVK"

    aput-object v4, v1, v3

    const/16 v3, 0xc9

    const-string v4, "SLE"

    aput-object v4, v1, v3

    const/16 v3, 0xca

    const-string v4, "SMR"

    aput-object v4, v1, v3

    const/16 v3, 0xcb

    const-string v4, "SEN"

    aput-object v4, v1, v3

    const/16 v3, 0xcc

    const-string v4, "SOM"

    aput-object v4, v1, v3

    const/16 v3, 0xcd

    const-string v4, "SUR"

    aput-object v4, v1, v3

    const/16 v3, 0xce

    const-string v4, "STP"

    aput-object v4, v1, v3

    const/16 v3, 0xcf

    .line 428
    const-string v4, "SLV"

    aput-object v4, v1, v3

    const/16 v3, 0xd0

    const-string v4, "SYR"

    aput-object v4, v1, v3

    const/16 v3, 0xd1

    const-string v4, "SWZ"

    aput-object v4, v1, v3

    const/16 v3, 0xd2

    const-string v4, "TCA"

    aput-object v4, v1, v3

    const/16 v3, 0xd3

    const-string v4, "TCD"

    aput-object v4, v1, v3

    const/16 v3, 0xd4

    const-string v4, "ATF"

    aput-object v4, v1, v3

    const/16 v3, 0xd5

    const-string v4, "TGO"

    aput-object v4, v1, v3

    const/16 v3, 0xd6

    const-string v4, "THA"

    aput-object v4, v1, v3

    const/16 v3, 0xd7

    const-string v4, "TJK"

    aput-object v4, v1, v3

    const/16 v3, 0xd8

    .line 429
    const-string v4, "TKL"

    aput-object v4, v1, v3

    const/16 v3, 0xd9

    const-string v4, "TLS"

    aput-object v4, v1, v3

    const/16 v3, 0xda

    const-string v4, "TKM"

    aput-object v4, v1, v3

    const/16 v3, 0xdb

    const-string v4, "TUN"

    aput-object v4, v1, v3

    const/16 v3, 0xdc

    const-string v4, "TON"

    aput-object v4, v1, v3

    const/16 v3, 0xdd

    const-string v4, "TUR"

    aput-object v4, v1, v3

    const/16 v3, 0xde

    const-string v4, "TTO"

    aput-object v4, v1, v3

    const/16 v3, 0xdf

    const-string v4, "TUV"

    aput-object v4, v1, v3

    const/16 v3, 0xe0

    const-string v4, "TWN"

    aput-object v4, v1, v3

    const/16 v3, 0xe1

    .line 430
    const-string v4, "TZA"

    aput-object v4, v1, v3

    const/16 v3, 0xe2

    const-string v4, "UKR"

    aput-object v4, v1, v3

    const/16 v3, 0xe3

    const-string v4, "UGA"

    aput-object v4, v1, v3

    const/16 v3, 0xe4

    const-string v4, "UMI"

    aput-object v4, v1, v3

    const/16 v3, 0xe5

    const-string v4, "USA"

    aput-object v4, v1, v3

    const/16 v3, 0xe6

    const-string v4, "URY"

    aput-object v4, v1, v3

    const/16 v3, 0xe7

    const-string v4, "UZB"

    aput-object v4, v1, v3

    const/16 v3, 0xe8

    const-string v4, "VAT"

    aput-object v4, v1, v3

    const/16 v3, 0xe9

    const-string v4, "VCT"

    aput-object v4, v1, v3

    const/16 v3, 0xea

    .line 431
    const-string v4, "VEN"

    aput-object v4, v1, v3

    const/16 v3, 0xeb

    const-string v4, "VGB"

    aput-object v4, v1, v3

    const/16 v3, 0xec

    const-string v4, "VIR"

    aput-object v4, v1, v3

    const/16 v3, 0xed

    const-string v4, "VNM"

    aput-object v4, v1, v3

    const/16 v3, 0xee

    const-string v4, "VUT"

    aput-object v4, v1, v3

    const/16 v3, 0xef

    const-string v4, "WLF"

    aput-object v4, v1, v3

    const/16 v3, 0xf0

    const-string v4, "WSM"

    aput-object v4, v1, v3

    const/16 v3, 0xf1

    const-string v4, "YEM"

    aput-object v4, v1, v3

    const/16 v3, 0xf2

    const-string v4, "MYT"

    aput-object v4, v1, v3

    const/16 v3, 0xf3

    .line 432
    const-string v4, "ZAF"

    aput-object v4, v1, v3

    const/16 v3, 0xf4

    const-string v4, "ZMB"

    aput-object v4, v1, v3

    const/16 v3, 0xf5

    const-string v4, "ZWE"

    aput-object v4, v1, v3

    const/16 v3, 0xf6

    const-string v4, "---"

    aput-object v4, v1, v3

    .line 433
    .local v1, "country3code_SortedByFlagIndex":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    if-lt v2, v3, :cond_0

    .line 436
    return-void

    .line 434
    :cond_0
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->localeMap:Ljava/util/HashMap;

    aget-object v4, v1, v2

    .line 435
    aget-object v5, v0, v2

    .line 434
    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public initialize(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;Lcom/com2us/wrapper/WrapperRenderer;)V
    .locals 2
    .param p1, "_activity"    # Landroid/app/Activity;
    .param p2, "_wrapperView"    # Landroid/opengl/GLSurfaceView;
    .param p3, "_wrapperRenderer"    # Lcom/com2us/wrapper/WrapperRenderer;

    .prologue
    .line 144
    check-cast p1, Lcom/com2us/wrapper/WrapperActivity;

    .end local p1    # "_activity":Landroid/app/Activity;
    sput-object p1, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 145
    sput-object p2, Lcom/com2us/wrapper/WrapperJinterface;->wrapperView:Landroid/opengl/GLSurfaceView;

    .line 146
    sput-object p3, Lcom/com2us/wrapper/WrapperJinterface;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    .line 149
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 150
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 149
    check-cast v0, Landroid/telephony/TelephonyManager;

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->telephonyManager:Landroid/telephony/TelephonyManager;

    .line 153
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 154
    const-string v1, "vibrator"

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 153
    check-cast v0, Landroid/os/Vibrator;

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->vibrator:Landroid/os/Vibrator;

    .line 157
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 158
    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 157
    check-cast v0, Landroid/net/wifi/WifiManager;

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->wifiManager:Landroid/net/wifi/WifiManager;

    .line 161
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 162
    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 161
    check-cast v0, Landroid/net/ConnectivityManager;

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->connectivityManager:Landroid/net/ConnectivityManager;

    .line 164
    const/4 v0, 0x7

    const/16 v1, 0x1f4

    invoke-direct {p0, v0, v1}, Lcom/com2us/wrapper/WrapperJinterface;->initializeCommonData(II)V

    .line 165
    return-void
.end method

.method public setDisplay()V
    .locals 3

    .prologue
    .line 346
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v2, "Kindle Fire"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 347
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 348
    const-string v2, "window"

    invoke-virtual {v1, v2}, Lcom/com2us/wrapper/WrapperActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 347
    check-cast v1, Landroid/view/WindowManager;

    .line 349
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 350
    .local v0, "dis":Landroid/view/Display;
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v1

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_WIDTH:I

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_WIDTH:I

    .line 351
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0x14

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_HEIGHT:I

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_HEIGHT:I

    .line 363
    .end local v0    # "dis":Landroid/view/Display;
    :goto_0
    return-void

    .line 360
    :cond_0
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v1}, Landroid/opengl/GLSurfaceView;->getWidth()I

    move-result v1

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_WIDTH:I

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_WIDTH:I

    .line 361
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v1}, Landroid/opengl/GLSurfaceView;->getHeight()I

    move-result v1

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->REAL_DISPLAY_HEIGHT:I

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->DISPLAY_HEIGHT:I

    goto :goto_0
.end method

.method public setPixel()V
    .locals 2

    .prologue
    .line 439
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_HEIGHT:I

    sget v1, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    mul-int/2addr v0, v1

    new-array v0, v0, [I

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->pixel:[I

    .line 440
    return-void
.end method

.method public setTextViewAdditionalLine()V
    .locals 1

    .prologue
    .line 1486
    sget v0, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_HEIGHT:I

    packed-switch v0, :pswitch_data_0

    .line 1491
    const/4 v0, 0x1

    sput v0, Lcom/com2us/wrapper/WrapperJinterface;->textViewAdditionalLine:I

    .line 1494
    :goto_0
    return-void

    .line 1488
    :pswitch_0
    const/4 v0, 0x0

    sput v0, Lcom/com2us/wrapper/WrapperJinterface;->textViewAdditionalLine:I

    goto :goto_0

    .line 1486
    nop

    :pswitch_data_0
    .packed-switch 0x80
        :pswitch_0
    .end packed-switch
.end method

.method public setTextViewHeight(IIZ)V
    .locals 3
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "isUseLowSpec"    # Z

    .prologue
    .line 1501
    if-eqz p3, :cond_0

    .line 1502
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->lowSpecDeviceList:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_1

    .line 1511
    .end local v0    # "i":I
    :cond_0
    sput p1, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    .line 1512
    sput p2, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_HEIGHT:I

    .line 1513
    :goto_1
    return-void

    .line 1503
    .restart local v0    # "i":I
    :cond_1
    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->lowSpecDeviceList:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetModel()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1504
    const/16 v1, 0x200

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_WIDTH:I

    .line 1505
    const/16 v1, 0x80

    sput v1, Lcom/com2us/wrapper/WrapperJinterface;->TEXTVIEW_HEIGHT:I

    goto :goto_1

    .line 1502
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public setWifiManager(Landroid/net/wifi/WifiManager;)V
    .locals 0
    .param p1, "_wifiManager"    # Landroid/net/wifi/WifiManager;

    .prologue
    .line 342
    sput-object p1, Lcom/com2us/wrapper/WrapperJinterface;->wifiManager:Landroid/net/wifi/WifiManager;

    .line 343
    return-void
.end method
