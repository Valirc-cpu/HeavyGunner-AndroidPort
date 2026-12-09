.class public final enum Lcom/com2us/hub/api/CSHubType$IconPositionType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/CSHubType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "IconPositionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/api/CSHubType$IconPositionType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum HubIconPositionType_BottomLeft:Lcom/com2us/hub/api/CSHubType$IconPositionType;

.field public static final enum HubIconPositionType_BottomRight:Lcom/com2us/hub/api/CSHubType$IconPositionType;

.field public static final enum HubIconPositionType_TopLeft:Lcom/com2us/hub/api/CSHubType$IconPositionType;

.field public static final enum HubIconPositionType_TopRight:Lcom/com2us/hub/api/CSHubType$IconPositionType;

.field private static final synthetic a:[Lcom/com2us/hub/api/CSHubType$IconPositionType;


# instance fields
.field private a:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;

    const-string v1, "HubIconPositionType_TopLeft"

    invoke-direct {v0, v1, v2, v2}, Lcom/com2us/hub/api/CSHubType$IconPositionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_TopLeft:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;

    const-string v1, "HubIconPositionType_TopRight"

    invoke-direct {v0, v1, v3, v3}, Lcom/com2us/hub/api/CSHubType$IconPositionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_TopRight:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;

    const-string v1, "HubIconPositionType_BottomLeft"

    invoke-direct {v0, v1, v4, v4}, Lcom/com2us/hub/api/CSHubType$IconPositionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_BottomLeft:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;

    const-string v1, "HubIconPositionType_BottomRight"

    invoke-direct {v0, v1, v5, v5}, Lcom/com2us/hub/api/CSHubType$IconPositionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_BottomRight:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/com2us/hub/api/CSHubType$IconPositionType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_TopLeft:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_TopRight:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_BottomLeft:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_BottomRight:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    aput-object v1, v0, v5

    sput-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->a:[Lcom/com2us/hub/api/CSHubType$IconPositionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$IconPositionType;
    .locals 1

    const-class v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/api/CSHubType$IconPositionType;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->a:[Lcom/com2us/hub/api/CSHubType$IconPositionType;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/api/CSHubType$IconPositionType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getCode()I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->a:I

    return v0
.end method

.method public getEnum(I)Lcom/com2us/hub/api/CSHubType$IconPositionType;
    .locals 5

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$IconPositionType;->values()[Lcom/com2us/hub/api/CSHubType$IconPositionType;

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

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$IconPositionType;->getCode()I

    move-result v4

    if-eq v4, p1, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
