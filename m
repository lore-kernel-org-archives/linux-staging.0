Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003938;
	b=vw/oz7hkIbDM4ih+3EygsLK5K7l3kGiHOum6pdNof8Z1aWYdi6gV0jCH6uF7uJgxwTUu
	 xuyHPUs3RioQ4xd3vbCcOWZ4MUnCNIIKWguT+/83qQISRjfDXqSFksGzl+1UgmZH7Iga/
	 jpjAn/ZWoUfhK465LL/i4PugDc8vu23QR3xJTT1Bd6xFYeTOIuBnM0ECNHKZ/8JS/EjKg
	 xn4qVzIy12kB08/2C0BTrg71IrKXf3akmpGFOR05vq0xMLbQHO3klZIQtnDfpLcCkFh2p
	 i8AUU4G3LwcPA6RdIYf3ezYoEs1ynzAKOzfgNLJdyV/otRFtN1H0T/WwcO+/7jobOVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5vVJhWk9dcjsBTD5kfhpbIfMriqAzZyNveVrmyJ+tms=;
	b=atrseqj8uTYFhJvap2TcAdT5iowFdwIEv/fSWuETZiA/JTJ7wkcry+KOIwLoACg2qUH3
	 OVt8ueCuJREeNsS6mVYCX/2KDL4KlOqe2Hkb6whQzQyFy/8suhO5PmainbrWUAO/My4py
	 TIgTGs74tYRw9j29hvIQOwUFW3qBNYOeI13DWBqDZDsmUhU6aqAfC0jFUME0GVdYHWkXk
	 fmIF2tcTshYrj4eRft9xjEi5T8NYI6FxAaDNhsUVBVAdXMZieeNRrgsIScUOQba89LqKU
	 JIzFMMTIF9UPRDIOOrxWQC23EPs2CXuVofcbZHQ/vxGCDRA01exvLZ8MiK9d/dAkLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kyba7Iuh;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A9A606A31A
	for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 05:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kyba7Iuh
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so742033a12.0
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 21:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798003937; x=1798608737; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5vVJhWk9dcjsBTD5kfhpbIfMriqAzZyNveVrmyJ+tms=;
        b=Kyba7Iuhu3iO5UXwzC9FMa+xXkEGKcl4m2fQpU7yppg8ibEqXmOrBYN1z2Jw7SalaK
         A1ZOGf2Xvr3P2Fd0AtDYq0BiCU0hTOD+uaJ6B+wWldLpvtNrUERPe6hz2lpU+qtrII1/
         Yssmsc4kIcU9+05cCL/SNWKqC3bWiXIMuUsZ8D26kE5LJw2O1W2frRugZNukNw+SlO8g
         461AVMZ4BnBXBt7pktR1KVv542+7HURUoW6D3m3/dq+1JQj0A8OORbA1uBzhS6Au6vVS
         7U8wjylw0Is98z/Qz8cW/gv2CmfKG5qPtXIQsIWArAJCXXHIjhVG25qI9qzZqvdvvYOs
         ht/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003937; x=1798608737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5vVJhWk9dcjsBTD5kfhpbIfMriqAzZyNveVrmyJ+tms=;
        b=mwEALt4wf9DGveUcBPPsrY+NcL9PFfBwHCpW/yT0ar/2AEhMSXBGJvPxE++D2piSpy
         nLUires/UezQRrHYdAteXGsqkkzbQXTMgizY5ktNkuiKNH7aO0YUQjQfnm/YG5JZSBeG
         l7YKv+e2Mrg0caZnVxadHaRi5xGDkFFrt2Kx/T96SUv01pHWHh0PXxO73CiWpnxCawq1
         ARVx05ElmAS81bILTH3WEYIdvAG8dbCvIXp30gjA1eix8H1nRqm62bZ8veQeL1yNKkjn
         mLdhCftoiIh0boyQERlz4LOGqtMeCOuh8O8tBUcPgKXdQIHUruv1DjxiHF1tIl6HlSjE
         9msw==
X-Forwarded-Encrypted: i=1; AL+hErHplsEiThTXc5zYOQFMvSlsgJteDw8YO6nPdR302I9CKzrwd+ROT7jm/voC+9KqABYZhpejNWvD7q2SfjOw@lists.linux.dev
X-Gm-Message-State: AB4q+uEEaa7UUl/ZhxRUcxJtq5eqsqAdTrDP2Mq85k1zdBFyE2ryIEIk
	f+ybPJrmYcEwC7IroKxKBlB/JDUKoqMqvihSaldY/ITB4Ojcj1i1gTLr
X-Gm-Gg: AZFdTZco5a7ecrAYDAM0AXIWc3acf3h3w8EmWuNne75jLl6BTw5nz5DnqDwcU4hdeFD
	nHmo95M+Vxe7RXlxjJxhV6Jki5GVrMChvEvqjWcSPGQH3f1Z6xPUyG6IA2x7CvYthwfYBqn+9Vb
	uG/0NJLqfxQWGz8qDYF+QWPvwItzsEZOGJcZL9JARg5p1tuA+ruri9LowLOGKgC3agQFWuJi3BN
	XBzej4OGkD+2xGdk8KoddWd978NwRJt93Wqico6A9WDWA/T+CULqjU6CP3P32qmeSqP66tRLp/B
	xAL/WdbheDX4bVopH6eyzDyRm7V6nCO62QEdDIhk77KqGxTCHWwbyyJo1+Wg0886d3OjOA/6d89
	x01LegifABecCCtpjmU6VDWHLTIcmvZH8Y1DFrC5lnSqGJUXhuZOVcnuUkiRMUpt1mJyo3VTnPT
	c5cTIVfdK10NVAcvevY//xf1v4X+fbsrztBJloHi/n/Bohie5CAWZW89Gik8TF7Z+KmGxxz7pP3
	Q27QFPO/yuWz8Y45Meg7afEBIUwmLGOROdX3u5vZs11OksjD8y2jvdgNjky/5rds+32s0lsuMlI
	zXmIfCekuWgQbLlr4W5Yjwj8d2qD79IT9IZG2udt8/6g4j/tzVecDlA90UYu0XYrRCSmZHM+
X-Received: by 2002:a17:90b:2e8d:b0:3b9:7158:3cde with SMTP id 98e67ed59e1d1-3bbbb48dd4fmr3557378a91.30.1798003937302;
        Tue, 22 Dec 2026 21:32:17 -0800 (PST)
Received: from lima-ubuntu ([114.12.12.202])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm18957519a91.12.2026.12.22.21.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:32:17 -0800 (PST)
From: Mohammad Thoriq <thoriqmohammad89@gmail.com>
To: vaibhav.sr@gmail.com,
	mgreer@animalcreek.com,
	johan@kernel.org,
	elder@kernel.org,
	gregkh@linuxfoundation.org
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	Mohammad Thoriq <thoriqmohammad89@gmail.com>
Subject: [PATCH] staging: greybus: audio_manager_module: add newline to sysfs show functions
Date: Wed, 23 Dec 2026 12:31:58 +0700
Message-ID: <20261223053158.135075-1-thoriqmohammad89@gmail.com>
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

The sysfs show functions in audio_manager_module.c return values
without a trailing newline, which checkpatch reports as:

  WARNING: return sysfs_emit(...) formats should include a
  terminating newline

Sysfs attributes are expected to contain a single value terminated
by a newline, so that reading them from userspace, for example with
cat, produces properly terminated output.

Add a trailing newline to the name, vid, pid, intf_id, ip_devices
and op_devices attributes.

Signed-off-by: Mohammad Thoriq <thoriqmohammad89@gmail.com>
---
 drivers/staging/greybus/audio_manager_module.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/greybus/audio_manager_module.c b/drivers/staging/greybus/audio_manager_module.c
index 8a9f7e7d1..2ec56f19b 100644
--- a/drivers/staging/greybus/audio_manager_module.c
+++ b/drivers/staging/greybus/audio_manager_module.c
@@ -75,7 +75,7 @@ static void gb_audio_module_release(struct kobject *kobj)
 static ssize_t gb_audio_module_name_show(struct gb_audio_manager_module *module,
 					 struct gb_audio_manager_module_attribute *attr, char *buf)
 {
-	return sysfs_emit(buf, "%s", module->desc.name);
+	return sysfs_emit(buf, "%s\n", module->desc.name);
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_name_attribute =
@@ -84,7 +84,7 @@ static struct gb_audio_manager_module_attribute gb_audio_module_name_attribute =
 static ssize_t gb_audio_module_vid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
 {
-	return sysfs_emit(buf, "%d", module->desc.vid);
+	return sysfs_emit(buf, "%d\n", module->desc.vid);
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_vid_attribute =
@@ -93,7 +93,7 @@ static struct gb_audio_manager_module_attribute gb_audio_module_vid_attribute =
 static ssize_t gb_audio_module_pid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
 {
-	return sysfs_emit(buf, "%d", module->desc.pid);
+	return sysfs_emit(buf, "%d\n", module->desc.pid);
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_pid_attribute =
@@ -103,7 +103,7 @@ static ssize_t gb_audio_module_intf_id_show(struct gb_audio_manager_module *modu
 					    struct gb_audio_manager_module_attribute *attr,
 					    char *buf)
 {
-	return sysfs_emit(buf, "%d", module->desc.intf_id);
+	return sysfs_emit(buf, "%d\n", module->desc.intf_id);
 }
 
 static struct gb_audio_manager_module_attribute
@@ -114,7 +114,7 @@ static ssize_t gb_audio_module_ip_devices_show(struct gb_audio_manager_module *m
 					       struct gb_audio_manager_module_attribute *attr,
 					       char *buf)
 {
-	return sysfs_emit(buf, "0x%X", module->desc.ip_devices);
+	return sysfs_emit(buf, "0x%X\n", module->desc.ip_devices);
 }
 
 static struct gb_audio_manager_module_attribute
@@ -125,7 +125,7 @@ static ssize_t gb_audio_module_op_devices_show(struct gb_audio_manager_module *m
 					       struct gb_audio_manager_module_attribute *attr,
 					       char *buf)
 {
-	return sysfs_emit(buf, "0x%X", module->desc.op_devices);
+	return sysfs_emit(buf, "0x%X\n", module->desc.op_devices);
 }
 
 static struct gb_audio_manager_module_attribute
-- 
2.55.0

