Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585659;
	b=qkTvkmhHgVdw2+0OZN4I/WjXhDd5IYpaOQTxL9pAcxnN/fbVPPOo7GlPyw+NUfbmcfrq
	 R3K/Mp5mS9eIvB1t1W+sydFl8BkfnYX0/P61dp2phw7LhFvb6U/eUQyfAOzeOTO2pBS1g
	 jep7kHpDloQyoE5ITPfkNaYe1ydGpOTrZtxPGX0M7Xxxuj7zf9u7htjCNm3avuUTW77zV
	 JLqSIx2iB4coo0SLugjsjTtmshGYW/RJdPUePyvoeH+LJ7jc2kosKZsTlZKltB64FcSb7
	 CNJ/h/xippd/QbbA6fPNTngFWg4Qu2CVh4o5xYkClRN3a/DmQu0xeO1yLDpGrfMxD0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=elvypBEjhAf9dD+r+MN1yhrFxSDqjaYpV9guGS+7dZI=;
	b=4ZtrbdaEErkWGws6OR9H54qUlnlZcuU0OWUnNHLuTlyDDdwnaoXg4Tfy1X+877W3XjjD
	 /YoO4pb0HDYPNxilPJl6Cg55mYnTmkFTahqtmDmCoL9Is8bS1nJLAxVeS0bGYu8SGzjen
	 2g8ot1qY+ufrlkGotB86jMXIPdwflANfBZBS1+y2XB5oHgXYWxGlYQznAe20hc3wPq/e9
	 NOPU9UsOHTgeDWEiwHPiuOHIzK869vaEr6yw8E5EwxVH15N66Bp7G9l1V/OJmnO1QQ/xF
	 G6U5qb6TREIHDaIYqPLnfPC8SJoxts9qVXtiWRAibVO22XxHxATODKwyoFhgDzTT2vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XM8uWibp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2053606A32E
	for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 09:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2053606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XM8uWibp
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68093fbb824so1392520d50.3
        for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 01:20:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797585658; cv=none;
        d=google.com; s=arc-20260327;
        b=fqnT3H68/eDZlSXnHeapzNB+QQU4/ZGTuBYs3MR7LFd/XhD2Hu8oMY4AHCJiTfrYL7
         Ugyoe0y0T0kIhVge4Q0TbQS9OpgJd1n5xamtkeaQGfbA6NpR7LVma7LevApAZg4RSdG9
         AIphWRcZxb6PxOq9mKNf0YaYwWQMIGXdHn7sDeON2Ek4jkvqyOMOAj/t0LntAFFid9Ah
         chqxFZUtGzKBNNBTnL0chWal17S+zHxaXIFq6+NRA6RWcvPrqkkG6tL/+23JJ69ElO8B
         A0eZ7twRBHKtnV6X8B19xEtcQ06tgNwnSAbGVDkuPitEDB02oC9QLOBhd5ppbWLPkPk/
         o05A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=elvypBEjhAf9dD+r+MN1yhrFxSDqjaYpV9guGS+7dZI=;
        fh=8dPsa0A0Mb/THYgO1JlX6D3qbnHn1u0M2e/1C+Z6Pw4=;
        b=Xe6EL4S0M6hEPC0H0S3WElMPsaOrZekMsRpGJR4h7UFMtUUyT1kOAL/J2jhDDQpmD/
         HKjb8wDnVk6BPXa1V1KD5i9nU5F5D+PggPSPcpqrjMbtbaPDLIjtdQdKO0htlZF0FaHM
         +41sxoBMl0R0CyFwxTxW7cyxygFMZVuHEFfxDrtqHeF/ieJfse9Xy1RuNVJi3Rr+9WuT
         cNtIBuw7zIt3/TA14CLdYXtG1wx6RE8Tr83FZpiS2VJCqzsYkg5dVtTnCzPkqi90t1rD
         N6O0hdti1xV1R8VuvbbKzJmkVYzsedkiHE831nfuYhFM/iNZI10XRJ1LvR2YpLjQVAhm
         lWWg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797585658; x=1798190458; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elvypBEjhAf9dD+r+MN1yhrFxSDqjaYpV9guGS+7dZI=;
        b=XM8uWibpcLBQ5lNaDpMFxpHDS8zK9t9IUfNUCde25B1YcNeMBzz8fg1eiKhxJOqmLv
         1jUHpMj93Chjb5B5mNAlhw+ul4mneR8RVWUsYePxBqXmiaBPfB+6Ih7XEYS7kFGQG3/R
         bwMBbX3m9CU/19Tag2Kc+u05/e3Btar6XJ5y08t+ckcamHUB3NLiwMDl2UHwgb1gn12H
         tv3iuBlWq30Sm9Fh6WffJbvBLrhXVJ8P75HtCWr/9V7v+IPI/s3wchqL08nUfLJUCV7a
         +AF0BEwv+Bu8uuva0+OF4vbkrwrOm3i3PVMHbFLVrfNNbqaggInmPbScrbgmbYZHRXHA
         fd1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585658; x=1798190458;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=elvypBEjhAf9dD+r+MN1yhrFxSDqjaYpV9guGS+7dZI=;
        b=unvyYYL2dOdqneXTHHDcbRNibMyOZ5Eb7FHmuOEDE94YjK9Z4/8etLuk7N5ZTIF5HS
         FvkpKu3U4GD3UFETbCNKrXiO0oSI532EED7LROvNSKZg9RNTsinOJJWSocrOfOmV8n7u
         /uHlpXWVxSQUgMGEkMY1HEsx/57S672KbROAgHln6WaiJAqBahUuZ0uYopYuNaaQDral
         mma5Alc7oFPsz9ihgbJTSYrTjhWNLFuH71wrGSalUsKs0A9Sg0CN9U1BvXyYQroQzY64
         kMjQssCi6gwNVLr2U0Esq3MJqusPs+iyMy0s3BLFz5MlwCnkT5hGFmYof4WYYRX1bHSV
         5G+w==
X-Forwarded-Encrypted: i=1; AL+hErHXNPcwd33sKE7NKO2p/D4lHcV2B4E1qSadlkC6QC3GY9c53RazIlxnB9jxJGln2MuaQpUHZZSMHwdyZPFa@lists.linux.dev
X-Gm-Message-State: AB4q+uE3vJ2rV+9fNe+H3Vw8qKuRizPaqs+7aEloAiHQHrcOeLL/fLxL
	HmzjswglXzvFLQqtVqgxeNseFtSeYD0KED1JSXlM3u4ytsHqMHLKtDoVc4ZC9Daoq4ZrvqvSGmj
	zBRqxsda1Cg9xLQpJAPrxV3F2cVIn/jiltnzP
X-Gm-Gg: AZFdTZe5xfceDKvTx/QiMjs3DUdumtLkYcmhw+b8qoCoRprXm8t1gi8SSwdejibdpPw
	uNORBSH6tqL10DwXSn8duXmUlFWrpl/i+st2A8QfY+tFr2TIF68qd/VMqY9fLeNwDJsXmSjbpeD
	8ApJJHkAjMCuExiGkdxde6UblzOWizFC/kVjOFDwF/YDZ4x4nrJkoU756RGSTSifwgQQh+3ckR1
	/sQOg9S5avs1h+bmO+vCVF+yDqJ/+L1qZxblzG8h2TTYgEmjXgxe9/1IgpkU/8o+LMAcgTk02Ii
	o+b2aJk3SrJSfuQN6iZB8EpuC/d2XIFDnx+z2Yljj2LD5RmGgeQOzlbV+CyRAV2nehppyBK7OCJ
	g9lb80p0niK3DFlJCVaLeD2UcNwKPNPSpT/GcG0TJAyAoWUZmnnasz48s
X-Received: by 2002:a53:d882:0:b0:680:b867:8044 with SMTP id
 956f58d0204a3-680bd5d2d31mr1504691d50.67.1797585657912; Fri, 18 Dec 2026
 01:20:57 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261104205108.1041666-1-albu.victor.m@gmail.com> <20261105202110.1081296-1-albu.victor.m@gmail.com>
In-Reply-To: <20261105202110.1081296-1-albu.victor.m@gmail.com>
From: Victor-Marian Albu <albu.victor.m@gmail.com>
Date: Fri, 18 Dec 2026 11:20:41 +0200
X-Gm-Features: Aa3M54qtM-auwXB3-ZkdvtAthpHol66c2O68IUdx9NIGu0jh4ao0fdhNwBk9tQI
Message-ID: <CAE5KA-McUQ+feZ9v_4ogeL7wuoJhGKGMJmdCD4qEJuo4KW2eAg@mail.gmail.com>
Subject: Re: [PATCH v2] staging: most: dim2: add missing Return: documentation
To: albu.victor.m@gmail.com, Dan Carpenter <dan.carpenter@linaro.org>
Cc: christian.gromm@microchip.com, gregkh@linuxfoundation.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev, 
	parthiban.veerasooran@microchip.com
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 05, 2026 at 10:21 PM +0200, Albu Victor-Marian wrote:
> Add missing Return: descriptions to functions in dim2.c.

Ping on [PATCH v2] staging: most: dim2: add missing Return: documentation.
Is this still on your list, or should I drop it?

thanks,
Albu Victor-Marian
