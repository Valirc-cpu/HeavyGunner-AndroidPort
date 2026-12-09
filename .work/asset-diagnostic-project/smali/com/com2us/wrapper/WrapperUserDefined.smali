.class public Lcom/com2us/wrapper/WrapperUserDefined;
.super Ljava/lang/Object;
.source "WrapperUserDefined.java"


# static fields
.field private static activity:Lcom/com2us/game/MainActivity;

.field private static wrapperUserDefined:Lcom/com2us/wrapper/WrapperUserDefined;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 15
    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/wrapper/WrapperUserDefined;->activity:Lcom/com2us/game/MainActivity;

    .line 17
    new-instance v0, Lcom/com2us/wrapper/WrapperUserDefined;

    invoke-direct {v0}, Lcom/com2us/wrapper/WrapperUserDefined;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/WrapperUserDefined;->wrapperUserDefined:Lcom/com2us/wrapper/WrapperUserDefined;

    .line 14
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static FlurryEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p0, "eventID"    # Ljava/lang/String;
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x1

    .line 52
    const/4 v1, 0x2

    new-array v0, v1, [Ljava/lang/String;

    .line 53
    .local v0, "strData":[Ljava/lang/String;
    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 54
    aput-object p1, v0, v4

    .line 55
    const-string v1, "KDW"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "KDW event : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    invoke-static {p0, v4, v0}, Lcom/com2us/wrapper/WrapperStatistics;->FlurrySend(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 69
    return-void
.end method

.method public static GetDeviceModel()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 40
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method public static GotoGetFullVersion()V
    .locals 3

    .prologue
    .line 44
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    .line 45
    const-string v2, "market://details?id=com.com2us.HG"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 44
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 46
    .local v0, "marketIntent":Landroid/content/Intent;
    sget-object v1, Lcom/com2us/wrapper/WrapperUserDefined;->activity:Lcom/com2us/game/MainActivity;

    invoke-virtual {v1, v0}, Lcom/com2us/game/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 47
    return-void
.end method

.method public static GotoMoreGames()V
    .locals 4

    .prologue
    .line 34
    sget-object v2, Lcom/com2us/wrapper/WrapperUserDefined;->activity:Lcom/com2us/game/MainActivity;

    invoke-virtual {v2}, Lcom/com2us/game/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f090112

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 35
    .local v0, "COM2US_URI":Ljava/lang/String;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 36
    .local v1, "marketIntent":Landroid/content/Intent;
    sget-object v2, Lcom/com2us/wrapper/WrapperUserDefined;->activity:Lcom/com2us/game/MainActivity;

    invoke-virtual {v2, v1}, Lcom/com2us/game/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 37
    return-void
.end method

.method public static SetTouchListener(Z)V
    .locals 1
    .param p0, "isSingle"    # Z

    .prologue
    .line 72
    invoke-static {}, Lcom/com2us/wrapper/WrapperEventHandler;->getInstance()Lcom/com2us/wrapper/WrapperEventHandler;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/com2us/wrapper/WrapperEventHandler;->setTouchListener(Z)V

    .line 73
    return-void
.end method

.method public static YOUR_CUSTOM_FUNCTION()V
    .locals 2

    .prologue
    .line 27
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "THIS IS YOUR_CUSTOM_FUNCTION()!!!!!!"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 28
    return-void
.end method

.method public static getInstance()Lcom/com2us/wrapper/WrapperUserDefined;
    .locals 1

    .prologue
    .line 19
    sget-object v0, Lcom/com2us/wrapper/WrapperUserDefined;->wrapperUserDefined:Lcom/com2us/wrapper/WrapperUserDefined;

    return-object v0
.end method


# virtual methods
.method public setActivity(Lcom/com2us/game/MainActivity;)V
    .locals 0
    .param p1, "_activity"    # Lcom/com2us/game/MainActivity;

    .prologue
    .line 23
    sput-object p1, Lcom/com2us/wrapper/WrapperUserDefined;->activity:Lcom/com2us/game/MainActivity;

    .line 24
    return-void
.end method
