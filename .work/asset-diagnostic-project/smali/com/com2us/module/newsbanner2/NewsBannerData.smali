.class public Lcom/com2us/module/newsbanner2/NewsBannerData;
.super Ljava/lang/Object;
.source "NewsBannerData.java"


# static fields
.field public static final ANDROID_ID:I = 0x7

.field public static final APP_ID:I = 0x1

.field public static final APP_VERSION:I = 0x2

.field public static final COUNTRY:I = 0x6

.field public static final DEVICE_ID:I = 0x4

.field public static final DEVICE_MODEL:I = 0x3

.field public static final HUB_ID:I = 0xc

.field public static final LANGUAGE:I = 0xb

.field public static final LINE_NUMBER:I = 0xa

.field public static final MAC_ADDR:I = 0x9

.field public static final OS_VERSION:I = 0x5

.field public static final SERIAL_NO:I = 0x8

.field public static applicationScreenHeight:I

.field public static applicationScreenWidth:I

.field private static final constanceDataMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    .line 16
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Landroid/app/Activity;)V
    .locals 14
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    const/16 v13, 0x9

    const/4 v9, 0x1

    .line 80
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    :try_start_0
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/4 v9, 0x2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    invoke-virtual {v10, v11, v12}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v10

    iget-object v10, v10, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_4

    .line 88
    :goto_0
    const-string v8, "phone"

    invoke-virtual {p0, v8}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/telephony/TelephonyManager;

    .line 89
    .local v6, "teleManager":Landroid/telephony/TelephonyManager;
    const-string v8, "wifi"

    invoke-virtual {p0, v8}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/WifiManager;

    .line 91
    .local v7, "wifiManager":Landroid/net/wifi/WifiManager;
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/4 v9, 0x3

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    :try_start_1
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/4 v9, 0x4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v6}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 100
    :goto_1
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/4 v9, 0x5

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sget-object v10, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/4 v9, 0x7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    const-string v11, "android_id"

    invoke-static {v10, v11}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v8, v13, :cond_0

    .line 110
    :try_start_2
    const-string v8, "android.os.SystemProperties"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 111
    .local v0, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v8, "get"

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Class;

    const/4 v10, 0x0

    const-class v11, Ljava/lang/String;

    aput-object v11, v9, v10

    invoke-virtual {v0, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 112
    .local v2, "get":Ljava/lang/reflect/Method;
    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    const-string v10, "ro.serialno"

    aput-object v10, v8, v9

    invoke-virtual {v2, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 121
    .end local v0    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "get":Ljava/lang/reflect/Method;
    .local v5, "serial_no":Ljava/lang/String;
    :goto_2
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/16 v9, 0x8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    :try_start_3
    invoke-static {p0}, Lcom/com2us/module/util/WrapperUtility;->getMacAddress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 129
    .local v4, "mac_addr":Ljava/lang/String;
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/16 v9, 0x9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 136
    .end local v4    # "mac_addr":Ljava/lang/String;
    :goto_3
    :try_start_4
    sget-object v8, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/16 v9, 0xa

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v6}, Landroid/telephony/TelephonyManager;->getLine1Number()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 141
    :goto_4
    invoke-static {}, Lcom/com2us/module/newsbanner2/NewsBannerData;->setLanguage()V

    .line 142
    invoke-static {}, Lcom/com2us/module/newsbanner2/NewsBannerData;->setCountry()V

    .line 143
    return-void

    .line 95
    .end local v5    # "serial_no":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 96
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 114
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v3

    .line 115
    .local v3, "ignore":Ljava/lang/Exception;
    const/4 v5, 0x0

    .restart local v5    # "serial_no":Ljava/lang/String;
    goto :goto_2

    .line 119
    .end local v3    # "ignore":Ljava/lang/Exception;
    .end local v5    # "serial_no":Ljava/lang/String;
    :cond_0
    sget-object v5, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    .restart local v5    # "serial_no":Ljava/lang/String;
    goto :goto_2

    .line 131
    :catch_2
    move-exception v1

    .line 132
    .restart local v1    # "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_3

    .line 138
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_3
    move-exception v1

    .line 139
    .restart local v1    # "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_4

    .line 84
    .end local v1    # "e":Ljava/lang/Exception;
    .end local v5    # "serial_no":Ljava/lang/String;
    .end local v6    # "teleManager":Landroid/telephony/TelephonyManager;
    .end local v7    # "wifiManager":Landroid/net/wifi/WifiManager;
    :catch_4
    move-exception v8

    goto/16 :goto_0
.end method

.method public static getProperty(I)Ljava/lang/String;
    .locals 2
    .param p0, "index"    # I

    .prologue
    .line 50
    sparse-switch p0, :sswitch_data_0

    .line 58
    :goto_0
    sget-object v0, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 52
    :sswitch_0
    invoke-static {}, Lcom/com2us/module/newsbanner2/NewsBannerData;->setCountry()V

    goto :goto_0

    .line 55
    :sswitch_1
    invoke-static {}, Lcom/com2us/module/newsbanner2/NewsBannerData;->setLanguage()V

    goto :goto_0

    .line 50
    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_0
        0xb -> :sswitch_1
    .end sparse-switch
.end method

.method public static setAppid(Ljava/lang/String;)V
    .locals 2
    .param p0, "appid"    # Ljava/lang/String;

    .prologue
    .line 67
    sget-object v0, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    return-void
.end method

.method public static setApplicationScreenSize(II)V
    .locals 0
    .param p0, "width"    # I
    .param p1, "height"    # I

    .prologue
    .line 62
    sput p1, Lcom/com2us/module/newsbanner2/NewsBannerData;->applicationScreenHeight:I

    .line 63
    sput p0, Lcom/com2us/module/newsbanner2/NewsBannerData;->applicationScreenWidth:I

    .line 64
    return-void
.end method

.method private static setCountry()V
    .locals 4

    .prologue
    .line 147
    :try_start_0
    sget-object v1, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 151
    .local v0, "e":Ljava/lang/Exception;
    :goto_0
    return-void

    .line 148
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_0
    move-exception v0

    .line 149
    .restart local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public static setHubId(Ljava/lang/String;)V
    .locals 2
    .param p0, "hubid"    # Ljava/lang/String;

    .prologue
    .line 71
    sget-object v0, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    return-void
.end method

.method private static setLanguage()V
    .locals 4

    .prologue
    .line 157
    :try_start_0
    sget-object v1, Lcom/com2us/module/newsbanner2/NewsBannerData;->constanceDataMap:Ljava/util/HashMap;

    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 161
    .local v0, "e":Ljava/lang/Exception;
    :goto_0
    return-void

    .line 158
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_0
    move-exception v0

    .line 159
    .restart local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method
