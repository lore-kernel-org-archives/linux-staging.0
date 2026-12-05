Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455695;
	b=AuEh41ngIH/Rg+dJEjgKADYdM+a4MdX8+Paf2vEsN8ZOCEY2yZOpJcMIl8c3TYMxLOdb
	 XVTXGdNOzgwziLAvqXpHw5En/NI3rioSm5n7vaFBxWq5LcKtPakTXU8dXzW/7RqdzWYNA
	 Zh0Ie/8G8dNwx7GlFIWL898lqQD5QKVdyA1F+fRTR+J7rOYYy6ovgvgyf0uWsIvlRPykR
	 12kWeztGrAlocMvzWxAx5m7ZLf32CZfPAp8+fY2Lu7U4IaULUqf3pfmyFFQMV2ZJUsXSa
	 j8NhjUNJn+WDswc8Jev5X8fWQZzGTMAZNp1WaT4HWXJmmUGTjrA9X2396yTVxCFpnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L0RA/LmzO/cN9fwTYbIrQrc9Hiket+GXBLvwBr6PKQ4=;
	b=HxiQH6yp5og+2RdHWZRgPH/00HTEayr1/OLC7D/F0KCz27ECKZw6petMnHXwriQSgoEG
	 7JDwMmvnV0cZ9kTkKpmganQhVxmQsiWjwFeButhm4P0jk2MVSZTqQWBo7n0srPtSbv0md
	 4MIzyIEHUxRK/+AfKnKy4rwL2KzCKOezNnVJcxPQ0J5uhADoFYnaXUpxdu7h4zC6K7vST
	 CyW5dt4snpF9HV/kSvSSDYMFarhjDGJIX5Lj/zrJTtlH+aIHiL8MPeA5HV2q7mYfNf+B/
	 cPwBRNK9egYwGkVcUMXzFJqupFL3dRjKITWF1mKeyhjG//tX3gEZm5HrCIdJ6LB0XeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lISE9NVK;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F8D606A322
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 07:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lISE9NVK
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38747f42472so2796432eec.0
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 23:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455694; x=1797060494; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L0RA/LmzO/cN9fwTYbIrQrc9Hiket+GXBLvwBr6PKQ4=;
        b=lISE9NVKrPTBcYzjABk9vbGUfHIuW+1Df/YXx3TLgc8FKhcwCm2xpPlInIXAJyLCAa
         oYqX3AOh1qITgeKM+BMt/qRHcKdPBd3ezaKp9X3/LwWpnuvKND+psvEXnmXEms3XgnA3
         1wzAp3rGKG/xAkpbb5Qexy/iD3bhQHsW0SVPS6RV4aRR1vjXq+4vadoVF2UvkU+kPdXr
         qR6ng4taRDEsUVHnMNqFCaVfHRIH/35qQy5cS3UmDKAvD++1RfSlbqAe4BunZBFA3OTK
         BR/BFq6zW1ji4GqAz9R9aNbfMTKdKLAX3bQac0+LL0ck0ZrqzacqtjWg7HHY7djoT/M7
         y8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455694; x=1797060494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L0RA/LmzO/cN9fwTYbIrQrc9Hiket+GXBLvwBr6PKQ4=;
        b=kKvNA31ZNWMMHfTKnEpA3LYUjfmgVxjcR2kVaYEHQalgI2t5wYQEgbraYv8+Fnzl43
         gPOYB8Av35EcBHfd4IpaiLAq6e6Yeav1q5v22tGk6Gm4TGLYhv+mKHW+bcz0fpB9I8TZ
         AkCyFeT2LcWDgfGhI1OHwrjW2pdrbGpheQ1F3mRuXxy5u+AX472JXiWaWtge6GmR/T3B
         JCWIt5hoBTGgW0Iy14Op2QmVHXbEVjDtwA0Q6GN39GEL3cwtbNlVjZsnqGzzTBZ4UlMO
         APc63G/bhmAjErIepmXccXyl+iqAkCIhvaidU4EyUTcXGZnFkGpkQdumSOssDHhVAnO8
         MNlw==
X-Forwarded-Encrypted: i=1; AL+hErH6k8VXeEOmgonU/7fQvQrnPgoTV0iVoZ3Qy6U1256+0NucnL9bWnaVPelgwPFSsGwQwaiSezp4o5uqSzIk@lists.linux.dev
X-Gm-Message-State: AB4q+uESOvJ8opkNuyDNLhKweJpBb3yciDljdMMB13c/JtxtTYM2c8dY
	d+fCKPruiasxt2P+8Y2TiQPeGtieZtdhkCPLGm4socaxQMFHSMuJXw1l
X-Gm-Gg: AZFdTZdZ21sd2+mPH5YHF6yC+Ewl6N0BXNh03qC1De8U8LanEvIVLzegKHNv9sLwL+V
	+cVmWCQAL4d/I02J/T4xGdz9p1MPNVTQQrlLePtRlkh1Ek/CuJ95jO5T0lVl+ZqrooXu7eIViKt
	eQ1Ww7u+RDN2xd778ywKWta/SopULrjevBvaTrxZNqEU5xOKLV8gaE3FzR9UZZmq5Zo2c61MTtz
	xqgCiV5uVMigYInAHRHRthcNaQDl2+slJSDnFSPQgqwaYYGUMK5mH7A5DAFQuE1Al8wm7xv72LR
	NTcHwVSu4jRnaBT4u5RWdA2d16qtoLnrVsFtkEMqaW/jQpPsxt9JbU1R2A5DfWI+bsz+Qq+b4pf
	Kj6SfbpWW1r/aiSiF9utdbiSySQzDC8shIXXM3AjH44y1BBoRYt87INU+67P8tmU70Ey686jocF
	R9aX9rZ6GcAeSICHbouc0Wg02kRIW+AzeenlKN5KvpmRSyGXFs9XOvYsAN9zWZp2QLoKXDLsiUH
	FrvmPXAdKyq6KjHo+rHdsIkaSgrb98JjFftQgfBKMn1qybQIvqvyH4jpLqA9y2P2+Xf3Op9azlg
	gD+mDAw/uA1HoTAwLAt25mzM2MquqLkdx6V4q1GCC0piNqJWZZe8Q0MTt6xAyL6qW4QxYLI=
X-Received: by 2002:a05:7301:c009:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38751fc4070mr3883283eec.1.1796455694258;
        Fri, 04 Dec 2026 23:28:14 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.28.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:28:13 -0800 (PST)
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
Subject: [PATCH v2 6/7] staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
Date: Sat,  5 Dec 2026 12:57:26 +0530
Message-ID: <20261205072727.72026-7-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

Both clamp() calls in ad5933_store() cast their limits to u16. That's
not needed. val is a u16, which C promotes to int, and the limits are
int constants, so clamp() is fine without the casts.

Drop the casts. No functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    New in v2.
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as int now. In a virtme-ng
    VM with i2c-stub, I wrote every value from 0 to 65535 to
    settling_cycles and freq_points. The readback and the registers
    are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 6c795e537942..00ac5cdddab3 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -420,7 +420,7 @@ static ssize_t ad5933_store(struct device *dev,
 		ret = ad5933_cmd(st, 0);
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, (u16)0, (u16)0x7FC);
+		val = clamp(val, 0, 0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
@@ -439,7 +439,7 @@ static ssize_t ad5933_store(struct device *dev,
 				       2, (u8 *)&dat);
 		break;
 	case AD5933_FREQ_POINTS:
-		val = clamp(val, (u16)0, (u16)511);
+		val = clamp(val, 0, 511);
 		st->settings.freq_points = val;
 
 		dat = cpu_to_be16(val);
-- 
2.56.1

