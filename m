Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798743316;
	b=X9Q7y3DjHTEIhYWzXs62zzVjONVi0gFVl8H52f1Ff/jn7k3C6p/EaQhcTemz9czcWXMZ
	 1B27HiMGVICn1KADPN5VT/3HT3Bz8NVSCM433a4X59WGwYvnjH0J4x/6e8DJ9rWXbKsz3
	 gxB3mH5YdOVRPE6uRC/jcVNy4HKSmCF82KKV8NfxGonDqpkoW3DbEzTkM9dzsN+mCmh2q
	 hz/8fmSyEeblT9jGgqb7ZS2g2KTVxalV+yyMun/7yp6ZzAcFih5YBqXNP6Pdz32SXUwa4
	 3bC4DIdDwo6W9oMscM4rzgnAGnf9BcyNsmDYMnK8Smxhm1+eu2tXLs49VqwWgwmrpdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=LOR19tiV+/3KVr9eJ9XpZSTCQYUL5spRRw/4P9iukA0=;
	b=Xly2oD4i3MfiCyCuDadwgDppsJhpDWGGBL+cLRxoVv8IjCwTIYDLJFCtekKSj0EO6rPd
	 FX2Ltv8MxoDmnD3nWDlIlF+Wvc0BOKzD9jbOjpiQZunIYeCMr1ODAtN2co905uOzWwUsu
	 8yOIWbdoIsSmN6/BV0A7iR6q/YIhR/QKNiTNjl8bVFiUTkMWPm+lCAvN4uNoKQV5P+fGA
	 S7riUA3n+S7D+NFjGUNKr5lWjnmTJK0+wDkTELt04v7L6EovB9cKo5qABx4Kq2lOq7UaX
	 ohl7cKYpgN8fWHfXG46nJWfy70P/QCrqSH1D60qCelKxMjRyAMzz0nSaZbImJpK0ZMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqmGeX6m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86781606A31F
	for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 18:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86781606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqmGeX6m
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa67866a5so1100965eec.2
        for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 10:55:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798743316; cv=none;
        d=google.com; s=arc-20260327;
        b=fhKIv7T574xPZvHbSffUOkgxeFZ7nx+EMZYsQmweekTrNp2t+akHlXwt5t8A6o3/Oa
         nZLKGkRvdu28Z5Yfq+qwyz4XRJLcGZwW374pW2sN1NwVTMMOs6h/rVB+DKo8gGOmbKi7
         jhLUoC/fj4eaDslYfZpkzWC6AApitRlv+U9z1NqR14dbawALiMzd1qUbTnWy+jyMvC8T
         QVKfkpGAQZbO1yNC5TLNuA1M5tvLCz/7hvJ8CV6hqv+wxsT4SgBPJLwDYhVgnsdgz3nA
         +7fkYUOpSgUanNzp9vmUO1EcjDuc8cv0c9sUnKFtZxjMNE0WkDeA0vPeQ2hnmAiDRhL+
         rbOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=LOR19tiV+/3KVr9eJ9XpZSTCQYUL5spRRw/4P9iukA0=;
        fh=/U3fIfNQl+IWd3rp24asbPrvwzEDFZoHTAvfupt8K/E=;
        b=Cb9EDUEzZVw51jyMZVnlC0qu8z4cEjKQDJa+h/bgHvyaaF5hc1rcuTff+agod34kf2
         vP9g6m/5N6h6On/DWLtEvGT6mTX2Ar7pi05CwYzBYGcxXZruW0CoHPfX8zO9f7hXkCmj
         DWdtRIHuM7PhAazncp4VsLUV0JU6HlzoM21t+oqdL3bemQa7kV5abKsEwRO0hJCDfX0v
         4EAKAzpzWisCBDAncRw9SBQ+ikD5mc8n0VeGC5vBNm9RyqvKArwAuiQ/viNs0Ss4kxZp
         3MjdkZGoGpz8XzizxUZ/ohjT/yF8/B6jxSs9rrD1twSLHIpo8S4NYJsIhm4Pdt7GWm0G
         +bFQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743316; x=1799348116; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LOR19tiV+/3KVr9eJ9XpZSTCQYUL5spRRw/4P9iukA0=;
        b=qqmGeX6mwk/21wc7NtUMjJuiGBJ0CNV4CtBA9n1pL7YcOyza2KWJuv9flV7i+GwmUP
         srxmRuyJCrMOUZKHB6C+Vk8c3FCZQ2Ch2BL09hPGzNEaIVHIFpbHXmcwwd9WeK/6v5Nl
         VsQFhNfvDPMU4iqoyK7Oh0sXArPbrgfhDUQ93OHhi3aQMAqo18vg5SLxa2SEwlaLUqmm
         cCas+4Om9bOP2/Wbsxs3v8BW8VnnXjJiHXmd2WR2Fm+obf3609HjYFuvn3rjp4AaAEKs
         l9405Mz0KEjZaRcYYyRWpdijYmYDhCaua3HweJGo/IbD99L8RCkNY42bRST3bLdjVKLB
         P88w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743316; x=1799348116;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LOR19tiV+/3KVr9eJ9XpZSTCQYUL5spRRw/4P9iukA0=;
        b=gqPuGHuAkDWnbTdjIlbS9p4fGvfjiwm4n0cwZ01SO7q9PsVxMyBbd1Im2wYk9srphd
         wD1rWenII/vZhZwQNQsvocuSPVkoAJ0/lhfe2jQlYr5h8yF8CN/8fhCTd20iOqvegyLK
         +SPWaoxn8Onjl+wOh6W2Rd6QAGo/5Yzdf02LZZ0A5QrmjdHq/Lk847HJmuayqzCMPg0x
         s4Opxzw1491/2aKHTilEPg75ByBuFTfnuGa/JN39piEvxSqBoQQW/em8M41MAcVHjBpy
         bYLvhop0jHQxncfpnTpADIIV/LG4U/siCoGfIzobXuSAj4DygDZbBc/N6nP4tBBeXJC9
         q4yQ==
X-Forwarded-Encrypted: i=1; AL+hErGBAN9Xun2nHTatmqQSPQClZsq3D4LB9V8WmOeci/16xDiMCJ+rMumqYErFZBSLBPMViNxYcqPwmB55DmH+@lists.linux.dev
X-Gm-Message-State: AB4q+uHX1h25HUBRqKq2ESQDMwUAOeb3LuTIgoXkwE9y5Kx04rwqCLD9
	gY/D47oX4YQFSGtdHOt6fUHAfpEIwOuT4Eh/yGn/UisFIaInobTrut5fs7pPwA8ah60o8MslVu8
	+jMmaSvYs3fb+mg72iw6cRGvVoRZkvDY=
X-Gm-Gg: AZFdTZfkixsqL3yLJViZp887dhKY9oXdThwp75oy0v34L0o0fOzXh39o0FJGSn9OzF1
	M9tHfeDvrkxxECAr6AYKGT+XWw7IRoAm9s4zIvkPg2wrSjvKb2oI3RNlCBL22rpCBj6D175rsKY
	mUOZr6R5mWe0XYWkaH1iZhWckbQ3Kas4SbhthtodM/fVGkTBcmnK0Ky/WNHCX5SVVtNO/i2kSv7
	ptbK7GYVc4w7tQb+GK5XZSiKaSUOlJfYkQL1a5Cs/okvBcfmz3HvxaNbA4Sl9qaHhzNBV78mm3L
	eKeZVDb/EapyW1aQNxjNJ8wwXzEdhRF3jU8fVgBuz8/M3Orw6OWflmq1phZr156JjTbjsBN2AOa
	RPSmvw0Vrm2mnaEgDpBkOm1eMGsT7XEtT8toGTdS9aYimNUH/j8yYmU8/xrJJheOxkgaCgB8HIo
	qXjrdGEG9MrOjxNw==
X-Received: by 2002:a05:7023:e62:20b0:1b6:2f33:5324 with SMTP id
 a92af1059eb24-1c9ac29dabfmr39344502c88.0.1798743315390; Thu, 31 Dec 2026
 10:55:15 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 12:55:14 -0600
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Subhadip Sarkar <sarkarsubhadip604@gmail.com>
Date: Thu, 31 Dec 2026 12:55:14 -0600
X-Gm-Features: Aa3M54pkyyF39agQDu5PcYazHwAorJKrODHB8WjFZSWrPpUgAjHy9mKXPxTjotI
Message-ID: <CABDBFJoOk27i_L_nmiihL2G+zdTxhuE1O3EWmhH8+dQxQkD=Gg@mail.gmail.com>
Subject: [PATCH 1/2] staging: greybus: fw-download: protect fw_req->disabled
 with mutex
To: vireshk@kernel.org, johan@kernel.org, elder@kernel.org, 
	gregkh@linuxfoundation.org
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

From: Subhadip Sarkar <subhadip@subhobhai943.xyz>

In free_firmware(), fw_req->disabled is read and updated outside
fw_download->mutex. If two callers invoke free_firmware() concurrently
(for example fw_request_timedout() racing with another caller), both
can observe fw_req->disabled as false, resulting in a double list_del()
on fw_req->node and a double put_fw_req() leading to use-after-free.

Move both the check and the update of fw_req->disabled inside
fw_download->mutex.

Signed-off-by: Subhadip Sarkar <subhadip@subhobhai943.xyz>
---
Compile-tested with gcc (W=1) and verified with checkpatch.pl --strict
(0 errors, 0 warnings, 0 checks). Not hardware-tested (no Greybus
device available).

 drivers/staging/greybus/fw-download.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/greybus/fw-download.c
b/drivers/staging/greybus/fw-download.c
index 9f7f68411..cd1747dbd 100644
--- a/drivers/staging/greybus/fw-download.c
+++ b/drivers/staging/greybus/fw-download.c
@@ -113,15 +113,17 @@ static struct fw_request *get_fw_req(struct
fw_download *fw_download,
 static void free_firmware(struct fw_download *fw_download,
 			  struct fw_request *fw_req)
 {
+	mutex_lock(&fw_download->mutex);
 	/* Already disabled from timeout handlers */
-	if (fw_req->disabled)
+	if (fw_req->disabled) {
+		mutex_unlock(&fw_download->mutex);
 		return;
+	}

-	mutex_lock(&fw_download->mutex);
+	fw_req->disabled = true;
 	list_del(&fw_req->node);
 	mutex_unlock(&fw_download->mutex);

-	fw_req->disabled = true;
 	put_fw_req(fw_req);
 }

-- 
2.56.1
