Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260018;
	b=oqvi7FiLiDKyHB+PV3/zg5dSpQbXnlz2O3eba2ni2cYh7S6oSRYxC0Ate/BwU0fPcCwx
	 phqEnhrj4giE3VFcAxl/L9K9zhjjTMnsDH28x5BzJV1f/5nyuHlXtlDYsIDPXAMpErbsj
	 6kBt6OLl8kYPuSC1QqnZ65WBBEuY5gEf/Q8KnqNC5uu6JRd0qiAeI0I+YMbdYuIlNLzcN
	 yduJY7WFByqXGOHKqL3x5R2URtzmw8Yb07sHQu5++8Sagi0NHBudI2Aey64cwGEwKclBU
	 HhGZznm0Jdht3YHrFbS1kxn/NdZapimvfJ0VUP5nKjqioWFH56J6J1R6aiDYTaOI7mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B22RESvbWyMscmKHZDoFwlX6KnsdPo50F3PomjB665c=;
	b=T9igqnY2RDz5rYDH08BxTKJcf9ezVQI0FfM8KUvngUp8wM0QqZKN2JqX2wsYpcW8p2jw
	 FtrjTLEgbMv1r2u1MvYZ0Id8slOXAhDic6kBNFKcRljxj243zTzCZxlpJfV0GPVPHtcOY
	 DOA0zcUdFmsXHL9Kg+CUr/4oH2+IRh7whGDU8VFdl0R6O+mceFl8jo/TKWe6OAZ90hzcr
	 duXCCw6zoUa/j9zxdi6pybyUIAa0WOx3IK19R+e5Ij1fFS/hH4JKdZby5L7sE+r5e/GpY
	 8/5BqEZHVmrZ1y5+37XLV8GAR0ALw+HSyChePbfY8qNVgXFPl/Yn8pRmXtLcMkt7tkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEpDYXNu;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08168606A686
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08168606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEpDYXNu
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2efe591a1f6so12693995ad.2
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260017; x=1797864817; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B22RESvbWyMscmKHZDoFwlX6KnsdPo50F3PomjB665c=;
        b=aEpDYXNu6Q2x2Ka+EfveFCEU8PTSv9A3A0dxC+GWMgJfWBa6MHIOWXjX1Qwb9smXxr
         zNXYh6G5UYhJXuH7MEDzHmiM0dQikVrBNO8jlPvhGQc3RlvxfNqxRPVGfDSwV84xpakT
         lG1JCM5Cnb3QLCwmf76KZCzR+0wV3rDfk5xVFGMg3+qh2lwyy9NguUnYXhB2IChV52+V
         T0pxoiOcJvNvgkdwMJOpkWqITfwqeFpz/ElsV5jJXhzPuozbylRRd9ZuHPUqvHM1oJxx
         FLl7xIHuBXmxanBqH96aXH7VR1fYNgd7DjQRb8B5VhKAvjdz6Lo39HtFW6J7dZWQIiy5
         3KOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260017; x=1797864817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B22RESvbWyMscmKHZDoFwlX6KnsdPo50F3PomjB665c=;
        b=xQDSOeDJGvwCrat3b+uque+HoEFBKT4m72qyPgDMuCNR4qglhX0fUOhTMbj3botZ+9
         idufAAl2gOOv8pSGPf7GrQdMcBe9NjkM5o6jzNvGyjUX2gX/1oYe6et8bZKOMy1KPrEq
         2l8SyEtZFc1SUowSmRxwRWeECYwyliZMZzrIwew41aIUVbeO0y6N7m8fjah/bG+fcoN+
         zMHTVWFhk7JxSGqnHVD5H7tpXkCNIhYFHFB6Is0CnvGY7h1whON3DazixKev6WVeg+SX
         B6ksmEb5RFrKmlMio27dpgMkT4/OvUZ4Y7vAvkE7c2y9uXz/WU36wARBfSRP6TeN32dJ
         n5Zw==
X-Forwarded-Encrypted: i=1; AL+hErGJUnVWwJu5tkXiC9QKVLf54DklJAktjCnRZgn08MYXk9VqIJyTtr1T7yvslDubc0JqP9hMmVbVMSri/kSE@lists.linux.dev
X-Gm-Message-State: AB4q+uGCJzgbt6ED+v4Q2c6FJxTzJ57uelghxHSA3mdjiKF+aBMhNYIw
	/s1URZmIM0y4das5wb0KO3I87nsAqrp4e1i0ZlYPqQ5bM+TFm/o1glI2
X-Gm-Gg: AZFdTZeYhANgdI0PWm+wiwZ2NDDYtTpIIP7EH5XNo63p1EVUV5KSZyDYF35KOBm4jaF
	528wfpElvfLA4HOBlvics/wAnevkH/6PQrXqu7hOIhaLOBC17659hIM7TSo+Ir2Ob4l7pPJKxLc
	vOaj/neMFpHWafmqEPjhGqNCCyonZ3+WcVSXO4arEzxnW8VHSiph51li2RpAIW4RI66zV8kJtSX
	C8NJMRzhRelMR3/mtYmk5pJq6jntfY5rGdZFz8XcvZ3573fEfI7bAXjJB1VXeUBmnjGTxYchnSy
	d81UYbO38+TWKMR3u8YYYI9cFRNtJxpMWcMxyMr2h3AZ42q43vL8ss+8k1WRNztss7EHs7pmyOI
	Q8lZVvzOHgwY/T8U4yD1kdXHDVySJ3A04TAfe/X3ve5I7lutdXIhEK50QJCakd2dvYaIOb1YgMO
	ci1/fI80SkSBy45IQEvgbb+LAAnuCCnh4NgRwiZR/2+VDvAjIJ6WBwg0k8VB+urQrMi4fFui+QN
	Em/mTOCALyBDfTVPb9zQrqHvYb9TJL8RVWsTIAViWBp1hP134S6QH4s55je8Ue62QkebIXy2gB2
	GRY0CK2XrtJy/HAdnOxWXQ7s6M3yC0w1jb9UBlE2uFaupb31yFsSI/oVdkiXvnNTCP2tbgr4BG8
	p/1bPamF5AUgC5xXCEZWD2RM7wa/hs2eCE2AgtA==
X-Received: by 2002:a17:903:244f:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f4a91f5406mr54864485ad.8.1797260017204;
        Mon, 14 Dec 2026 06:53:37 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:36 -0800 (PST)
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
Subject: [PATCH v4 5/8] staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
Date: Mon, 14 Dec 2026 20:22:53 +0530
Message-ID: <20261214145256.196744-6-punnaysharma805@gmail.com>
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

Both clamp() calls in ad5933_store() cast their limits to u16. clamp()
works fine with a u16 value and int constant limits, so drop the casts.
No functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: no change. The 0x7FC limit becomes AD5933_SETTLING_CYCLES_MAX * 4
    in patch 8 (Andy).
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as int now, and only
    ad5933_store() changes. In a virtme-ng VM with i2c-stub, I wrote every
    value from 0 to 65535 to settling_cycles and freq_points. The return
    codes, readback and registers are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index b58acae62042..775a3628c965 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -447,7 +447,7 @@ static ssize_t ad5933_store(struct device *dev,
 		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, (u16)0, (u16)0x7FC);
+		val = clamp(val, 0, 0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
@@ -470,7 +470,7 @@ static ssize_t ad5933_store(struct device *dev,
 		st->settling_cycles = cycles;
 		break;
 	case AD5933_FREQ_POINTS:
-		val = clamp(val, (u16)0, (u16)511);
+		val = clamp(val, 0, 511);
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2,
-- 
2.56.1

