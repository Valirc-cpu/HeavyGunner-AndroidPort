.class public Lcom/com2us/arm/CLvlGoogle;
.super Lcom/com2us/arm/CArmBase;
.source "CLvlGoogle.java"

# interfaces
.implements Lcom/android/vending/licensing/LicenseCheckerCallback;


# instance fields
.field private final ERROR_LICENSE_CHECKER_CAUSE_EXCEPTION:I

.field private final ERROR_NOT_LICENSED:I

.field private final ERROR_PUBLIC_KEY_NOT_EXIST:I

.field private final LVL_GOOGLE_VERSION:I

.field private mIsCustomError:Z

.field private mLicenseChecker:Lcom/android/vending/licensing/LicenseChecker;

.field private mPublicKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;Ljava/lang/String;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "armCallback"    # Lcom/com2us/arm/CArmCreator$IArmCallback;
    .param p3, "publicKey"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/com2us/arm/CArmBase;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;)V

    .line 20
    const/16 v0, 0xc9

    iput v0, p0, Lcom/com2us/arm/CLvlGoogle;->LVL_GOOGLE_VERSION:I

    .line 22
    iput v1, p0, Lcom/com2us/arm/CLvlGoogle;->ERROR_NOT_LICENSED:I

    .line 23
    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/arm/CLvlGoogle;->ERROR_PUBLIC_KEY_NOT_EXIST:I

    .line 24
    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/arm/CLvlGoogle;->ERROR_LICENSE_CHECKER_CAUSE_EXCEPTION:I

    .line 26
    iput-object v2, p0, Lcom/com2us/arm/CLvlGoogle;->mPublicKey:Ljava/lang/String;

    .line 27
    iput-object v2, p0, Lcom/com2us/arm/CLvlGoogle;->mLicenseChecker:Lcom/android/vending/licensing/LicenseChecker;

    .line 28
    iput-boolean v1, p0, Lcom/com2us/arm/CLvlGoogle;->mIsCustomError:Z

    .line 33
    iput-object p3, p0, Lcom/com2us/arm/CLvlGoogle;->mPublicKey:Ljava/lang/String;

    .line 34
    return-void
.end method


# virtual methods
.method public allow()V
    .locals 2

    .prologue
    .line 175
    const/4 v0, 0x1

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/com2us/arm/CLvlGoogle;->onResult(ZI)V

    .line 176
    return-void
.end method

.method public applicationError(Lcom/android/vending/licensing/LicenseCheckerCallback$ApplicationErrorCode;)V
    .locals 2
    .param p1, "errorCode"    # Lcom/android/vending/licensing/LicenseCheckerCallback$ApplicationErrorCode;

    .prologue
    .line 190
    const/4 v0, 0x0

    invoke-virtual {p1}, Lcom/android/vending/licensing/LicenseCheckerCallback$ApplicationErrorCode;->ordinal()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/com2us/arm/CLvlGoogle;->onResult(ZI)V

    .line 191
    return-void
.end method

.method public dontAllow()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 182
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/arm/CLvlGoogle;->mIsCustomError:Z

    .line 183
    invoke-virtual {p0, v1, v1}, Lcom/com2us/arm/CLvlGoogle;->onResult(ZI)V

    .line 184
    return-void
.end method

.method public excute()V
    .locals 10

    .prologue
    const/4 v4, 0x1

    const/4 v9, 0x0

    .line 52
    iget-object v3, p0, Lcom/com2us/arm/CLvlGoogle;->mPublicKey:Ljava/lang/String;

    if-nez v3, :cond_1

    .line 54
    iput-boolean v4, p0, Lcom/com2us/arm/CLvlGoogle;->mIsCustomError:Z

    .line 55
    invoke-virtual {p0, v9, v4}, Lcom/com2us/arm/CLvlGoogle;->onResult(ZI)V

    .line 82
    :cond_0
    :goto_0
    return-void

    .line 60
    :cond_1
    const/16 v3, 0x14

    new-array v2, v3, [B

    fill-array-data v2, :array_0

    .line 61
    .local v2, "salt":[B
    iget-object v3, p0, Lcom/com2us/arm/CLvlGoogle;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "android_id"

    invoke-static {v3, v4}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 63
    .local v0, "deviceId":Ljava/lang/String;
    iget-object v3, p0, Lcom/com2us/arm/CLvlGoogle;->mLicenseChecker:Lcom/android/vending/licensing/LicenseChecker;

    if-nez v3, :cond_2

    .line 68
    :try_start_0
    new-instance v3, Lcom/android/vending/licensing/LicenseChecker;

    iget-object v4, p0, Lcom/com2us/arm/CLvlGoogle;->mActivity:Landroid/app/Activity;

    new-instance v5, Lcom/android/vending/licensing/ServerManagedPolicy;

    iget-object v6, p0, Lcom/com2us/arm/CLvlGoogle;->mActivity:Landroid/app/Activity;

    new-instance v7, Lcom/android/vending/licensing/AESObfuscator;

    iget-object v8, p0, Lcom/com2us/arm/CLvlGoogle;->mActivity:Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v2, v8, v0}, Lcom/android/vending/licensing/AESObfuscator;-><init>([BLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v5, v6, v7}, Lcom/android/vending/licensing/ServerManagedPolicy;-><init>(Landroid/content/Context;Lcom/android/vending/licensing/Obfuscator;)V

    iget-object v6, p0, Lcom/com2us/arm/CLvlGoogle;->mPublicKey:Ljava/lang/String;

    invoke-direct {v3, v4, v5, v6}, Lcom/android/vending/licensing/LicenseChecker;-><init>(Landroid/content/Context;Lcom/android/vending/licensing/Policy;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/com2us/arm/CLvlGoogle;->mLicenseChecker:Lcom/android/vending/licensing/LicenseChecker;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    :cond_2
    :goto_1
    iget-object v3, p0, Lcom/com2us/arm/CLvlGoogle;->mLicenseChecker:Lcom/android/vending/licensing/LicenseChecker;

    if-eqz v3, :cond_0

    .line 80
    iget-object v3, p0, Lcom/com2us/arm/CLvlGoogle;->mLicenseChecker:Lcom/android/vending/licensing/LicenseChecker;

    invoke-virtual {v3, p0}, Lcom/android/vending/licensing/LicenseChecker;->checkAccess(Lcom/android/vending/licensing/LicenseCheckerCallback;)V

    goto :goto_0

    .line 70
    :catch_0
    move-exception v1

    .line 72
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 73
    const/4 v3, 0x2

    invoke-virtual {p0, v9, v3}, Lcom/com2us/arm/CLvlGoogle;->onResult(ZI)V

    goto :goto_1

    .line 60
    nop

    :array_0
    .array-data 1
        -0x2et
        0x41t
        0x1et
        -0x80t
        -0x67t
        -0x39t
        0x4at
        -0x40t
        0x33t
        0x58t
        -0x5ft
        -0x2dt
        0x4dt
        -0x75t
        -0x24t
        -0x71t
        -0xbt
        0x20t
        -0x40t
        0x59t
    .end array-data
.end method

.method public getDialogMessage(I)Ljava/lang/String;
    .locals 4
    .param p1, "errorCode"    # I

    .prologue
    .line 115
    iget-boolean v0, p0, Lcom/com2us/arm/CLvlGoogle;->mIsCustomError:Z

    if-nez v0, :cond_0

    .line 117
    const-string v0, "Application error: %1$s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {}, Lcom/android/vending/licensing/LicenseCheckerCallback$ApplicationErrorCode;->values()[Lcom/android/vending/licensing/LicenseCheckerCallback$ApplicationErrorCode;

    move-result-object v3

    aget-object v3, v3, p1

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 132
    :goto_0
    return-object v0

    .line 121
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected error occurred("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 124
    :pswitch_0
    const-string v0, "This application is not licensed. Please purchase it from Android Market."

    goto :goto_0

    .line 126
    :pswitch_1
    const-string v0, "The public key is NULL. Please use this module after input your account\'s public key."

    goto :goto_0

    .line 128
    :pswitch_2
    const-string v0, "Creating LicenseChecker is failed. Check Exception log."

    goto :goto_0

    .line 121
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method protected getDialogTitle(I)Ljava/lang/String;
    .locals 1
    .param p1, "errorCode"    # I

    .prologue
    .line 97
    iget-boolean v0, p0, Lcom/com2us/arm/CLvlGoogle;->mIsCustomError:Z

    if-eqz v0, :cond_0

    .line 102
    packed-switch p1, :pswitch_data_0

    .line 109
    :cond_0
    const-string v0, "License checking failed"

    :goto_0
    return-object v0

    .line 105
    :pswitch_0
    const-string v0, "Application not licensed"

    goto :goto_0

    .line 102
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public getVersion()I
    .locals 1

    .prologue
    .line 46
    const/16 v0, 0xc9

    return v0
.end method

.method protected onRelease()V
    .locals 1

    .prologue
    .line 87
    iget-object v0, p0, Lcom/com2us/arm/CLvlGoogle;->mLicenseChecker:Lcom/android/vending/licensing/LicenseChecker;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/com2us/arm/CLvlGoogle;->mLicenseChecker:Lcom/android/vending/licensing/LicenseChecker;

    invoke-virtual {v0}, Lcom/android/vending/licensing/LicenseChecker;->onDestroy()V

    .line 90
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/arm/CLvlGoogle;->mLicenseChecker:Lcom/android/vending/licensing/LicenseChecker;

    .line 92
    :cond_0
    return-void
.end method

.method public release()V
    .locals 1

    .prologue
    .line 39
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/arm/CLvlGoogle;->mPublicKey:Ljava/lang/String;

    .line 40
    invoke-super {p0}, Lcom/com2us/arm/CArmBase;->release()V

    .line 41
    return-void
.end method

.method protected setDialog(Landroid/app/AlertDialog$Builder;)V
    .locals 2
    .param p1, "dialogBuilder"    # Landroid/app/AlertDialog$Builder;

    .prologue
    .line 138
    const-string v0, "Buy app"

    new-instance v1, Lcom/com2us/arm/CLvlGoogle$1;

    invoke-direct {v1, p0}, Lcom/com2us/arm/CLvlGoogle$1;-><init>(Lcom/com2us/arm/CLvlGoogle;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 150
    const-string v0, "Retry"

    new-instance v1, Lcom/com2us/arm/CLvlGoogle$2;

    invoke-direct {v1, p0}, Lcom/com2us/arm/CLvlGoogle$2;-><init>(Lcom/com2us/arm/CLvlGoogle;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 160
    const-string v0, "Exit"

    new-instance v1, Lcom/com2us/arm/CLvlGoogle$3;

    invoke-direct {v1, p0}, Lcom/com2us/arm/CLvlGoogle$3;-><init>(Lcom/com2us/arm/CLvlGoogle;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 169
    return-void
.end method
