Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063427;
	b=Ewfc8W8fRJGBmpvqfowbvy+347Xs5tSlVwt3VKhWwlhqgiGzRDuksGCePqbjcqGlZPIZ
	 7+/JVy6s1Z3xz1026VouBzPgAzMp8AtYuXlRv2u9O2JFrEKY4SN3EvxLgsvP6M6mhz4zh
	 QTKgyvFp7cUjG87Lf0kdaIiCIeeZxcM//xu1iMu6gUCvDCYAoU+qVEomCri9PSFtMXurx
	 Ch6m+CMIUwwrrsE4fd8YCQgtDtHLHeKdiA4X2Fw2wg+vQnu5xkKRakLSwbwBrLkIX3Iwm
	 d8kHCHIBZNRpCUcpGJ7G8/J8jJLnwudzRjB/aLI4KgaazYJX6ULcBoORKAzCjXjNW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063427;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CdeoI7ldXl5Ct64md0c1rkPQZde7mDV+gauSkhhML9E=;
	b=nOph0FXYKHtbYjiEAn/7ZmOkLNLbLKSsOPL6RlzQIBiwKoIezpCundRa8f9lPvTW7E39
	 dw+iqIGFHfO+KA24OqNRdcTgpW9rEtWfx1NsrP8mTdSi4oqX0jnOCir1GgMvIUlA21iUi
	 kxHuWRvwGrKb0KSTksuDxLpQpdtNhswM7fcLcX8LR8RY0m1RNu5vJvXphj7AKpBWKaOqd
	 U5lS08nEl8Sj89NnRqVJAr8zh3ABYDfSBxwmWQ3hjgPY6USnLaCIvl4Fx1nEzX2D1QGrp
	 nLi1Tq8l8XVODG7498EX1++7LuAV0zLRtvpz/NvahppDIpr0F7c/KX11Zdy0HFAI8gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gcnQBsTK;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A333F606A337
	for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 18:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A333F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gcnQBsTK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063424;
	bh=2xxTJ/wrE4rJ/ie6dhh52t3XV3rE3NfQXWUiM97deNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gcnQBsTKL666eBQ9sl+euTNeAJBKsvteoQqi/aTesLdu57gj12/I3OS0tPj97S92e
	 H9MzRrBTj2bgVlgHBXouMxRAmaqxlC2/yzOKDewrPy9BiBhRvNRM78sPjVkFf4Dkpe
	 nR4OtrMb1XPCgQ27d7KMoI1OpNcglbwUsmPnrAVQTPz2l5vp+LdFx4vHuGxfVHGYTe
	 4CYSaVPbBKJy9Z3iWxihewmSSwbxH20q1ey3fG1ImCM+4oBwYfhZYb0ArArUeJEauV
	 ZOzfGRrDC2GwDM/A2ZJRTu4U8S4wMeKcNrTnwtCvtY6oL2xEvER/1FrmoGtzYPueSu
	 nlSApRsHbhVNQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 107AA17E0A80;
	Mon, 30 Nov 2026 19:30:22 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: neil.armstrong@linaro.org,
	Alfie Varghese <alfievarghese22@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	error27@gmail.com
Subject: Re: [PATCH v3] staging: media: meson: vdec: propagate devm_clk_get() errors
Date: Mon, 30 Nov 2026 13:29:26 -0500
Message-ID: <179606297681.348956.8298737215020804453.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260717030559.167-1-alfievarghese22@gmail.com>
References: <20260717030559.167-1-alfievarghese22@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Fri, 17 Jul 2026 08:35:58 +0530, Alfie Varghese wrote:
> vdec_probe() hardcodes -EPROBE_DEFER for all devm_clk_get() failures.
> This masks the actual error code returned by the clock framework, such
> as -ENOENT when a clock is not registered or -ENOMEM on allocation
> failure.
> 
> Return PTR_ERR() instead to propagate the real error to the caller.
> 
> [...]

Applied, thanks!

[1/1] staging: media: meson: vdec: propagate devm_clk_get() errors
      commit: 0f812d946bd6a9a0f2a7912c566ba4b5c746f67f

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
