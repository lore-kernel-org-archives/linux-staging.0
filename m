Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798904667;
	b=RdCDFuLerLy8cpwgcrtF+J2MRnBul089l/9rywLoUBU+qtXoBfUW9Z8fstgOzjWDs5Aw
	 mMgg/np4ampsyFjGhpauBWXHgy168TaZMsG48a49AZzutlQFhLgDmfX9uIC0bTlmJ1Z5E
	 V1SF0oH4Tqt7PL+tSv3ovEc3PHCm7xjPE6qXsNmsa9ldaKadGLkLEZpiUlxQ8s2s5cYM8
	 6wpy8cqPVHOxNN8DD4wl4p24d0d/4ItvjzmHfGx5YY8VHzVykuLMBUcAvHsD9LCS4VerD
	 Qt3B1BQSMKR9rK18BEuCBCWHJesbYXFJvZHl+xVNQxsDOJ2OBbFw9yRDnaNEtAoHqoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=af0tx9EsUSzmLViOqDuEP1/J2Upk4poN0P9QXwIaMg0=;
	b=LnnTvlTCINQZ/lpF7EChbwJJWQ2JL7+Z5HVRaoDOLbWcyyN2yG3FnlS8insLAqc8JnPn
	 2EIloGTVnKzG0KkHMX+0Yc2jcrcGER0MuP7RufyRQRLXB7+JGiPEGXaWmXHn5IRvvsf2A
	 EgCEswGjg/FnS0Hw6WxdVUZCk7YfxMX6R7nmjM3isTuZgz40lbH7OvtUPl4xrhlsOEw2y
	 yeCtGj0jWJUdOfWae94nGy7BYC3b6kC1t7dTxa4oGxf3fbqbKRzteVX5kkpI53NXiyvj5
	 7hJP5fqIzncQ3fdO34Ua7NsgGnRovT0Rb7godXbT7uwCo1gHVXeziaIunxhbSOuKXaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkgobJNx;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124E8606A31F
	for <linux-staging@lists.linux.dev>; Sat,  2 Jan 2027 15:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkgobJNx
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so11173599a12.2
        for <linux-staging@lists.linux.dev>; Sat, 02 Jan 2027 07:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798904665; x=1799509465; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=af0tx9EsUSzmLViOqDuEP1/J2Upk4poN0P9QXwIaMg0=;
        b=wkgobJNxTLTyMVjCCXxclhDHVkQOriUYWMCUDqPxqUOqxjUwKmk+slSTVW/cA4GI3d
         i4DmnZRUOICvUBOd2oCZLqdfEga+LcBnUjTXdWtrGLz3j53SNsmS10tnMowWTU+9lix7
         cmbDEqg9noyaeeKa5XaiwgSdZTwDBIA6Reu+a0VsuJ+jXDrLzxpKdO4SLEdtsPQUqe7k
         GGB1YWCnw/2wqE6hjyAXo1SDSY3Q3s5Ny0pl2aDcuv48S18kTCjS0PkKmBjq6kZTThcq
         Rqt1cXVChneOpvQcT7maPvepXYSE2eTQ+CkfdrIFZta1Nru7TAynMZu9qx6B6DbWGZ2Z
         XlnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798904665; x=1799509465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=af0tx9EsUSzmLViOqDuEP1/J2Upk4poN0P9QXwIaMg0=;
        b=jhEmOZlz9yCF2/mB/TAzUk8nvOVfo+JxOc/A9uV+yCkB0PGUHvOcAEs+psySPWJvQY
         gEpwexMDaaYjMjs8C+Px+54C7f/U+6V5vnbYXoYadW9BhTss9Z5sigHynOvivDlDOj9n
         QWWWYXLlZHHuYuovqsO60hXGk7ZIvfcaxipQY5W1Hd2RBMMbFVmotN4xAk/qN8msrjup
         oqRqycCzyFNGSyf5xlVKRr2LLRZDJoPyzv7pGxJl1SLCgPxnC8luY/hxGnM/mu9EUb1h
         kNO/ogtNIXLMGHc7oHsp/+8o2J9SgmA9nhJ9+46hUWjx1GwdykzDlsaH2t8KHSEWF/yP
         YE3A==
X-Forwarded-Encrypted: i=1; AL+hErGYieq43CSFbW5ZU4JbgXa4DKk9TRkAT+1QD0B643xMrnwyaaUZkhKhJJZ7bEyqMzkH7AQ94UqnPk4nM6Gp@lists.linux.dev
X-Gm-Message-State: AB4q+uE2Npd/jmzziYcJwyDmGX3Gzyz13kbYAfVEcD8ctVlV5kiPG91C
	CpHcURXddoVtiF6cWymOrWqViNVO/SVM0asywYsTALN9ekLO1SjJ+15b
X-Gm-Gg: AZFdTZcK6nl9Xmw7DUy5pxbkYqlJklBlv5R3dKUX9Ixg2cYDOYx81QTsDsNQZfAIZr1
	xqbQQ6bemzpUXC+vVfxNpdLMhT+T1cH4cb2dQEZuyR0OPdzKGLCQVxyelb5/wsYLmIw9N9CneLU
	xAilsIZuzBMZprIAT8RhjNhmLtI827iSpjyBLLb314KEQ50+o/kPB9esz51ioT2snloMtqcnoZn
	0+gzZC0koMcON6cz6p5c+3j93dxMyRUUh4P8aFkDk4Pyz6GXSW5tAiBTDURjKk1zYIGBVwcRDjC
	nBFOukZCDQkPhuHWMKmc9WYw/eaFdl0/yeAKxGzXNTZRrf+uCXqkcAAUToWzFlPu7hzZhnNRBPH
	5aNm5rjwAXLeklGaotznbie3seSSMAqRBMIRpCCimWSb7+BjGsKfnXFWzya1kdMEdKjNdEX7TPy
	iX39C7H3bUj5BGgyOzt94xhlFsG/bFN/6oeb/3aEvppXBuJ2M67BF/VmfKG3lHTetoeuUWnwBMA
	5xcs8cVejIe1i2SE15sa5sYsfFiENxVeOINJSKz8vx74CyR8mmD/0qJqVLJGB0FMKoS9KBSQ4H4
	vxOfYZPOU3Tt6InfJjspMf1EuKj8jy0TJaUTxeCCzjdMlwGE1isbsJEyizMDs+esaeH4bk0mOb/
	Rbyq1eo2ZjUNom+w=
X-Received: by 2002:a17:907:2d1f:b0:c56:6eb3:e06b with SMTP id a640c23a62f3a-c59ea7be77amr2171355866b.13.1798904665080;
        Sat, 02 Jan 2027 07:44:25 -0800 (PST)
Received: from lima-kernel ([176.104.243.137])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a6d8d42b0sm506290066b.33.2027.01.02.07.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 07:44:24 -0800 (PST)
From: Volodymyr Shpyrka <shpyrka.v.a@gmail.com>
To: gregkh@linuxfoundation.org
Cc: pure.logic@nexus-software.ie,
	johan@kernel.org,
	elder@kernel.org,
	greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	Volodymyr Shpyrka <shpyrka.v.a@gmail.com>
Subject: [PATCH] staging: greybus: loopback: fix use-after-free on disconnect
Date: Sat,  2 Jan 2027 15:43:36 +0000
Message-ID: <20270102154336.106334-1-shpyrka.v.a@gmail.com>
X-Mailer: git-send-email 2.55.0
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

If gb_pm_runtime_get_sync() fails, gb_loopback_fn() just returns and the
thread is gone. gb->task is still set though, so on disconnect we call
kthread_stop() on a task_struct that may already be freed.

Grab a reference in probe and drop it on disconnect with
kthread_stop_put(). kthread_run() starts the thread right away, so use
kthread_create() and take the reference before waking it up.

I don't have any Greybus hardware, so the driver is only compile-tested.
I did hit the same bug in a small test module, where a kthread returns
and is stopped 5 seconds later:

  BUG: KASAN: slab-use-after-free in kthread_stop+0x24/0x23c
  Write of size 4 at addr ffff000014faa330 by task insmod/217

With the same change in the module KASAN is quiet.

Fixes: e854ff58ed70 ("greybus: loopback: add runtime pm support")
Signed-off-by: Volodymyr Shpyrka <shpyrka.v.a@gmail.com>
---
 drivers/staging/greybus/loopback.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/greybus/loopback.c b/drivers/staging/greybus/loopback.c
index 8e87d4058..45e5990ab 100644
--- a/drivers/staging/greybus/loopback.c
+++ b/drivers/staging/greybus/loopback.c
@@ -11,6 +11,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/sched/task.h>
 #include <linux/slab.h>
 #include <linux/kthread.h>
 #include <linux/delay.h>
@@ -1027,11 +1028,13 @@ static int gb_loopback_probe(struct gb_bundle *bundle,
 	}
 	/* Fork worker thread */
 	mutex_init(&gb->mutex);
-	gb->task = kthread_run(gb_loopback_fn, gb, "gb_loopback");
+	gb->task = kthread_create(gb_loopback_fn, gb, "gb_loopback");
 	if (IS_ERR(gb->task)) {
 		retval = PTR_ERR(gb->task);
 		goto out_kfifo;
 	}
+	get_task_struct(gb->task);
+	wake_up_process(gb->task);
 
 	spin_lock_irqsave(&gb_dev.lock, flags);
 	gb_dev.count++;
@@ -1074,7 +1077,7 @@ static void gb_loopback_disconnect(struct gb_bundle *bundle)
 	gb_connection_disable(gb->connection);
 
 	if (!IS_ERR_OR_NULL(gb->task))
-		kthread_stop(gb->task);
+		kthread_stop_put(gb->task);
 
 	kfifo_free(&gb->kfifo_lat);
 	gb_connection_latency_tag_disable(gb->connection);
-- 
2.55.0

