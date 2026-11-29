Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975677;
	b=CHWyTPj96DVRD6sXUG/xSBRoMet6mvhOMAjUyQHaliDBGeBgKcyM4F8UM98gF9rjg0Vz
	 xYKygPE9zB370EuBk5POxUwBCUZ6bjQfGo6CrZrOKuLL2xGEh2eSHDl8t9w2W2cK9Ukkd
	 rwM51j5Ly9TYfHRHQnigge2aGTtIY1BL3VJp03spNLJ/tRJxSc5hNxMYW/sSsGOblTTg7
	 7d13G+pWzmoLgVqM5h54VU2mOXgRgVTf9rP3AerdXyhVAqEFjbUHbU7tFyhjko2GULYju
	 9XqeRwasYKn1YnlsO5EjuxOWCYzV2mbISDEUBgSTNjHDdvO5M7StDbpVI5YZ0SHGUZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
	b=sqsBB/c6TNcQi8vHYW8LHgDWGjeHB/pvFcZihNUOPa9XrAIj1p44U6rQRdVXfGYi/Gkk
	 ZozCAu9BKqxzv7Vc4k5b/SlgwWVcmOD6u9K5J3zPVE5L5H5PoXyRffbmuUH+DUZUyTWJ7
	 fSi7Y+14U8C/L8/LFPMdEFxTOGXDSZqWza5dLsZc0T66yKobXSxToJMKuwLH8I17xHNjr
	 99/p63TYJpe1w+MQnrXFu1m6NR0lYrph/CyIYE5M4Y2VsBKUW1PfSNw1QIFcdM0IAzGGY
	 wTUGUOUhLqnx/i5T12Tra+tQiX2XSH4uz3EYYOSE8TGraPWwdcmS8ZchkGggwCGFuNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJGPueq;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A84606A331
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A84606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJGPueq
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1476154866b.3
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975675; x=1796580475; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
        b=QmJGPueq+qgsEcUjIvXoN+BMKFAHZWj2CjOt5Ie4bGLufRKbuR51f180Cj+L6AwN6u
         Ide1u847wTNrP80o7BwdbODJKF+sc5AOfi6CgGjJY4b47Nc7CDwmS2BWanzYb5tzr/1g
         MaJuSD93+0nRiku8q0ZtsKgjuN0hgBWeDud7P18nsy0kEHS2pilcUVqmU0yhcTg886fE
         NazcI0MBiJFvQNFIcLKGms6DGgKMT9qV7NEgNeppWr6Q7DXUBRG4wxptM7LsQtyJ6X9b
         Nh+yENPoASTOrAIXIru8j/jj03nUVEU9QYF8hXj5CAjD7pQF/wWWRDn72f+qHjCpvt0F
         UEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975675; x=1796580475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
        b=ijxD4yr+ClbKL7rb+S8ZV2O4e0ni1Bc27E2FJ1V5aHIXUlBAeyHAvQG/pNOqU0gVvK
         IpbiBbIokoKQDNDbl561j+Oa+VO9qGxOnMmAPysHrfnhyrECnAP9Pt98sEMxXYWnqRaY
         hIdBZsWn3c/OyCq00XCEwR3P65BmuokjC+r0Sv/yaJwFiC3+LbmYmw+TSuK2oMjtkS2h
         CD9GN76heWk37ZGMKHlqSOWoiWqZoELLLFEVTDpSGWth4tlZ1qZS2Bn4aK4iEV+8X91Q
         wqdNA7oGEBXeVPFIESrEWOEJXcAX7kDiDdOc6Ezj+Nsnh5frjqM4qpuyMDGmpen0pz39
         Lo5g==
X-Forwarded-Encrypted: i=1; AL+hErGAZHv9rFGwqQXTTt5yzGROmQ7XfHqrDwE+B5zimja2bZd5BzuF3bjkmAlool6WA6ptWHQJ+XJUhjDqbD7S@lists.linux.dev
X-Gm-Message-State: APuU4Z93vo6T+7/h+aN8HlTP4Vymt9jlpwlY0cHXIwNoHpDydxCw0tQp
	JqYRtwctgGb6wUGvp3L08J+3zXSyM1XaCGyHABNwXqnwqKpZDDUiq88J
X-Gm-Gg: AZFdTZd1wIXzz+vfL473t7EZMMPrJq3t4oBvueOzRazdgk5bZutYlEMv0ocL7A1OE8S
	A3rhqouPSq1DL2LOSJMFp7IaVAwNtXdvdZbTPVUBA0TCp1ObKKdg+/JVKQkzTCaEio9uxYW1Nwh
	mB8D2aTxzhpPpYngCP8ILb5k06h9omWTeSUkbAWpnmeEBpaw0yHGTEVZOW9p3DpJDdNITwDCZ03
	7VSsLlsl5JjWzR/yOa3fZuhlUwAKSVlHnG/cfbiWipPdZIEY3PHdsFKVmnysDjH2KgYk+FY1eWU
	sq0WJMFR3cSBOEnFep96QJ29jvkG7vJXIYgtMaC+zORaM+X2/gkySMgwnd6N9LjPSqaYyk/BZnn
	D10QiQFLfa+wO/nTbAp8LjsKgvn/fXqOGmGWzPsHnVhBQJ3L23P6G0A6qnRl8ojSG4vKuSwLnX2
	D2Dy8O1xrba5cjNa8NnIQdNueyGCdllTeaXffA3esF0CiTBYLYc0cbs3hVO430kAuWVECn8k6vT
	uxj6AFO1PJkDwdu7MHnEjcxo3PvJkOL+webBFSLfXVIlZTQsmmXa2LmDqWmoP3C2gPV2jP3sW+g
	d7bfpNdm+Jk378+K0BZIS6dovtrbYjfwd7xWLxMvDVWhgKy64JHnOlTF/p7DGBoCz9Lm3M8Eq9o
	L05TIqJDTPw==
X-Received: by 2002:a17:907:ea94:b0:c29:f5d8:9c73 with SMTP id a640c23a62f3a-c513a9aa815mr2549125366b.34.1795975675026;
        Sun, 29 Nov 2026 10:07:55 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:54 -0800 (PST)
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
Subject: [PATCH v2 09/15] media: tegra-video: vi: Configure capture format locally without subdev calls
Date: Sun, 29 Nov 2026 20:07:16 +0200
Message-ID: <20261129180722.142186-10-clamor95@gmail.com>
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

Simplify __tegra_channel_try_format() and tegra_channel_set_format() to
validate, align, and store the capture pixel format locally on the video
channel instead of querying or setting formats on the remote subdevice
and allocating temporary subdev state.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 90 +++----------------
 1 file changed, 12 insertions(+), 78 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b41158760f007..c292443783b14 100644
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
 	 * supported, keep the current format.
@@ -408,42 +382,18 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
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
@@ -451,7 +401,7 @@ static int tegra_channel_try_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 
-	return __tegra_channel_try_format(chan, &format->fmt.pix);
+	return __tegra_channel_try_format(chan, &format->fmt.pix, NULL);
 }
 
 static void tegra_channel_update_gangports(struct tegra_vi_channel *chan)
@@ -467,10 +417,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-	struct v4l2_subdev *subdev;
 	struct v4l2_pix_format *pix = &format->fmt.pix;
 	int ret;
 
@@ -478,22 +424,10 @@ static int tegra_channel_set_format(struct file *file, void *fh,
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

