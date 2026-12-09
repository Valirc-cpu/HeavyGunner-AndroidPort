.class public Lcom/com2us/module/activeuser/useragree/UserAgreeManager;
.super Ljava/lang/Object;
.source "UserAgreeManager.java"

# interfaces
.implements Lcom/com2us/module/activeuser/useragree/IUserAgreeConstData;
.implements Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;
.implements Lcom/com2us/module/activeuser/ActiveUserModule;


# static fields
.field private static agreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

.field private static termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;


# instance fields
.field private backgroundImageName:Ljava/lang/String;

.field private closeBitmap:Landroid/graphics/Bitmap;

.field dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

.field private enable:Z

.field private logger:Lcom/com2us/module/util/Logger;

.field private logoBitmap:Landroid/graphics/Bitmap;

.field private mainActivity:Landroid/app/Activity;

.field private uiType:I

.field private userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 22
    invoke-static {}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getInstance()Lcom/com2us/module/activeuser/useragree/TermsManager;

    move-result-object v0

    sput-object v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;

    .line 35
    new-instance v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    invoke-direct {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;-><init>()V

    sput-object v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->agreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    .line 18
    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->mainActivity:Landroid/app/Activity;

    .line 24
    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->backgroundImageName:Ljava/lang/String;

    .line 29
    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

    .line 30
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->enable:Z

    .line 70
    return-void
.end method

.method private LogV(Ljava/lang/String;)V
    .locals 1
    .param p1, "log"    # Ljava/lang/String;

    .prologue
    .line 235
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v0, p1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 237
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->mainActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 24
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->backgroundImageName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;)I
    .locals 1

    .prologue
    .line 251
    iget v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    return v0
.end method

.method static synthetic access$3(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;)Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logoBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static synthetic access$4(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;)Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->closeBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public static getInstance()Lcom/com2us/module/activeuser/useragree/UserAgreeManager;
    .locals 1

    .prologue
    .line 38
    sget-object v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->agreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    return-object v0
.end method

.method private loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3
    .param p1, "filePath"    # Ljava/lang/String;

    .prologue
    .line 57
    const/4 v0, 0x0

    .line 59
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    :try_start_0
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 67
    :goto_0
    return-object v0

    .line 60
    :catch_0
    move-exception v1

    .line 62
    .local v1, "e1":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 63
    if-eqz v0, :cond_0

    .line 64
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 65
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private loadBitmaps()V
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logoBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 51
    const-string v0, "common/ActiveUserImage/activeuser_logo.png"

    invoke-direct {p0, v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logoBitmap:Landroid/graphics/Bitmap;

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->closeBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 53
    const-string v0, "common/ActiveUserImage/activeuser_close_button.png"

    invoke-direct {p0, v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->closeBitmap:Landroid/graphics/Bitmap;

    .line 54
    :cond_1
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 327
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logoBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 328
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 329
    :cond_0
    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logoBitmap:Landroid/graphics/Bitmap;

    .line 330
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->closeBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 331
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->closeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 332
    :cond_1
    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->closeBitmap:Landroid/graphics/Bitmap;

    .line 333
    return-void
.end method

.method public execute()V
    .locals 0

    .prologue
    .line 248
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->showAgreementPage()V

    .line 249
    return-void
.end method

.method public getActivity()Landroid/app/Activity;
    .locals 1

    .prologue
    .line 94
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->mainActivity:Landroid/app/Activity;

    return-object v0
.end method

.method public getAgreementState()Z
    .locals 2

    .prologue
    .line 132
    const-string v1, "userinfo_agree_privacy"

    invoke-static {v1}, Lcom/com2us/module/activeuser/ActiveUserProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 133
    .local v0, "userInfoAgree":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 134
    const/4 v1, 0x1

    .line 136
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getTermsMessage(I)[B
    .locals 4
    .param p1, "type"    # I

    .prologue
    .line 119
    :try_start_0
    sget-object v2, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;

    invoke-virtual {v2, p1}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getData(I)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v1, v2, v3

    .line 122
    .local v1, "message":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 126
    .end local v1    # "message":Ljava/lang/String;
    :goto_0
    return-object v2

    .line 123
    :catch_0
    move-exception v0

    .line 124
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 126
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public getTermsTitle(I)[B
    .locals 4
    .param p1, "type"    # I

    .prologue
    .line 106
    :try_start_0
    sget-object v2, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;

    invoke-virtual {v2, p1}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getData(I)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v1, v2, v3

    .line 109
    .local v1, "title":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 113
    .end local v1    # "title":Ljava/lang/String;
    :goto_0
    return-object v2

    .line 110
    :catch_0
    move-exception v0

    .line 111
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 113
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public isExecutable()Z
    .locals 13

    .prologue
    const/4 v9, 0x1

    const/4 v10, 0x0

    .line 255
    iget-boolean v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->enable:Z

    if-nez v8, :cond_1

    .line 256
    iget-object v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logger:Lcom/com2us/module/util/Logger;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "[UserAgreeManager][isExecutable] false : disable"

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 314
    :cond_0
    :goto_0
    return v10

    .line 260
    :cond_1
    const/16 v8, 0xa

    invoke-static {v8}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v5

    .line 261
    .local v5, "phoneNumber":Ljava/lang/String;
    const/4 v1, 0x1

    .line 262
    .local v1, "isPhone":Z
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_3

    .line 263
    :cond_2
    const/4 v1, 0x0

    .line 266
    :cond_3
    iput v10, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    .line 267
    invoke-static {}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getInstance()Lcom/com2us/module/activeuser/useragree/TermsManager;

    move-result-object v6

    .line 269
    .local v6, "tm":Lcom/com2us/module/activeuser/useragree/TermsManager;
    const-string v8, "userinfo_agree_version_code"

    invoke-static {v8}, Lcom/com2us/module/activeuser/ActiveUserProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 273
    .local v7, "userInfoAgreeVersionCode":Ljava/lang/String;
    iget-object v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v6, v8}, Lcom/com2us/module/activeuser/useragree/TermsManager;->readResourceXML(Landroid/app/Activity;)V

    .line 275
    const/4 v0, 0x0

    .line 277
    .local v0, "isExistUpdatedVesrion":Z
    if-eqz v7, :cond_4

    .line 278
    const/4 v0, 0x1

    .line 296
    :cond_4
    if-nez v0, :cond_7

    .line 298
    invoke-virtual {v6, v10}, Lcom/com2us/module/activeuser/useragree/TermsManager;->isTerms(I)Z

    move-result v3

    .line 299
    .local v3, "isTermsService":Z
    invoke-virtual {v6, v9}, Lcom/com2us/module/activeuser/useragree/TermsManager;->isTerms(I)Z

    move-result v2

    .line 300
    .local v2, "isTermsPrivacy":Z
    const/4 v8, 0x2

    invoke-virtual {v6, v8}, Lcom/com2us/module/activeuser/useragree/TermsManager;->isTerms(I)Z

    move-result v4

    .line 302
    .local v4, "isTermsSms":Z
    if-eqz v3, :cond_5

    .line 303
    iput v9, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    .line 305
    :cond_5
    if-eqz v2, :cond_6

    .line 306
    iget v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    add-int/lit8 v8, v8, 0x2

    iput v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    .line 308
    :cond_6
    if-eqz v4, :cond_7

    if-eqz v1, :cond_7

    if-eqz v2, :cond_7

    .line 309
    iget v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    shl-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    .line 312
    .end local v2    # "isTermsPrivacy":Z
    .end local v3    # "isTermsService":Z
    .end local v4    # "isTermsSms":Z
    :cond_7
    iget-object v11, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logger:Lcom/com2us/module/util/Logger;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v8, "[UserAgreeManager][isExecutable]"

    invoke-direct {v12, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    if-eqz v8, :cond_8

    move v8, v9

    :goto_1
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v12, " , PropertyUserInfoAgreeVersionCode="

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v12, " , ResourceVersionCode="

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v6}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getVersionCode()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 313
    iget-object v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logger:Lcom/com2us/module/util/Logger;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "[UserAgreeManager][isExecutable]uiType="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v12, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 314
    iget v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->uiType:I

    if-eqz v8, :cond_0

    move v10, v9

    goto/16 :goto_0

    :cond_8
    move v8, v10

    .line 312
    goto :goto_1
.end method

.method public onUserAgreeResult(I)V
    .locals 1
    .param p1, "callbackMsg"    # I

    .prologue
    .line 241
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

    if-eqz v0, :cond_0

    .line 242
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

    invoke-interface {v0, p1}, Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;->onUserAgreeResult(I)V

    .line 244
    :cond_0
    return-void
.end method

.method public responseNetwork(Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;)V
    .locals 2
    .param p1, "data"    # Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;

    .prologue
    .line 320
    iget-boolean v0, p1, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedUserAgree:Z

    if-eqz v0, :cond_0

    .line 321
    const-string v0, "userinfo_agree_privacy"

    const-string v1, "COMPLETED"

    invoke-static {v0, v1}, Lcom/com2us/module/activeuser/ActiveUserProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    :cond_0
    return-void
.end method

.method public setBackgroundImage(Ljava/lang/String;)V
    .locals 0
    .param p1, "imageName"    # Ljava/lang/String;

    .prologue
    .line 142
    iput-object p1, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->backgroundImageName:Ljava/lang/String;

    .line 143
    return-void
.end method

.method public setEnable()V
    .locals 2

    .prologue
    .line 98
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[UserAgreeManager][setEnable]"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 99
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->enable:Z

    .line 100
    return-void
.end method

.method public setParameter(Landroid/app/Activity;Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;Lcom/com2us/module/util/Logger;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "userAgreeNotifier"    # Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;
    .param p3, "logger"    # Lcom/com2us/module/util/Logger;

    .prologue
    .line 42
    iput-object p1, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->mainActivity:Landroid/app/Activity;

    .line 43
    iput-object p2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

    .line 44
    iput-object p3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->logger:Lcom/com2us/module/util/Logger;

    .line 45
    invoke-direct {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->loadBitmaps()V

    .line 46
    return-void
.end method

.method public setTerms(I[B[B)V
    .locals 3
    .param p1, "type"    # I
    .param p2, "title"    # [B
    .param p3, "message"    # [B

    .prologue
    .line 160
    invoke-static {}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getInstance()Lcom/com2us/module/activeuser/useragree/TermsManager;

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p2}, Ljava/lang/String;-><init>([B)V

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p3}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, p1, v1, v2}, Lcom/com2us/module/activeuser/useragree/TermsManager;->setTerms(ILjava/lang/String;Ljava/lang/String;)V

    .line 162
    return-void
.end method

.method public showAgreementPage()V
    .locals 2

    .prologue
    .line 212
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$1;

    invoke-direct {v1, p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$1;-><init>(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 228
    return-void
.end method

.method public showUserAgreeTerms(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 338
    const-string v0, "http://m.member.com2us.com/mobilepolicy2.c2s"

    .line 339
    .local v0, "url":Ljava/lang/String;
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->mainActivity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;

    invoke-direct {v2, p0, p1}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;-><init>(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 354
    return-void
.end method
