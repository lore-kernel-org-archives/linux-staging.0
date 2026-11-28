Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795882077;
	b=yZ8zr2ru+NjWQrbUzKA9IBOcrJ0CRPXABxn1ybPqJhXposExlnYdjp9qbnoacyDsOfgy
	 2PKkGCaqJY/P+qIzrinFl8ZdIH76YAYPfkB8aj0bB8ANM10lVCBnDgJR/JO24pPEilraI
	 Y3OY0gwUh2YtHACzyuXY9zNn3ZkB8RZtZXwAEBqSRot0fCt4j17XwTjHj+++yMUH7W1Gq
	 Utq4vwHomrFu7ylKt6N47dWLUngYWnrrhwZLXT+sAPueZUMUUGjfBTEO4lRNmYcWq8BBo
	 sDXVVdza3b/ZhiraHwKJH0VuiVYRKOm7q18+GcfZz3BzZvxbz5SuG+pl2jSbq6XwflQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795882077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oZV3wNrzoZWupHzsUQKbiFR8qRMwYXK+sqbWN8yIGM0=;
	b=e0SjHeMhKMyt5kAaXdqLvK3A+9kIt5Pga5UHXGZYwqaPC/aEm291l6VyrnnHZBlfhvgv
	 M/parbYNxVx5GOKePya/yheqG6ODPxp+7wJYVZRElWovMFZGzp/8jZrSYeoXX3uuuVwVE
	 doeHBt7ZOpSL25bhKvUpkozcG9gVQFgwPs3NC0iSU5w44xztlXmKm/qa1UnpYfEjBeYWJ
	 EoIeyrJZPDdqkn4r6voecRsOQ573+d//EMcR8xCJAL/xJ2zQjtwIjho7tEjoOUSL2IS2e
	 /+UVYmIxKwIEZt1ZZeFu2ZeQgoOtmyUKt8Pj212i7a6l8KXdT3n4MAKfuLGih1BnRhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ysvljj1H;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA62606A31C
	for <linux-staging@lists.linux.dev>; Sat, 28 Nov 2026 16:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA62606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ysvljj1H
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so87910265e9.1
        for <linux-staging@lists.linux.dev>; Sat, 28 Nov 2026 08:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795882076; x=1796486876; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZV3wNrzoZWupHzsUQKbiFR8qRMwYXK+sqbWN8yIGM0=;
        b=Ysvljj1HKYlhf1ZkAu3Nkhr1tAy4yJ35hMIllt1nZZRiRHRolh9TgkI2IYbJo87XM/
         iOb8b2BHn6LNQlJ7brja2di6GYy2Hv055IvFya0/ws79Vzf4M+oygKPJMQKiMP6SzQUM
         j5Mjq4ltdnIEq2MEwPHb0Rsn1PfSrK0e/Om7/micrpnJZ9EfVdAS43UbddkZbPy+rfg2
         wu2Yq47PXeVBsBd2zESHJmP/28mGEWGQZcIgEDjLqEcQimjX9mHWMoFQKOrD+HQjOx+a
         K8adS0CUUClKdoTs6eIhPfXfOqJH6pRFVFXNMsgeDuyxf12vHk8feeC5QmaoTIefooTT
         /I9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795882076; x=1796486876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZV3wNrzoZWupHzsUQKbiFR8qRMwYXK+sqbWN8yIGM0=;
        b=tXL4FeO33bnAs4dcpNK9xgQWeGVCv8285khIC+CWIRumFpN17o0ALYsASeAMrPgi2x
         RStHeMJcvTvlLssdds+1Bpi6YR7AkJiauQ3cy0+oSec1F4kEyRUbwq8KcCQhcIK+rIjJ
         VgnP2K6WDDFXxwIHSd9mrInMxM6NHLDUsSFB0QZ6nfZJ8i096HoUY+YuiU/NpWz9teXu
         F7cZz7/Grhh6GZesmc/SlTejJxHbsBgbCPEzY5oHVBUjyv55lZjGFCSFOajVjWMo9px6
         NTfNR2CPqLyRoKuWrYgN3IblyYhWSL44ZhaJMtrnjE2pKvean7/DHFVUji2V0BsEEALn
         pl4w==
X-Forwarded-Encrypted: i=1; AL+hErGO64+y3W6AZ2dKJniOLBwIZgHAVKyC7ES6UsVUdvIRCq992zlzQbf18K4mPzdHca2tk0TzzoEy3b1HUSOs@lists.linux.dev
X-Gm-Message-State: APuU4Z/92WxKZqruQDAVEScQuChdPYCOveDF8LPFc3FITteEUV0LakCM
	zPvgirDiRxMj9Y2bbxes+g/wQrs05XXiTy4bLC54rFiqKOPRZDSFGRqL
X-Gm-Gg: AZFdTZd/7ufazFGxTCcyMIdf+vhyDVPut5rZuB9D65H5jvrtayRQF8/tf61l/LZ7Z7w
	FKHwSvmSwGhOx0HxvGP3u8FKFMeVmxeWPcwDodF7/BWWwzfxprY+zz7aOtwcSego3TR2VIMj6ZX
	adWbo5wbwcRh3eEnjyzlA6uQVX/6lkrFqn/JqhlZnnGw9EcYawRqRgDmiwZS5OYdIhXf2kl4x6l
	rlNwgjgdpVZF91gKMXXGGD1WfIJE/N5+21/auZRl0u04w4LwQCPQAuHd76BLIfAdF20RdZb2k6c
	sfbiM+L9j3zDxEekAQLxd9DJW//bB5yC9PcpB9ndroO6oihPmlCfNz7Oq8RGj36HzKB9ote/36Q
	T0JKk2+KAlGC335daAMIjESwMvAUoyGtn3yIH+R6EUmXwCj3ZXawZv+yn4SNlGVt1KVoGtm+rjt
	rKQ0uStW4cUT7V52ssnDe2ach+9rj567oKy8C7XYBxZzbbRSY2Xbl6K/nJ8dLtg2FOIBzOAj/Qm
	aCwZJ29GVaTGgWV7lTOkp/BA5dKGMYdf3iasgunzIkTvGW9ok7S0Uf49UPAWk9DyFZHdSKZbCAU
	LMMytPl9cwD7hbIUvFpY60lFcOhMVJIO4EhaDWeKm1dTCpH8cpHu5NElV8KlPwVU1Okaxu6E03B
	Yh/HnwxAD4xDS6JSLNykvFOqwhUs=
X-Received: by 2002:a05:600c:3ac9:b0:4a2:a3b:7aa8 with SMTP id 5b1f17b1804b1-4bb887e068emr583846015e9.3.1795882075610;
        Sat, 28 Nov 2026 08:07:55 -0800 (PST)
Received: from localhost.localdomain (222.red-83-35-88.dynamicip.rima-tde.net. [83.35.88.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm50697222f8f.34.2026.11.28.08.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:07:55 -0800 (PST)
From: Antonio Arias <antonio.arias@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Cc: Antonio Arias <antonio.arias@gmail.com>
Subject: [PATCH] staging: media: atomisp: Fix trailing statement.
Date: Sat, 28 Nov 2026 16:07:04 +0000
Message-ID: <20261128160716.8753-1-antonio.arias@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Fix checkpatch error "ERROR: trailing statements should be on next line"
in ia_css_anr.host.c:35.

Signed-off-by: Antonio Arias <antonio.arias@gmail.com>
---
Hey, this is my first patch, I appreciate any feedback, thanks!
---
 .../atomisp/pci/isp/kernels/anr/anr_1.0/ia_css_anr.host.c      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/media/atomisp/pci/isp/kernels/anr/anr_1.0/ia_css_anr.host.c b/drivers/staging/media/atomisp/pci/isp/kernels/anr/anr_1.0/ia_css_anr.host.c
index f4dd3ca03d75..e6150881c07f 100644
--- a/drivers/staging/media/atomisp/pci/isp/kernels/anr/anr_1.0/ia_css_anr.host.c
+++ b/drivers/staging/media/atomisp/pci/isp/kernels/anr/anr_1.0/ia_css_anr.host.c
@@ -32,7 +32,8 @@ void ia_css_anr_encode(struct sh_css_isp_anr_params *to,
 void ia_css_anr_dump(const struct sh_css_isp_anr_params *anr,
 		     unsigned int level)
 {
-	if (!anr) return;
+	if (!anr)
+		return;
 	ia_css_debug_dtrace(level, "Advance Noise Reduction:\n");
 	ia_css_debug_dtrace(level, "\t%-32s = %d\n",
 			    "anr_threshold", anr->threshold);
-- 
2.47.3

