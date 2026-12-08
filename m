Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756840;
	b=ZDmTnZF1e2B+UBDEq835S3Y382NeoAN3+eJYYgk0QBBviFvaMDPxdei4hjlCF/ID4HQz
	 cEcL94HLBfNbUPQwKqum156iq5g65cBFu5ll3ZiJi7D2hjygKWqG8/ci7AklS8iCgXX8L
	 8hsqMpu0H539EML4oT5VXW9f6RM00YNlpM79+by94gmHB+ds9SBFJGi+71M2tDQTA7oot
	 IGgVD/RPgwygC06WFyeRUbDIDxRMhf5mDZWlILe+74L4tdzaTR7QEC+ltCMzmqsLub8TK
	 bVfBL6O69kfY1VyI7uMZvSTp+l7kNm0lmzxrC5O8ZCcYygCDtIDqbiyZvAf+HoKSGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
	b=EZQIRrtlIPjU2a403x5gOae5pANvPm4SHfN6PwenS61OIrMMdzxxPdxJoCF/Y2kzja+O
	 1bW+9mIg7xD78xBt3QulBzVmsvslZK3jH9TsHpNch9iJ1qf39xVr7ozah4D2ojv5+EIME
	 B7miw4dAAZVaRNjyYwCm7drytaVJFoVPNvumyys/FudFq6vJFJMKyminJNHM9sX/agIY9
	 /y9POKj2r18KH3x3/1846EAyFh64We0fqIgCG+BQPp2OeZphXxSex/rcOVwBiEXwcdXQi
	 s5QP+kb/LHauYXeGa1NPZsIBzNYSrrX7fXzzpICDAj6h7GrMSl1N9HhVd2fpNfldxxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMKV8vvW;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86FD606B4EE
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E86FD606B4EE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMKV8vvW
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so163761a12.1
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756838; x=1797361638; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
        b=JMKV8vvWxF5K3X0yY80BUutXsLBkyRqWDywqH7y2ZH41lQyJY0UqkKZKCIVDnMNw1l
         33mk0j7nwTFTvjg/tWF08nGKBwS2PoW0Fi8o8M7TfnyWMuxA5WhQmgb1HtePFqHc6dPK
         J78FZ2WdKf4DFoHF14UbOHQv8e8GSuUpVJSqU0Ho7w7JRvmWuROmC/ytSozU/3wMDvcL
         WUz2SZ0VjBnKeDsoxLn2WTTDe2kYQ18UjaCGIJ7G5c8YBJhCQVc1e/LkWrB/59bKEBeT
         XYKK2FHv62vxvLtwCtcG+3jz1LBzHGNT8/dL2rQlinaob9a9C2iNtN/HlULrsxTbxkx4
         53ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756838; x=1797361638;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
        b=2BSg6ObBmbXDB/sysqtnZO6Gwuka6iep9YK+YYOj6RRNJTQ2+iWz4jQCnih5C5/jlB
         SH9klnX50G51lJxwQDm2DKYtfRxB9yejVPjfBmG7FvAZQdX9YnRSnTiZrS4atj6q5XKT
         IhBGofU6jsDYYCoTkG3WgKCZmhUZNqTCuoGjPShXvt7HjudhuGqdYXxSWEL74VGWdy9m
         fgPuUADXeUCZSLWZsA4PfSyNtqsoooNwMP7VSV+ptmgpgFKh4lZa00W0MJ8yx9Wf42C2
         Ur8dXNa+u9Hqd3Joy3aYuK/oibgPWaqCUJASB3L93UeUVU/kZMjPebnqjy9Dt/iK3pKw
         nTQg==
X-Forwarded-Encrypted: i=1; AL+hErFxq9wVl6m4ej2sXpHjbDbX6WvSn9H+iAsws4lwm3KDXCJQzODyAGvoZ9WLicMueu3+aSqaFIIl8fi29fBK@lists.linux.dev
X-Gm-Message-State: AB4q+uEl6v/29Y1wmknV9MVGzdQ15ug/XH72Ap5ferQQR/z8TjhAb8cj
	I850YJW3UtFFGg7pOsWREeY+D2LMyNS/IMNuM7DXoSl3AzdChuVF/SSrWWmmxA==
X-Gm-Gg: AZFdTZdxAsgsxTlPggdnRrEhdd6cikXCbBHVOLOGCNj304hiAsTvX0LkVMgdHmPDPL/
	5ZXUbmdEh8pidxJBg91L7vFjs7TSd04Lw66c3MEHM8RTsrpfsUkL7EPwRwriU12Mt7CP2vBE5NL
	pCCDLkEMG3knhL+EjZSJGeCuwFJxYSQtRRxFLwRd9vCIZ5RiuoBT8C7PKhKaf7PcuNyRTZ154Ba
	8LOSsXnFZI+iSqLUGqBPE3AUBZoaLqGCuhzeoOLxzyEk0IiJKgWKOcpcOmFqRfVRjbanJUf9EQD
	IrGo/tESlmQ0UT5hmD6Fp/QpCUZoKC6/FwmKp4EodieO1rrEbLjUKC4t5a9fv/lY56vSShtWkJ4
	pe/3l9cgYfQykW4y4cnHFqR0/pVdR3caERS36p8YS9hcpC4RTQfOCGHY9F4wG4rC1feeapzu4Fp
	gLwPg3ZHBTAVVcAlDDIL8OqeN6UyLNokOIwRUPIZm70qCdzPnvTnZ3Btj5aszdWQ4bKbOHDLsWb
	7naFoRugqpzCMb8ekGXenVspEFmieHUFL/5uwyTRquVS3VX2P5NM2tjOkHzM7JvfyEdFMpK8SUW
	rfqdrtH1t/c+/l2nySe7bi4crmn45vDSE5sTh1jnem2V6wHbhf9EQW4lfJdWoImzPn91P0RWkmv
	rrcpmbgYp1A==
X-Received: by 2002:a05:6402:4598:b0:6bd:817d:a840 with SMTP id 4fb4d7f45d1cf-6be65df1669mr60040a12.22.1796756838258;
        Tue, 08 Dec 2026 11:07:18 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:17 -0800 (PST)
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
Subject: [PATCH v3 07/16] media: tegra-video: vi: Match fourcc against channel format bitmap
Date: Tue,  8 Dec 2026 21:06:36 +0200
Message-ID: <20261208190645.69219-8-clamor95@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jonas Schwöbel <jonasschwoebel@yahoo.de>

Update tegra_get_format_by_fourcc() to accept a struct tegra_vi_channel
pointer and match fourcc values against the channel's TPG or subdevice
format bitmap, updating callers in vi.c accordingly.

This is required because VI supports different media bus formats with the
same pixel format, so only the first matching instance would be returned
without checking whether the index is among the supported formats.

Co-developed-by: Svyatoslav Ryhel <clamor95@gmail.com>
Signed-off-by: Jonas Schwöbel <jonasschwoebel@yahoo.de>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 1abb05518c536..ec4729ff3159a 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -88,16 +88,24 @@ static u32 tegra_get_format_fourcc_by_idx(struct tegra_vi *vi,
 }
 
 static const struct tegra_video_format *
-tegra_get_format_by_fourcc(struct tegra_vi *vi, u32 fourcc)
+tegra_get_format_by_fourcc(struct tegra_vi_channel *chan, u32 fourcc)
 {
+	unsigned long *fmts_bitmap = chan->tpg_fmts_bitmap;
+	struct tegra_vi *vi = chan->vi;
 	unsigned int i;
 
-	for (i = 0; i < vi->soc->nformats; ++i) {
+	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+		fmts_bitmap = chan->fmts_bitmap;
+
+	for (i = 0; i < vi->soc->nformats; ++i)
 		if (vi->soc->video_formats[i].fourcc == fourcc)
-			return &vi->soc->video_formats[i];
-	}
+			if (test_bit(i, fmts_bitmap))
+				break;
 
-	return NULL;
+	if (i >= vi->soc->nformats)
+		return NULL;
+
+	return &vi->soc->video_formats[i];
 }
 
 /*
@@ -320,7 +328,7 @@ static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
 	};
 
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, sizes->pixel_format);
+	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
@@ -403,12 +411,11 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 	 * Retrieve the format information and if requested format isn't
 	 * supported, keep the current format.
 	 */
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, pix->pixelformat);
+	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	if (!fmtinfo) {
 		pix->pixelformat = chan->format.pixelformat;
 		pix->colorspace = chan->format.colorspace;
-		fmtinfo = tegra_get_format_by_fourcc(chan->vi,
-						     pix->pixelformat);
+		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	}
 
 	pix->field = V4L2_FIELD_NONE;
@@ -485,7 +492,7 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 	if (ret)
 		return ret;
 
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, pix->pixelformat);
+	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 
 	fmt.pad = 0;
 	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
-- 
2.53.0

