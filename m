Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734339;
	b=Nhgy0c45dvndFJ64Pq6bmhJzhPE4Qufs5PIiY+bTI5WJrclgrbd3zsgt9gubum4Q3gm3
	 NaExIjkJy657egfcWbABVRusJniW4DRnVq3zFk4W5+dRqiPh4ZCQr/7plJfn7duFXVXm6
	 DaLU4SXJmW34lE3vFJVWO0UNWU07inI8NW3Z6AF69+3DQip3F3nFOCdY05P/bwN5m8jjA
	 0MkvZCQuCDoe0lPbbX0Z4yrlTDQ5519ho/VgKw+qBH55E/I1DcZveHMz8ac4t3QhDn7YA
	 SOUF85YtpFXLdUpWxCjNotlL0w8fLT2c3e0EhB9VBo+9j+0mlotmoyU0IFTkKLOQ3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
	b=GS1TTNS1R4bBlox39pVeN4guy/AWHwOF/P8/95AZ/KRYHJIImPzJyQrr4PLE6kvqWUgn
	 qxNeoyA0xlEjN/ON/1URta71oT+pxnc4+QJXn4CRsm32gUQL/0Dm8TWa+2r0YJL+TCAuv
	 vN75+W4EJnX2c2tg3/1BkKlwJNyD1OMQJJbpN52LPOxtOf2jd3LLPFNv+400flOqNYrb5
	 25fE6nG8Wynj7TI41F25SDOBWrEwqUaIE/x0uJueYUn8t50si5rCiuyvKDOq5I+COTnWm
	 Gkz4ltU5czZTGp78ntfz7GcC0XUphCMbr177B0hhrOX3cF7QF79dMxVhgL9GvZoD2pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6zGsgI8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A26606A683
	for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 16:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A26606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6zGsgI8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso31041905e9.3
        for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 08:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734337; x=1799339137; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=Y6zGsgI8bBx+2eywoL6al11wfk8QN8gXHcPhipQXhRQSweAs/ND2Ub/p9z8QdPg2GG
         5ciAJbHGWOeGZSydnGsw7pqMLG8SWuIVwP1BKniwd2Tsn4U1cUjUpzMoxU4rUf7HMwKQ
         e374c3hlaEzCIeMBrSHnc8x2HjofYUOIigusyJRnIaJ2dMVNGP+RR300YOZizHljhqTL
         3snxKqiLMA2lp7/QNg5OXmlpYJfE6igG1O0uX9mpgsqtDH//2M+8cnV1VlVGAp01ybFt
         7x11ijE67fK4gxJCWnSaRkW854+GkuNBVMeCjrQSZWjVf6s6WAJY/+oIZAIzmIBLqscX
         X/yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734337; x=1799339137;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=HSd6i9RAjRtw+B11PzGwLstTMgV3GP7iOyFsxWQkZca0gOpKOCaGTnMliUiVp6RKLf
         +dIkr5T2vAlVsn0Rd6TWcQkoYLZ/oDdxIKGKw/QY58WIwZp129JFGm2NpuxRdspbFw+n
         qBPXaZ62J18t7asD8sdAM6tE9v7NW09c0WoyqIATqzJG0KngNDCI1v0jmqHzCpOht9Nh
         C5wYh3QvB9lwnXijh/W9huNms86FDB2KLqmIbMRVmpHSQd4nR25cYlVbibs+OpMNtNzz
         T3w8MC3XtE003gZUuBTy0Ke6B6e3mwxuKxxsWQ4rI+XXyjYoatLS3Eg3HndDwv35EAdS
         MRIg==
X-Forwarded-Encrypted: i=1; AL+hErFRzK3FLrCc4pdBoYLCu/JDhgfQFKgxYLG3VrEOYlPO11Uyown/DbIaBNTrZRuCl8a4hO7qE8TaKS3E+ns0@lists.linux.dev
X-Gm-Message-State: AB4q+uFxDCMzzkT96npxerfS13UigcntQrgxQ2tOz/xy4XcMP04e9xcn
	M+rOKtbNu5SoFvDf/nNVNf1rckeGy7HALIOdSaB+4F6sDYFQQZYXtJ34
X-Gm-Gg: AZFdTZe2GxadQGJRE1WVdeC+m/zrHPszAAyrAvEHdRTZToGGaUz6C7ojpao7mTPxFz2
	sSPeM2sTWIhKR1XQEnB97mFO/lwEEaiF4XdX/vdcA+CWazko1IQKsMDiBWtehBg7llD4aZmO8pE
	Wo77BW+BR/o7gCjf8QGJpw7q5Y6TTtDAjxcCLJPjX79H37u572vEkDWd1nJPlp0zM0fvG/8UANr
	t45zAjQyNZ++vzX4hiLHtj/3zPkBPZsAz7zEu9w5V16emj3l+S8jPALNNL5qn099JAVXGq7JIDt
	6mfs3lldT4wYRr3BWoJDvrZns7GAnb0drURYtULcezG5bPWyTNF1jZAHZ9SxWOW/PdOM2B0k7SO
	n4jbmOnoTARIjtrcjReWDuxN9EQB5PRzoHn6EHfD3SJ/xZDx1M0YAGEyg5WuPi7gvQtQLVTnrdw
	c85i1w/btB9XZLJG+ibiCtYXIUyrpPedrdKDaCFBj3DxPuueh+DeefG39g/FAVy9ZdnWhXmK9ky
	YfgYxL7kYnGcYfCoqvBi4ASRGzbfliqcdDeVaiMzIcKYJq/PjXeM5ZK3Q2G0HvlhTh5Xhh+owdN
	eP7AEcMuFh2f5kxxEqbj9STeN/xXmSkYRrbyit5UBNRhzOiEbjZsaS/vmxD6delaR9KQRo9lXvS
	ld/zOOLmwVUHBiqDl+Mg=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr439517565e9.11.1798734336931;
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:200c:fdec:fc4d:f3db])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm655819285e9.4.2026.12.31.08.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH] media: meson: vdec: vp9: fix NULL dereference of prev_frame
Date: Thu, 31 Dec 2026 17:25:20 +0100
Message-ID: <20261231162520.4873-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

codec_vp9_set_mpred_mv() reads vp9->prev_frame without checking that there
is one. It is NULL when the stream starts on an inter frame, as after two
seeks in a row, or when the last frame found no CAPTURE buffer. The IRQ
thread then oopses:

  codec_vp9_sync_ref: couldn't find VP9 ref -1
  Unable to handle kernel read from unreadable memory at virtual address 000000000000002c

0x2c is the offset of vp9_frame.width.

Only use the previous motion vectors if there is a previous frame. Give the
read registers the address of the current buffer otherwise, and still
program the write registers.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    Doruk Tan Ozturk reported this bug from static analysis in June, then
    dropped the patch because it skipped the write registers. It had not been
    tested, for lack of hardware:
    https://lkml.iu.edu/2606.3/06331.html
    
    Tested on 6.12.122 with local meson-vdec patches (seek fixes and the HEVC
    codec), where codec_vp9_set_mpred_mv() was the same as in mainline. The oops
    happened once in a stress run. With this patch, 3 min of seeks 50 to 300 ms
    apart in a 1080p VP9 file reached the condition 7 times: no oops, and playback
    went on each time.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    I have the hardware and can test other meson-vdec patches.

 drivers/staging/media/meson/vdec/codec_vp9.c | 28 +++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 8e80ecf84..a1d3508a9 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -983,13 +983,21 @@ static void codec_vp9_set_mpred_mv(struct amvdec_core *core,
 				   struct codec_vp9 *vp9)
 {
 	int mpred_mv_rd_end_addr;
-	int use_prev_frame_mvs = vp9->prev_frame->width ==
-					vp9->cur_frame->width &&
-				 vp9->prev_frame->height ==
-					vp9->cur_frame->height &&
-				 !vp9->prev_frame->intra_only &&
-				 vp9->prev_frame->show &&
-				 vp9->prev_frame->type != KEY_FRAME;
+	struct vp9_frame *prev = vp9->prev_frame;
+	int use_prev_frame_mvs = prev &&
+				 prev->width == vp9->cur_frame->width &&
+				 prev->height == vp9->cur_frame->height &&
+				 !prev->intra_only &&
+				 prev->show &&
+				 prev->type != KEY_FRAME;
+
+	/*
+	 * No previous frame if the stream starts on an inter frame, or if the
+	 * last one had no buffer. Its vectors are unused then, but the hardware
+	 * still wants a valid address.
+	 */
+	if (!prev)
+		prev = vp9->cur_frame;
 
 	amvdec_write_dos(core, HEVC_MPRED_CTRL3, 0x24122412);
 	amvdec_write_dos(core, HEVC_MPRED_ABV_START_ADDR,
@@ -1005,12 +1013,12 @@ static void codec_vp9_set_mpred_mv(struct amvdec_core *core,
 			 codec_vp9_get_frame_mv_paddr(vp9, vp9->cur_frame));
 
 	amvdec_write_dos(core, HEVC_MPRED_MV_RD_START_ADDR,
-			 codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame));
+			 codec_vp9_get_frame_mv_paddr(vp9, prev));
 	amvdec_write_dos(core, HEVC_MPRED_MV_RPTR,
-			 codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame));
+			 codec_vp9_get_frame_mv_paddr(vp9, prev));
 
 	mpred_mv_rd_end_addr =
-			codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame) +
+			codec_vp9_get_frame_mv_paddr(vp9, prev) +
 			(vp9->lcu_total * MV_MEM_UNIT);
 	amvdec_write_dos(core, HEVC_MPRED_MV_RD_END_ADDR, mpred_mv_rd_end_addr);
 }

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

