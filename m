Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259999;
	b=C4WP67TTd2Mig2h2PkoyF/bdGyT93wc2UIGu9gCYB3Tm6GmVRmjvSQLf7BSIu80mUm4s
	 2fXou5vd5jeDbXq1b1gduYHOnYCozrhwzU7sPqwUdcPYK/vW/opBHUQYGjs4LLbNViUbr
	 pqW6Z60kBTTvS2udSdbIxyybd27Vsue2aVi3Tvog4TnT/GN9YTJ5lG2ORXkbo7JZisWau
	 4z7mFvLiX5M1HOtJ6CnJLY7Y18enM1lcfwD3QDqO+Iur0UzcLhzZbxkt/VJbGr4IZzLa6
	 B2zNMyE/TJAyzQosVIXzSVIWM8EINP0Lh9xnIMucFmJmQ6yvbecqQIrIBh97+wL8ncA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3U+nm5JpNRFuJMc1zZ1oJd8g4m8ujQJQIEZliakW6CA=;
	b=csoRVRKmpAmPJq0o7d/HoCpCR1HtBZ5Vd4ciC5yS7gcasj1vWjLHqFrtmqlxyTbhnjqv
	 YWB7On1XMRf0iQenyypxpw0eY2spf9VtBbPsuCjtZCmmSOiLgoZNnCHYqv6DTgSmVZWBf
	 Sr3aYWCnJz2zEY5+38HSIpShzHb46ZucU6TQv1+fkS4YQ/e3Dir6uCbBtWkvVB53XBdz7
	 RiDYc13ZLc0xyL0JCnApo3TpjXw9zhLBoiV1f8bxt5ELsnyjzInfGW+QuQBBJgb96T0Z3
	 s6uEn5TbvPwlHbQ9WNgRk5kEdGlUL+JyDBDnlgSBRwePwhj7qBzL7nwucGtNMU55WGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8M+2EvK;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2FE606A32D
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8M+2EvK
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f3f8e00920so577545ad.1
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259998; x=1797864798; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3U+nm5JpNRFuJMc1zZ1oJd8g4m8ujQJQIEZliakW6CA=;
        b=b8M+2EvKRPp1tHiroutz9p8jJg0pCPL7lG8GK1WVImzQT13bBsWjaBQcHq1hXy6GQf
         XFoz2W36RxEN6wbj42zzZ3fPqkA22oTb0teTWXe8VKI2xDATPjCcydxmzK1N/9KQFMaD
         AjHCR4cr1vpTzhIlL/964NOf5CJ+cN2VRGtc9awkpYXZQLtQSvmTjsnnkfe+kdbnCtHu
         PjDiUfnd9fX0b+TgJXLnBcN0YN2daU7iiMKv/wqRkZi51h3lRwuJi26xcWh7LmROvDud
         PSGi6sQm0etgkNeDCAnRiVP7pM/fvcHP975IlGH2jdvk8GrWD2OQ1v+/AMZ1J2j+cskY
         LXag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259998; x=1797864798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3U+nm5JpNRFuJMc1zZ1oJd8g4m8ujQJQIEZliakW6CA=;
        b=EnEb1Eway/fwxnH4cG0MQ4am8lfNWnU7+kEQ55Pl8c/LdlcSgE/TZ3PRGEz2/22G2Y
         /hSfQCnlZKiOP6jGkOxnLQx9jZ/xesDQOIZXbP6bZP6ioC5l78zIJ4qXtoRMWlbpiVBm
         H3ynLsEhMMxEzC5mgcZXbxHVtz2b/RgG1vkwFSnYeQoBGUaDKiTh7wwU/5CcEoMbsOLO
         Lm8oI8SOR0Hx0Y9Cbsj4SaMv1QtjZI88Ep44XEItTN+mNACv6Wv7Ra634GP6Ow62Pv9h
         IhtB0VFpamc9XqbpzNEig1yEMvm2vBvOMPB4r8dRp/hcG2iF16iz0Vjd4NUUSBKuoV5a
         0yCQ==
X-Forwarded-Encrypted: i=1; AL+hErEwWW+ulRVBfnzWOFjkdwaob82um5gu9tUdaR8kY2R2OAFQPcwTJ7PIcu3+UBetOkCKnGoHqekjzWiPfXV2@lists.linux.dev
X-Gm-Message-State: AB4q+uE6YL/EUecasJ5rCbshAlNXM1savwYvVx+of/bBBIyIUi3oplkY
	3vw7OTb34XmazwxI+t3SNJpsRVg1XQAMBLSnyRdqh6wAZR38EncY424z6hMt1idR
X-Gm-Gg: AZFdTZdWxSO9kUZieqkCEh9IIY8UQK8m4Y7JoeEEwhwtRTrnaGB8LvTCmzvPPbRLGnU
	lE1jgvUWckPNgxNtdUgGzwfZyo/2mTIqJQz1YIot8/hdEyYF3qoU5MVX+crnomMqOc/4eWxBwe8
	dpDZzPP3k7eaQLM8zd6TvHR9XVRb7R9R4MsnuPLX13Uhrw03vSxSQU1VgkvO4XoDHwSPMZ6zkFT
	Hh5xGbju/nYWVi6Ge9wjXUPVoAA6/59iIDs94SBUIMTB1dQj/NFq0+X67DMjP1P0qjyseEP8h4+
	ffl7kp0X1d3aS7PySelTCv0yppMsq9JASNzQDO3vRs0aeiK7mFAoAbDicjs74hkgLFaaJmVxS9t
	VLgyjp2AafAzixqwKe7beE411cw9GvvESMYdomFkdv7Qmf7UK/4OQtC84Xx7qSbEEASTLQ7PYXH
	SSiGMEiySThfazwb546pJMgS2mikF1XRpeTdTqHlbUw9K9RZl7N/zJrG68v3qg+Ab80RpTPlxJ1
	0KN6af5G/yJAQkGlE627NMqtpHIL1FK87GzDiz7zh2AzrjI66IaOvFKLFRA3l9CfYrWoHVkFpIJ
	LGfucL8SJejYjAz0Uj872QDbKXUqMeoqMxWo7lWRBhdJBKz7b6xyyRM+Nq4fzRsayV5LZUxXS5h
	6odoEBrNA7+DBkot05eeSME/T7qToQfcUIvLJIQ==
X-Received: by 2002:a17:903:f8b:b0:2f0:5a4a:2d9d with SMTP id d9443c01a7336-2f4faf74468mr1830265ad.19.1797259997929;
        Mon, 14 Dec 2026 06:53:17 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:17 -0800 (PST)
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
Subject: [PATCH v4 1/8] staging: iio: impedance-analyzer: ad5933: fix swapped real and imag data
Date: Mon, 14 Dec 2026 20:22:49 +0530
Message-ID: <20261214145256.196744-2-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145256.196744-1-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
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

Fix inverted choice between REAL and IMAG when reading channels.
REAL has scan index 0, IMAG scan index 1, but the code assumes they
are the other way around.

Fixes: 32b5eecab0f2 ("staging:iio: Switch the channel masks to bitmaps so as to allow for more channels.")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: no change.
    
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

