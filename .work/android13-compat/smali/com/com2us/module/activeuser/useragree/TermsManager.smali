.class public Lcom/com2us/module/activeuser/useragree/TermsManager;
.super Ljava/lang/Object;
.source "TermsManager.java"

# interfaces
.implements Lcom/com2us/module/activeuser/useragree/IUserAgreeConstData;


# static fields
.field private static termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;


# instance fields
.field private final agreementText:Ljava/lang/String;

.field private final confirmText:Ljava/lang/String;

.field final data:[[Ljava/lang/String;

.field private final detailText:Ljava/lang/String;

.field private final disagreementText:Ljava/lang/String;

.field private final errmsg:Ljava/lang/String;

.field private versionCode:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 10
    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/module/activeuser/useragree/TermsManager;->termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;

    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-string v0, "1"

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->versionCode:Ljava/lang/String;

    .line 26
    const-string v0, "\ud655\uc778"

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->confirmText:Ljava/lang/String;

    .line 27
    const-string v0, "\uc790\uc138\ud788"

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->detailText:Ljava/lang/String;

    .line 28
    const-string v0, "\ubaa8\ub4e0 \ud56d\ubaa9\uc744 \uccb4\ud06c\ud574\uc57c \ud569\ub2c8\ub2e4."

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->errmsg:Ljava/lang/String;

    .line 29
    const-string v0, "\ub3d9\uc758\ud569\ub2c8\ub2e4"

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->agreementText:Ljava/lang/String;

    .line 30
    const-string v0, "\uac70\uc808\ud569\ub2c8\ub2e4"

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->disagreementText:Ljava/lang/String;

    .line 162
    const/4 v0, 0x3

    new-array v0, v0, [[Ljava/lang/String;

    .line 164
    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "\ubaa8\ubc14\uc77c \uc11c\ube44\uc2a4 \uc774\uc6a9 \uc57d\uad00"

    aput-object v2, v1, v3

    .line 165
    const-string v2, "\uc774 \uc57d\uad00\uc740 \uc8fc\uc2dd\ud68c\uc0ac \ucef4\ud22c\uc2a4(\uc774\ud558 \"\ucef4\ud22c\uc2a4\"\ub77c \ud55c\ub2e4) \ub610\ub294 Com2uS USA Inc.(\uc774\ud558 \"Com2uS USA\"\ub77c \ud55c\ub2e4)\uc5d0\uc11c \uc81c\uacf5\ud558\ub294 \ubaa8\ubc14\uc77c \uac8c\uc784 \uc5b4\ud50c\ub9ac\ucf00\uc774\uc158(\uc774\ud558 \"\ucef4\ud22c\uc2a4\uc571\"\uc774\ub77c \ud569\ub2c8\ub2e4)\uc758 \uc774\uc6a9\uacfc \uad00\ub828\ud558\uc5ec \ucef4\ud22c\uc2a4 \ub610\ub294 Com2uS USA\uc640 \uace0\uac1d\uac04\uc758 \uad8c\ub9ac, \uc758\ubb34 \ubc0f \ud544\uc694\ud55c \uc81c\ubc18 \uc0ac\ud56d\uc744 \uc815\ud558\uace0 \uc788\uc2b5\ub2c8\ub2e4.\n\n\ucef4\ud22c\uc2a4\uc571 \uc774\uc6a9 \uc804\uc5d0 \uc774 \uc57d\uad00\uc744 \uc8fc\uc758 \uae4a\uac8c \uc77d\uc5b4 \ubcf4\uc2dc\uae30 \ubc14\ub77c\uba70, \ucef4\ud22c\uc2a4\uc571\uc744 \uc774\uc6a9\ud558\ub294 \uacbd\uc6b0 \uc774 \uc57d\uad00\uc5d0 \ub3d9\uc758\ud55c \uac83\uc73c\ub85c \uac04\uc8fc\ub429\ub2c8\ub2e4. \uc790\uc138\ud55c \ub0b4\uc6a9\uc740 >\uc790\uc138\ud788 \ub9c1\ud06c\ub97c \ud1b5\ud574 \ud655\uc778\ud558\uc138\uc694."

    aput-object v2, v1, v4

    aput-object v1, v0, v3

    .line 169
    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "\uac1c\uc778\uc815\ubcf4\uc758 \uc218\uc9d1 \ubc0f \uc774\uc6a9 \ub3d9\uc758"

    aput-object v2, v1, v3

    .line 170
    const-string v2, "\uc8fc\uc2dd\ud68c\uc0ac \ucef4\ud22c\uc2a4(\uc774\ud558 \"\ud68c\uc0ac\"\ub77c \ud569\ub2c8\ub2e4)\ub294 \uace0\uac1d\uc758 \uc6d0\ud65c\ud55c \uac8c\uc784 \uc774\uc6a9\uacfc \ud68c\uc0ac\uc758 \ub354 \ub098\uc740 \uac8c\uc784\uc11c\ube44\uc2a4\ub97c \uc704\ud558\uc5ec \ub2e4\uc74c\uacfc \uac19\uc774 \uace0\uac1d\uc758 \uac1c\uc778\uc815\ubcf4\ub97c \uc218\uc9d1, \uc774\uc6a9\ud568\uc5d0 \uc788\uc5b4\uc11c \uc815\ubcf4\ud1b5\uc2e0\ub9dd \uc774\uc6a9\ucd09\uc9c4 \ubc0f \uc815\ubcf4\ubcf4\ud638 \ub4f1\uc5d0 \uad00\ud55c \ubc95\ub960, \uac1c\uc778\uc815\ubcf4\ubcf4\ud638\ubc95 \ub4f1 \uad00\ub828 \ubc95\ub839\uc5d0 \ub530\ub77c \uc544\ub798\uc640 \uac19\uc774 \uac1c\uc778\uc815\ubcf4 \uc218\uc9d1 \ubc0f \uc774\uc6a9\uc5d0 \uad00\ud558\uc5ec \ub3d9\uc758\ub97c \ubc1b\uace0 \uc788\uc2b5\ub2c8\ub2e4. \uc790\uc138\ud55c \ub0b4\uc6a9\uc740 >\uc790\uc138\ud788 \ub9c1\ud06c\ub97c \ud1b5\ud574 \ud655\uc778\ud558\uc138\uc694.\n"

    aput-object v2, v1, v4

    aput-object v1, v0, v4

    .line 172
    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "SMS \uc218\uc2e0 \ub3d9\uc758"

    aput-object v2, v1, v3

    .line 173
    const-string v2, "\u321c\ucef4\ud22c\uc2a4\uc758 \ub2e4\uc591\ud55c \uac8c\uc784, \uc774\ubca4\ud2b8 \uc815\ubcf4\uc5d0 \ub300\ud55c SMS \uc218\uc2e0\uc5d0 \ub3d9\uc758\ud558\uc2dc\uaca0\uc2b5\ub2c8\uae4c?\n\uace0\uac1d\uaed8\uc11c SMS \uc218\uc2e0\uc5d0 \ub3d9\uc758\ud558\uc2dc\ub294 \uacbd\uc6b0 \u321c\ucef4\ud22c\uc2a4\ub294 SMS \ubc1c\uc1a1\uc744 \uc704\ud558\uc5ec SMS \ubc1c\uc1a1 \uc2dc \uace0\uac1d\uc758 \uc804\ud654\ubc88\ud638\ub97c \uc544\ub798\uc640 \uac19\uc774 \ucde8\uae09 \uc704\ud0c1\ud569\ub2c8\ub2e4. \uc790\uc138\ud55c \ub0b4\uc6a9\uc740 >\uc790\uc138\ud788 \ub9c1\ud06c\ub97c \ud1b5\ud574 \ud655\uc778\ud558\uc138\uc694."

    aput-object v2, v1, v4

    aput-object v1, v0, v5

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->data:[[Ljava/lang/String;

    .line 53
    return-void
.end method

.method public static getInstance()Lcom/com2us/module/activeuser/useragree/TermsManager;
    .locals 1

    .prologue
    .line 35
    sget-object v0, Lcom/com2us/module/activeuser/useragree/TermsManager;->termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;

    if-nez v0, :cond_0

    .line 37
    new-instance v0, Lcom/com2us/module/activeuser/useragree/TermsManager;

    invoke-direct {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;-><init>()V

    sput-object v0, Lcom/com2us/module/activeuser/useragree/TermsManager;->termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;

    .line 50
    :cond_0
    sget-object v0, Lcom/com2us/module/activeuser/useragree/TermsManager;->termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;

    return-object v0
.end method

.method private getStringFromResources(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "id"    # Ljava/lang/String;

    .prologue
    .line 158
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 159
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p2, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 158
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getTermsManager()Lcom/com2us/module/activeuser/useragree/TermsManager;
    .locals 1

    .prologue
    .line 17
    sget-object v0, Lcom/com2us/module/activeuser/useragree/TermsManager;->termsManager:Lcom/com2us/module/activeuser/useragree/TermsManager;

    return-object v0
.end method


# virtual methods
.method public getAgreementText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 114
    const-string v0, "\ub3d9\uc758\ud569\ub2c8\ub2e4"

    return-object v0
.end method

.method public getAllData()[[Ljava/lang/String;
    .locals 1

    .prologue
    .line 78
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->data:[[Ljava/lang/String;

    return-object v0
.end method

.method public getConfirmText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 102
    const-string v0, "\ud655\uc778"

    return-object v0
.end method

.method public getData(I)[Ljava/lang/String;
    .locals 1
    .param p1, "type"    # I

    .prologue
    .line 83
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->data:[[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getData()[[Ljava/lang/String;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->data:[[Ljava/lang/String;

    return-object v0
.end method

.method public getDetailText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 106
    const-string v0, "\uc790\uc138\ud788"

    return-object v0
.end method

.method public getDisagreementText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 118
    const-string v0, "\uac70\uc808\ud569\ub2c8\ub2e4"

    return-object v0
.end method

.method public getErrmsg()Ljava/lang/String;
    .locals 1

    .prologue
    .line 110
    const-string v0, "\ubaa8\ub4e0 \ud56d\ubaa9\uc744 \uccb4\ud06c\ud574\uc57c \ud569\ub2c8\ub2e4."

    return-object v0
.end method

.method public getVersionCode()Ljava/lang/String;
    .locals 1

    .prologue
    .line 122
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->versionCode:Ljava/lang/String;

    return-object v0
.end method

.method public isTerms(I)Z
    .locals 3
    .param p1, "type"    # I

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 69
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->data:[[Ljava/lang/String;

    aget-object v2, v2, p1

    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    .line 70
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->data:[[Ljava/lang/String;

    aget-object v2, v2, p1

    aget-object v2, v2, v0

    if-eqz v2, :cond_0

    .line 72
    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public readResourceXML(Landroid/app/Activity;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 155
    return-void
.end method

.method public setTerms(ILjava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "type"    # I
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "message"    # Ljava/lang/String;

    .prologue
    .line 57
    invoke-virtual {p0, p2}, Lcom/com2us/module/activeuser/useragree/TermsManager;->toNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 58
    .local v1, "t":Ljava/lang/String;
    invoke-virtual {p0, p3}, Lcom/com2us/module/activeuser/useragree/TermsManager;->toNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 60
    .local v0, "m":Ljava/lang/String;
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->data:[[Ljava/lang/String;

    aget-object v2, v2, p1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .end local v1    # "t":Ljava/lang/String;
    :goto_0
    aput-object v1, v2, v3

    .line 61
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->data:[[Ljava/lang/String;

    aget-object v2, v2, p1

    const/4 v3, 0x1

    if-nez v0, :cond_1

    .end local v0    # "m":Ljava/lang/String;
    :goto_1
    aput-object v0, v2, v3

    .line 62
    return-void

    .line 60
    .restart local v0    # "m":Ljava/lang/String;
    .restart local v1    # "t":Ljava/lang/String;
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 61
    .end local v1    # "t":Ljava/lang/String;
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method public setTermsEx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "confirmText"    # Ljava/lang/String;
    .param p2, "detailText"    # Ljava/lang/String;
    .param p3, "errmsg"    # Ljava/lang/String;
    .param p4, "agreementText"    # Ljava/lang/String;
    .param p5, "disagreementText"    # Ljava/lang/String;

    .prologue
    .line 92
    return-void
.end method

.method public setVersionCode(Ljava/lang/String;)V
    .locals 0
    .param p1, "code"    # Ljava/lang/String;

    .prologue
    .line 65
    iput-object p1, p0, Lcom/com2us/module/activeuser/useragree/TermsManager;->versionCode:Ljava/lang/String;

    .line 66
    return-void
.end method

.method public toNull(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 95
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_1

    .line 96
    :cond_0
    const/4 p1, 0x0

    .line 98
    .end local p1    # "str":Ljava/lang/String;
    :cond_1
    return-object p1
.end method
