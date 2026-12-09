.class public final enum Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/CSHubType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HubAccountInfoType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum HubAccountInfoType_AccessLevel:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field public static final enum HubAccountInfoType_Birthday:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field public static final enum HubAccountInfoType_Blood:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field public static final enum HubAccountInfoType_Comment:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field public static final enum HubAccountInfoType_CountryCode:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field public static final enum HubAccountInfoType_Email:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field public static final enum HubAccountInfoType_Gender:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field public static final enum HubAccountInfoType_Password:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field public static final enum HubAccountInfoType_Phone:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field public static final enum HubAccountInfoType_Username:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field private static final synthetic a:[Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;


# instance fields
.field private a:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v8, 0x5

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_Email"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Email:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_Password"

    invoke-direct {v0, v1, v4, v5}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Password:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_Username"

    invoke-direct {v0, v1, v5, v6}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Username:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_Birthday"

    invoke-direct {v0, v1, v6, v7}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Birthday:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_CountryCode"

    invoke-direct {v0, v1, v7, v8}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_CountryCode:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_Phone"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v8, v2}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Phone:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_Comment"

    const/4 v2, 0x6

    const/16 v3, 0x8

    invoke-direct {v0, v1, v2, v3}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Comment:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_AccessLevel"

    const/4 v2, 0x7

    const/16 v3, 0x9

    invoke-direct {v0, v1, v2, v3}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_AccessLevel:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_Gender"

    const/16 v2, 0x8

    const/16 v3, 0xa

    invoke-direct {v0, v1, v2, v3}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Gender:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const-string v1, "HubAccountInfoType_Blood"

    const/16 v2, 0x9

    const/16 v3, 0xb

    invoke-direct {v0, v1, v2, v3}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Blood:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const/16 v0, 0xa

    new-array v0, v0, [Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    const/4 v1, 0x0

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Email:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v2, v0, v1

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Password:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Username:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Birthday:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_CountryCode:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v1, v0, v7

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Phone:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v1, v0, v8

    const/4 v1, 0x6

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Comment:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_AccessLevel:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Gender:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Blood:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    aput-object v2, v0, v1

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->a:[Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->a:I

    return-void
.end method

.method public static getEnum(I)Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;
    .locals 5

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->values()[Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-lt v1, v3, :cond_1

    const/4 v0, 0x0

    :cond_0
    return-object v0

    :cond_1
    aget-object v0, v2, v1

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->getCode()I

    move-result v4

    if-eq v4, p0, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;
    .locals 1

    const-class v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->a:[Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getCode()I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->a:I

    return v0
.end method
