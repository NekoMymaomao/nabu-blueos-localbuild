.method public final layoutArona(Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;)V
    .locals 4

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    iget-object v0, v0, Lorg/blueos/arona/AronaView;->viewport:Lorg/blueos/arona/AronaView$Viewport;

    iget v1, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->h:F

    invoke-static {p0}, Lorg/blueos/arona/BlueOSAronaFit;->scale(Landroid/view/View;)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v2, v1

    iget v3, v0, Lorg/blueos/arona/AronaView$Viewport;->w:F

    mul-float/2addr v2, v3

    iget v0, v0, Lorg/blueos/arona/AronaView$Viewport;->h:F

    div-float/2addr v2, v0

    float-to-int v0, v2

    iget-object v2, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget v1, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->cx:F

    invoke-static {p0}, Lorg/blueos/arona/BlueOSAronaFit;->center(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/high16 v1, 0x3f000000    # 0.5f

    :cond_1
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    sub-float/2addr v1, v0

    float-to-int v0, v1

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget p1, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->top:F

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
