Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603684;
	b=kCbJx8+BN7MfbgYIpeCImguZeBMEgmoo8BV5YR0w+PYhjYckP7Vkw9vE5VzdvbEieUgC
	 57gne3yoVpi/xVYpBq+fN/y1SjJarC29KEYWGv5B0g074Y9OeC7cOx0/CrItGyfudCNhb
	 qbdtTWoaQQ9z+0nNKI6vkhP0jtdswVHcSdH7kBDX59qa0iFXu5QuudBSX5G7f5FsIBcqR
	 AZjOLtAJNELwR2QCKx+sG+4MTwO4AZdqOtWQdG6agOmvxEw74hb/mxq68U8iELzTjy/a5
	 o6rmb3lfoqPnSIMutKqnJwbIIECi+U7RHWOgWTcVseWMpSKXw/hBuLNUGTrg8mlc7Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bI4mBu+MbsgQxCywm6AE+JNxa050ZMfQ6PNDQ1IBoTI=;
	b=vjWt/MLUZTrimcqQtCfaBjRGCPSk7BzHNzZcRUe/n5IqB27qconED7E3tOsfV40yEQ6u
	 JBbQPR1icY09TfwkuxbueKuLfHZe0vNodxL0hdVLSJn5ipjYCGw9e6ER3bImYt2cGAHoI
	 gEPljaHtw1T79hUZf3aSEjV3eVIWKkwZTXEMKUtoCzbyDoMTy2MqifTNrm5ViSnpM8FJQ
	 Bd3WO2muPOyBCZQY5PAepiHzl5HJvmvrV6OCIe7XpT26EDz55dfTEBACgsv+ASsYY5V/H
	 nVs9Mvz9/+TnDXlo1P5tfKZ1yEqXLeTN42AkaicpIHCe3FCA+njxIv+W6+OXQ7ZNrDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gziuOVO4;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A4E606A31F
	for <linux-staging@lists.linux.dev>; Wed, 30 Dec 2026 04:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A4E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gziuOVO4
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so8105580eec.1
        for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 20:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603683; x=1799208483; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bI4mBu+MbsgQxCywm6AE+JNxa050ZMfQ6PNDQ1IBoTI=;
        b=gziuOVO4wyT4Su+PC9Q4FOfxtGB/Ef1Na46Ma2FuzJ3KZ/P1uFKGRoV2q48ftkYIVl
         5F5fvoEkVts/6bRwP+Bw6VNJ6//8yR2yjQq2Ek1vIeXnBp4HqVWh+oliTQGhjjlzdD33
         kZV5F60Qu4DOzk9e5Vbpojv4yxOqhb0xJxKenocilUz16qlS9PemZjOkB0dj+1h1wu6r
         PCLljRaza0Lp4jMVzFcKvcrLoyXihFLRaOTv90d9a3qqvZxazk5H/OtARqhVa/P3ZAgR
         8TMtk4aZMAwdhTIxIDEBZ5+8Cpkbm3Wu87mYzFHPvVozf3aJbo3naDC5UM1WSlHuet+O
         VAoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603683; x=1799208483;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bI4mBu+MbsgQxCywm6AE+JNxa050ZMfQ6PNDQ1IBoTI=;
        b=oGfqH/Gjdcx6ItVyutgIEFQ1Frn8WCb37b7yweRWzuhigGOGZJeJUvEOtNjCfSBgac
         DTxW4n6ygJQg/Igeiw2OCcVmVFo6ZsrWGjSZWdJ/wD4h8wtdxm3xBAgs6Z/DpcaTMli4
         00f0VuFaqGTYqiIbNNklhWIuy+FkiOl6Mp7TKDTpHqlceumTR6h6QQ8Vn/F6toekb1u0
         SYjIUf84sOi+6sTBnmVuqs1Bu6HU3BE+DhRRA4yOUp65ftLPi2SDPUJyaElN+Tj7iGWn
         l5ChycbxOE9uPKKiqvdl3JFwWfQn92XX7IeQwPONsRdir14bWhO85vnZN+ut5dmxDwBY
         6/Kw==
X-Forwarded-Encrypted: i=1; AL+hErFp861JIhVdKB4+EL2Dp5/Yr1Dwuph5pepo8vtYOTRmolGdCr8FjbUckmPpcSX+mMwRSKH7akiIik45Jw91@lists.linux.dev
X-Gm-Message-State: AB4q+uER36+sWEO/+S//kaPdLqpsP/f/Z192GQLkAv9X7yGDUc2z2kzr
	G4E1BlAYHMNYmcOjSnz4l2hsr1fFVRfLM8MfCijk+JWJtFH25fVILheg
X-Gm-Gg: AZFdTZdjFRS6G/eKOyr7EVEzVUAY3lAp3Q0+bEz5YrT7KDuMXMggrR/+aM6AWY0AjJ0
	7Eimk/CR8zcy7fahT2E+LPrym9ONdrgpvbPPNkSeEzN2Dn9upSeYheDEfWyqgmdd4t00CJYWbu1
	EU/x/lsr2s/Swmd/gNeG8zRx3uFM1IzfM+2HjsnIGQaWhPxv9Ah9Gdfgu4u6hO1aDnVkf594RRG
	DuEbVgXLmM6oTAmAIrUiOsYPN/wjC682yZl7wh118Gfx9dN9drH2sUTlVOLl4s8mEhM29/e52Gq
	LbuaGtVWCd+f3swPayrdq1U/5eENHL72U4sA96pZtFJ9TBlkI7/IUd/mjx3m5NiL2G41n0ox/XC
	toE1UMbGe59lVVQD2bk+Mz8i2U0bdV+NY1gXYBJEhIoV7L7RV5S6YmEjqkFRsP8mFmr/PTAIp7w
	VNRESQzAGfz4Kkp7ymYUaioHWK5iMqIoemaAh1HYth0u0GHj/8epXcjxIEEJZwlotvFCXP5aETv
	Yjdsvxr8sJ7TZT7yiFoC8B/gTcZ4qEsXAEJYQhxJhD5M3Y6OzadT3QDQVz0BjLYLNRM02uaS3CE
	So3HFTS+bQV6Xho7AuKNrjHcczmS8pZxNOxYaGD5jCa1M2pvf+7MxRvANm9MNPUGnPce+OUYMHW
	btMJZ/Cu3vGAttDooBFitxi/wqdQVFseEGI+gGEyKw82daSblh2w1y3oNHiapHYkqNEHRRFN2TD
	EEZQmW19v2aK1rrrMiVVR82Td068qRgQ==
X-Received: by 2002:a05:7301:3e1b:b0:38d:36bc:73a3 with SMTP id 5a478bee46e88-38d36bc7b19mr20720137eec.23.1798603682542;
        Tue, 29 Dec 2026 20:08:02 -0800 (PST)
Received: from carmenere ([2804:1b3:a940:7726:afdc:8e85:47d9:6945])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm62029134eec.8.2026.12.29.20.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:08:02 -0800 (PST)
Date: Wed, 30 Dec 2026 01:07:59 -0300
From: Ellian Costa <elliancarlos@gmail.com>
To: yashdodia.work@gmail.com
Cc: parthiban.veerasooran@microchip.com, gregkh@linuxfoundation.org, 
	christian.gromm@microchip.com, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: most: dim2: fix DBR mask for 32-block
 allocations
Message-ID: <azR88-7dmm4sYj6p@carmenere>
References: <20261229-staging-most-dim2-dbr-mask-v1-1-3fb549078719@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-staging-most-dim2-dbr-mask-v1-1-3fb549078719@gmail.com>

On Tue, Dec 29, 2026 at 04:57:23PM +0530, Yash Dodia via B4 Relay wrote:
> From: Yash Dodia <yashdodia.work@gmail.com>
> 
> alloc_dbr() and free_dbr() build the allocation mask with
> ~((~(u32)0) << blocks).  DBR_BLOCK_SIZE is 256 and
> dbr_get_mask_size() accepts sizes up to 8192 bytes, so a size
> between 7937 and 8192 bytes gives blocks == 32.  Shifting a
> 32-bit value by 32 is undefined behaviour.  On x86 the shift
> count is masked, the mask becomes zero, and alloc_dbr() can
> return an offset without marking any blocks as used, so the
> same DBR region can be handed out again.
> 
> Use GENMASK_U32(blocks - 1, 0), which gives 0xffffffff for
> 32 blocks and the same mask as before for fewer blocks.
> blocks is never zero here: alloc_dbr() rejects a zero size
> and free_dbr() is called with a previously allocated size.
> 
> Found by reading the DBR allocator and tracing the maximum
> dbr_size accepted by dbr_get_mask_size().

I checked the possible values for blocks (1 to 32) and this seems like a
good cleanup tied with the bug fix. Just a heads up: if blocks could
ever be 0, the GENMASK_U32 would not be correctly defined.

Build and boot tested only, I couldn't test on real MediaLB hardware.

Reviewed-by: Ellian Costa <elliancarlos@gmail.com>

This has been there since the driver was added, so maybe you could add
this in a v2 if needed:

Fixes: ba3d7ddfb5c6 ("Staging: most: add MOST driver's hdm-dim2 module")

---

Happy Holidays,
Ellian Costa

