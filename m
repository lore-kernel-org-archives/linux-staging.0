Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404091;
	b=gsbTZaQUBIPidBZoxl4dTqL/vIYeO7IlHycAr8+Rrja5xDYgTCNUytbCXnqfyab388Ho
	 K718pMO+d0WViB9fdrlLbOL5HT2zlpQSlaW+gZJNGuWm/WJTTcmN+Y0S9grBgflCMkiXI
	 Cbz6puS6cQfEa/gP6DrRYMteZK+3TXpwjb4RJ8oUnfSW1DQNcaFepNvQT+ttNSbxz2dTd
	 dbgXJzubMzuHkxl+zk3tnq7IdvVzzce1rjA66oAW6OaSBkoBytomNsDseJyBR2C8WzFIi
	 3Abmaf3uIq46aZCm5gMtToTT/bhyluLn7KxpgweEWd+z/BxaS7gkUdwAa1vfiZs/PGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7RWWMrQAFHyj+Yv0PbDn1GQqvK+fRXdIsEHcFDmMCpw=;
	b=l1E83+5NYz3Zq1JpwhoeRy/X4yb/Rui80G/j1pYcgVusOrhJM6ZfATKASLmFLlfoaYYe
	 kxLAFMTbpWlhwV7a8X5pZbZB9kVNxOFeOTFAls8ySe0wMQDKkRmLCUhgkOfELPOjSxzhQ
	 bWC6s+yipU4d87JOR5fhcYEO0TBWdFEQkzXrPux1Rxodk2eQgIZoNlsQSnAYTYnOYn789
	 1iX2WhYe+pRKJ4FlPa0z0EkL/QMmPVOi+hdzo2d4xcKOtLTwNptpkGY2rGk5ShZXWfLd8
	 k2HdTE65b1qxeEA5AAos6kKmwuw2v67dJPKVZvApniI/ny1zIHtMcX/Qm/JANUG8zJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0wo7BKW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585A2606A336
	for <linux-staging@lists.linux.dev>; Fri,  4 Dec 2026 17:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585A2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0wo7BKW
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d543b6b6so7652987b3.3
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 09:08:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404090; cv=none;
        d=google.com; s=arc-20260327;
        b=M3DhM4pCeWxMCscr+S/SRMimGZX/422b1UkcOoNDi7BrgxkXqYmCTfSFQ00KxFo7Lb
         XmJ4qaNnP8RGLtjPI/SgI1apGxT2MNL33e+4sNHClQPevjKYd6QxbCfiipvYhXkrjlWd
         S3ZYFa4o95VsHUBvytpSU3ceFZCWzkOvaToTIb0BD18eX+qTITyIHM9whsQxSHy5Gk5V
         sz8uuklmhO07xtjtNct+qjaILmGCqeT6v2ROMg05W+bGrmWNFkGgfE46Ls4q5102/jxh
         UBGiuWS903XsMW2zPR2/EJFdAtGVDPfypxbLU95/mbOo/F+aBX5EIw74UgEWM862ZkCj
         oLrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=7RWWMrQAFHyj+Yv0PbDn1GQqvK+fRXdIsEHcFDmMCpw=;
        fh=iUy0C+/hobgplIDr4Q/on8MlB6vy/QX1v55izhYu7rg=;
        b=Wgurm8DOy04pGl3f++WreLf3WXiHuzjPVj1WAcz0gJHdcM6fvpG3kdKeOy5TY0xC4u
         Hq9i1E9ACR21FAMexU5bFXIF4azv8lRneotAMbZ8fkVlfSooFXdFXnPQyYRy8+owO1/9
         b+JLQkPUNUmtfBJ/okUOIFMdSMuBM05XduRh9p9iPRY6OCbdTy0PC0S1FdRQCoo+JJ/J
         tg++RxQKZSmOHwHP5f00BuXxVU1DUZnVRnBFhrhhqknWpdW7uWYFP9e3lIsu3LK/NmC6
         yZPN3FLQMo3B53bqfA3ix7nBlNI67ABzF4pxS1+yFUPBkcfmDltUQhCrlYs6YfZiM8+U
         MFrg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404090; x=1797008890; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RWWMrQAFHyj+Yv0PbDn1GQqvK+fRXdIsEHcFDmMCpw=;
        b=G0wo7BKWkH7jaAvQuM9X/WiUCTVu5RoE7Bi3DnchbmD97AEv3d7XAUw3uLhz2USC0H
         pU2/EauNjJ3u6HWFZmWT06sr4JPMx5L5xKBLdAHA4I0lujhpZ1HBhFLJmn6HZzMg5EwL
         UQpFAtv75QLkCsV03tGqN0+nAvzlIIUXmclT6Z5PlY5OYx2vKuV0AZKkh3sVAblGUsNq
         OU53PTJOCn3Fd76O+KKks1bLWSczoqK1IfT78qbMRENKOSXIpdDbFzfwI3uiFLCbhrnZ
         Stpv9o8S7yHjQ8VrDpjVDqYnK6vWgb7SGbPLAkvjICH+5x1xpMLO9L5HC1G6qZ8lyh/R
         Z7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404090; x=1797008890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7RWWMrQAFHyj+Yv0PbDn1GQqvK+fRXdIsEHcFDmMCpw=;
        b=Qwz/y6m+eNYYxdvgEvOMiGr04Gez5yBEnGjzFTILVY2+59gwb9dXxB/o4ghdV2yi1y
         LKWbCLMYcx02kv/+b7ScXUgVy5ZypUgOw5zxJIt8sGbgLKcN7ocpnXBF9HwZSkVI0P8A
         oiR3H+9Z1VEjkg7417edh7nU2UgPDOpesizyVM0GWGPFub2Xhfy+/YimVWdkwZowuMaQ
         XNvrnYIIUExg7ETiP222YebA9EYm359gonuN7YvOG4S+cJ0qeddIlgLRij4GXiMIbzs3
         OlV09A1NGLn8DbJ18+2+/wFAcsB9WHKA0/TQaz7WfLOOvSSoHSEhmtJsY2bqY/XVqXLR
         t3hA==
X-Forwarded-Encrypted: i=1; AL+hErFdnxIPH4N8+C++513aJS6023yGnyAF7cB7Vg788lxf9xKn/aCu0lXA9GNJOpLttEDUAdVE89vYTc+xZTTb@lists.linux.dev
X-Gm-Message-State: AB4q+uHv2stu8L4qx6or6fn0Y/KAwZBwL/xtwQJacZb0u2CKRKIOqC66
	sNaFUyKiem4kjGUd4sfQeGfbgsXvwC07LauXQE+392BlC4kOwl4IahjVJpdC5FoYkr/8jcmuQbh
	8FGQWHBr8qnovOcl9GRKfw0qW5PwpKQ+dKhtsfZU=
X-Gm-Gg: AZFdTZcJRta+Gu/dTZjd1KkuldvcBQaIGko8tWg/mber+F9+xyxlUNGb012HhN2J3H/
	ZZvW7qTEC5VvmXG8TmZZeEqmi3uHJXqnPWvbQmbsEACM+JYYWyv2Qzu3+aO7micZemN1JI5fybT
	FzrX/CKOarUZ6whBVku3DBZddpLiy3xTlzbB91wpIe2AZ3iVNzT9VDcwQcIs5CDN2aVBUHKlrKM
	glUjYGafG3fi1/AhJYr9WWP2oPUMPSAPu3wa1QSFIRWP8eYQlzq1qcz1pP7KaDxUUMgPAwMW+LJ
	tmM0Ozp7eOBtbo9Kl6fLFz2zi91xO+ifHrOjgfoSzvoXyel7TRkERzv9oOTVpd/ZfqZfvOSIel3
	u1vhnUF9PI5qX/ObHBsi4ZILLLk+h8Fuvm/IJ/UupQt0vIWewmcWIb7B3gVjp9IYweV9JPVM=
X-Received: by 2002:a05:690c:4cb3:b0:8b3:615b:71d5 with SMTP id
 00721157ae682-8b660de6234mr11270837b3.107.1796404090296; Fri, 04 Dec 2026
 09:08:10 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 17:08:09 +0000
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?T21hciBZacSfaXRjYW4gTWVuZ8O8?= <menguomary@gmail.com>
Date: Fri, 4 Dec 2026 17:08:09 +0000
X-Gm-Features: Aa3M54roAHgr32rzejBhnY1JERvJZfncpTu5H0QGFDbHB_MO4N7PVNorD2KtyTM
Message-ID: <CAE5crmTiX4GJ+BHry3G017r4U2t9VWT9Gw-cAyX13ZUrxDOkxw@mail.gmail.com>
Subject: [PATCH] staging: greybus: bootrom: keep fw->size access under bootrom->mutex
To: vireshk@kernel.org, johan@kernel.org, elder@kernel.org, 
	gregkh@linuxfoundation.org
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

bootrom->mutex is documented to protect bootrom->fw, but
gb_bootrom_get_firmware() dereferences fw->size after releasing
bootrom->mutex when selecting the next expected request type. This
breaks the locking invariant for bootrom->fw and also triggers a
Coccinelle deref_null.cocci error on the error-exit path where fw is
NULL.

Initialize next_request to NEXT_REQ_GET_FIRMWARE and evaluate
offset + size =3D=3D fw->size while still holding bootrom->mutex.

Signed-off-by: Omar Yi=C4=9Fitcan Meng=C3=BC <menguomary@gmail.com>
---
 drivers/staging/greybus/bootrom.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/greybus/bootrom.c
b/drivers/staging/greybus/bootrom.c
index fb1fbd3f7b9..ed8e974c622 100644
--- a/drivers/staging/greybus/bootrom.c
+++ b/drivers/staging/greybus/bootrom.c
@@ -245,7 +245,7 @@ static int gb_bootrom_get_firmware(struct gb_operation =
*op)
 	struct gb_bootrom_get_firmware_request *firmware_request;
 	struct device *dev =3D &op->connection->bundle->dev;
 	unsigned int offset, size;
-	enum next_request_type next_request;
+	enum next_request_type next_request =3D NEXT_REQ_GET_FIRMWARE;
 	u8 *firmware_response;
 	int ret =3D 0;

@@ -293,16 +293,14 @@ static int gb_bootrom_get_firmware(struct
gb_operation *op)
 	dev_dbg(dev, "responding with firmware (offs =3D %u, size =3D %u)\n",
 		offset, size);

+	if (offset + size =3D=3D fw->size)
+		next_request =3D NEXT_REQ_READY_TO_BOOT;
+
 unlock:
 	mutex_unlock(&bootrom->mutex);

 queue_work:
 	/* Refresh timeout */
-	if (!ret && (offset + size =3D=3D fw->size))
-		next_request =3D NEXT_REQ_READY_TO_BOOT;
-	else
-		next_request =3D NEXT_REQ_GET_FIRMWARE;
-
 	gb_bootrom_set_timeout(bootrom, next_request, NEXT_REQ_TIMEOUT_MS);

 	return ret;
--=20
2.53.0
