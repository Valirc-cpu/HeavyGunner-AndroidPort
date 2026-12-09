.class public Lcom/com2us/wrapper/WrapperData;
.super Ljava/lang/Object;
.source "WrapperData.java"


# static fields
.field public static GAME_ASSETS_PATH:Ljava/lang/String;

.field public static RES_NAME_APPEND:Ljava/lang/String;

.field private static wrapperData:Lcom/com2us/wrapper/WrapperData;


# instance fields
.field private apkFilePath:Ljava/lang/String;

.field private assetmgr:Landroid/content/res/AssetManager;

.field private bAppRunning:Z

.field private packageName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 15
    const-string v0, "common/game_res"

    sput-object v0, Lcom/com2us/wrapper/WrapperData;->GAME_ASSETS_PATH:Ljava/lang/String;

    .line 16
    const-string v0, ".jpg"

    sput-object v0, Lcom/com2us/wrapper/WrapperData;->RES_NAME_APPEND:Ljava/lang/String;

    .line 18
    new-instance v0, Lcom/com2us/wrapper/WrapperData;

    invoke-direct {v0}, Lcom/com2us/wrapper/WrapperData;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/WrapperData;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object v0, p0, Lcom/com2us/wrapper/WrapperData;->packageName:Ljava/lang/String;

    .line 11
    iput-object v0, p0, Lcom/com2us/wrapper/WrapperData;->apkFilePath:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lcom/com2us/wrapper/WrapperData;->assetmgr:Landroid/content/res/AssetManager;

    .line 13
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/wrapper/WrapperData;->bAppRunning:Z

    .line 8
    return-void
.end method

.method public static getInstance()Lcom/com2us/wrapper/WrapperData;
    .locals 1

    .prologue
    .line 20
    sget-object v0, Lcom/com2us/wrapper/WrapperData;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    return-object v0
.end method


# virtual methods
.method public getApkFilePath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperData;->apkFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getAssetManager()Landroid/content/res/AssetManager;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperData;->assetmgr:Landroid/content/res/AssetManager;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperData;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public isAppRunning()Z
    .locals 1

    .prologue
    .line 32
    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperData;->bAppRunning:Z

    return v0
.end method

.method public setApkFilePath(Ljava/lang/String;)V
    .locals 0
    .param p1, "_apkFilePath"    # Ljava/lang/String;

    .prologue
    .line 24
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperData;->apkFilePath:Ljava/lang/String;

    return-void
.end method

.method public setAppRunning(Z)V
    .locals 0
    .param p1, "AppRunning"    # Z

    .prologue
    .line 31
    iput-boolean p1, p0, Lcom/com2us/wrapper/WrapperData;->bAppRunning:Z

    return-void
.end method

.method public setAssetManager(Landroid/content/res/AssetManager;)V
    .locals 0
    .param p1, "_assetmgr"    # Landroid/content/res/AssetManager;

    .prologue
    .line 25
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperData;->assetmgr:Landroid/content/res/AssetManager;

    return-void
.end method

.method public setPackageName(Ljava/lang/String;)V
    .locals 0
    .param p1, "_packageName"    # Ljava/lang/String;

    .prologue
    .line 23
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperData;->packageName:Ljava/lang/String;

    return-void
.end method
