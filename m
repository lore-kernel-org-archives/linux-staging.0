Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985675;
	b=z4eGHnywU5/RVlWXAXtoNx8ckuYfLh5bj2TiESfL/pNdS3V7fD+Wo+OYbZiQGHLEWhUB
	 N4fY+FK68D9hxIkonL/v+bYIGdUYYqd5hNuHwgSMUbdovjnyLaR3Y7R0Sex+1g8dQzmvb
	 DSdhoUjXi7bepzde44c7P8okwQ+Jhao6f/6foG9UA4xYuUNjPOIk96OyM6fm/4aWiMJJP
	 dK3ouAHY0wm8z0hvEkfVjsR2DQetypv7UkWQR+nNtBmWEf+yudbpbOA+lDnT1wxNlw8bU
	 AS3/DgNl8qznm3LbkKFT3PbFAgBYIfjTuXiCvwhdhRKAznuAwBe0rpu+2Jm/MFdG2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985675;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=MYBzvIZ+9lMBUrHP6aiIGyuIhQztxfwejHECqmtJhRo=;
	b=ld7UtfvhlSy30oky17B5Zlew2mfmcqkRPbUuuwQZImb3OzF2ZB5iNuxiqLF0E5+6te1d
	 m8pzln+re4HaQoiWiwYlEAxkSzqBdRBGvolSimIj6MX3BMwA5OhMtkhuxWwMBDvoiPlrC
	 fT3NTOXHu/62i4oV/CwFmvNN3gFzANR+35K9f09Efp89reU0eHA/5X/xudQ4SBzLSg8XO
	 n8yBs3rqkFAfLEJ1gjAJSU9SNGZMGZJL6JbFweielLe8qZdJPds5Ft61F4lN7EDwSI4Gx
	 IeFRfZcYUTMfc9hq8Zgqn8j9aLxSp1OkxwVMnUfvRA9ITGH1LfgvKq39Xvd+KYftD/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tu+AUHb3;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7058F606A31A;
	Wed, 23 Dec 2026 00:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7058F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tu+AUHb3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MY
	BzvIZ+9lMBUrHP6aiIGyuIhQztxfwejHECqmtJhRo=; b=Tu+AUHb3zTU1IlK1n0
	AbVpoXQWPPHZo8ROsx5+qJXc514IcYfzdo+jqHKnljoq5bjjdFEH/77m1uQ0uETU
	7hXSzvmCZtDc8BeKPPqnKgwOEIlkXeQwoXm+CQvjTl3ZiQ0ZsD0njLGywyk3mtGo
	QPz6jbGyFRxUwzg7os7xeJWhM=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXtCFzFStr1WKEQg--.40947S2;
	Wed, 23 Dec 2026 08:27:32 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: cedrus: align linear YUV output stride to 64 bytes
Date: Wed, 23 Dec 2026 08:27:24 +0800
Message-ID: <20261223002724.1901229-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wDXtCFzFStr1WKEQg--.40947S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryDWry3Wr1xCFWxuryUKFg_yoW5Cr1rpr
	4jka1qya9rJa1rK3y7JF18XFy5W34kXFyF93s3A3W7uFyrJF97Xryfta4UArs8u393u342
	yF15Gw1xCw1vyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6GQgUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hQIPGsrFXR7GAAA3M

On H616, a 720-pixel-wide H.264 stream decodes I-frames correctly but
P/B frames are corrupted with the current 16-byte aligned stride, while
widths that are already 32-byte aligned (704, 736, 768) work.

Align the linear NV12/NV21/YUV420/YVU420 stride to 64 bytes in
cedrus_prepare_format().  cedrus_dst_format_set() now uses the
negotiated bytesperline for the chroma plane size and stride registers,
so the hardware configuration always matches the buffer layout.

Tested on RG35XX-SP (H616): 720x480, 720x540 and 720x544 H.264 P/B now
match software decode 60/60; 640x480, 704x480, 736x480, 768x480 and
1280x720 are unchanged.

AI assistance: the code change and commit message were drafted with
the help of an AI coding assistant (Claude), then reviewed and edited
by the submitter.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_hw.c b/drivers/staging/media/sunxi/cedrus/cedrus_hw.c
index fd22115..f43dfb2 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_hw.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_hw.c
@@ -84,8 +84,8 @@ void cedrus_engine_disable(struct cedrus_dev *dev)
 void cedrus_dst_format_set(struct cedrus_dev *dev,
 			   struct v4l2_pix_format *fmt)
 {
-	unsigned int width = fmt->width;
 	unsigned int height = fmt->height;
+	unsigned int stride = fmt->bytesperline;
 	u32 chroma_size;
 	u32 reg;
 
@@ -94,7 +94,7 @@ void cedrus_dst_format_set(struct cedrus_dev *dev,
 	case V4L2_PIX_FMT_NV21:
 	case V4L2_PIX_FMT_YUV420:
 	case V4L2_PIX_FMT_YVU420:
-		chroma_size = ALIGN(width, 16) * ALIGN(height, 16) / 2;
+		chroma_size = stride * ALIGN(height, 16) / 2;
 
 		switch (fmt->pixelformat) {
 		case V4L2_PIX_FMT_NV12:
@@ -116,8 +116,8 @@ void cedrus_dst_format_set(struct cedrus_dev *dev,
 		reg = chroma_size / 2;
 		cedrus_write(dev, VE_PRIMARY_CHROMA_BUF_LEN, reg);
 
-		reg = VE_PRIMARY_FB_LINE_STRIDE_LUMA(ALIGN(width, 16)) |
-		      VE_PRIMARY_FB_LINE_STRIDE_CHROMA(ALIGN(width, 16) / 2);
+		reg = VE_PRIMARY_FB_LINE_STRIDE_LUMA(stride) |
+		      VE_PRIMARY_FB_LINE_STRIDE_CHROMA(stride / 2);
 		cedrus_write(dev, VE_PRIMARY_FB_LINE_STRIDE, reg);
 
 		break;
diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_video.c b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
index 2521315..e9db601 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_video.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
@@ -148,8 +148,12 @@ void cedrus_prepare_format(struct v4l2_pix_format *pix_fmt)
 	case V4L2_PIX_FMT_NV21:
 	case V4L2_PIX_FMT_YUV420:
 	case V4L2_PIX_FMT_YVU420:
-		/* 16-aligned stride. */
-		bytesperline = ALIGN(width, 16);
+		/*
+		 * Use a 64-byte aligned stride.  With the previous 16-byte
+		 * alignment a 720-pixel-wide H.264 stream on H616 decodes
+		 * I-frames but corrupts P/B frames.
+		 */
+		bytesperline = ALIGN(width, 64);
 
 		/* 16-aligned height. */
 		height = ALIGN(height, 16);

-- 
2.56.1

