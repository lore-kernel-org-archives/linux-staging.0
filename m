Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975673;
	b=Hpe2Xmzbr+5its0O3FY3ZHMu/IGellSxKnP1yJY6x3vJadMt70TZR+vcnhdHYy5pavp6
	 gEg4MdJyq5d/oj4FlOmKRNJXeKL7qxXaSuZlG5KV2yscdqwJdiLm0ZNaXOVcHemJpI6MK
	 E64t7wOiSZogqUkJYFjIc49PHFUT//e1deKmj6MFP+boauQgE7LSZwXeVF5/51rCD56L4
	 nwQpTNWxfu3jidaAbY4VKacXdaRB70gTIC8PNsjmoCLy2m29CcfIiCne7RQhk9PTOy7t8
	 4KL7L1XLhO70rOB1KS7q2UlDGtRZIDL6Pheg1CASxU29e2FqQG/JOuQvybQa17gkggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uxlbvC9L23kPGPsD1z816AUNTgyjyvt1Frf158JY+jI=;
	b=2dICfE2DrFwZudbZjw+NnWRtmYZ4+3WPyKicGcV0iy25vyJHQ6fQXKIUtsSb71yaRDm9
	 D4gC4EF9MaMJjt2GOqQcZyYyGKvZUr9H3psCYlkolmMF59VuX3ee0sKpyswyVSi4shizR
	 GrIt8lhqtjTR80oDTlx5KQJwndt6pNFU9ZlVGBKFtBC5rVEOTAjhfmuJOImWjgW+NaRC1
	 Wg90Uaxt8KBpGUA3AXNWCyoBLqco3YzoUdv4VdxTw8ErdxtDCyYPaG3st9+7pBljQIO/e
	 tsDQZBud1UvAgk2G3UQiNQUYbKIJ7+u1sEUSTdVnFqfGFeNW/sGSuYXDeToMXhMpr0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtoL5Rzz;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D431C606A6A8
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D431C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtoL5Rzz
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c515369b627so1061142566b.1
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975671; x=1796580471; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uxlbvC9L23kPGPsD1z816AUNTgyjyvt1Frf158JY+jI=;
        b=MtoL5RzzvdY9kcpReWvCS7pLCEC8TSQHie+7VqSjqfp/eYPlUC/z/Fnnn2qHRqZcdw
         FDiF1jqpZowpr1ot7EYK7kn0Dkm6h0VMvI/9L6V4L7r0vopmHvxVWWBcpK2RicLwx7Ct
         1MNqG+1zMpisMuymjzgoS7wMy6Vc2FIggyGmDnh9iZE68ZHMNIPRMn9ODvx+DrLHegJ7
         uEf/jSePtABDNRWYW3HjjGYcx1Sl+iaV6ZjpBh0RA4MX2yfs3rvq9Hkz8PmMQBdpiQDN
         KrZAqLSJDdAv2VdDG+5CJJ5zQZYs70VMY7gO09dexH/keY792dw7Fu1T0yTGfK4wMdTY
         KjJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975671; x=1796580471;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxlbvC9L23kPGPsD1z816AUNTgyjyvt1Frf158JY+jI=;
        b=ldaQ59RaI26/cn+sqr/1BYS0sb4K6qIxtTqKWryXEWcI3EHpjs6YfbFPE/PdfTg9p3
         vlxHEQkjDpc3mgw87etLMwZrY7OSu4Ou6mu8+DppMKyUViGxKHDKjvvbO762ZcsWBJJB
         hy2MJKDhn+C/Kh7V0MGSGEzD7Sg06voESMG8V4pP0ObSo9j3HXlYE4sOLqJHbGbMFJ3/
         Jh4EhW3OB6fAuAbElyr3sUve4S0OVZssPTulQ8LH6kk66M84xMUhFxZ3fLEKqaQzVXcP
         dBK3Sw7Bucxh7E0zBRfIJ94C9R8Xpfm/h3MYMqwpH1OdFh56uWLEOe+45NcyKQjqqiNB
         vv9Q==
X-Forwarded-Encrypted: i=1; AL+hErGzexY9mhekpbGXi7PG7Px3m5d4lOTIPUGBQDH49ouvhd9W412P7/k+SU4nmGDRDCQQbzyP6Q3I7OdFJh2g@lists.linux.dev
X-Gm-Message-State: APuU4Z9x6oPl264bip/Wo/4jBUPtx8zTmw+R8PTxXLkf/fG0ZIRU74xg
	TNTTpmHBwqyfJyy10kX6vZfWhrapj8BBff1uC2MS2p2LUqvGqiAqYaJb
X-Gm-Gg: AZFdTZe2b6po5LblM+OQIkuVwkewQ2OVcC3zV3S9Yp98XVC+cWjPndkMdUpi7+BS7o6
	Z0x0jmjOc0+8nyhrf9vmf+HXcdnVyU0apo09ZUMEhfxVskXQmCt14G3oX24k5w3TZj9uCUTDPEB
	5dU7DvjEYnTTMFgayCMmAJJ9nnJg3/RJTR6MutCjtCR/SbnaJb+dIjCegmXMRGl3HHlC8K8g6/s
	FB1ZWvDWENm6PZZkV49LGBYN9458btbXvSZOeIZtqIFc6i6/+moeet9Dc4X+XZ1h0gUUZ+KT0Mw
	dW3GZdUrX4IupH/rmTMEDR1dz8zwEYNqj9pc4u1/9+uLaO1FCnzn+COcQhnDKiunLQIP7uFBljQ
	tX67R/zDilSXVRO2i83+kKnybni1K+W0JAf8/Q7TGcM8gdNxg+CveN58bFtS2rx/Cvclg8hqHok
	rb37dP3jy4phts8Z1tV6RqaL0HuUpxHBexJmnYlPRIgit8xPmNayN+OqxKvGf+1B7RJmlJy+xAt
	KaXSrhEZcEyLEi56xEzL2SFsV6/73/nK6v2kv6X5qz+M6HlsVotRkydFSJBXWvZhbeRF0DANFdm
	mfsbsj8IwsjeMTbVPgi9nfOgigkH/hSP1BxY/DLatKWYlQUi1o+3YNWkVNglfRUxgz19yQMW0x2
	kXQwoLyOSFQ==
X-Received: by 2002:a17:906:409a:b0:c46:9d50:8af0 with SMTP id a640c23a62f3a-c513ac9a35bmr1797235466b.36.1795975671009;
        Sun, 29 Nov 2026 10:07:51 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:50 -0800 (PST)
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
Subject: [PATCH v2 07/15] media: tegra-video: vi: Match fourcc against channel format bitmap
Date: Sun, 29 Nov 2026 20:07:14 +0200
Message-ID: <20261129180722.142186-8-clamor95@gmail.com>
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
index 2a0ffdd3896f6..15f05ca19c752 100644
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

