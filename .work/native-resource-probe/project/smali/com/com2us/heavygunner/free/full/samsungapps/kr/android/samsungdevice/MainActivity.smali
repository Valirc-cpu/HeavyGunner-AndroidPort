.class public Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;
.super Lcom/com2us/game/MainActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/samsung/zirconia/LicenseCheckListener;


# instance fields
.field Msg:Ljava/lang/String;

.field zirconia:Lcom/samsung/zirconia/Zirconia;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Lcom/com2us/game/MainActivity;-><init>()V

    return-void
.end method

.method private InitializeSecurityModule()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 47
    new-instance v0, Lcom/samsung/zirconia/Zirconia;

    invoke-direct {v0, p0}, Lcom/samsung/zirconia/Zirconia;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->zirconia:Lcom/samsung/zirconia/Zirconia;

    .line 52
    iget-object v0, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->zirconia:Lcom/samsung/zirconia/Zirconia;

    invoke-virtual {v0, p0}, Lcom/samsung/zirconia/Zirconia;->setLicenseCheckListener(Lcom/samsung/zirconia/LicenseCheckListener;)V

    .line 53
    iget-object v0, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->zirconia:Lcom/samsung/zirconia/Zirconia;

    invoke-virtual {v0, v1, v1}, Lcom/samsung/zirconia/Zirconia;->checkLicense(ZZ)V

    .line 55
    return-void
.end method


# virtual methods
.method public licenseCheckedAsInvalid()V
    .locals 2

    .prologue
    .line 74
    sget-boolean v0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->isKor:Z

    if-eqz v0, :cond_0

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\uc778\uc99d \uc2e4\ud328 ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->zirconia:Lcom/samsung/zirconia/Zirconia;

    invoke-virtual {v1}, Lcom/samsung/zirconia/Zirconia;->getError()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->Msg:Ljava/lang/String;

    .line 80
    :goto_0
    new-instance v0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$1;-><init>(Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 87
    const-string v0, "Zirconia"

    const-string v1, "License is invalid"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    iget-object v0, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->zirconia:Lcom/samsung/zirconia/Zirconia;

    invoke-virtual {v0}, Lcom/samsung/zirconia/Zirconia;->getError()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 123
    const-string v0, "Zirconia"

    const-string v1, "default"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    :goto_1
    return-void

    .line 77
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "License is invalid ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->zirconia:Lcom/samsung/zirconia/Zirconia;

    invoke-virtual {v1}, Lcom/samsung/zirconia/Zirconia;->getError()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->Msg:Ljava/lang/String;

    goto :goto_0

    .line 90
    :sswitch_0
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_APPLICATION_MODIFIED (82)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 93
    :sswitch_1
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_CANNOT_CHECKD (31)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 96
    :sswitch_2
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_CLIENT_MISMATCH (21)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 99
    :sswitch_3
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_INVALID_VALUE (23)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 102
    :sswitch_4
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_KEY_CREATION_FAILED (81)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 105
    :sswitch_5
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_LICENSE_MISMATCH (50)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 108
    :sswitch_6
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_NOT_PURCHASED (11)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 111
    :sswitch_7
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_RECEIVE_FAILED (61)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 114
    :sswitch_8
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_SEND_FAILED (62)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 117
    :sswitch_9
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_SERVER_MISMATCH (71)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 120
    :sswitch_a
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_VERSION_MISMATCH (22)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 88
    nop

    :sswitch_data_0
    .sparse-switch
        0xb -> :sswitch_6
        0x15 -> :sswitch_2
        0x16 -> :sswitch_a
        0x17 -> :sswitch_3
        0x1f -> :sswitch_1
        0x32 -> :sswitch_5
        0x3d -> :sswitch_7
        0x3e -> :sswitch_8
        0x47 -> :sswitch_9
        0x51 -> :sswitch_4
        0x52 -> :sswitch_0
    .end sparse-switch
.end method

.method public licenseCheckedAsValid()V
    .locals 2

    .prologue
    .line 61
    const-string v0, "Zirconia"

    const-string v1, "License is valid"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iget-object v0, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->zirconia:Lcom/samsung/zirconia/Zirconia;

    invoke-virtual {v0}, Lcom/samsung/zirconia/Zirconia;->getError()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 67
    const-string v0, "Zirconia"

    const-string v1, "default"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :goto_0
    return-void

    .line 64
    :pswitch_0
    const-string v0, "Zirconia"

    const-string v1, "Zirconia.EZIRCONIA_SUCCESS (0)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 62
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 24
    sput-object p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->activity:Lcom/com2us/game/MainActivity;

    .line 25
    sput-boolean v2, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->isKor:Z

    .line 26
    const-string v0, "http://m.com2us.com/ko/main/android/samsung"

    sput-object v0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->moreGamesURL:Ljava/lang/String;

    .line 27
    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->customPackageName:Ljava/lang/String;

    .line 28
    const-string v0, "66SXIMMTDA9X7AN81Z5I"

    sput-object v0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->flurryKey:Ljava/lang/String;

    .line 30
    iput-boolean v2, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->enablePushNotification:Z

    .line 31
    iput-boolean v1, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->isUsingPushTestServer:Z

    .line 32
    iput-boolean v1, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->isUsingHubTestServer:Z

    .line 33
    iput-boolean v1, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->isUsingNoticeTestServer:Z

    .line 37
    invoke-super {p0, p1}, Lcom/com2us/game/MainActivity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-direct {p0}, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->InitializeSecurityModule()V

    .line 41
    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 3
    .param p1, "id"    # I

    .prologue
    .line 131
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 132
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 133
    const v1, 0x7f020056

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 134
    const-string v1, "DRM"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 135
    iget-object v1, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->Msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 136
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 137
    const-string v1, "OK"

    new-instance v2, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$2;

    invoke-direct {v2, p0}, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$2;-><init>(Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 142
    new-instance v1, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$3;

    invoke-direct {v1, p0}, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$3;-><init>(Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 147
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 149
    :goto_0
    return-object v0

    :cond_0
    invoke-super {p0, p1}, Lcom/com2us/game/MainActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0
.end method
