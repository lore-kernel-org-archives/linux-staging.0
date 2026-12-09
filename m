Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817513;
	b=5NT8J3UCvEobMY8vy4TeggPmN1MdWAYpo/Bf8JZwo1pc+Sa9cmO/Gc9EuOiPEHDLuWvn
	 AA5kTZsItYNDVVJCJoX6nCuQQH7gTJvTBP9gJoM71maL4Gfvxr/QYqL6H8mJlIvKxvh+u
	 +9yYu1UUwDaFxWGy4YW+TbyY/09VwFJgug0Kq1zj5oCyQ7HIEsDmqP67C5qY/X3slTrJD
	 Mrb2MjOwIwEG8d5Mxih2dyHfXzyCV+rvlz26x5NL1oKye09+cOQUhTQj+LoC1AgWsVp2a
	 82/LV63/6ceE8BYpB/ta0SVos0TUeS5mkg1YxkXNYCELyhrCt0c4V0xg9d72z9XEt1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ak2o0kSN/KM2vDzHyQoHVNl+46yxvM8Tp9GEaFCVSlk=;
	b=yr3z7/L/kRvjNDSs+tuf0bnh1/1qli7NHjEhBB4SqV8Kz7EHV6XsUIwm0pFimyBqUj9t
	 Xw5bEKe80GKDK4pYUltqeIyuXHjNTTkTXgvB7iVz2/j3Z+eZwci3BOiaSvepsME6pLHWD
	 X+dUwhnXS1pQTq9tgW27HiaoyWeqZK2xBqaiwVI4j0hecq9gkO0hJNeLcZYe2rpfMmeeB
	 I2olIyTcaPPRHNdjB8lJv26cSO9Pg3U3Ydh9t7Q9vnNUUJaTdBAzE+NbRh/egElG628lT
	 mwTQgj1IvvjqubEArouhbvvuMLfRVL9ScWf5fT27pv3RSz9Fem7k/PZgCcQYZdKLgag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOXukiH4;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780EF606A31D
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 11:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOXukiH4
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5df1f13so682619c88.0
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 03:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817512; x=1797422312; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ak2o0kSN/KM2vDzHyQoHVNl+46yxvM8Tp9GEaFCVSlk=;
        b=uOXukiH4KB/ejJ+OSA3vdtxQNMjopkjaw6s+s1dLgIYN3uWTH40Rpn4mUk3fi+us0T
         qplpo4YgKtqRrxjoPz46n9TL6+fLwcZKlwoGIB3OunDn8n0OZjQ0agQ0ntvOLCkQs/hq
         8acyvia3ZuOAPpHVNlk4CiuGWa7QqrMSh/uYPs35Qy4EYHnEURWywcIQ7cdIqtWe/IUq
         cQ+nx7pwa7LmGEQ2ShKmV5klbo5bn+bDUCg8gvNQ4RazRctxYNr22DxNdArhdrMxX/Zx
         NFt6gUuJSZWgTMiDxWTLW2V6ZomH2YcGU+BufOIK5qzf0VnPS3NnoyZ7YCWU+/Hlvv8W
         U9Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817512; x=1797422312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ak2o0kSN/KM2vDzHyQoHVNl+46yxvM8Tp9GEaFCVSlk=;
        b=JO62sHMZ3Fb1lzzfqCKKJBuLd0+I6mBMNwn3+qdtFKpxWBUWh2foI5nUGkwPz4kI18
         tPURXrh0QH30pWAebT9u0HVObwSI0Up5po1iWh7zaEPaQjPO2ixBXiUYGOU2ptUaxMc/
         btzATXijiDi951pRFTbUpOsX/XUPL/k8QdNryVIqCUW/6slcIEpa7byUTFwbrStHIcnL
         YMeIjck/z1E3zRltQU93W9PwMGRx2E6tMyz257k7WoblpVNxAiEXmD/87twCaWEYYspa
         6ag0Rf5Oc8akzHdpvdURoNOyq09RzCy7T8ietI+pspZwSl1+khxtiEaGDdONlQwj2re3
         Fj0w==
X-Gm-Message-State: APuU4Z8mzI3F0Ooe0Xahm3eWL2IPaokFXEhkHvh2Alfjp8JcjkFxuaQK
	pAUs6Yi0YM1qKcjCky4YhF+QbV+JXo4sQVIKcblNtD8GF76etWER2waO
X-Gm-Gg: AZFdTZfgHYsCJA4+NSMBEjBe5sqyeUuTAUXq1PQizYHzjOSKSyJAhK9HRWxL6/zJlw5
	7SQnTOK8xGboqjb63QZicqshsQyqxFcUHYjfzthGqJt2GXNGbzHjNXU11mPswoMeajzIFobtTyX
	oSL9mofTGfDsxVmRCO/HDViE/bgYJOww29cCSD5q84YRRdP40bcbsNFHn31xozlLCE1F+yaNSO2
	arMVH1IGDv/NirFOFId35bXr45BqBpUmJDrqJnXvWtKY37Q6ZZY2Sj8lXjjmAkQ2hluNYlp4/+5
	yv5eKNDQcUaZMkjl8AR1V4X+mttGG6mlFJYaUhNDpbjMuaRrg0IzxU5oWGgb6q3YJJCfQjPVg/B
	2cAMhRMhBLOW0X2FFqlXkBpoHHZoVWLdp8yeIPFwhdnPMRfx25iYJT6XSBrT6EhZ13cKwQLtbvJ
	ZXP5pQCPaiElRApcvVK7Ok70rezWpV+Hw2OG2rzlCxgMyHbkvrHty8griAh0f0VcNzSvhhz6Cmd
	bh701dAdVoq3jEKRqqFHyDIxaic8nk97RyATQ0hXWRXg9yHjjxbZe7p1iPTqqEqUZnzBKmh1EM+
	6QZos0Jx02LjaXW1bsNIObO7nfm/0ACKdbsfmo/wvi30zQ==
X-Received: by 2002:a05:701b:4207:20b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b5fe81d2demr1868590c88.6.1796817512304;
        Wed, 09 Dec 2026 03:58:32 -0800 (PST)
Received: from Error.localdomain ([106.221.225.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe4b3f9csm7881678c88.0.2026.12.09.03.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:58:31 -0800 (PST)
From: Adarsh Chaudhary <adarshchahal5998@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	Adarsh Chaudhary <adarshchahal5998@gmail.com>
Subject: [PATCH] staging: axis-fifo: use mutex_lock_interruptible() in read/write
Date: Wed,  9 Dec 2026 11:58:27 +0000
Message-ID: <20261209115827.17887-1-adarshchahal5998@gmail.com>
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

Both axis_fifo_read() and axis_fifo_write() hold read_lock or write_lock
across wait_event_interruptible(). Using uninterruptible mutex_lock()
prevents concurrent blocking callers from being interrupted by signals
while waiting to acquire the mutex.

Switch to mutex_lock_interruptible() and return -ERESTARTSYS when
interrupted.

Signed-off-by: Adarsh Chaudhary <adarshchahal5998@gmail.com>
---
 drivers/staging/axis-fifo/axis-fifo.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/axis-fifo/axis-fifo.c b/drivers/staging/axis-fifo/axis-fifo.c
index 233d2b153934..be8209c5e311 100644
--- a/drivers/staging/axis-fifo/axis-fifo.c
+++ b/drivers/staging/axis-fifo/axis-fifo.c
@@ -136,7 +136,8 @@ static ssize_t axis_fifo_read(struct file *f, char __user *buf,
 			goto end_unlock;
 		}
 	} else {
-		mutex_lock(&fifo->read_lock);
+		if (mutex_lock_interruptible(&fifo->read_lock))
+			return -ERESTARTSYS;
 
 		ret = wait_event_interruptible(fifo->read_queue,
 					       ioread32(fifo->base_addr + XLLF_RDFO_OFFSET));
@@ -241,7 +242,8 @@ static ssize_t axis_fifo_write(struct file *f, const char __user *buf,
 			goto end_unlock;
 		}
 	} else {
-		mutex_lock(&fifo->write_lock);
+		if (mutex_lock_interruptible(&fifo->write_lock))
+			return -ERESTARTSYS;
 
 		ret = wait_event_interruptible(fifo->write_queue,
 					       ioread32(fifo->base_addr + XLLF_TDFV_OFFSET) >=
-- 
2.43.0

