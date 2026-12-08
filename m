Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756837;
	b=XC1SVGomPYcqxgvvZMCryHkn0atEQlKufyojuKWnsB/FVk/wE/wPLEPzmhxFUbhlh3i7
	 L4R/Uo4UjaQJnmbmhd+Aj6GwTKpV5rNtKPCijYjXQabNN5Fyo5HFwAFoLuXCdpZKLPvWW
	 i009AjzQRbd2LGk9B2JXZUB9GaCgHK66OhzwhLqtWXKua6nrg4bx8tZZBN+gM4AZG+qA/
	 zUvn/S40MvQdR/iOVRqIWX5VrUHKgu+1rc6L+4L+PTpGLBqXIX1zPObPbmdNveLeLRHlW
	 rECUZakbZJtDZfG0L7wqZejjNUCMesFJ1nzYbTGrMr9Mfjhoog3M705SI9w35wtlPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
	b=X+RBGfWY/ZNAw+yPkZtP10Dqo8W4PzTgs37SmUa7KO9KANT3XySBEd9ODNK6zNTPXDFi
	 y2U0lI4e9D9ulCC9/82PsREbatW8dI7/chwVGPiMo+DzgnpZXRmmTqG6fTj50ZE3C8fe3
	 mLl66Gdr52eKdodbR875HhWBWUjlmjLKULQdtnmSAGZYIqeyusyl1wxYKV+NxHwMEsUCk
	 TQzWQKl7UlrXB6gmHrv0YxSd30F039XWudM32sgRJc0KAeB7fEPQGAEePgZ8TyEJcndRi
	 El7fLu4YWI7BQ/leC40/gv/tIOzSSYB4FydTWk4vPv/GL5hFzUvdbMzrWlHXEmq21zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKVoikIY;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4611B606B4E0
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4611B606B4E0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKVoikIY
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c52640e8b95so11215866b.1
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756836; x=1797361636; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
        b=SKVoikIYzhwRFaZFWBY2CzNbhWdsrrljeRFR4D7hKz1SHpsW7Y5XU7L7fHLpjq9Nsa
         VCGGcr/UKGqClysBEJFnNA9UAR/zSC5f+wYGMd6ehlUalZPh+JC9VX0k37oHz/xqlCvf
         vYGibVwZKqMpiKwu4QpTJmXc/pT3ITpN6blth7u0PXtvI0giGjMZeou1t/JUe4hn5oQ0
         HHfR9KHBBB9VYlWP97XynKISabgLj3aPWWk3yntO3RL8N5jZ5CV/Ne20hBR0QqjH/3pH
         49p72eSPbXUl3x2MAKr2DdXP7tqQb51PX6A3SHFVEAhKWcREWqksiFeOA01WKNv/fwXJ
         gAiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756836; x=1797361636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
        b=ENdEIpjPzsfZe3RWrv+8+jUtX6YbGhu0rH3Y0m1emlyAyC4bIaxuZSCxc8PZGSNPnK
         8SzuTMerNMuM3P7KeE+opCYT6I8V/50Xu8f17mam5nvqQ1cgQGJwwkK2Mlnn5v8fv8id
         cppl6VTIAq4fe2u49fIl9oGDgmv+jML8etD7k4f1ZfsQLBMH5PBfeD0XYEo/7qlngex9
         oqa8+au/z4WldQ/jDmdSCD+rfAu7lfR5kgmI8XAEx+jzPAilyDRooRIcsFeLumpur1Nc
         yTkHT3wbGj9SQT/g7N5eHZnspr1rKMALVO0YbhEAl+y76egczE0y2CYfOMf3CXmboqf7
         hD2g==
X-Forwarded-Encrypted: i=1; AL+hErF/95Racm9NNv9RudicSWG64q/2omVCdu5+eSVkaozO6fQcUu1ZFLm8JDg8crqEHE0wgTVW1kuyTfQrVHSG@lists.linux.dev
X-Gm-Message-State: APuU4Z84XtZ82fWDrs06R3M25NrDzsYxC+Lf0Dd0q+opRtvQwWP3T/Me
	8hqA5uqo23xBtNGoTyYtwWt0VvKFUpM80bWKjbsKaMu+Xc/sJ4FjrheG
X-Gm-Gg: AZFdTZdkozqsxz/2WRjWaZR6HWfTa8xGdUCGQnHqwDoVmaVOU9kNJydDB+6diCfhWTC
	eq9vvnb/ovzGRKulQXAuiDHx6a9R1C34wr521FljQa0pAZdq0ISFJ1Em9VXhTxP4PgOA/zNX+yQ
	pcSyd6Z4WuAp5Tr6lYLsytOM6VnW1DEtzYzI2qNsRwzxMpPgubDE9f5kg+MDSABP1rtn+PfBmOv
	MGWh0PxruI/xEv7L3NpShAylJwEYPuLVYam516AFZDPfPsnKpD76vqFfY64gso1apFx1voZ2cXQ
	NR+E/lg1h90wpVm8yu4BRhLAZ6zz/reTGQ8mVng90Rojcp2e+pSAyxZHbDpXQ6rkrk0okd9xfx+
	cYXP99h1ONevkmdi64wPJWbsD3rcC3f4BgTVkfZwLg1J22sXI7PHoUWP/M4GFt46b4cE4ZmaRnG
	m/yx29EpaA9UuEbxYP0fjF6h/d3ErGgl+qnkCBII+vXwvWSLLRWvU+NpKlm2rZsTcup+ynl4lsN
	uw7Y2zUe75bepY1fEPzw1b2W5HTHGqy93sW1jq493Wg2GS94VizsUv5HjW4tdBClCCj6oTvjXOU
	W+oR8jLJAPccQZOuP2DEpn7KHhQSO3sMnareJpx4gWFuZWYHXr2dHttKxQxuYYpkIOElB3PwbgS
	+B99jfh1I3A==
X-Received: by 2002:a17:907:7b87:b0:c52:7640:3e69 with SMTP id a640c23a62f3a-c55961fde97mr43002566b.33.1796756835566;
        Tue, 08 Dec 2026 11:07:15 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:15 -0800 (PST)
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
Subject: [PATCH v3 05/16] media: tegra-video: vi: Build bitmap of formats compatible with CSI/VIP instead of source
Date: Tue,  8 Dec 2026 21:06:34 +0200
Message-ID: <20261208190645.69219-6-clamor95@gmail.com>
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
 .../media/platform/nvidia/tegra-video/vi.c    | 40 ++-----------------
 1 file changed, 3 insertions(+), 37 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index af66002541f0c..1abb05518c536 100644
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
 
@@ -843,6 +807,8 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 	if (ret)
 		return ret;
 
+	tegra_channel_update_gangports(chan);
+
 	/* initialize the media entity */
 	chan->pad.flags = MEDIA_PAD_FL_SINK;
 	ret = media_entity_pads_init(&chan->video.entity, 1, &chan->pad);
-- 
2.53.0

