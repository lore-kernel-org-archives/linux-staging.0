Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238080;
	b=p65mc21GhAluW/l1aQF5RRWoE021v2351O5N98Rj8NqomGgZxaqBTjjH8DocYul5MCU9
	 1OYYbie0RuazNKXbOfVNZztkGjRsFTfnrKvNBWgqSrn0815vCVRwmqaKVF6sWWe6NqSQA
	 yz5EMLs85934JPprAFj5ObdRkcYasx071othoNDLW0N/IZ66SWkWgAsOPffEXblZkCk+u
	 YgBm1rOwcpgjcpBrOHq2d8D0N1lIN9SNKRUfmzoQK2w380Zwm3b54tU22KZS3x7tEymy/
	 nU2v2l2Co+z4VX+J1PvE2lb3d+dm3jQ1EX5pyYOEQ5EzfU1YHy4UYtYnNA7blAvSCMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P0hpaZWStX8RSoURvtgXbvfCkw+4K5VOMxlKd7jvDxE=;
	b=2TCoNJ2WuC40rd7ItmX/cF1/p+pU35jx5K5wwnwmJXAkMrlhylY8j8+o3zPaCxKnralp
	 WXXmucEGdb/y9Jd2I/2Rma/cqUaDZU6JJTaeOlw+iugQzCD956ZVMsFty41aRhW7RkIri
	 IlLTNIZr5u8gzPgvHHR/2jFDyh7BJoSrbdwpI9F8R74BpTB+Emd+1vhNDt2Md/D2qSYCr
	 e7KOJWnjG4acWQhNVqgETGFjyszTa8WZNFjg0KXzim2ILEqXJo7Gq3k1W88bHAr9tlI68
	 E7vJVWIVGv8ioxgIHa2AjZU6/bwnGhEDE2JozYklbUCH6kexa63mWVgMrRvAdEtTjcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mG2RVhBz;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB3E606A322
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 19:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB3E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mG2RVhBz
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so5840221fa.0
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 11:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238078; x=1796842878; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P0hpaZWStX8RSoURvtgXbvfCkw+4K5VOMxlKd7jvDxE=;
        b=mG2RVhBzi32p+zQgFiJtvI9ERGdak4O2Dn7hKyu7xxu3OoVquypFOQoSfLlC+Ur5bI
         5k73kY36IAHvAXHph8iT0iSlaY1aLc5QIM9w4PwZsbK6hKzqXZlfnsGpEYNE8RhqFrsY
         gOaXYAxv336SwZzMjW6z2RZ1T5QJt6KFy/ml6D9usMneWdAyo9TXfTkNMoAIWaOHQ+vB
         i3jSkZSL9YfZv+Mu6YD/R5vQ3E2MJl8Wvon4YGRR78H9dYW2Eyqi+/ICFaIpKKWG9rZX
         kkU2BgsQPjrxheYPu/PEkeK+XZxMlDrQtDI7mr766L1oLtixZQzd6RbsizDwYJKrt+n5
         RI8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238078; x=1796842878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0hpaZWStX8RSoURvtgXbvfCkw+4K5VOMxlKd7jvDxE=;
        b=eoM46fWFRjb1ANKV93uXPPPYdRKyRu23l6HII7HDUI4xhRHFq2tpMUi58KXN3f22uK
         I5fGu6RCaMXmEb1czi5PNNKlo5Yh0LKtatq4go36gXMkzefiYrtuhrKafBOM0XYC7GXo
         +5aJtYUQEofvSaNQ9sTBmpMPZucaOb9l7hQmexrtBBEktHoOcr0nLxhi2TDkbZLtfix/
         zyU4GUntvjUV0BtcrOgWgrhqkQFxI9owKS4LX/z3/BML9vL229WqYTU/kZIih/y+x09E
         WII2rwmlTu8EOo7o1jQyuPHGQhoS9F7LPESe1dbDZonyFtzBC5OL7zSEYuT3RgQQFMUl
         28ig==
X-Forwarded-Encrypted: i=1; AL+hErEs7JkcUQduC8zeZ9RuZr7FVo5O/qSlqu22VfNMDBDjo2hU9byDp4/GiHUSNjMyWRfU+Yw8B/ICQwk7WEAT@lists.linux.dev
X-Gm-Message-State: APuU4Z+MQF1+Pba3wUheoeTzgoM92T1H/2w0JXtvsW1+DIJbPYBbiO/l
	F3fjAD4B9o5naVri5GDeqPTu0YlBuf1xxwhPO+kMeREiUaIBeLLaYRL4
X-Gm-Gg: AZFdTZfJt2Iuek79d+tHdjmadTlbvY0RSht6XYiFXCsahKIA8zWGr0fc07nOb03ZN6Y
	/O7NjQeixgnihExgeMNNxA9XSEJHCqk+HHE/nazPcbt2CO/AQFiVdP4NV0SshpQRwkLNxl5woiK
	Wr5hZiu2+XlxWA1kwMZD/cvZ4uh7nW7RzVlomF3uJa/rAX7RFsXHr6icnDNG6I0KIkp4V/T++5m
	8DMEcZWe+1evM8uJFYO0ZQ/cdHfAfTNOWGSh1rcFSOx83/PArdsFXM4K7Bd37l/3J27OOw0BS77
	KZVfxpsC1e6K9HylVtwz3dSUW5MT23RhEzEsrbAKuFJBTNj/EVQoxSLks709zzxoGSVE4ocXS/C
	1ksTkOKd0HoT1eUXHZlBgMIhYBLcyVi7zL0be2Pmwjaoo9qgjnDzEbfq/b739xP8YuQUt87qX34
	VGQDa1QZBob4eQwNWKcrPxQp9cSUqiTXa6A+BCi3T957S3TDC2hB/Hba6DZ/ZkykAKkCp0aR5k1
	z2+zzX4IGvNb7b4ppaHgtbv3OsoOUOiqcbzlxPnfdF8U43RlloCfEFGE3oHWw1oZYSMT4UiGG8Y
	nMOJJM1PdOLW8Awp0CrBGGvYGx9u3eEu
X-Received: by 2002:a05:651c:a1ab:b0:3ae:7dfe:c212 with SMTP id 38308e7fff4ca-3ae7fa07f62mr113900801fa.17.1796238077845;
        Wed, 02 Dec 2026 11:01:17 -0800 (PST)
Received: from archlinux ([109.95.34.84])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae80536a6asm104851871fa.26.2026.12.02.11.01.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:01:17 -0800 (PST)
From: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
To: gregkh@linuxfoundation.org,
	vaibhav.sr@gmail.com,
	mgreer@animalcreek.com,
	johan@kernel.org,
	elder@kernel.org
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Subject: [PATCH] staging: greybus: audio: add missing newlines to sysfs_emit()
Date: Wed,  2 Dec 2026 21:00:48 +0200
Message-ID: <20261202190048.30966-1-andrii2014hatsuk@gmail.com>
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
Content-Transfer-Encoding: 8bit

Sysfs show callbacks should return values terminated with a newline.
Add missing trailing newlines to sysfs_emit() formats in
audio_manager_module.c, as reported by checkpatch.pl.

Signed-off-by: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
---
 drivers/staging/greybus/audio_manager_module.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/greybus/audio_manager_module.c b/drivers/staging/greybus/audio_manager_module.c
index dc90cc2d2..5737f2a32 100644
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
2.56.1

