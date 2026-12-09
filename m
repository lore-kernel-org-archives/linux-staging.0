Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817344;
	b=uCPxoAZRAggf0ZlpBpJ3OJoWgded60THs0l7Cbvg6PL6uKy78VaSAiFC+xiwF4/MOxQa
	 9WOkI4D7BxeKAsOG8/7bdjFksZVo4t2jq3VyDAftmV9+c/aiu2HcWRIkbxzZCvj9cqbYK
	 Y0DO1inNgB/uRCurFAq8Rh3KZSdK5MmTjA3dnVtrdxG3myg/xpU6GhwIvu4yri1FQKlQf
	 v7MImmYcBoEeebgMJcQsjPGVRRonv+UL7M8kW2l+6NLymE98Yxt8kc21pf22xHyWPctXX
	 3ZNNtGIU6+7bynJdP293UzT8mFcbnjtEgciKVKAj5P0utnwTMc0fTzcraOX0GpvRDTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T7hrqqj2ypFUaM04TiBzL+eiJ2/H4WgomBq+H0AHNT4=;
	b=F3Iddm19sVDGQBHXamWSVTqV8BWEU6dAme7t3B5isoT8RRrxzTXH8eN3mzHDmAVi9HKk
	 B5TntDRH6wf5RXmP4zTNSgHTXvT9ez89Zsi/duSYHtTa/GzaHLif3InpFUcF2JbfEpWSC
	 1rmkdH6libcI4GWB1T2Gyh8KvqkTlZxJ/sTADjKmZfhYHgW4TVu0K0+ImXjNe5FFhjjNF
	 8FPby26IJZ/Q94KgH6xlZn70bS5R/YGJ21MsQy6IMyjiTEI5TlMqUBIuLoZnrqE9txAmj
	 0MLbiYgJxOVUPl3uoJSgmKtk6TND4KaMOvavbQDjUEuqa5Ijdn35gMwr2tyQMAQL9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeiCbYjp;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49E6606A31D
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 11:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeiCbYjp
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so1863216eec.1
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 03:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817343; x=1797422143; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T7hrqqj2ypFUaM04TiBzL+eiJ2/H4WgomBq+H0AHNT4=;
        b=qeiCbYjpe+1j0MBfJgtxmEA5ckxrgplo0LmLaTea8iTkIRK72sXQI3QaVztyPblIAu
         rxxZhY6eUSPll3CyiuSKM5VibNKUAzSxWhxId7jhbgnh44m20eVzGBeNtb4krsOQHget
         5uLFok+vEtNsUk6YRywOCn6P9E4p+YgWx3Znnr/zhBoqylxFCCE1RqCY6JZkJ57COuEv
         Ll4AdgsJCw3gSH1Dhl8+qZG0o+raJ/DGFuYA8cAy2IeZM+3wjxSPjKsRa77E4SYE5le7
         VLrI1qkDH3uy23GPdk4u6CnKZ8Xd4htLq3/rL/+jVwBe+M5QCcHxuqqy9AAxo0B0Y6Ys
         Nu8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817343; x=1797422143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T7hrqqj2ypFUaM04TiBzL+eiJ2/H4WgomBq+H0AHNT4=;
        b=IjllNsxBS+WLe16R8xVbIGXAVjLnEOXp6C+c7kNISWfDuNwu+NWyd7Fyv768CI6sSj
         qbAekI7I13sB9ILHxVYfIZNSADAxB1pOSPcHkzgi4iRpcB3ywVC2PPZmxczK6YqXuGI6
         yggB0c4fT/ygpAeqnVkxiZ38BM5EuXw6EnKcu+Jh/DSY7huuO5AoKTCAAVm5Ui4zmWX1
         XeLo5ci6vfqFz3Adxi1m5XcCH7YOnF5e/4nukslKsgRANaeewS87kMaqK98RhEA72vCA
         6kOGyFR5Jp/xLmFZ0pen0tPpOeRQOIxc28qq6DTYJwtEyH59et5NLgRLHwxCVMRB2nzA
         9CCQ==
X-Gm-Message-State: AB4q+uHFk3Q4YxLek4nnMaFcp6kqvNdHtUBlnPUZiXy6c+kQhsA9wvuz
	aLitDIMkk1cCMk5jyg64LTp/h8MlMAYePkIXkhMYepdSH3XaMLou3uL6
X-Gm-Gg: AZFdTZd2MCdfo7Z/KwXnIB0cHA3HBewDZOAF5Ys4q+Ot4z9F8jy8Akbq3L5qVk30dQw
	c7e4U5ldyRIK1Z1upHKStlre3U218vFSKLT2YRreuNbo+RmGIsAGGsbzCPtXzrlQK6d2WtT0C4t
	9bc1mIpcj5QpE2nsnGCykhgjZdJ+RZcdUJeRRrwtdHUNt1v2jqYV90x9FRP8VW/QKAPB+GK2Zzv
	fAaiLnAEwV6MVTeW1i5jj8oTEwq6EfwK2uqmTALppt2WX+iaxFZTw+x3zjRJx+1pqi9LGEzP5zy
	VvgIF7RU1ehjILzrjFCveTnCYNDtoQ0uiVo2EggINq53oaNfSY63sqSJ+Og1y3y4bKx4vlJtSUQ
	qUAbdjxkvDULXV6M/5tbib/fCSiP5241GO7fI0ygEHuDBlzxqYCGJiBxwPLKEzODU5RjLqxo8ZX
	R38vRqPvtIQNXpAvjom94V4qF2hpEUaqPjzp1ynJHzpqzkvLWSarQcCH8OJIcR+fzdMHWZo3Kd2
	khThQnn78fso0W8ZWbD0e9Ly/n/FSIaA7XD6bX0oM2c+jXRuTuqZvz7ukoBjZR/DYYFda+kIpos
	W95qWXcogOiWFsERS/4Ti4wvK12QUW8WoiRSMZoepSNIMQ==
X-Received: by 2002:a05:7300:c00f:10b0:387:3032:8cfe with SMTP id 5a478bee46e88-389bc36af80mr2625580eec.25.1796817342751;
        Wed, 09 Dec 2026 03:55:42 -0800 (PST)
Received: from Error.localdomain ([106.221.225.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8471738eec.2.2026.12.09.03.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:55:42 -0800 (PST)
From: Adarsh Chaudhary <adarshchahal5998@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	Adarsh Chaudhary <adarshchahal5998@gmail.com>
Subject: [PATCH] staging: axis-fifo: use devm_platform_ioremap_resource()
Date: Wed,  9 Dec 2026 11:55:37 +0000
Message-ID: <20261209115538.16140-1-adarshchahal5998@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In axis_fifo_probe(), the struct resource pointer passed to
devm_platform_get_and_ioremap_resource() is never used. Switch to
devm_platform_ioremap_resource() and remove the unused r_mem variable
along with redundant local variable initializations.

Signed-off-by: Adarsh Chaudhary <adarshchahal5998@gmail.com>
---
 drivers/staging/axis-fifo/axis-fifo.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/axis-fifo/axis-fifo.c b/drivers/staging/axis-fifo/axis-fifo.c
index 233d2b153934..75d926ffd2c9 100644
--- a/drivers/staging/axis-fifo/axis-fifo.c
+++ b/drivers/staging/axis-fifo/axis-fifo.c
@@ -428,10 +428,9 @@ static int axis_fifo_parse_dt(struct axis_fifo *fifo)
 
 static int axis_fifo_probe(struct platform_device *pdev)
 {
-	struct resource *r_mem;
 	struct device *dev = &pdev->dev;
-	struct axis_fifo *fifo = NULL;
-	int rc = 0; /* error return value */
+	struct axis_fifo *fifo;
+	int rc;
 	int irq;
 
 	fifo = devm_kzalloc_obj(dev, *fifo);
@@ -447,7 +446,7 @@ static int axis_fifo_probe(struct platform_device *pdev)
 	mutex_init(&fifo->read_lock);
 	mutex_init(&fifo->write_lock);
 
-	fifo->base_addr = devm_platform_get_and_ioremap_resource(pdev, 0, &r_mem);
+	fifo->base_addr = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(fifo->base_addr))
 		return PTR_ERR(fifo->base_addr);
 
-- 
2.43.0

