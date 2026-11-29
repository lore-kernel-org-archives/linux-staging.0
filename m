Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975670;
	b=OsZmBgv2mdiYaVQFyADG1GzuZa5pUwnWa+fHSisl0fKmkXkOQ80kxIAce2vyYMvp/uta
	 q+x5EtsTz0zG4ZcLr8cF/wuB38zRX8fR8XeAdOkbfSparzVkwyJSSwNBPu7AbGjaNVfO8
	 PIZTUIotp3jOzljTQa9PzNyann1W3XPpzYEIbbA0Olz8FCeFufEPCuFb81mOtZ8KUAEMR
	 PZk8hghoHI8fgafz/sXbMc+3Vsos8gDUDGR6HVb3D9hGFZDacZ0hcpUr7Bm5g55J2O5sz
	 Pz0usmngz1J4EcvYI1hEDEbINpWTfTL+2+tAiEuSfs0SJBl+8Xtwbxn6CRP298ZPS+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zzg2F3/m3lZDxwptPEvYRO1/FkyxV4f2F2aEsE/WXLo=;
	b=aB11eLyl44U5AdJk0hBoixXrkobm5EbNWbeqBPPmgg8XKZ2W9bAKoj1ES8JlfOqY9j/J
	 tKbBod6RXTk+EyRxEW5dPObl+mbqDQw7wsxB2/eHROQn12SUzLRZ5rJ/qSe08Ug2m/Gpx
	 G1jFzWJvyx3bwOUjIh0W/9L4DlCHKc+hbXKqgeXCmViw4RAvmUlC4Q5TLwVDgG5bCxKiL
	 U0VGUHHSkqDf5L1wiYfKjoUyyNYEIHhgVmssvAwsotn9H0auWgfbboDgvnC7NmvaEPP24
	 MEFwVjQlEJdaLRQ1ghh1D6eMpoGQjDuNoM+bjM7+m1gq1T2QzwV6sg7kJ7Iy9A7xgww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gseUzsfI;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F115606A69F
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F115606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gseUzsfI
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1551025666b.2
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975668; x=1796580468; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zzg2F3/m3lZDxwptPEvYRO1/FkyxV4f2F2aEsE/WXLo=;
        b=gseUzsfIngE1cCk/m/6LtXR9egDpaz5Uy2JqVD0jy7sZ1m8kNToixft+Qn5LueJUOq
         adRWgUlWBbXX5M1Bsl72nxy+Al4vNuX85QQ6e2e2ixt//o72hxMFrDZdviWXK92yTSGZ
         TUcz8xxcV4alDmUxT3YwvHwwHqPzo1YTuEDZa/4QqQBZsg1gCgfs5SkwpvooxG4UK0l8
         Jfk8apALrc/80VXXtfSvSaQ705ya81gmUdL6wMPzps3CsOaK+R1O3O0kRe1zJd83/Jcn
         kNIfo//0VHfv3VOxhktSp1pd7sXarD/NvZsS2e09qeNxUY3PwyEUk6Md7qVcR3ngRO5N
         lzSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975668; x=1796580468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zzg2F3/m3lZDxwptPEvYRO1/FkyxV4f2F2aEsE/WXLo=;
        b=1VunhNeO0Eg+O8Nk9AF+8pZKGhM1UvXyPUy8SyCJb5g2qgXbBV9A4jFQ7k6WUb9boa
         I+K7yqeeBeUIGSrkYcn1n9UPpAnTNsxqsO59Qbh8fJxiNa6poLeuFwRA66q/Sb/gjfJl
         83D/MDotn6qujv+xQU5j8C3bcczbtKz4octfQyHrchvo+wZWTy31e7/THXY0N12qAI2w
         vc5WBNL9uuBnq0sz4v6KtHYme/w78hWn6EVYAsKi4PsXU5j/P41T6y4ZamBlhYdaucNM
         WXSpTLPDx2pbkXpyPFRKPJAwzx3WoKOYnvvDuhdyAcOOxQgXX3+2H1X4wpTdYH2Nrb32
         uNPA==
X-Forwarded-Encrypted: i=1; AL+hErGFfekoAYH3xg3gvx53gYPgj4J3E9+ykussTVY0MAPaXnNUtPiOM9qs2JK8b9fXbJl0CAaBvzACzEfRqeUH@lists.linux.dev
X-Gm-Message-State: APuU4Z8x8EWOEjG8RFhhNw9QbBNVLfIKGWNr8s2UKZJ+wOBfER7bYfdJ
	fAVpJRbWXPuWqOpvmzFcuSTaRZMSME4XXYHycjCIClkDuNZSK7e9LPNO
X-Gm-Gg: AZFdTZda8uwCLmQD+jvUo75RxspjBrAjCE47bRe1r7hoqKZUXWR2BdL+W5AFhEDG4Ts
	X9Av0TkGWzP1F1qia8cdHjfbWEM0dB/tscaod+KW0pyi1M/4ZTKU4aRu2LKGzFOhJLpB3edYqsT
	9tZc3zc93ibmBmv9+dQUg4l/Q5nG1lLYDOXMK5dBGXvL9RvA9Ew0t9UViXYmaoDjfzmCY7oVsI/
	FiHu/ZtYa0CsAM+6OyOj0E+robLMNZ5/Iu7sUlQvEKMH0x7vtJ7AMhW66MNCvlsbJJlmO0dNzvr
	IiCNZlHxwpZZyDRL7l8Y82vGtb+Vkgo5sUGL1II4XloR/qyBYKFIF97bOkx784tjzTMoPq2d9f9
	fB+nhNIKwykGlQ6IHd2uuMvaQZvErb015bm8+TbgizXwIVEODIp0wsnmgACCd8bhbteJtYxrQKX
	7WTyocqTnQlx/NjJ32DbJxnnbRMoj0YnAuoUQ/3mZwIfA9T+U6pKrSZtilpCDHHQFgMq311MIhN
	wtCTDtqbwxHTIXZoWqjwKEUzkmQEdnaVlKqNCMH+hNQgymvQw84JqURmWtRsUimT7waqOxIxuE1
	MuqizEVJoOr+95xL8Xk56pBHhyyxGsSmx4jvgVdj6/lTACUJUBv27Qo958qiU77kiPhH+z40k21
	gMjiXke1MucFP1xU+rfh7Vv7/QhbYcpM=
X-Received: by 2002:a17:906:4ece:b0:c51:94f:f155 with SMTP id a640c23a62f3a-c513a811eccmr1903397466b.19.1795975668456;
        Sun, 29 Nov 2026 10:07:48 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:47 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 05/15] media: tegra-video: vi: Build bitmap of formats compatible with CSI/VIP instead of source
Date: Sun, 29 Nov 2026 20:07:12 +0200
Message-ID: <20261129180722.142186-6-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Tegra VI supports media bus formats that map to the same pixel format
entry (mostly YUV formats). This is required for supporting both CSI and
VIP. Since vidioc_enum_fmt_vid_cap() exposes pixel formats, it cannot
expose the same format for multiple media bus codes. Enumerate pixel
formats matching those supported by the attached CSI or VIP bridge.

Remove tegra_channel_set_subdev_active_fmt() so channel format
enumeration no longer depends on subdevice media bus enumeration during
graph completion.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 39 +------------------
 1 file changed, 2 insertions(+), 37 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index af66002541f0c..2a0ffdd3896f6 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -504,39 +504,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 	return 0;
 }
 
-static int tegra_channel_set_subdev_active_fmt(struct tegra_vi_channel *chan)
-{
-	int ret, index;
-	struct v4l2_subdev *subdev;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-
-	/*
-	 * Initialize channel format to the sub-device active format if there
-	 * is corresponding match in the Tegra supported video formats.
-	 */
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, get_fmt, NULL, &fmt);
-	if (ret)
-		return ret;
-
-	index = tegra_get_format_idx_by_code(chan->vi, fmt.format.code, 0);
-	if (index < 0)
-		return -EINVAL;
-
-	chan->fmtinfo = &chan->vi->soc->video_formats[index];
-	v4l2_fill_pix_format(&chan->format, &fmt.format);
-	chan->format.pixelformat = chan->fmtinfo->fourcc;
-	chan->format.bytesperline = chan->format.width * chan->fmtinfo->bpp;
-	chan->format.sizeimage = chan->format.bytesperline *
-				 chan->format.height;
-	chan->vi->ops->vi_fmt_align(&chan->format, chan->fmtinfo->bpp);
-	tegra_channel_update_gangports(chan);
-
-	return 0;
-}
-
 static int
 tegra_channel_subscribe_event(struct v4l2_fh *fh,
 			      const struct v4l2_event_subscription *sub)
@@ -752,7 +719,7 @@ static int vi_fmts_bitmap_init(struct tegra_vi_channel *chan)
 	 * available media bus formats of sub-device and the pre-defined Tegra
 	 * supported video formats.
 	 */
-	subdev = tegra_channel_get_remote_source_subdev(chan);
+	subdev = tegra_channel_get_remote_bridge_subdev(chan);
 	while (1) {
 		ret = v4l2_subdev_call(subdev, pad, enum_mbus_code,
 				       NULL, &code);
@@ -786,9 +753,6 @@ static int vi_fmts_bitmap_init(struct tegra_vi_channel *chan)
 		bitmap_set(chan->fmts_bitmap, index, 1);
 	}
 
-	/* initialize channel format to the sub-device active format */
-	tegra_channel_set_subdev_active_fmt(chan);
-
 	return 0;
 }
 
@@ -838,6 +802,7 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 	chan->format.bytesperline = TEGRA_DEF_WIDTH * chan->fmtinfo->bpp;
 	chan->format.sizeimage = chan->format.bytesperline * TEGRA_DEF_HEIGHT;
 	vi->ops->vi_fmt_align(&chan->format, chan->fmtinfo->bpp);
+	tegra_channel_update_gangports(chan);
 
 	ret = vi->ops->channel_host1x_syncpt_init(chan);
 	if (ret)
-- 
2.53.0

