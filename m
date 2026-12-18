Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601449;
	b=MMNbOjM0sZVF/CxuHcktTE5g7+yhagudCoMQUKBK1IxJunkBaqFQvopv4DlTBtuR2W0M
	 pCuINl61Ga9OsQjAgcH22aZ7rF28iAjZrwD0Fk/aVoZtvfcDGVTdNCtu398YNtRxAH+GB
	 YbuJaFeIXQ+MxtAEPxXFDX+y0GajnaRjK7ZRlm1ZwXvXPjFx9K/uNMwb1zfiDuchOsbsR
	 npj4vealtw3/5O8iTHx+GskKsf301zTwUFysCnZV/m2HjZcZ67w2XdWAeQ3IeSBTtLxq4
	 pkUpOHtaw8zCYVpNj4y9ZAuOwSYDj4aQl2Rs/saENQVKQqXCg0fD3fSeDemsXMmCaVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0ufHsNlmVATThYmY5M5SoiEIWUNaH3CxHKvPTCB7g5k=;
	b=KYp2HdSdFcqMha5w3iBgRLnptwtCLzOaMmnrXDXqpi8B4XC48siSVxquMQyf5akpWx87
	 e3wtKZR/Zqv9B/fd8MfkDUYL7i7aBJ7aTyo6GOy0aIMVQAcizMZrvP7+wWpj3QoNbgygr
	 3uup4h+HK1IWkCWfENfxQC44rsD8mniTtUDwlQpp2STB59BCAw+aQvx0Po02mGksWR7bJ
	 Nlrz6I4Rcd8TOH8UCWsbbM2/1KK70n9GAlD2EM/JgVSBFiUvmabQgpLjT37F03J1jAuTF
	 HIJQGFra6O3v6ySXaU1fo/zUQ5+igDC1ZnZp3UPCJzDlJlWjT5B3qxnsUQOH5Iv58sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5uEqrQu;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3C1606A32E
	for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 13:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3C1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5uEqrQu
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so16252955e9.2
        for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 05:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601447; x=1798206247; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ufHsNlmVATThYmY5M5SoiEIWUNaH3CxHKvPTCB7g5k=;
        b=u5uEqrQuG7lopYc3pBx6QQIPO3/lzHXpysQEvK41HRHNMxKDa8LpH1IGnxvRGKzhN7
         d6qJR45bUZUldlOIEoVActEriq1yKrl+g/468jLgdvbwBj4mCW6b7mJgo++LAeWLJNC1
         IK4ySKm+Y9r4HMyYCGt9SDH5FpBqe89JTIsPotzg28arVeo/ShSp+D5fJwyzfJcNHwfx
         LOMYsuwBTHei9xsLRH4qiqQ7kqa8wdew7FOlcO82vLQhJBODXmxsNXasXWYWoerfYNZe
         iNRlqpxTiStWoz1vcEsSqDUPmFIRU4ENdOpbTM/4GBsmIf4FpBAZiTXx+pKT9bVzFLAy
         2nMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601447; x=1798206247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ufHsNlmVATThYmY5M5SoiEIWUNaH3CxHKvPTCB7g5k=;
        b=SS78dxOEl3lZ6lY00rbgLcTVcze+53vjPU+6oGKiDFM6ugDM3XGvjkvpnoxaGO5xLg
         rX0w0+lGg+AGMrP9DHBFuczhTWHpnYQMZvjzz4hgVJ1eXW1GcF0EaMVxeYvFw+Lvjonl
         2BrXapGBPEl/FmVBGiDVSLWxmniSnlv6WlLgDi4xqBgf8sU9ztZ2y32s1eYTa+QXUhAg
         HyICkbaJcGByV22A+kysMzF9AcWq+zsVjm0RHrUefYIm8PUApP6uwFqXkx4H7KFPziO7
         VaTw+VIP2x/4l1/TSrvmsGH1gBoocWX8kENJZ0twGBmVPxgEUscc7RLNmSOSGkybpXCx
         37Vw==
X-Forwarded-Encrypted: i=1; AL+hErEfUz7eb2kCgioP0ouYMOqNO8ftdfwCZVyw9ZLzZj0A7oMpZ5uIoMnS3wxry8W4yD0+6HZ0uWD7D8TlhxRj@lists.linux.dev
X-Gm-Message-State: AB4q+uHgZBZRuGWLldEqyTLZcK7ERDC5PvQVETM/fz8K6DQtJewaMML5
	CHEn5hMCCEtSS8Wk9mIS3gjpkaalLOC5tqd4DbEt/qZIKOf+FdJbnM52
X-Gm-Gg: AZFdTZcArF0CXoYMPz4lBGOFh1v+l5RnPoiDrE55DUZm8aqHwWXt4uhMWBX88A4NM7A
	1s3++BvTpUeiMAQ2w41/FFZ61h2qz4zmp7Msh/7zkUzkmVLzxXwL9IDGBD6Z6TeVZWBdM4G4gOw
	nl5hDzCHrbc9jgQHTJKrt+SQJau2ot0AHCU1R+MXSr6xw9KAilqMnCPocreJATPnzF3Kpwiohfu
	Nk9qXeWa2pT/ldiWcT6QnFOWc9cVbbnK50msbSbinvsKZi0KFIOl4de+eByTaDuZFBegnbg+M6U
	oZQAujt9rA/Y4f1sSLCxBH2n9jsKyx8x6afCeKiGGUid4D9DTzccR//fqKU+kLj+GuIXu9kiWWZ
	8/FHT3GSEBTcE6ReVb6XIHr73YRq+Y/ZFJ4O/jMpvdq8J7tGV8Nf7ePQX0FZILKT9u9tUJAplDd
	iOc0yvJ6Gs6p7Cts6yZCjHQnpSHIAGChyz8JRQUOYla3v2YXh8soMxPNpfVkftWDzCSyVVjq0VG
	oHSUGG/4+Ilh+KZqLGKPCGHmPGQArNgOoPZ/rQQJ9reCEuUTfSSTCBtLQl76gfDT7TuBoz922Gf
	kJ4JlYpGX484+N3Ee9HIbpokSB+892MSh/WYvj7G5zsnUio3Lw==
X-Received: by 2002:a05:600c:a00b:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bd9e0cc284mr105132985e9.23.1797601447052;
        Fri, 18 Dec 2026 05:44:07 -0800 (PST)
Received: from pop-os.. ([89.28.56.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm269790125e9.2.2026.12.18.05.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:44:06 -0800 (PST)
From: Albu Victor-Marian <albu.victor.m@gmail.com>
To: gregkh@linuxfoundation.org
Cc: error27@gmail.com,
	christian.gromm@microchip.com,
	parthiban.veerasooran@microchip.com,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Albu Victor-Marian <albu.victor.m@gmail.com>
Subject: [PATCH v3] staging: most: dim2: add missing Return: documentation
Date: Fri, 18 Dec 2026 15:43:35 +0200
Message-ID: <20261218134335.316295-1-albu.victor.m@gmail.com>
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

Add missing Return: descriptions to functions in dim2.c.

Signed-off-by: Albu Victor-Marian <albu.victor.m@gmail.com>
Reviewed-by: Dan Carpenter <error27@gmail.com>
---
Changes in v3:
- Add Reviewed-by tag from Dan Carpenter.
- Rebase onto latest staging tree.

Changes in v2:
- Simplified the Return: descriptions.

 drivers/staging/most/dim2/dim2.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/most/dim2/dim2.c b/drivers/staging/most/dim2/dim2.c
index 0e2512d1663..34c0eb796c2 100644
--- a/drivers/staging/most/dim2/dim2.c
+++ b/drivers/staging/most/dim2/dim2.c
@@ -156,6 +156,8 @@ void dimcb_on_error(u8 error_id, const char *error_message)
  * @hdm_ch: channel specific data
  *
  * Transfer a buffer from pending_list if the channel is ready
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int try_start_dim_transfer(struct hdm_channel *hdm_ch)
 {
@@ -211,6 +213,8 @@ static int try_start_dim_transfer(struct hdm_channel *hdm_ch)
  * @data: private data
  *
  * Wait for network status and deliver it to mostcore once it is received
+ *
+ * Return: 0 when the thread stops without error.
  */
 static int deliver_netinfo_thread(void *data)
 {
@@ -392,6 +396,9 @@ static irqreturn_t dim2_task_irq(int irq, void *_dev)
  *
  * Acknowledge the interrupt and service each initialized channel,
  * if needed, in task context.
+ *
+ * Return: IRQ_WAKE_THREAD after acknowledging the interrupt and
+ * servicing each initialized channel.
  */
 static irqreturn_t dim2_ahb_isr(int irq, void *_dev)
 {
@@ -442,7 +449,9 @@ static void complete_all_mbos(struct list_head *head)
  * @ccfg: structure that holds the configuration information
  *
  * Receives configuration information from mostcore and initialize
- * the corresponding channel. Return 0 on success, negative on failure.
+ * the corresponding channel.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int configure_channel(struct most_interface *most_iface, int ch_idx,
                             struct most_channel_config *ccfg)
@@ -561,7 +570,9 @@ static int configure_channel(struct most_interface *most_iface, int ch_idx,
  * @mbo: pointer to the buffer object
  *
  * Push the buffer into pending_list and try to transfer one buffer from
- * pending_list. Return 0 on success, negative on failure.
+ * pending_list.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int enqueue(struct most_interface *most_iface, int ch_idx,
                   struct mbo *mbo)
@@ -637,7 +648,9 @@ static void request_netinfo(struct most_interface *most_iface, int ch_idx,
  * @ch_idx: corresponding channel ID
  *
  * Destroy a channel and complete all the buffers in both started_list &
- * pending_list. Return 0 on success, negative on failure.
+ * pending_list.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int poison_channel(struct most_interface *most_iface, int ch_idx)
 {
@@ -710,6 +723,8 @@ static struct {
  *
  * By success stores one of the CLK_{NUMBER}FS in the *val and returns 0,
  * otherwise returns -EINVAL.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int get_dim2_clk_speed(const char *clock_speed, u8 *val)
 {
@@ -746,7 +761,8 @@ static void dim2_release(struct device *d)
  * @pdev: platform device structure
  *
  * Register the dim2 interface with mostcore and initialize it.
- * Return 0 on success, negative on failure.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int dim2_probe(struct platform_device *pdev)
 {
--
2.54.0

