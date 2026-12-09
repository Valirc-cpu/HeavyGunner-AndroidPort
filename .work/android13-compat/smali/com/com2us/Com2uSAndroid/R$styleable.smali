.class public final Lcom/com2us/Com2uSAndroid/R$styleable;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/Com2uSAndroid/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final GalleryTheme:[I

.field public static final GalleryTheme_android_galleryItemBackground:I = 0x0

.field public static final GalleryTheme_android_galleryStyle:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 1168
    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/com2us/Com2uSAndroid/R$styleable;->GalleryTheme:[I

    .line 1155
    return-void

    .line 1168
    nop

    :array_0
    .array-data 4
        0x101004c
        0x1010070
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 1155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
