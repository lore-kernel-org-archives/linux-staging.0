Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408731;
	b=WdxNVRnOz2+GqH1LqJJpSNtwTNTx55zWkVLJ9SEHsrDrfY+hif2bOphxqDqEiKf/Ojp1
	 2Zl+ALHw4xz7qlg5v+EbOYTx+55QcXAvuc5S6T85BiHtOlACS32SDS59TZ7H5eVzHKBZt
	 pCGbTVflyuxOE6tfIup/MP+rJYfcvkX0YNkyawURWhIBtNsb0bviduDN+ehTy6PtBJfjl
	 OdYMGg+eOI0scLOSNKH0jECabKHuk+y7wV6Oz4PHIKBDbbjZOglAk7wetEYWxhE0g5wIE
	 +spXe+BCU+zrdmJeLtjojcD/qQI0McEdOegXEqR5wggdsuu7Wum3g8hQz7OKIoIe3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4rHyPVqWBUlPacAe9SMYT92eCRUGnmuwt+MUbelBx6Q=;
	b=bDU7FLNvEJtEmFSYKewa4BQnYG3vWoszhuobJDQeaTX6lSRR0dclnwuDmRBDM3KIS35p
	 qszAeZNHHRl7IsriYc2DniHnnbZZbkzctFwIQQgH46cAOmsm2+4eyYRkGy0TgZgx91LpN
	 nVCrFWUqqNOjFj31Qh5WGvtkKC8Cg6jJOJKodZ/+er6QSIJu7UrFWA1Xb6BGHHeiiHN8s
	 8bubPEvaDJCjACI3oUHc5+6ddFgfQSfdUcUIL1QYssVyjTRBS47EndLxuI23mLuVIOXht
	 oO9Q+/qW2/2CKEmcUuJMg6v02EBZN7BHy14W1IilLyx91ZwKFF+XXqZgmX1hlfnSA+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbDPwpk0;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034F8606A336
	for <linux-staging@lists.linux.dev>; Fri,  4 Dec 2026 18:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 034F8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbDPwpk0
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so12479165e9.2
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 10:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408729; x=1797013529; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rHyPVqWBUlPacAe9SMYT92eCRUGnmuwt+MUbelBx6Q=;
        b=IbDPwpk0nMWv6PW3DqBb9PHtNd+/GTgmwe/mCdMh3yG26wS1FyKSqAmSrj6VSnhxis
         yo35lye384K4PFjk6oRRG9R1wWW+NTDtKLLcTRZb/KnjX+9MN2XKUfWk/Nac9slERG3v
         qRvmqCAadu7zGAtM1pDEijRp13DI2IDt81/d7xV+0TvDFlDVEqh5hm0b/Tp9Rk/P8lHU
         dVEn/R0tgNUXjHa356P9T/kE21Ehl5s04NmQTpVKujgCQO4Jpv0GVV/3adDl+N53wp3K
         lRFqgotxIPlX6K7uu96xbZZWFLQhao8GCRuSsfy6s0CDdr3QMm9f0eaSIt17dn90gW7W
         aOkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408729; x=1797013529;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4rHyPVqWBUlPacAe9SMYT92eCRUGnmuwt+MUbelBx6Q=;
        b=gdtfadQtjapaIelh0ILbWHBxFRoYbwrUEBFliQt0KOauq6Ool1eGVAttMlZqSG0kCi
         /p1ZfMP0RRX8mz2RpgHgg2YlQekh5Lpj/JR+cQ2opkoRa3M31V9nG6S6j6Wo5xcSy3vN
         Zhp0sJTPmW6VQPOol0i4St51iX9axjyVQDDBUmrBxyJLxdRIGSzbBelKR30uXeQThrLd
         xRMzQ8lzgjNm3KEC4l0S4YGXvZlcVv5iG0uE+8m3AwiV6lP6bo3rBzGoOHyTXMDLUxpS
         fEllDluD5NmzkZEM64jby6PDIGUgpqKtjpbwiL/6DDu5B7aWM0+mk6Bj+Mw2gKdIMguD
         MXEQ==
X-Forwarded-Encrypted: i=1; AL+hErEAHFxrWaz1Z5amnknQvgIfAs+/UPO/I8H0+iZmSOOhVKwKz41L3LZX9xELyXesMk8ZYseAtPdMl7TBnVb8@lists.linux.dev
X-Gm-Message-State: APuU4Z8m2LiuiKLnbO/r0uVjPBr+CE+kscVkRoAn5RMdMLYSpKiurzIg
	tG9wS97EP72ljvWbT+pxftbcXyoUCugCAJ0zbaK6Ezpopp+vU6F/JV4H
X-Gm-Gg: AZFdTZfXMJ6S0cVT5xEZ5JzDQ0MNHW802wshWlrjN/4TFOZF39CoQu+RPeZPbLxBANk
	eU0KgjlSK1IM1rmx+QxAQ1NcJm2xXbbHU0Zz0yuLt6xN+FDN7MSBsTtNYMsxC9Ei+EKoqcr4ftz
	MN+2tWRpXFpTTinia2A7ARugTwFlXtIvGrMFAxMWU9xzfEJqBWICKXYaRqdetb0d4xgFuqzgEJR
	9l+sT7munDKSIjKXweKXjPVWkOR0z38PFFBEv9KfPGJLyFrUBzVGyE6u+IQpghBas+vmzWwXV1V
	yERwEYVENKhpAL7MMkQGryh/8w3fI4su7AYGoXqZf9/idCExMPb5G1QBlOt9HhcKgyHP8Up9EUK
	p85Yjs8JM+Y2zXQLkh9BSLLnQtbGnQhZK4yQt6CDBWAr7R7XFEUphT4NmYnsuhXdVKV5Eul7xy6
	q9LFAq37+ug8l93mX8G7WBIAek5mhzE8Z2RpLnuC6SiPhqdSMRGugLFk7z9sK7XNBFoMSFj0XR1
	EN2a+CmSwUp2ArBZEfK59TPuE+X/0D3epUYRXAh2ZtTpeSAbDoG6sYGIiMQFdSDY5k1fxiQAZOe
	qNPZO9zbm/zucqiy4D7qjzC6qgyefD/QAIoBdsuEcEaAcmk=
X-Received: by 2002:a05:600c:314a:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bbeb6ecd1emr49968935e9.3.1796408729250;
        Fri, 04 Dec 2026 10:25:29 -0800 (PST)
Received: from DESKTOP-LN89GAJ.hgw.local ([78.175.57.50])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm181778975e9.3.2026.12.04.10.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:28 -0800 (PST)
From: =?UTF-8?q?Omar=20Yi=C4=9Fitcan=20Meng=C3=BC?= <menguomary@gmail.com>
To: Viresh Kumar <vireshk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dan Carpenter <error27@gmail.com>,
	greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	=?UTF-8?q?Omar=20Yi=C4=9Fitcan=20Meng=C3=BC?= <menguomary@gmail.com>
Subject: [PATCH v2] staging: greybus: bootrom: fix firmware size endianness in debug log
Date: Fri,  4 Dec 2026 21:25:25 +0300
Message-ID: <20261204182526.414-1-menguomary@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In gb_bootrom_firmware_size_request(), size_response->size is a __le32
field populated with cpu_to_le32(bootrom->fw->size). Printing
size_response->size directly with %u outputs a byte-swapped value on
big-endian hosts.

Print bootrom->fw->size directly with %zu instead so the logged size is
always in host byte order.

Signed-off-by: Omar Yiğitcan Mengü <menguomary@gmail.com>
---

Changes in v2:
- Resend using git send-email to avoid line wrapping.

 drivers/staging/greybus/bootrom.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/greybus/bootrom.c b/drivers/staging/greybus/bootrom.c
index fb1fbd3f7b9..4e225084851 100644
--- a/drivers/staging/greybus/bootrom.c
+++ b/drivers/staging/greybus/bootrom.c
@@ -222,8 +222,8 @@ static int gb_bootrom_firmware_size_request(struct gb_operation *op)
 	size_response = op->response->payload;
 	size_response->size = cpu_to_le32(bootrom->fw->size);
 
-	dev_dbg(dev, "%s: firmware size %u bytes\n",
-		__func__, size_response->size);
+	dev_dbg(dev, "%s: firmware size %zu bytes\n",
+		__func__, bootrom->fw->size);
 
 unlock:
 	mutex_unlock(&bootrom->mutex);
-- 
2.53.0

