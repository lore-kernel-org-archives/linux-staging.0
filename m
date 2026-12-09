Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819386;
	b=rmLILt2RSWOoPKzI0Lc2MYpsJ96XX0r7E3gG3H1v6M5e0MYCseVnFDbkSYCo17gA34OE
	 MqqWxX/InDMlvZBJGFG25Ly5ip/2bhJIaNhYHktUwwvmMhospQo4Ix9aaMgfKew/JHzjz
	 x76QUiGnd/gt35GlIjP7wjFj5PEUBZgkyC8fUfYFjdPRrXrky6mqf5hW9kUZcAcvWuYFQ
	 4FPWIIjm7J/MN62y19p1kLucrTvESicKH/tsyP2TttXBTtpyyvmzW02fcR7Io7uZyeIuL
	 iwYg6ty82UzhSvdUIhtxd2RdUDfv2ZpulDCOecCB1Oo5ySOJOYTzJntfqqc4nlMB2nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zDP6bzBTMgSswo/ZjxpYtxw/cNBaQkYsq3Rc+3yrcqM=;
	b=WJ2lO/tPLc8Q4pjTQ3l/FQOURxDhHOZJ1JrnX28wUnk7Rd9cmGa1bgnpjMbxgJH7Pnmq
	 YlPAepuEd3MDqr/7ShoTTnJCBXW90C2f2tPrIO1hRgjzvmO1YXfwxzH04ttljl/iTRjuE
	 NGTBmij5k9O10N4NO8GrUEIaFiU+V7AQ6UzgLBnCdjcQOPwHzxz1CFbgJ1LJ+56rAVhsR
	 7KzqOtWjYyIRyDCojMbPEbNHWUE44VPZgPoRQVumoAdMOrr4nsbOXxHy7yN2l+pz0jaJr
	 IoEPo6yb66NvmA6lnInx+ZgdXcyIXnP0D8pjBqXpM4X+gWwOC+0kA3V5tB8aRrBTXTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6voRenQ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7EC606A336
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 12:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E7EC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6voRenQ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so1243361eec.0
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 04:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819385; x=1797424185; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zDP6bzBTMgSswo/ZjxpYtxw/cNBaQkYsq3Rc+3yrcqM=;
        b=e6voRenQTumN8x2RlJSPSNEnZ3myi6Svar/BLVGxsATN6cufpDvoMF+QCg4uXjlVy1
         arRx7gMuW7c7VKajggiziEUGN2ooBjvU34KqSBBAqmIy2b+Pps+U3hL4KtRQdEFmgtHs
         UQosWDEnOytLSMW2elzOdC1hk4j+EdyLfwGJc9g4B8LMEbZY8Adl5N00gDV3+5aCreN4
         ISvDhurlE0GRO32oxgSXvKztN0bpjajdydBIhvb6KC1nN4vr9ey49cA7sEgD5tjj7iA2
         1xPvpLu0WQAN4nCoe2pQYbxSDnViK1pw6RnGCzZKhzjrUCPRKs9aJys5opwtu0fxxFe/
         RHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819385; x=1797424185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zDP6bzBTMgSswo/ZjxpYtxw/cNBaQkYsq3Rc+3yrcqM=;
        b=mPgcBm6SkGb5vmhrPVfG1Yt5VJqHY1zVbwuO7CpyxUQfRqTMj7vVbQktd24j0s6281
         XJjTJiB3ya0a2329JlOXsfRF5K15XtSmRGm3Xf2C5BEj8CXeXDe1A2hLuCT1+/eN7uoE
         qHIiWNHIK9A28ciI5IeqoMFTC5LbSlOuAO7FLGre2gw1rvS84G9FLhI0bKGT5qF5YnyZ
         gmErUkX8k5ZEKzeMUD4cbUOXGp1OWpWZHpMNW/tH1N1rOdnTOeDx/q9wxz0bqNcqDdK0
         GiGExomM9DhQs/SPKkrE9/DyBHJCecPhuhO20kwBTTLzFCV2KJVb8ldV5GPqGgEg3biK
         uJCA==
X-Forwarded-Encrypted: i=1; AL+hErG3F4nr7MJ2Qnx+XGK8YuN14SLDmfU4B7ktMdfHj65Q52727ZFY5emm9T5bT9hMqsTL1x6kurzYXrqCDGnu@lists.linux.dev
X-Gm-Message-State: AB4q+uFbq/ethCguGme4NWiL0jfoh9MeiPlEHdJHCGYJTF52ZIjnfHYu
	i3ZCCjSWFy+mFryAC4Pj6kxndKnnnC8oJVJUorCKxQ92RVXoopt7kPjY
X-Gm-Gg: AZFdTZfTov34VkFM7VpPs+UXT7M33szv4GOggVloTFHyzZ0Y5xpNM94EPzcWhUG0Be/
	i2uEuD38Fdv3FfgG1tmB0BUVsgT5ElNFgAuJmaeUNqUGLw5zIwo8jTG8h5xhUjUa/CaRh1tf6rB
	hJ0YJ7leGnH2tKwTxB+Eaux9wttAC4oRcGB0KdMbSxNpIoAiPqCFQ2YMvIrutW08RYbOaUyxNM3
	sCIxWOX2+ENQ4Ef1LZeXZ0lR50ZzkKVtaok5seaik28LKVOdt10OuR6ZW/v5xhLVjdjqPklMjBy
	Upw4FZsP2Cw7KgEUQP5dt50kWkcLh3NUKpUjmcnNgPCT3/vUwGVCgJ1uVtdEWZBDkzxF2vEdDaS
	SWf4O5gZH/geyv71n1Wo0KPFreW/vej6+W15q+v7oAIOzZyI0MpVJ97veh9Yu4xVq+YDTnHe1SZ
	u7v7Ne1ITsXtIvpJlTHh2bfluVNgGSlAhyaAUUUTE4lXLiQHoJRZcEOgevSjncCfMgHEQSEoleT
	lxrDrjjLWRnkfL6+AKKyqjgxCwthFIwGbleyy1cOblOiXRynqtoaWY9mD3zP3itvxFn/Cm+zpa0
	L7ixzuxGh7cMYWC4BDN8K2olvQJoZMt80DFDdCBJsB+poG865hbsqy4yFerzfIRdJMriuIE=
X-Received: by 2002:a05:693c:8643:10b0:376:6aea:ab with SMTP id 5a478bee46e88-389bc2298ddmr2596321eec.3.1796819385239;
        Wed, 09 Dec 2026 04:29:45 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:44 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v3 6/6] staging: iio: impedance-analyzer: ad5933: use masks for settling cycles
Date: Wed,  9 Dec 2026 17:59:01 +0530
Message-ID: <20261209122901.168754-7-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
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

ad5933_store() builds the settling cycles register value with a shift
by 9 and plain numbers like 511 and 1022.

Add masks for the two fields and defines for the x2 and x4 multipliers,
with the register layout from the datasheet in a comment above them.
Build the value with FIELD_PREP() and take the limits from FIELD_MAX()
of the count mask. No functional change.

Link: https://lore.kernel.org/linux-iio/20250418163743.4f9379a1@jic23-huawei/
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Suggested-by: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: wrap the two FIELD_PREP() lines at 80 columns. Shorter
    commit message, as the register layout is in the comment. Rebased onto
    the reworked patch 4.
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as unsigned now, and only
    ad5933_store() changes (on i386, two jg become ja). In a virtme-ng VM
    with i2c-stub, I wrote every value from 0 to 65535 to settling_cycles
    and freq_points. The return codes, readback and registers are the same
    before and after.
    
    FIELD_MAX() is in a local variable because sparse fails with "too long
    token expansion" when it is inside clamp().

 .../staging/iio/impedance-analyzer/ad5933.c   | 28 +++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 2650b8bbce4f..55b67160a8d0 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -5,6 +5,7 @@
  * Copyright 2011 Analog Devices Inc.
  */
 
+#include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
@@ -59,6 +60,18 @@
 #define AD5933_CTRL_INT_SYSCLK		(0x0 << 3)
 #define AD5933_CTRL_EXT_SYSCLK		(0x1 << 3)
 
+/*
+ * AD5933_REG_SETTLING_CYCLES Bits
+ * D15 to D11: don't care
+ * D10 to D9:  multiplier, 00 default, 01 x2, 10 reserved, 11 x4
+ * D8 to D0:   number of settling time cycles
+ * The maximum is 511 * 4 = 2044 cycles, or 511 * 2 = 1022 with x2.
+ */
+#define AD5933_SETTLING_CYCLES_MSK	GENMASK(8, 0)
+#define AD5933_SETTLING_MUL_MSK		GENMASK(10, 9)
+#define AD5933_SETTLING_MUL_2X		0x1
+#define AD5933_SETTLING_MUL_4X		0x3
+
 /* AD5933_REG_STATUS Bits */
 #define AD5933_STAT_TEMP_VALID		(0x1 << 0)
 #define AD5933_STAT_DATA_VALID		(0x1 << 1)
@@ -388,6 +401,7 @@ static ssize_t ad5933_store(struct device *dev,
 			    const char *buf,
 			    size_t len)
 {
+	const unsigned int max_cycles = FIELD_MAX(AD5933_SETTLING_CYCLES_MSK);
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
@@ -441,15 +455,19 @@ static ssize_t ad5933_store(struct device *dev,
 		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, 0, 0x7FC);
+		val = clamp(val, 0, max_cycles * 4);
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022) {
+		if (val > max_cycles * 2) {
 			cycles = round_down(val, 4);
-			val = (val >> 2) | (3 << 9);
-		} else if (val > 511) {
+			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK,
+					 AD5933_SETTLING_MUL_4X) |
+			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 2);
+		} else if (val > max_cycles) {
 			cycles = round_down(val, 2);
-			val = (val >> 1) | BIT(9);
+			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK,
+					 AD5933_SETTLING_MUL_2X) |
+			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 1);
 		} else {
 			cycles = val;
 		}
-- 
2.56.1

