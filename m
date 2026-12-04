Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420840;
	b=nqE/vlEMsLXOhtZKEpdAqcHHdslVcl2Ym1pge3Ugys8YtGPrFkSNLtbSNlJlMES0HCgv
	 VWjKxM7vVM8Modj/wcVgB/jO2uXscY3uyh18VdJddpRb0nhaQ0XSmBj2eBZSFdE9C6IBn
	 MrclvZHUs/y22BplHcePGVc3nCh529clp8GAOPPtukPFTHwV6FgIWKCT33KYCHu1aD/X3
	 icnHWSlDJ4vjT3oUCJxaGBYWaw6RGdHOBbi764mpjEKvEdD8vImPdG7/R53RcJSqYMY2t
	 vri8aDJ81mUmTaZoBFoTwW1uzQbgPjXK+BLOBNrSHjd4xOPGUKFz4SKyrKX1jWYLmIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lNHTTsztRWoO1bB2feUsDBvTzU8Y/3VYNCJkZ44mLHI=;
	b=ZOsfzjhsMmdOIdAiSWNKh92JeYXvMEeu2uq11+6Vt+H0R7l9uI6k2JGwQDdOXzir821t
	 VPM8MEZ8L2qxk++pUA5WranQCKCwjcKSEbiAb35khCGtIqdtHJUegyo5q8SCS+agOm/o3
	 hOrLUOc8pG+Igdh0+mzKJxyS7FNF+dF5DvdhIPL0iB2ai+Ozu0EbGg/zO4Ii6zcyNKM2z
	 2Eh56RzCHVmFKJaf7MRyDJv2MALyyUNn5b2ejgb02sxJ3pyeKkq71K4Ksarl5flUU8H49
	 bXD/b6ar7aYdumoEgAp80DehhAwef6OmpHEQHq5U1q7rflzlpiQMnIMvqH5ARkbdhNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2h8tLzg;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A79C606A322
	for <linux-staging@lists.linux.dev>; Fri,  4 Dec 2026 21:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A79C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2h8tLzg
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2542506c88.1
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 13:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420840; x=1797025640; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNHTTsztRWoO1bB2feUsDBvTzU8Y/3VYNCJkZ44mLHI=;
        b=e2h8tLzg2suWzzL5DV+WXoef69GvDfGlsbLntHVQVXiw1ciFQQKfJpub9JeJlT70J1
         Ngk15vlJLqQNipKCwobM1GsexRVLDMnBVj9BqFIM7axScG3mcb092d0vHWp8NV1GB3Zx
         +XSAQepYw3Aczrb1f+fjG3EbeJ+tomv4Xg6m32tzE6jnGL4o00OfpuFt4Vsk8MOJBI8A
         dTG7b2Meyjp/NuI9O16X8J0piu2tmi6QXOrQeBXpgImOqUA7YRRVe/b6f3cMJub2DAlC
         QAyZkrktgpEsGDE7XPMJJx/rpGl+/EwLyTi0nfNIyTtGW5sryng4nohPc/DM62Z0HBlw
         n2AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420840; x=1797025640;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lNHTTsztRWoO1bB2feUsDBvTzU8Y/3VYNCJkZ44mLHI=;
        b=Z8xwOJ45CVQXuoVY1z3yfbJeFrIiYwvZnfM/Ir9v9LcuxuoHmn3KiA2yebLonQyhvS
         5fwWP4oH13g2rXozmTtULIX6XwCXgVMgqytWRQJB+1+ez4pz/96lXY4gVwKCDqGVcD7Y
         tJ6Eq2U//w7xSxnjlsn+kyMzVZdgtGFmusdmTamOGyeu4IT0D7marMWSEavSWbnJ47HH
         InNIV6xDW9lvaOX3DQINwoYrqAqp7hDUnYGewVqi0wi+EX5JV3XVR67EqkNsuaWtytpB
         6/OXZI8JGd0/VmOztIiR3U1szUeh0HJtiniiHdoRcDmOLJkP8UNMNEOzUtWDLdChxcjU
         9v4A==
X-Forwarded-Encrypted: i=1; AL+hErHtX4e3sI3CeBf0x2OVeYK42uU+T4GI6VwfdLKUuPJqn8JazFMyoTNUOOiRalrkJEylgLz4JguZrgW3eUqw@lists.linux.dev
X-Gm-Message-State: APuU4Z/QgR9FieA4H3sIQPr8OmZrS0Ki0oTX/JKUCRwFvo0xQkdlqY0X
	rE56X/WiLdlH+afvK+vjVn67N0hR6DJk4qmbU7t4fq1GLxLOvbbNLZol7BxwrZNJQBg=
X-Gm-Gg: AZFdTZfZwB6QmdBF47E3xu31N8c6fI9W+tfSoA/K6QOlNjKn5Ru7lUOHlBAxb2jihCV
	Vbmb9kNJ77j/DnR4JR55qogpKfcVv0o8+ICJnVS6vTiclGeQ0BzGc7u2JoKgJjw07UHD12yhKqr
	V3ZYMV1HAqgqCeoXXtQAHki70KCuPm/VH95vTINSum2ZS139zjOHmLQiHCmYYcs8ZPm0835mCjc
	cIrSmP5RA9YcX5bbsyEKzeUggIClYUex/TLUtDe4OyUZUGzHzKLmQ440p9LUvGnkLVZmVhpok4E
	B5R0D7JZFUMf6fMl8tkW/VbjaMyH3q0Ux+ftJsfGsqNBAfGlNN7d+L6Nfp7kgkiikgprQWZyVMT
	E3BFMOvu7MHLUH+EcInuh8zLAZ6/PlpxsXWSL33Rx5SOrDxwBWOfZ7t2T3K4LZeII5VLXYI8pWw
	3eC4vA5NXSsGhBBT4w0li1LEFyK1LKMzEKhQUWTW74E4c4gnZlEkxsh2vC4arW4eulKgfR4EsGN
	78n6wtUnwiWcdHURXs0fWLOwzQe7HSVeqUT91Mlzy6N2CsdXhRvWT4XU7HQP1qFS7yWKCGFDoCa
	4ZzPZnBCz0ta4ytzUwHlh/YDG66aD0I=
X-Received: by 2002:a05:693c:65d0:b0:387:43db:4d5 with SMTP id 5a478bee46e88-38751fc0860mr3203957eec.2.1796420839347;
        Fri, 04 Dec 2026 13:47:19 -0800 (PST)
Received: from ubuntu ([2804:2728:23b3:7b01:d70d:b61c:7225:876b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm9868998eec.17.2026.12.04.13.47.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:47:19 -0800 (PST)
From: =?UTF-8?q?Vin=C3=ADcius=20Bruno?= <vinibruno.dev@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vaibhav Agarwal <vaibhav.sr@gmail.com>,
	Mark Greer <mgreer@animalcreek.com>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Vin=C3=ADcius=20Bruno?= <vinibruno.dev@gmail.com>
Subject: [PATCH] staging: greybus: audio_manager_module: make module attributes read-only
Date: Fri,  4 Dec 2026 18:47:07 -0300
Message-ID: <20261204214707.152059-1-vinibruno.dev@gmail.com>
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

The name, vid, pid, intf_id, ip_devices and op_devices attributes are
declared with mode 0664, but none of them provides a store() callback.

As a result, the files appear writable to their owner and group, and a
write passes the permission check only to fail with -EIO in
gb_audio_module_attr_store(), since attribute->store is NULL.

Set the mode to 0444 so the permissions reflect that these attributes
are read-only, and writes are rejected up front with -EACCES.

This changes the file mode shown for these attributes, but no attribute
was writable before, so no working userspace interface is lost.

Compile-tested only with W=1; not tested on Greybus hardware.

The commit message was drafted with the help of an AI assistant
(Claude) and reviewed by the author.

Signed-off-by: Vinícius Bruno <vinibruno.dev@gmail.com>
---
 drivers/staging/greybus/audio_manager_module.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/greybus/audio_manager_module.c b/drivers/staging/greybus/audio_manager_module.c
index dc90cc2d2308..ccd8f0bb84fb 100644
--- a/drivers/staging/greybus/audio_manager_module.c
+++ b/drivers/staging/greybus/audio_manager_module.c
@@ -79,7 +79,7 @@ static ssize_t gb_audio_module_name_show(struct gb_audio_manager_module *module,
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_name_attribute =
-	__ATTR(name, 0664, gb_audio_module_name_show, NULL);
+	__ATTR(name, 0444, gb_audio_module_name_show, NULL);
 
 static ssize_t gb_audio_module_vid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
@@ -88,7 +88,7 @@ static ssize_t gb_audio_module_vid_show(struct gb_audio_manager_module *module,
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_vid_attribute =
-	__ATTR(vid, 0664, gb_audio_module_vid_show, NULL);
+	__ATTR(vid, 0444, gb_audio_module_vid_show, NULL);
 
 static ssize_t gb_audio_module_pid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
@@ -97,7 +97,7 @@ static ssize_t gb_audio_module_pid_show(struct gb_audio_manager_module *module,
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_pid_attribute =
-	__ATTR(pid, 0664, gb_audio_module_pid_show, NULL);
+	__ATTR(pid, 0444, gb_audio_module_pid_show, NULL);
 
 static ssize_t gb_audio_module_intf_id_show(struct gb_audio_manager_module *module,
 					    struct gb_audio_manager_module_attribute *attr,
@@ -108,7 +108,7 @@ static ssize_t gb_audio_module_intf_id_show(struct gb_audio_manager_module *modu
 
 static struct gb_audio_manager_module_attribute
 					gb_audio_module_intf_id_attribute =
-	__ATTR(intf_id, 0664, gb_audio_module_intf_id_show, NULL);
+	__ATTR(intf_id, 0444, gb_audio_module_intf_id_show, NULL);
 
 static ssize_t gb_audio_module_ip_devices_show(struct gb_audio_manager_module *module,
 					       struct gb_audio_manager_module_attribute *attr,
@@ -119,7 +119,7 @@ static ssize_t gb_audio_module_ip_devices_show(struct gb_audio_manager_module *m
 
 static struct gb_audio_manager_module_attribute
 					gb_audio_module_ip_devices_attribute =
-	__ATTR(ip_devices, 0664, gb_audio_module_ip_devices_show, NULL);
+	__ATTR(ip_devices, 0444, gb_audio_module_ip_devices_show, NULL);
 
 static ssize_t gb_audio_module_op_devices_show(struct gb_audio_manager_module *module,
 					       struct gb_audio_manager_module_attribute *attr,
@@ -130,7 +130,7 @@ static ssize_t gb_audio_module_op_devices_show(struct gb_audio_manager_module *m
 
 static struct gb_audio_manager_module_attribute
 					gb_audio_module_op_devices_attribute =
-	__ATTR(op_devices, 0664, gb_audio_module_op_devices_show, NULL);
+	__ATTR(op_devices, 0444, gb_audio_module_op_devices_show, NULL);
 
 static struct attribute *gb_audio_module_default_attrs[] = {
 	&gb_audio_module_name_attribute.attr,
-- 
2.53.0

