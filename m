Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756844;
	b=xDDU9qHA7qtbX0PIXXH4dqzyQPnL1wBb6qKf6x9tRAzTcyDJTBtjA5Z9/uFtBx8I9XjE
	 oBtU4IGLWO6O23vx7ETd/P7WIt8AdgTg+tw+BtIytSE+vaiQfF0IpIKXjwSYCfQkQUbEY
	 6iBE/KV874MA2ejF11CWsGzQ2T8Up/jRM1TnQNpqUXfiRtOGZVN/gd/p76eeMdjVFXvb2
	 o64TtpBNjOXq1lE7+j62rRxCpxAQupVqo7PHDvIF/a6Kmn2wW4osGJ5hnbwPWOQxsOKKJ
	 6Wp8zrB5QsMJesq4xIYvadO2VFmMzAAjleBzbbHA2pHAPcNOINCmuj/y60wSGbTZ2/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
	b=Jbv8DfNQuwDImMAgoct/Qu1lz8m+LMZyxdHFeBK/IcwZ6C0y0cBh85H1ITysQVtCGGXn
	 WTMflmGYCP1Ot2hsCSA4uqVoBbJDTEKiuIEeS1LgK89cuB9nz9Wm3T0JhoFy0i13aARTs
	 lTF+FKoo3Dm1ZFF/fIbmAR+oyhkWHPyfY/s0/U6VOksLhfUoSiPvpzCNkFMpNTBErzv74
	 4xbgR7Nbtz0jrpFzJPx8aOdqBJeKtkDy5oQJGJUOnPloyTrVdsLt7ST7Dc2AM7hjm6WvM
	 wFzd52uYr4otOSBvJgQ6JwE9dw2dxwo9+VUygB2ZWTPTLon6X1eDXaTpYowb0t26jnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=El50tH9O;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0972F606B4E7
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0972F606B4E7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=El50tH9O
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c54f99933e8so10800566b.0
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756842; x=1797361642; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
        b=El50tH9Oedm/lhgpqT5p+TRg8lnlm76QDVQjP0ubeF6u54T04jmAfIY+bP55R/W829
         j/rjUW1dXFuoktD0TzS7M22xOHjiHm2j89ax0/Sv2UCF75SNzOdEhH5Ih4ljxeuLqvoK
         A4pBVNyg4W2KKenZN8oKXmz6Dq2X9w3ZkZxW1oyXUXEUlnMAY3g/AaCPVgFMZLkKfUPF
         49epNiEHC0er/KAyL93BcRlO6tFHZOjSqG/vk7iGtnj94qqBJf4cn1manQBqQbTVjkMK
         zyxYzwOkSWS5og5Vs/tWPUPFt4pAFmz0LIisMpDvUmXb1gQ6giCe2J840yNr2zwue7Ps
         NMMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756842; x=1797361642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
        b=Z1DFBh+mAxhqnGBNyihBG8shM7F+OB9vsckC/f7jT8RhPFVY3uzjeVZ1cEFCERuldp
         3fJc2XjaT8jCHNPGSi6yVRv73ZdvQLDOYRvMVRYsQg2+m0IFO3dcnX7xla2XlyVVTyfP
         LrljrT1v8TVkHHtxJyArrQaIva0XDGUMIu0g+3jUzuSpGqpXZ0agBZP5acS+3SzMQ0IQ
         oWdN3HUL/sSZgxJugfm5nsBb6p6D3ywg4hjsXqcd/r1AB8Gt6u3ZRqjR57XM0euKWuRt
         w7JIR4TtWFZJpCQv5N77pxWiQ9/voRQ8yVqk5whyxqjs9NTSpTnGeejG89JKsPIODgCq
         5u2Q==
X-Forwarded-Encrypted: i=1; AL+hErEVnPaThKlNVRpmbuGiNJDswDrQ+Q58Mcb+wchNchGox3xGaK7ApQxG5bpBv+FCStm0W9LRkr9yQ5vFqMyP@lists.linux.dev
X-Gm-Message-State: APuU4Z+9SgD0JeQZO/xRGmQwYrEh3cyyijPx3QvoZ693NcGEKKx2ZmRb
	S2Vkfkd8R9o9+GMzfzKIJ2g3B6zsLFmhQ3n6P5N12Ix9WRwPPFze/OCg
X-Gm-Gg: AZFdTZd9o1khqSwXS96rUJ13aojJOHzMw2/IpbYUWbTLhEqHoISPflUr4lfllXxb6Vs
	4NN7PapicHzI8ff/7ZROSoG3sDJbwNMfBgm/jRHAn3y8POJ+rtFoXHg1ZjPyGtngp1gdxpBLct0
	k/QV2AVWDEBtU5d49iteCPmghQHpdIN7qL1SWMzvNeilqU/oXI/VyPOMHAHKa5g/6YbT/dRBqfJ
	XiYy7q1cL1wttJMca4/+bQv93uwUpNzaNBn6lQJo+BcEZ02lVJ9y8VOP0VyAi9k1oL9+8xPzh9Y
	61M8o7o0uZpO/zT43HcPh2f0CBjL7xUd6eZHOs8vd1x0TmJXjuxKDxUV7Dh0oXtuAgUb3VAPiTq
	Z9aFdGR4e7lqQDHxbSuMa7uzOhBeVtWfBzf2x2G4PyQkekLUcjHaQbXjj2TW7qDtc0+FKfq/ncS
	1xWZZlgr/tyl+c60QC36XeAK9WA0BErH01ILjjET+0HPZUQT4qo9nLvvRvBZO+gEycldWcUcKpP
	qdnfrgjPf7+T0bTd63WSPwt+B2HRdQetvOYqiE+y9hV90Uuiu5n72tyLb9bvD30c1h61k9xFMgG
	qr+H0qjmMrqv6QvIB1/PbVuZUOMbVt4rpfpQqSON9yLF61Qq3bHyRjrB14O9NG02OpJSwfRpyGd
	4OB5/IP6oew==
X-Received: by 2002:a17:906:9d0e:b0:c51:2064:1958 with SMTP id a640c23a62f3a-c5595cf1597mr38903066b.2.1796756842279;
        Tue, 08 Dec 2026 11:07:22 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:21 -0800 (PST)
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
Subject: [PATCH v3 10/16] media: tegra-video: vi: Configure capture format locally without subdev calls
Date: Tue,  8 Dec 2026 21:06:39 +0200
Message-ID: <20261208190645.69219-11-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

Simplify __tegra_channel_try_format() and tegra_channel_set_format() to
validate, align, and store the capture pixel format locally on the video
channel instead of querying or setting formats on the remote subdevice
and allocating temporary subdev state.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 90 +++----------------
 1 file changed, 12 insertions(+), 78 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index cc5904a577caa..f9bc328ff79ac 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -366,37 +366,11 @@ static int tegra_channel_get_format(struct file *file, void *fh,
 }
 
 static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
-				      struct v4l2_pix_format *pix)
+				      struct v4l2_pix_format *pix,
+				      const struct tegra_video_format **tfmtinfo)
 {
 	const struct tegra_video_format *fmtinfo;
-	static struct lock_class_key key;
-	struct v4l2_subdev *subdev;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_TRY,
-	};
-	struct v4l2_subdev_state *sd_state;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.which = V4L2_SUBDEV_FORMAT_TRY,
-	};
-	struct v4l2_subdev_selection sdsel = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-		.target = V4L2_SEL_TGT_CROP_BOUNDS,
-	};
-	struct v4l2_rect *try_crop;
-	int ret = 0;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	if (!subdev)
-		return -ENODEV;
 
-	/*
-	 * FIXME: Drop this call, drivers are not supposed to use
-	 * __v4l2_subdev_state_alloc().
-	 */
-	sd_state = __v4l2_subdev_state_alloc(subdev, "tegra:state->lock",
-					     &key);
-	if (IS_ERR(sd_state))
-		return PTR_ERR(sd_state);
 	/*
 	 * Retrieve the format information and if requested format isn't
 	 * supported, keep the current format. If current format is not
@@ -423,42 +397,18 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		}
 	}
 
-	pix->field = V4L2_FIELD_NONE;
-	fmt.pad = 0;
-	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
+	if (tfmtinfo)
+		*tfmtinfo = fmtinfo;
 
-	/*
-	 * Attempt to obtain the format size from subdev.
-	 * If not available, try to get crop boundary from subdev.
-	 */
-	try_crop = v4l2_subdev_state_get_crop(sd_state, 0);
-	fse.code = fmtinfo->code;
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, sd_state, &fse);
-	if (ret) {
-		if (!v4l2_subdev_has_op(subdev, pad, get_selection) ||
-		    v4l2_subdev_call(subdev, pad, get_selection, NULL, NULL, &sdsel)) {
-			try_crop->width = 0;
-			try_crop->height = 0;
-		} else {
-			try_crop->width = sdsel.r.width;
-			try_crop->height = sdsel.r.height;
-		}
-	} else {
-		try_crop->width = fse.max_width;
-		try_crop->height = fse.max_height;
-	}
-
-	ret = v4l2_subdev_call(subdev, pad, set_fmt, NULL, sd_state, &fmt);
-	if (ret < 0)
-		goto out_free;
+	pix->field = V4L2_FIELD_NONE;
+	pix->colorspace = chan->format.colorspace;
+	pix->xfer_func = V4L2_XFER_FUNC_DEFAULT;
+	pix->ycbcr_enc = V4L2_YCBCR_ENC_DEFAULT;
+	pix->quantization = V4L2_QUANTIZATION_DEFAULT;
 
-	v4l2_fill_pix_format(pix, &fmt.format);
 	chan->vi->ops->vi_fmt_align(pix, fmtinfo->bpp);
 
-out_free:
-	__v4l2_subdev_state_free(sd_state);
-
-	return ret;
+	return 0;
 }
 
 static int tegra_channel_try_format(struct file *file, void *fh,
@@ -466,7 +416,7 @@ static int tegra_channel_try_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 
-	return __tegra_channel_try_format(chan, &format->fmt.pix);
+	return __tegra_channel_try_format(chan, &format->fmt.pix, NULL);
 }
 
 static void tegra_channel_update_gangports(struct tegra_vi_channel *chan)
@@ -482,10 +432,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-	struct v4l2_subdev *subdev;
 	struct v4l2_pix_format *pix = &format->fmt.pix;
 	int ret;
 
@@ -493,22 +439,10 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 		return -EBUSY;
 
 	/* get supported format by try_fmt */
-	ret = __tegra_channel_try_format(chan, pix);
+	ret = __tegra_channel_try_format(chan, pix, &fmtinfo);
 	if (ret)
 		return ret;
 
-	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
-
-	fmt.pad = 0;
-	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, set_fmt, NULL, NULL, &fmt);
-	if (ret < 0)
-		return ret;
-
-	v4l2_fill_pix_format(pix, &fmt.format);
-	chan->vi->ops->vi_fmt_align(pix, fmtinfo->bpp);
-
 	chan->format = *pix;
 	chan->fmtinfo = fmtinfo;
 	tegra_channel_update_gangports(chan);
-- 
2.53.0

