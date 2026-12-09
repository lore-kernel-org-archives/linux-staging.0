Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819382;
	b=RY2hPTSQD9eh8DTzLdQpuXBYUTm2f8bZjB8UrGkdXZwHPFpmK1yrxcbffi3vo/bPPhUq
	 PP0/NX5s20hUaceYPie5G5kXkURG9RHb/nd5KmDyB5lngwH3zA2fyLGFHEIWuIf3adT+c
	 lj19jEkmj4Z/LdH/cr9fbxJ+3haSbScIhit8tt4aTbF5I0IBf0WWuN/hO02i2o71WnrYT
	 MdGoN7mTo+BxXBnC7trDO7hrWks3WErdKE+PpFNMakOZdU1Rft8sdF7rRJCL/sdclvn9I
	 tJkW82lYOdJ4ITm3rQRojLBOpBzs1yQoyEeLvr8RogR40Whxami1vs1+Ql4O6FkNciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9uGKL/X3p72xaS1bE8p4XCqmCdOz9kKx9h4/qgiDDUc=;
	b=f9VuqUHkJMJAkcOeQGKeym0KrvQDLVWOMZ7FKu3GBM3ZhL/1gh8uX00sMvb+C3BmvL9X
	 pwzZDvUR9WSxuFAnT7nD2/l3TouN/UTF2gM6yAN2W9fVTfkw6QigpikplQHSJpL7xBfTf
	 2BDyniuGyh9/Qq77sPA6PQJn02gotQqRLiee8Ztxhn3kGxSFb8XLY4FCqflPxHjJkIpZq
	 9K6jMDm+TW4KGdfArZgj4cjV99rZzbPrzBFR2t0yBGVNZbwqLmiqubtKzfJFjKlH4aESi
	 XrF87PwB/S2T6Q3zfOVOQUI9AIFqhUhhgFVy7bgCI7TO3wIhwehgVxpOxB7fpzL7UpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VarwtCzJ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBEB606A330
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 12:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBEB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VarwtCzJ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso1158779eec.1
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 04:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819380; x=1797424180; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9uGKL/X3p72xaS1bE8p4XCqmCdOz9kKx9h4/qgiDDUc=;
        b=VarwtCzJTB1mNwEU+JsGcMiZb8gf0Az3uOpQhye6CpyiX+am8tFRKYhwxdZN26EVYb
         iKprlZRSSZWreL57OtsfotRf4O05szjxMuxM5Y5XImNZrXzmVrN93+OTbHxZ60KgT/RK
         PBiaVQieRAU4n6GJn/selok0okMOET6OOUGaqx6MV7RO5h8S9g8fkCQxgdOT9BzGLD2m
         YETSxCiaUC8WmIF2gNjuKcQBFG19K5zeuS2sFK0eRSdrmmiDRDE1IE15j775TDtS3aF2
         ldiq8SSfkGBd1SgcCtQrB9TaFnwaP2yI98P9mkvnVenJcFU4zSOiHT4paQ7Gxesfn6qy
         pK0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819380; x=1797424180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9uGKL/X3p72xaS1bE8p4XCqmCdOz9kKx9h4/qgiDDUc=;
        b=fzNq4N8d28C2YnSx2wI8YRLI8nZyv0RrpzIX721UoFHJR610whCLKaCwgt3PXLDQpu
         NPe/oVjNCJnsu1xzLJL0Gfg+cn95pUE27PvyGxhI34V+Ahj/2m6YlAOFVvoXSE6qypGe
         2nWrmk/u/+vzJIlb5F1IUY5wFaUk2w7qAVHbec8BoC1EU5NmUUnw5zan7Re6x6pf07M0
         4GofJR+rWV5GJRNVVibYGYp7FmwYbsnZI7HVH+Li/8mgX+YMWHZwXt5AF28GrL2eBPmO
         6UCWc/60y0r5u4E0vLZXYblRZujTBIqahcnKn2djq/GYJM9yQQBVt50Q4DPd+bv6bTNR
         LtAw==
X-Forwarded-Encrypted: i=1; AL+hErEOPfabq4y7QuV09v98fWmUiq2mk8EHAuFyVzbFYJvI6woODalqLp462mSd4PUYNqJ8Yf7ANBPuelR53Mdk@lists.linux.dev
X-Gm-Message-State: AB4q+uFGtwC7xjpB88QOXPT8oqFUGgFojugB8r4gUr5L/r5R+R9LBgEV
	xSVsULCCB6om5o8FyYtOoPot0HKj1wwmUE6b6WkII6ZUiBr2WKsMlW9v
X-Gm-Gg: AZFdTZdiSSIYDrycB2uG1oH/cz0drCap/G8/6XkouUsLqx+u9B5FijrYE62gPZDkSet
	sJaFDY0JR2V2fvksGqUyf5NKl9C2EgXdSrYqJoFtMUBrpW3Rw3iX67rMcZN1EUba2Qqu/axmBc+
	1HCbkR4glqbUA1ur/NUBaXC3lgPRq5pyumSnQFkkTy6XSLykK5uw5crEdObEqhDCRYwLmZkhZXj
	T3Tejf+VmdXDORg61sgg1fJ+4GDVkry27lOSGJ8cS8+iwllf6BUK9U+A3l/+wUwCq64NujkIrAE
	CdnDZaxVNEOk13XtP/cpTYW8gWDGVHTJa5uS7DrQW5WR8zkytVdf07L7+KrYE/3sFerkdhBjHCa
	EdZ0DhBAV1k2gosTvTFoYVsh2Z6Mb4fvT2ME4gzsouRnjqIhof4RDmZL7mDCc3OZCQUS5r9W2dy
	nZVbWYv20Yx6cMU5DZCxKdDyGB3dVhHiuEgNdvFVPw//MpYitV1qZK2WDVVIsgoSc5VMz4NG4IF
	PSJ5NJpWZCTWgrXLIwfUx1rZYakwb0Zta9hXkFeFpyK/CahVD8qxNk06GUphQyilOmOIT1+8+XG
	Upw+Rga4N4Uhwjj2zjrcmoX38opzYasXAVe50eQYrmvU3VYS8JdresyWVTRNQyvHF3tjK4c=
X-Received: by 2002:a05:7300:b09d:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-389abcc0f51mr5965528eec.3.1796819380261;
        Wed, 09 Dec 2026 04:29:40 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:39 -0800 (PST)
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
Subject: [PATCH v3 5/6] staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
Date: Wed,  9 Dec 2026 17:59:00 +0530
Message-ID: <20261209122901.168754-6-punnaysharma805@gmail.com>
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

Both clamp() calls in ad5933_store() cast their limits to u16. clamp()
works fine with a u16 value and int constant limits, so drop the casts.
No functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: shorter commit message. The diff is the same, only rebased onto the
    reworked patch 4.
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as int now, and only
    ad5933_store() changes. In a virtme-ng VM with i2c-stub, I wrote every
    value from 0 to 65535 to settling_cycles and freq_points. The return
    codes, readback and registers are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 94c5fff77949..2650b8bbce4f 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -441,7 +441,7 @@ static ssize_t ad5933_store(struct device *dev,
 		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, (u16)0, (u16)0x7FC);
+		val = clamp(val, 0, 0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
@@ -464,7 +464,7 @@ static ssize_t ad5933_store(struct device *dev,
 		st->settling_cycles = cycles;
 		break;
 	case AD5933_FREQ_POINTS:
-		val = clamp(val, (u16)0, (u16)511);
+		val = clamp(val, 0, 511);
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2,
-- 
2.56.1

