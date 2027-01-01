Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762643;
	b=YMk/PPsID2yOUHAk5IJ1VkwEDmEVmVCVVFeGt72mDCKObmq6DboUOGVubk5vfNMEPzkT
	 LRMuX1uiva005+Uea23pW+VuSGuoqRGH4u7hxYkzQm2VsvxK8ojMf2Wj0cdK5te7eB8RU
	 G9Z4sylhFjSzMDVhyqMm6p/4bVxvdNnwx2tVbRWTDBzyPJfFPYHsxHAEXY80233XlqTcL
	 NO6CL/axGawbzM7k1d1/DV/Bg6BwtGJ+hvtmvZbW9nYZlE91aGxCoAQOqhmd2c7Oowxvi
	 tQI3LyoFetGczG4ff2mrIUUlhO0eQZ4Ypy2xSIBqBhLWS7nKK/Mn2QqD4aP0MnSBXAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
	b=S/CSF/jm0trfM+vOEfZ+lI0ENeX409kdNqWxvsKE41YBq84DGR4frJjpScy1A2eJTEuk
	 yODtbdb6t3BbqWtUI7HGdA61vivcJOJivnRfjBO+jj0o1kETjG23JpX/WVkuItwisSoFk
	 tmeqFfdB3hDGf24TmiMZqWnfc9p4kk2obhaoYrNfareLh24zyrvnrE+zE684s4B/uHS1V
	 aKDs61rzn87oOs/np/uFLUjN1yTLsof/kD8XmNtR1BP2wOzygAUb2HJS/OJBjy0PIUFdZ
	 K0REZfMfpQCtGX6g8oLfddlg/ZQnot/3Og6L/NP+YgnhSJ8Nedny+1Z0yQkbHKNz4gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4gaUxve;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600CE606A695
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 00:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 600CE606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4gaUxve
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7438319f8f.1
        for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 16:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762642; x=1799367442; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=E4gaUxveHfR2pgLO3l5lYidyCzOUnmlg69XYGDZ9xJ3K2srIaTaeUKbN92zTNyN9Oi
         XSUUERbjOUTzPXMGKKJDUkmdd6DQb0d7nT/RcClbSI+Kd60HtLcEpjDPhEck18RMHXzB
         +Ni2Ke4XAK8R1f7xZvc28xbNbbaSBk7S/1iOHZN80P8D7Bti+IBRj42Z0ouIKk20qr6X
         xJNpa1S+3A4W341TUu/MwiKy4QcqKFWEhIWiraQRxRU1ik2wZ7SqnQv7LerucZ0py72i
         zOHk2dNYNPNvCBYDj/zr2213ahfKFIVLRQWu/0/Wm8FKDJE6yARkkualurBT0RrI6j0z
         lHWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762642; x=1799367442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=u4lJ+qlD121uKsOEmGsDKdZy0NKaOf7PxukrZxVk4pqHobGISlIUpv+VeLA68mzcrV
         P66ctH5Rp1Xq/W9PDr9qap/9SQzRxl3f9U5Sz257HohHohWVgbz/+9fB82NDQUTvhjvZ
         DF5FwF6jAL6IzNnNEuprPShzmxoo6sGnlnAnTdgNy2P1OhVhcNbDZbG10Wx36cHj5cbt
         cr0YImUo5nXwpaHBQXXv1xBhMYxzkHIoxzujqaMzAjSg3laLZ+uW2hfAP4I/C6n9Uhvq
         Zunmlokm5qhmAf+gnfnqm0gkSczTam6ZJHASh6XHikABhlb1yFXb/Y4uTlMJV4SSDdJj
         rSFA==
X-Forwarded-Encrypted: i=1; AL+hErGUCKMLwub0h0CTfVfiQvVbWRIkauQWsismTuNTtalIjBHoRMLzGZ56zOXAKdMSG7B1vlwRBGErTHYaWVr2@lists.linux.dev
X-Gm-Message-State: AB4q+uE1lFte8PNCsFagSn5nVgRZ8dCUP2wvDouj0W3lVRHpxm+tqXj9
	BQfJLY7w8KEoTHjcfD57bakIXmkhd15nSAANmy1z/7tW2qXvD0tV5WsV
X-Gm-Gg: AZFdTZfseNJ/GWuzCq/P57zm1aH5QAFskhHTQIiXlKQ/A+h1ywNJwyhJi5cWmG/dTzs
	lPJfNZqi01PsXsmxlGcReEsSJIGgbWYgz4A3X0y8qAYnjB6Y2pmS5Qrc/8ZIsl+Hj9Bh8GKIWzU
	tw8EivUsqnM2U5jVOZlrNpAXPovAPFUYgj9F2iYhjbXrdCelyIwvOSKrTMMAe7Wfb36kWZQ0H3R
	lrRf+L8oXkOLYQbNCmcKU43Mwd6Z6p8dCoCFlMlRqXUYaJrcLjTYkkdRndtAZeIrLLJH29lY5U5
	uP/v0+YzAvNb/B1rnLkBxJ82DvWvkiAGhw5SA9CjROavlw7N5APYz1LZHEuHh7KuPoaukbZ1q3Y
	NcEkZWkP1/AkPVt+h7DScXIhE51oDskubHu7dmU0nXsJfZ0oEzxVKmIiC1DfthP7lRnS1JGPViI
	SPCB+fV3mYA7wC+2G2//RtsTyBBw+ZHeSJc3jKvq3OFFlmW5rZd/D7XNA/AaP/OgsJhx5HgD7Qj
	5LbpsS/UiJpSbpDGKHEIcr5M/6TIH6sQBjJ15d/KXxfcWW83epMEeUSBRvpxH3R05j67mFmRJtK
	4dGlFarp8KozJjcJAkPRXJqMgSUDmioXDtCHNB320pGY3tZZmd1A/2SgqGkmGAISXNQgzazG3QC
	l4ps=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr51625477f8f.15.1798762641792;
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:11 +0300
Subject: [PATCH 2/2] media: rkvdec: hevc: don't index the DPB with a
 missing reference
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hevc-ref-idx-dpb-v1-2-4e0a5c5e8604@gmail.com>
References: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
In-Reply-To: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=3027;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=7gRLesle9ovbJyX+iIds9CcYaxyUmIkplf2qQ/BuAuU=;
 b=wEtMSwonanbB+hfuHnnMQb3o3mBdsg9dc1JOyd0c5NV4JkpmlZUTQJlQBpXaNRpXAF+zIcAxV
 hBmTqNA3UegDj6cb5au/OTXJrMHixIFR/fi2mej5XrNaC6WtWqKA5LK
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

assemble_hw_rps() uses each active ref_idx_l0[] and ref_idx_l1[] entry
of the slice parameters to index the 16-entry dpb[] array of the decode
parameters. The entries are u8 and the core deliberately accepts
out-of-range values such as 0xff for missing references, so such an
entry makes the driver read up to about 4 KiB past the array, beyond
the control's allocation.

Only look up the DPB for indexes inside it, and treat other entries as
short-term references that do not affect the low-delay decision. The
index itself is still written to the RPS as before.

Fixes: 3595375c2301 ("media: rkvdec: Add HEVC backend")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
index 88e90c438e..32eb6719f0 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
@@ -338,26 +338,34 @@ static void assemble_sw_rps(struct rkvdec_ctx *ctx,
 		memset(hw_ps, 0, sizeof(*hw_ps));
 
 		for (i = 0; i < num_l0_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l0 = dpb[sl_params->ref_idx_l0[i]];
-
-			WRITE_RPS(!!(dpb_l0.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE),
-				  REF_PIC_LONG_TERM_L0(i));
-			WRITE_RPS(sl_params->ref_idx_l0[i], REF_PIC_IDX_L0(i));
-
-			if (dpb_l0.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			u8 idx = sl_params->ref_idx_l0[i];
+			int is_long_term = 0;
+
+			/* Indexes past the DPB mark missing references. */
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
+
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L0(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L0(i));
 		}
 
 		for (i = 0; i < num_l1_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l1 = dpb[sl_params->ref_idx_l1[i]];
-			int is_long_term =
-				!!(dpb_l1.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+			u8 idx = sl_params->ref_idx_l1[i];
+			int is_long_term = 0;
 
-			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
-			WRITE_RPS(sl_params->ref_idx_l1[i], REF_PIC_IDX_L1(i));
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
 
-			if (dpb_l1.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L1(i));
 		}
 
 		WRITE_RPS(lowdelay, LOWDELAY);

-- 
2.98.0

