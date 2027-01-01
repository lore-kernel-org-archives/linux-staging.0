Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762642;
	b=3IvQdA1rDolM0frUXC821pn4M+Ywm/Ezr1nIaW2/gKoVddVcm2PbJEt1FP1JmgwHDwvf
	 9ST3Ch1RdCrtu7J0kOUQPRtip4dzAA/+RpfKLDBbN0Hw66A67rhdxYjeE77oO3M1GeP0P
	 fWU6qmz7r83YPexD2K63GitdxApVqLbyL4vHzFnENkccE2QyrnujmhpmG/MHw85eHPRdg
	 TfWOyMHAbVX4J6CFsYYto/eErtVQAF6AVah97Bv0oMNwSzDUf/X+jJMHTlDQZ2xTbd+Et
	 xNWqserVyxk4FOWl1d/o4MDvZ48n+B4O95yvtIdmyh6UMutQJVZkCMcL795+aRnCIKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
	b=YUvGN6pIt9FBeNnHPXt0jjYu5fdaGE4ZtWxqvvAcTMpLpBg5lQjrJO3LOfzrCo/mtyv6
	 tP8ecnXVtSW1cszcabYjUFdxcsjSjy/qv2Ir7J6/S1BLzWi03DgRbhcZL9V9L1GcdAf8w
	 hhXsnj/hlFVYHNkYugFIohsSUM9jHjwdqalZ1wGfwYHWoWKfGrxDHwTTN0OlZqIeC+Jjg
	 Hi8cEyw2QmAk7QpqSuTdJY9kPCK2b9mj4hSwWj3+RsutiVoq66aL1mzSF9PM7uGzyOavo
	 I/6VH/KATXlITFBbg2uFsrDr4KUbBKRXKSIiAiI+d1OFuVCGtBeqnNP2pFct/XR8Sfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6p28MxF;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438D8606A695
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 00:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438D8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6p28MxF
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso32891235e9.3
        for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 16:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762640; x=1799367440; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=M6p28MxF1vYgQBf3q9DIrxX8eRYV/gLjc35NSJbON0jCiRQt7QzXbJS5RQJ4H2tg70
         z2pghi/cTKCEDwCofsR1b0b9DeudUpOp8rrNugQpKuP0e4XXLB3K9PvHoV0U0TRGcExd
         ANtA7PHuNCve3D/NSvH+sIEZ9k4B5Mi/b+1Xd28Nwuw1KkwQ+UvbLJVHAjABtTPazZzY
         TMOxiywQU3q8ZPz9PMJxdamhX15xrZmuBEb9WeQFLGiSkBiD0koueR6fdXI4VHeWx480
         SyLeKSRAGjH2QijZVPe3XZ1q0ZymQU+fh3Pgf9scPtK00UcWvzZyu5Qbb7FmIokmesMS
         apGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762640; x=1799367440;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=N13QKf6/R70F3VyGUxWAozxR5UqVgHMil90a9yY185vB9u1GHVrtIV/1JOePkzavsD
         +hGmH+3EYoojtuqklCfo5dDMcsFqGt9fnVWqgliJhpmBh8cMYq+PWaMgcnfBC4B63n0c
         qPgYmqz73AWFsNoVN74xn5xrSqUB7LB7T5ZhswRz0cZvu7OSe/PBCxImsOeNglp13Dv3
         mtGCKJhvmUw0RO62uOqMxPF4bjKkoViF9OYJLqrgAt4/42ZBnd0jczuWN2KIYFVQI8mo
         fcLFzu25GWhCEze/mhTJNIz2gp+Vg3hTDrHtqkNXiT0MQ1+cgA48Hflk8RAqnbW0rGYq
         Qcxg==
X-Forwarded-Encrypted: i=1; AL+hErFDM40+pgbMGm1cK6hNqPfEmMHqNjDnX80G/HSfsXcZIGe3azaQ1P7T71kq4o7w8f3p9Us01fUs9yd7i+AI@lists.linux.dev
X-Gm-Message-State: AB4q+uEj1IFYuQHMTVsxW1L/yeik09NLyIlXAEBs2RcKMIEiwJfoVJJz
	zy5U2SgkVjno0aeLnGIN0UYRmMSvzXJLZQtd8r2UxD7YNA0DNAK1FNg3
X-Gm-Gg: AZFdTZd5WoXpWSkUaU+BNFzIS6tfTODH2rgwdlxQFDkxiUoszmfBJ7t1pRNqPblEH7E
	D0ypUL2Nfou2/LRId4vymE9vynZILtPha/hR81W9wOvJx6b0wwV/nUHiyKAEZVx4+Xl9mTIHbq4
	hj+WtSF6pKAtoinGnIpl9OYvHCaGFCR1vm/LiLQ+3CrYcM+3aucMwb404ikdn8XiRU7RgY0BBI/
	FR5l92D6S6Z7MOKla613bAuYu1TTakUhlxs2nPyuKzAeD05tfr3SpGF1X2t/tUxpwsKqSAxkPG2
	juG47lGHy752J5Nd6g8nG6W/v2M+Ha65wlU62AFX5soqqEhyyQ0ByjLqbsvAPVZEF5HE/Tdspn9
	lHmNBry/+08ItaKIEsAgc7Gwb6yWZsnyUdBxE4ywgFuQRcAzFw0jUXfUAau+/VL862dRXh+X9lA
	9eMSfLsA1nYmgmxqfEOArslaBuivv7GNYIFhdUeNCjWLCR6i9qCwwO/brWcR7BfFtUfXLCSCS7h
	K8tBYg+25PXbNoqkFkIYUEmFiA47lY/51jO/etr60wxjWsiKVKkZFJQG6SUBAa4YxBcAH6bZAMR
	dWHfFUHlRZL5K+EIQ4cuvmRIfm66hl8yLK09xApOSnQYFBHiOvBDFE5q5A==
X-Received: by 2002:a05:600c:4e8f:b0:4bf:4883:848e with SMTP id 5b1f17b1804b1-4bf4883874cmr49116265e9.31.1798762639648;
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:10 +0300
Subject: [PATCH 1/2] media: cedrus: h265: don't index the DPB with a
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
Message-Id: <20270101-hevc-ref-idx-dpb-v1-1-4e0a5c5e8604@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=2752;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=LeW1y7pQd+JQBy55aMK/TulsWG6DcunpZaUCnDzyRDU=;
 b=nxtg9czP8fL/CM9D8m6xJtxZM+CGp4aqnKUo8qQfdcwXPTbO26qoHPUkphLszXRO3Kw4aw41Q
 VUqf78Pey6mB44QJZLYzXgPkS1gtUCaofBTafATCispKkpZVoninyYU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The HEVC slice parameters carry ref_idx_l0[] and ref_idx_l1[] as u8
values, and the core only checks the number of active references, on
purpose: userspace may put an out-of-range value such as 0xff in an
entry to mark a missing reference. cedrus_h265_ref_pic_list_write() and
cedrus_h265_is_low_delay() use these values to index the 16-entry dpb[]
array of the decode parameters without a check, so such an entry makes
them read up to about 4 KiB past the array, beyond the control's
allocation.

Skip the DPB lookup for indexes past the DPB. The index itself is still
written to the reference list as before.

Fixes: 86caab29da78 ("media: cedrus: Add HEVC/H.265 decoding support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
index f10178106b..0cf459277e 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
@@ -185,7 +185,9 @@ static void cedrus_h265_ref_pic_list_write(struct cedrus_dev *dev,
 		unsigned int index = list[i];
 		u8 value = list[i];
 
-		if (dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
+		/* Indexes past the DPB mark missing references. */
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
 			value |= VE_DEC_H265_SRAM_REF_PIC_LIST_LT_REF;
 
 		/* Each SRAM word gathers up to 4 references. */
@@ -341,16 +343,24 @@ static int cedrus_h265_is_low_delay(struct cedrus_run *run)
 	poc = run->h265.decode_params->pic_order_cnt_val;
 	dpb = run->h265.decode_params->dpb;
 
-	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l0[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l0[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	if (slice_params->slice_type != V4L2_HEVC_SLICE_TYPE_B)
 		return 0;
 
-	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l1[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l1[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	return 0;
 }

-- 
2.98.0

