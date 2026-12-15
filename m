Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366885;
	b=y72blxgPLwHHxP+EIitySDQYfnyPyiSSF1CNesmAHO2vCrly3HzNjePb0r5AZLhMVVPU
	 w2YEjkhAARFCiXhR4hZzdIpfY+HNwItuJWDmncf12ueUQ4tyxaMe0tEn33Nr7TT7AB3+K
	 4GG5pnTKLQSaAc0ezMJeuVDGz0799xe9QDUiIiqRdSYTjWUkXZvnOtwSFIDQlDKE/gCQw
	 KASA2R+JO0NvG/rfXBoT6YqbE9V8aZDkLMSWm0Mz6NjZStvagACvFCvXyOVen5A5hhS8U
	 xGaBwSZTeWpVKAt90CRsG7oQ/+wUuBqsrJNbo33/eo7wHeCY/mHW1GMaundvXc4MF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rn9ieqNsNDlOUZDhv5LCUn2K9A29yo/Vxy7vKHt8tnw=;
	b=GZup+z8upQL8Bob/NzE7pgg86Ttyhb7hl8OyDcRjiU9P0cYK1QzFihGqZPcYyZNAN/m6
	 GKnKSpgkSlzs5KjCh+5Mc7tnHii1W+29TRVFN97PrtheFB2WZ3ANOWMGnw9o8ffoDmWDp
	 42oFe58m5UnWwVfhHpXuGklxNzSNQ3qbEwpiGCoKfHBQPmoWBE+nPmq/C93xnObNHtnbZ
	 Np9dDWmCMeSWO+r1P2YYTeTt9H93KCfQsqjYKqcGUsafkMy75sdUKj3sI39XXxhCzk6eb
	 5lIeG5+8MjWn9Pi97vXb/1ZEvsNiVh0qkDAeP8RSCKr0YRfqcAbEuMrpsFhSS5+e7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAjnnsku;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140F7606A31F
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 20:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAjnnsku
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so1457735e9.0
        for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 12:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366883; x=1797971683; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rn9ieqNsNDlOUZDhv5LCUn2K9A29yo/Vxy7vKHt8tnw=;
        b=ZAjnnskukKz49p5uMRLhtxasQiy969O/Ph0uWxKFzxqc23XLaAtsYBwXdhj1t5mjAG
         7eEUOfok85qqE3xVcdTn7VNWk3Ot5xxHMgD3hw1qjCiq2vc+fC//U9ZiVMroiqypbCDW
         Eb3CkoCJgfZ3l3cd/X83GlkIYKvLS/pBIM9jeKsIJJolxNMufJxlmAXa9fN6ITMP7wFm
         xlV/liACctNBNp7juhOOw2dfxlxCBPvAVaSprNNU8stclbAwT/+PG5ugNUuCd+kjYSKN
         5HdAFVLzvH2WGl2wYgzqe1KFRfrjG+DdmeXkbZzYKVfwTW64gsZxTXruSlWbW8iYIjAt
         oIFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366883; x=1797971683;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rn9ieqNsNDlOUZDhv5LCUn2K9A29yo/Vxy7vKHt8tnw=;
        b=Q1GQK0r6ri5AHFyIfAtpPQEbQ9+jeaPsnzFtHPAzttv1uSu7leJNfQoR1KFMvG2Dx9
         IfptodqGjZJRcXLS5WYwPeTaRVZDK0cP1XzkBXGUK4RAdWaww7B0UeBMqXuWIy83TIHu
         DJOCFNoo1cEdXY77//aLcpbvARQNOKX2BGP1Y2+jsDbYsjAPM0lalipI9h/0Dp1xpfeK
         xvXycS4p0Wr2OUuT4ECHj+in6XkVJU4hD77ScTU3NMQFXkvJNuR8nTnOm87oscp6hUd5
         xUG/xU5RvVD9MhZh20jVe+G/lhAXcjVuLkZtniAyl1O8bxosSCW6Hwm07LvGcp074ED6
         Ojcw==
X-Forwarded-Encrypted: i=1; AL+hErEEipiOI/A4Lrt6Xz7YHqlH9VYBTyDwOp1Xd5XLB5WtJy9YkL83mawQC+RwWgwOLGUVrB9M/7sf6n0YKzEf@lists.linux.dev
X-Gm-Message-State: AB4q+uEQo8CH9tzuF91ilmZC5I1Cun+biFWP5s0XbeTl6/71pkT45tOB
	2GQdeF+YFxFZ+dAx7Xz8pW3oyI+MXxZCUrq+3EVKI3KG8THYcinYcoUVNXmMvq+L
X-Gm-Gg: AZFdTZcScowHAFHMD3vJIQpqMVJGZBAJYlby3oGtUa3auTfGMvYeJcgSBWwzxCHNHVh
	fhB/rLcUwXpCAh6HLpG//SSe0Ezr9/gGTzq+LigVCo7+qCFW2KrjBxADizeBfX7OJulAoMcn45l
	nbSHqLlKe1U3z9ifdK2ajMT8zkpCBdTI3h2QR8jxyVJwoZBL8r9rXuvzr9QmX/WHCFkn+5iUOuk
	VqIR+9YYQ7IAu4I0SmxenCJ4X9qfF0OMpFGgXReb4acrv67SXMjRI953Mc6Y7pywhvrKloA1WYt
	IkezC/Kbl/jRjGag2++/HvwYh3qPmtvUEEDdUUmhz+xy/rY4LQ//z37kzC6XaVy+FYlShZm0k+K
	KIMh6sNT4sfF6HaIHLUfp6EjoJ7KbBS62AQ3NZqink3qTZyZ7bZBJGx3+CL5PRmDCw+qtCuQtuM
	VhWufe6Vx3F98u6JNPhqqs0VRjgkPbvwvlJcty/K/CFfztXBReUp22EH0O/tGA1inZjr8qs+rgK
	BmiZqEcMAhq9/ZzbFl7hmBnGZF0fhZBKZPCN6G/jwU8UUUmOkYmOvtCyfUhbxBHB8OdiDUYRDA1
	25isigL12HgmzUhQNulac1kTAfeVlKrpJVzm/KR25hEGKG6A+0MMyw2DIPgneX0nm5E=
X-Received: by 2002:a05:600c:198a:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd92c72be7mr10452675e9.4.1797366883476;
        Tue, 15 Dec 2026 12:34:43 -0800 (PST)
Received: from Matej-PC (Cust-249-48.Ada-Net.cz. [95.140.249.48])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm126514105e9.4.2026.12.15.12.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:34:43 -0800 (PST)
From: =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	=?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
Subject: [PATCH] staging: greybus: gbphy: add blank lines after struct declarations
Date: Tue, 15 Dec 2026 21:34:30 +0100
Message-ID: <20261215203430.110683-1-matej.pacl@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add a blank line after the struct gbphy_device and struct gbphy_driver
declarations to satisfy checkpatch.pl LINE_SPACING checks and match
kernel coding style.

Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
---
 drivers/staging/greybus/gbphy.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/staging/greybus/gbphy.h b/drivers/staging/greybus/gbphy.h
index d4a225b76..1de510499 100644
--- a/drivers/staging/greybus/gbphy.h
+++ b/drivers/staging/greybus/gbphy.h
@@ -15,6 +15,7 @@ struct gbphy_device {
 	struct list_head list;
 	struct device dev;
 };
+
 #define to_gbphy_dev(d) container_of(d, struct gbphy_device, dev)
 
 static inline void *gb_gbphy_get_data(struct gbphy_device *gdev)
@@ -43,6 +44,7 @@ struct gbphy_driver {
 
 	struct device_driver driver;
 };
+
 #define to_gbphy_driver(d) container_of(d, struct gbphy_driver, driver)
 
 int gb_gbphy_register_driver(struct gbphy_driver *driver,
-- 
2.56.1

