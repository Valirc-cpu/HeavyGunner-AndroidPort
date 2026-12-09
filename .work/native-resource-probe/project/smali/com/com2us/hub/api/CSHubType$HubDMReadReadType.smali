.class public final enum Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/CSHubType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HubDMReadReadType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum HubDMReadReadType_MessageIdList:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

.field public static final enum HubDMReadReadType_Range:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

.field public static final enum HubDMReadReadType_UnopenedItem:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

.field public static final enum HubDMReadReadType_Unread:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

.field public static final enum HubDMReadReadType_UpdateTime:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

.field private static final synthetic a:[Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    const-string v1, "HubDMReadReadType_UnopenedItem"

    const-string v2, "unopened_item"

    invoke-direct {v0, v1, v3, v2}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_UnopenedItem:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    const-string v1, "HubDMReadReadType_Unread"

    const-string v2, "unread"

    invoke-direct {v0, v1, v4, v2}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_Unread:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    const-string v1, "HubDMReadReadType_MessageIdList"

    const-string v2, "msgid_list"

    invoke-direct {v0, v1, v5, v2}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_MessageIdList:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    const-string v1, "HubDMReadReadType_UpdateTime"

    const-string v2, "updatetime"

    invoke-direct {v0, v1, v6, v2}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_UpdateTime:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    const-string v1, "HubDMReadReadType_Range"

    const-string v2, "range"

    invoke-direct {v0, v1, v7, v2}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_Range:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_UnopenedItem:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_Unread:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_MessageIdList:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_UpdateTime:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_Range:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    aput-object v1, v0, v7

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->a:[Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->a:Ljava/lang/String;

    return-void
.end method

.method public static getEnum(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;
    .locals 5

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->values()[Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-lt v1, v3, :cond_1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_UnopenedItem:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    :cond_0
    return-object v0

    :cond_1
    aget-object v0, v2, v1

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->getCode()Ljava/lang/String;

    move-result-object v4

    if-eq v4, p0, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public static getEnumByCString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;
    .locals 5

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->values()[Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-lt v1, v3, :cond_1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->HubDMReadReadType_UnopenedItem:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    :cond_0
    return-object v0

    :cond_1
    aget-object v0, v2, v1

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;
    .locals 1

    const-class v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->a:[Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->a:Ljava/lang/String;

    return-object v0
.end method
