Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455670;
	b=sIO2ityikmX6Dfi5PghY4ZsOOG2BDeBvlzgGq/MUs8F96uN5HiBNdqpLOg5vfljmT92r
	 fSWuZAHBd15nr5yKjx6bPMmOIx4/y/aB9GrE1KTPfdH/UVsbJR5Xj2k9Tl6tcAnz9wjW6
	 0ucbThItDQBlIuNL9XTAwDoEGyOufsHjKWlP5tRsWUirfuPKcdZ6stWWiSAy5MIl9UZ7b
	 4+Dy4V/TsuQ+Tjs9fCxxl1Pus0l2MBdA6xvfeXgjiupRK7b9wng3GHyOVu5SVrZenQJNa
	 5xqp6stRs84KkTyOXxhM+vIGGxL1/jiYfUZhYyVbqz+mSvpzlaH343uqmcqChPopdVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FYjeKc8VRCEPIbHWD8p2uAOi0NE07wTrXHJrRl1KhOo=;
	b=eRAOY1N9F4og6o6DCYIVg+fbNi96S/VqX0EKbSvvLBsdxTDI73XvNDkkqRotUr1P0fG8
	 5f07iPQisqkqxmEtXCRS5vWk/JqC7pkUyC4TzmQGI1IU8ZKhKWQBziGSZZdZbmZ29AVcj
	 1bHwf/EuBDJJyEDZwmJ+tbVwtgoiWje3p+IJVXY9Blgj6etGsEcLT92QwuHqiOg6dlzsX
	 I0Pa9s2ZcVbK3ME0dsKTiwuFogYTksmAd92FE31QIkMwoJ7q7dVkK2iKFG0BA6SL5GSu9
	 glQZwtyC+ylzk7P1gNkLQD8dtuq/NsWDAZtpjbgYU6H9xOdN97kcVkDEKWGR3BNoOTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOnBm7e9;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3EA606A322
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 07:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOnBm7e9
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so4011055eec.1
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 23:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455670; x=1797060470; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FYjeKc8VRCEPIbHWD8p2uAOi0NE07wTrXHJrRl1KhOo=;
        b=zOnBm7e96nJlDXEd+QFaM4ZZirdkfj+WjnMAdSGrsSCh5LrXnSDpTPSpQnv7y9gyIy
         wAhaJ7qWzQRkXs0ZEBhOYV+6Lp09ssWmlLjllM+9fTd6BQTlSORjARDeOSJjDLMPuQAx
         9S72MJ5Tu9l0pSurQkrxzo4hV795txQ38/oivqGGxdI9b/vzGPvEyhFe0n3AQUUv4PkU
         9EVb62uclj4/6imF9XDMxmzPQr66g8cbQI4UTRite8rf9Zk1cqcXdbKVr3F5MitFy2UL
         9L9WqgNi9BI94dlhjvN/hmsXIigTBr9vTPojI6fxTxqqn0Ua/UUjVFhZaWkqf9q1ufeU
         Yu8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455670; x=1797060470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FYjeKc8VRCEPIbHWD8p2uAOi0NE07wTrXHJrRl1KhOo=;
        b=y/I2BpssLPc6kuIGpH8h5QnigbjHn7mmYF9vGbYFYNojN/fokMm0+4cY67THFFa0b8
         scEeQP/mhNV2uiAzFIEuTq2bt4Omkcw/CpQasAdQjAJ5+iKwoEOhD10FctiQQ01eGmy3
         LulZ1WVo7dHle9ISLRvt6GM8DOgT79E0sOUxJH5VSQ9jgeRy1oOJ3ev65Xlh6wDwTeVH
         XepABj5RuzeD37e682942SIDGM+VVRNUK5mfcQlMHjQ1XtN7kQN5pk1MY4fIM3CSynQK
         LwGhNuLZLDXsOyqP/tLjkX3ibccPx9GJl0iF5gkQulsthLqJ6hXymTJVRuKWENR81bzt
         2oww==
X-Forwarded-Encrypted: i=1; AL+hErEijMIw4DTsoPfZdJRrRdVAxEMy81nbEEeasQTQL9YqSrG0zhDSXjw/UeU76KV9Wf1FkFmxmxEfStmcwgJL@lists.linux.dev
X-Gm-Message-State: APuU4Z+ao3BkejDhdoKsQOcCAJ8NIACwVzl+b1c9k5KoWHDQ5yqQncTO
	BB1vKb1IMzgP0hhyCodusLuD1ic0GaJwihbfzFOl2x0K9HU1YeTYvaNN
X-Gm-Gg: AZFdTZeMKOaJCdTpkGd033sMjOM/UxBo062pkYGAW9gknE7Jpdqg+5joOWuiJdGVma6
	p9fnw/hmzRntP/K22ZqeIaDrZ58Ns8ugts8U2NUvDKwq0IAVSz2AkR/0xdD2HkR8nuEeveuHsAo
	S0ARp09P0R2fZCGXQQCWsQNWSvERgqd2UmMOipEQ9050jqJGeGyphnYPnwZEr0YZAwHPrT1iP6N
	n6VuYiYzVXcswdOVWkPzXWQqDK+auGGqnd+O9H9IC4pF9We0OHqisL6T2Uu6fBeNmcoSv5KqoQR
	8+pCO0cEdIFUuj+PhanOXwQWG/FvzN2Rq3h92wv97GFQrp8RGZ8BVd343o7b1WjwPR7/wucWELr
	8LNYjcbqUwc27X2xZXBt5MpOg6+eJv1PMO119/Mrp5L8MLpw4aS5FqifnPielGhwsYIJvWaaYmO
	N9OzLBzSCyvxn2BXnVRotcAamZiSXnlXDJqubdSyoPD/z0gxgse8l0EHsmTdduSyY2aCTZyjd7i
	0cOWAWURMWCmylu3EnWgTEpjlcGiaE3svRLPpGh3iL4IM0UIC5WJFZPXQHaOkrhn2Za7IaROOY2
	6DvbCSRe4uHwsM7EDePjvpR7FVh9CxChJyJiTpH/bCXBST33t3vuLo0gluxrrGCSGb+mbko=
X-Received: by 2002:a05:693c:60c6:b0:385:774:fb23 with SMTP id 5a478bee46e88-38752169a4fmr4320539eec.6.1796455669671;
        Fri, 04 Dec 2026 23:27:49 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:27:49 -0800 (PST)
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
Subject: [PATCH v2 1/7] staging: iio: impedance-analyzer: ad5933: fix swapped real and imag data
Date: Sat,  5 Dec 2026 12:57:21 +0530
Message-ID: <20261205072727.72026-2-punnaysharma805@gmail.com>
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

With only in_voltage_real enabled, every buffer sample is the imag
value. With only in_voltage_imag enabled, every sample is the real
value. Nothing reports an error.

ad5933_work() picks the register to read with
test_bit(1, indio_dev->active_scan_mask). But real is scan index 0 and
imag is scan index 1. With only real enabled, bit 1 is clear, so the
driver reads AD5933_REG_IMAG_DATA (0x96). With only imag enabled, bit 1
is set, so it reads AD5933_REG_REAL_DATA (0x94). With both enabled, the
read starts at 0x94 and covers both registers, so that case works.

The driver tested bit 0 until the bitmap conversion in the commit
below changed it to bit 1.

Test bit 0 instead.

Fixes: 32b5eecab0f2 ("staging:iio: Switch the channel masks to bitmaps so as to allow for more channels.")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v2: no changes.
    
    Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
    there is no real sweep and no real ADC data here. The stub holds 0x1234
    in REAL_DATA and 0x5678 in IMAG_DATA.
    
    Before: with only real enabled, the sample is 0x5678. With only imag
    enabled, it is 0x1234.
    
    After: only real gives 0x1234, and only imag gives 0x5678. Both enabled
    gives 0x1234 0x5678, before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 51d73c5ab9a1..bd85cb37ca4b 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -624,7 +624,7 @@ static void ad5933_work(struct work_struct *work)
 		int scan_count = bitmap_weight(indio_dev->active_scan_mask,
 					       iio_get_masklength(indio_dev));
 		ret = ad5933_i2c_read(st->client,
-				      test_bit(1, indio_dev->active_scan_mask) ?
+				      test_bit(0, indio_dev->active_scan_mask) ?
 				      AD5933_REG_REAL_DATA : AD5933_REG_IMAG_DATA,
 				      scan_count * 2, (u8 *)buf);
 		if (ret)
-- 
2.56.1

