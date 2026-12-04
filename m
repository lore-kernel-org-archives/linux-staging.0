Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408734;
	b=FHiU6BDfeiK27HF+UU3x3u87L5utg3Cbv7KcBC08m7qJcX7nttmphwnJNiJw2FV2ypjw
	 +fi+80EsaizA+3RWl+ppi56TwzkeYE+4gdNnvfIQJfVKicmaLH1m5J9viJRTb0ziQymU9
	 P5TADEiwin/Gm7K+3UX2d0VD2P0ZwTG960GyzkDxPLFW/2lW71EQNTynUrA65/dT4M0hc
	 Un2HweZjzl8Q7q1R0LuLK0zoKWS1KHE7p9FdcXZC7o0hIn3r0jVS7LpatM8S79CHqdrML
	 4dL7d73kLZNfB+jr5Qr+lRkQJP/JCx1ucT9n5zfj9TlD8SyLJgvKU0mW5mmc9wH67jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2dtVSaxuJB1DpK1jRXutPEONF99tfdLkPN7/U1qMde4=;
	b=TJvbwh+eVCdu3xM+xznnDhG0iTQAsIaM/CYxPlYRF1gsc72l1J4WlRDYobRnc33rXjS/
	 DRG8kau/QQn8AEeTuyP97e5Xv1stzf/Iiq/0l60wKPAKkr0c66UJIxIoaGAHUIkvCX2ou
	 SjxKPNXQnZmkSG9S7lH/nrzOdyLi5tC/nQrcmQLkh5C9ipRPTbkKPgFqHXZMZn+A+i9dd
	 Ux7/XQIunDmZFNHOQ+bsYvXnHtLc1Mz+xTtGyy0I1IAVzoa+rl8jL3gOlt2MHb5I4sjnE
	 2OhJ+Xjc2woOc77zwoUj5wP92fhSpRUtbekKRMiOvP2iwQRvSbb/Dw1kBgJi03w0bsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZGChstB;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFDB606A697
	for <linux-staging@lists.linux.dev>; Fri,  4 Dec 2026 18:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FFDB606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZGChstB
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so9207245e9.0
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 10:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408732; x=1797013532; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dtVSaxuJB1DpK1jRXutPEONF99tfdLkPN7/U1qMde4=;
        b=sZGChstB2Kb4mbPlLfwJg7OP814PdAd0yHa+Q3fYPd6KM098MGlQ7rax5BNiuC0/YS
         2VdTd4eK+aJ6SRDK5pWp3uSY2QKdPsMQhttTrPbneXAO82J8PTmqGg7V3mRn18TEwYYg
         +1haaptiqrH6385lBsgeZm1ZUIHLpIDWLlGeFdk2XgS6+f5QgOEI8qauq6MOCbYJsKJt
         owrRjWcbdOLYqB6g+NGUo/JsqZPgJPKHYc5AM2hfcNrFGbq5qKlTEA0IC0R49sy4c1UI
         KDq7BDRu0SzFfc8lOV1JAoVMvuKihJ8SRptqcWcaLWrpAS9dldSpm+kzcBK/v+VH50da
         75OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408732; x=1797013532;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2dtVSaxuJB1DpK1jRXutPEONF99tfdLkPN7/U1qMde4=;
        b=yLe4YdWnX5YaP2X8tBR5AvCEfw+YVzctLXVHDraK2DoNxMbA83UndwU+iQqnBywebF
         O/BD+dT5VltYHeRRqmF29hpJY4aF1GyD6C84gPJ/lZJm1K+N7AXJ6KLYSiy8bF23dJ9A
         NdlBmvod/tAG4SQSHWsgrkZW9oNiNjJZh6B+5lKyy3tSsNcUXz0NYIsHcTTJgvpxUm1w
         TyH5e0q1yvSUlZiYO1qaYY2DYGw5ambZBZ7cCvNupss46sdP149/IKROFzseQDvO7Pbx
         GYfqsjQLKq49fPI2Tbffdk6NVzFDk6HMknF9uWKYf3EiOZ+ShYtCjAU76hRFGLPRNSvx
         UxjQ==
X-Forwarded-Encrypted: i=1; AL+hErFpO5owBmZjRXC7SypMODFs3BI0IWwXKUkFEOFFjLhiFABVOAxR5IZyrDKEIFbUAA3yF2hJPJQjdyUdJwOh@lists.linux.dev
X-Gm-Message-State: APuU4Z9nbpQTiOg0ERcbygN41kgAhX3odSx3ZqLVBJLe0A7j+S23SQ2O
	b/vJGXz22vjije3NAJjgWpCurFlt4L/0bpbNCNYTT4zequ9GEZAi+NLh
X-Gm-Gg: AZFdTZdLz3ugRYb9W3TWkfphvY/PbRHqOm01pVVN/BqaCda7kMOnGhOHvuJVKm4AcR6
	sk401TXlGV5xEjADhwlP4iX63pBxihu36JRRqcJMNLhf+bIy+3QM1GIJQl1iMPrq+tFQRAU9koB
	S9QTYzHNJVhrWTKtqhDVdUnBNNdWw9Jci9Sr5dZb7tklFn8AIsLjfX0Flq1u4iiHisBgU8U7CAg
	C7pVKWSCmnNuKgipzWbYw72cnjYM4cSH3isTAg7slRWDK12xL9bAn5CfrPJHgTMePyIk9HBbj/L
	PUhhnVEsbMaxDv1Xu+fJwGJgphSOzwTN3Nw5AvUGko7FP7txOMhzpZLnMdHalBNfEsR/P6RLuPx
	cLnfJ0hf8ds32XGT0bDJM1jb7JdjvPbs66xC2gx4ucYjBZ9OoYesm3pAhhbeb3tMRLbXjUML7E4
	ZVUcpj9ltBdLWYMx85iOH0tldWWiPFraqeC1zjiYzBCf8bCgB8n/9h4nSvGKwm164RrdgphQjBS
	XUv5GH5XRznZsbjcI7zN02mxP9uF+lnziWqwX6YsrSYN3t7AJVaA+zKLbV/m8149VWQ1J/DbFlZ
	2ALckUUUgze+F4s3I9COLdUSRHiQtnzPxOWxCPrHq9XojzNbiFwjejILHgn/fWzfNmo=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:f0eb:cfe with SMTP id 5b1f17b1804b1-4bbf0eb0d1cmr11265215e9.29.1796408731841;
        Fri, 04 Dec 2026 10:25:31 -0800 (PST)
Received: from DESKTOP-LN89GAJ.hgw.local ([78.175.57.50])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm39931065e9.0.2026.12.04.10.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:31 -0800 (PST)
From: =?UTF-8?q?Omar=20Yi=C4=9Fitcan=20Meng=C3=BC?= <menguomary@gmail.com>
To: Viresh Kumar <vireshk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	=?UTF-8?q?Omar=20Yi=C4=9Fitcan=20Meng=C3=BC?= <menguomary@gmail.com>
Subject: [PATCH v2] staging: greybus: bootrom: keep fw->size access under bootrom->mutex
Date: Fri,  4 Dec 2026 21:25:29 +0300
Message-ID: <20261204182529.428-1-menguomary@gmail.com>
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

bootrom->mutex is documented to protect bootrom->fw, but
gb_bootrom_get_firmware() dereferences fw->size after releasing
bootrom->mutex when selecting the next expected request type. This
breaks the locking invariant for bootrom->fw and also triggers a
Coccinelle deref_null.cocci error on the error-exit path where fw is
NULL.

Initialize next_request to NEXT_REQ_GET_FIRMWARE and evaluate
offset + size == fw->size while still holding bootrom->mutex.

Signed-off-by: Omar Yiğitcan Mengü <menguomary@gmail.com>
---

Changes in v2:
- Resend using git send-email to avoid line wrapping.

 drivers/staging/greybus/bootrom.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/greybus/bootrom.c b/drivers/staging/greybus/bootrom.c
index fb1fbd3f7b9..ed8e974c622 100644
--- a/drivers/staging/greybus/bootrom.c
+++ b/drivers/staging/greybus/bootrom.c
@@ -245,7 +245,7 @@ static int gb_bootrom_get_firmware(struct gb_operation *op)
 	struct gb_bootrom_get_firmware_request *firmware_request;
 	struct device *dev = &op->connection->bundle->dev;
 	unsigned int offset, size;
-	enum next_request_type next_request;
+	enum next_request_type next_request = NEXT_REQ_GET_FIRMWARE;
 	u8 *firmware_response;
 	int ret = 0;
 
@@ -293,16 +293,14 @@ static int gb_bootrom_get_firmware(struct gb_operation *op)
 	dev_dbg(dev, "responding with firmware (offs = %u, size = %u)\n",
 		offset, size);
 
+	if (offset + size == fw->size)
+		next_request = NEXT_REQ_READY_TO_BOOT;
+
 unlock:
 	mutex_unlock(&bootrom->mutex);
 
 queue_work:
 	/* Refresh timeout */
-	if (!ret && (offset + size == fw->size))
-		next_request = NEXT_REQ_READY_TO_BOOT;
-	else
-		next_request = NEXT_REQ_GET_FIRMWARE;
-
 	gb_bootrom_set_timeout(bootrom, next_request, NEXT_REQ_TIMEOUT_MS);
 
 	return ret;
-- 
2.53.0

