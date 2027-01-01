Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815831;
	b=0vkZoGvTWu+mnAVh5lBNVRuYUYRFn+F8dnF5dV4STv0Vp8aKToMaHF4iQFraU2L64Dvp
	 aDM9GTq0SImleafUX++UGdrt+6vBuMS+tV6y/uZi+qHF7dqiCqBrXo9871K7g9+OytfhY
	 3Ni7cP5ckE2xS0rrH17Sx+BeFWs5wjx1wwwxB7cOP4PhrmqaAb8Mq2dRibchdA5YjZD9M
	 MqJQc4uCqgacH3aeQDsQoNgcCnOWGp7WCyUrCkvn9G1jFBNeebOtWBljVXvtZukhoZ9tG
	 N4+Za4Ppw0H/reAy82pMS96KIdJScN/EZDyN10qEQbK6rrM5y577aKW3iHOs0m5e23g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
	b=W9nuuvEMPIem+pLXBkH5U4Gm1cRFhuCE1t8UmEa9ZdNmDd2O/tmlyVB+8gVGk0tRYlS3
	 FiSh0DcYZ7zKPTQwZj4/XhFj7udvJa/HRd7fJ8a10j0ak9AiXwWzgD1//rmtGsC1yYkx5
	 N7+Ckrc6evR5DPNdKR+3kt4uxZuQ+J+dR3gUaQGUCfS0ZrtN5z3R3QjvB88hhPimyQreM
	 8NBMnr8VaNljadYJJaGpHX5dLnIvsmlbCxw+Lu7iXWXQm6e7qSMLjDzibRGey3B7wKmB0
	 1BmhKe95Cq3oy9+bY4v2+AXy4tmRxK9jQ/ADkudwd4Wy5itqBICcZi+rQ7yHGm+89eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiCZvlIg;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42983606A31F
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 15:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42983606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiCZvlIg
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso7891675e9.1
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 07:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798815830; x=1799420630; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=KiCZvlIgO7Z96lDveyW7tnxWS0Vv3vhKXH/uAZJRw4JR21wiX7lK38WGMXBQhgzOiJ
         TBEk9IjSpGRtP34JjvUxUMpQsse0iQ8jD1mE1d3xyqP0wye4xI7lPaxhKczQ8HGsKHIT
         jaCo4Y90dvbHB8bBGHf1Xa+WSTKgyedr055lbaTLqoHY+DjIJ+NF/LDVeuHLZqoLPmsE
         qkAZ1ccIuFTJWfxBaIafofxRoLvoKC54mveF9xpbyolllqH0zKRVitzciBhAB/FW1T43
         f0hzZdFI52UF0/ct5UQ2JfiEEgqlnKn0oXuQpNOo8XFKKIKowFOAolXnIR9Dvl9I0PJ5
         E6Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798815830; x=1799420630;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=hpVrLOe/1WumaQgW+JKiob4xbsw5P08Upv1gvtk1Pld7LgIPIh3tcbagGf6EOIHmhU
         hnsRgAvSOAMjOFGYH4BIBZPK1LT9wQIGxAdw9BM1pLi5LRrVW6844roKgiVPwj8HgLI4
         ezC0HLo6wEq5HzjtiUKgUyB8aWtvgKpRo3M8Ub6NLZqZn0MPPl2H0HWJRixYYe4kycRw
         lr3KWuKRXcthniYlt5sdMGmVrTy6rSO+BtDv8KgwYYBRZpqtv/gmbHnNxD4alUcwdy8P
         UD4o7DPqLif9ngQpDZ0ezA/xxnWQZymh3Mt9PFK+s8CI3FGwokV0oJpbXxwCswpiJXO9
         VA3g==
X-Forwarded-Encrypted: i=1; AL+hErGInL4k15k6PyTl6fJCLaFyxCj/xdcTKr6fLbkL/Xqwf8Zvx3NymHNc7uNj4BIctpjIvV70FWO/29nQ65T6@lists.linux.dev
X-Gm-Message-State: AB4q+uHfMEZ8n6n/RGjbqpGZ61Rxmz4qEWyTTxIz0REpM3YjOUwRHNUR
	ixNfKSXD99w3I21zF8FpbfEbxNFsdu2QoN8uPn+6v6eDLEA7oZZoiiBi
X-Gm-Gg: AZFdTZeOCGsVyzS4sJxZQN+UBQRR1AR3vAkfxOCEIXwN97v5e3/KH9C3O5livH4MLtz
	ByJIeyWbwdC00MZYQ5eAAcAPKqZpOc9iVGPgnNQm1s6KsRgj1YeTOS9zEGwHRAKC3MulB0C0anG
	OHxYXmq+2ZjomSNvsLr2k7/b6+8/VCnXYHbEHWjd6b8j2UHZzKK1WaFW+Dh0uy8vNd/+2FqS6uW
	kGV9CNm6GNWAxdozuT4App3OsJBI0lU66bBKd+2jQEc3ouW9k6CtqlkYh5nYde7zc/K21pTdctA
	dENPI1D0JFcazbOzNvR2GcqEe0gvi9jHQ2DYsDzPBroUtQrERD4U6it75ZdFKyBG19er8TlYMem
	Y865zxTf4+qkACA82BrVmCOBPPyKnxkBn6wNgYcx9d+qexEoZ22q4U7uc1JCPvUnSeSdskqaSGu
	NMKtRAbTJRMweMmElkcpTCPLj+coX4X1/sIZWm9h7hOv5YXJ2Ako3F6LoGiscFM+AX2qCi7uVle
	TB311bw8sHeRFPc0+w0j24s730FqwRrZV2/iPY7CcA6jqq7BIOBM30ihgQHMXe/Kl7yotX379YL
	t5tcDO+g/UbwQIbQvIzNY5avqexS6D4B+aqw6iirkgMUh5FMpMP0ypkMrcDjNvBNmvTP83zbEp+
	l+3RjKwD21QyJsweXUrs=
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id 5b1f17b1804b1-4bf39370c50mr222197365e9.3.1798815829555;
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm671264415e9.0.2027.01.01.07.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-media@vger.kernel.org,
	neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: Re: [PATCH v2] media: meson: vdec: ignore the IRQ while a session is torn down
Date: Fri,  1 Jan 2027 16:03:11 +0100
Message-ID: <20270101150311.1746-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <sashiko-outbox-294737@kernel.org>
References: <sashiko-outbox-294737@kernel.org>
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

Hi,

I looked at the three points of the automatic review. I do not think any
of them needs a v3, but I will send one if a maintainer prefers.

> [Medium] synchronize_irq() called before stopping hardware IRQ

Possible in theory. To reach the next session, the IRQ would have to stay
undelivered during the whole teardown, and then while the next session loads
its firmware and starts. A second synchronize_irq() after vdec_ops->stop()
is one line, but it waits for a handler that runs or an IRQ that is active
at the chip, not for one that is only pending. It would narrow the window,
not close it. I can add it in a v3.

> [Medium] vdec_poweron() enables IRQ before setting irq_sess

The patch does not open this window. Before it, cur_sess was still NULL
there too, and vdec_isr() would have dereferenced it. The decoder also has
no bitstream at that time: esparser_queue_all_src() needs sess->lock, which
is held during start_streaming.

On 6.12.122 with my local patches, a build that logs any IRQ that comes
without a session showed none, for H.264, HEVC and VP9. MPEG-2 was not
tested.

I would rather not set irq_sess before vdec_poweron(): the handlers could
then run before codec_ops->start() has set sess->priv.

> [Low] missing release-acquire ordering on core->irq_sess

Right in theory, I have not seen any effect. smp_store_release() in
vdec_start_streaming() would be enough, as the handlers only read through
the pointer. I can add it in a v3.

This text was written with an AI assistant (Claude Code).

Stéphane
