Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795892332;
	b=TazTxcQ7ktztiNnrJWmsgSOah4YMEFNWPM26AU7Ht2pNuMYB53N3wwKT6skF5WF9nQEZ
	 jcZgt276brYpVru6HJVDfaex2Goq4fWJF8JYGe1jYgYa+/7jha83LI/XQ8qPqcmXoi/3G
	 M8PbauklUU6EQ5KaprgMB6UUNIAwOX4sXPCu+8dQbHSjJJ5LFXbwA6NMuTBaTbweFCMLn
	 u5Gs7zGnYItLJT/5+PlCqFclRNWzRtlU7Sy/e+Lm/WcIupF167Qq/XpfUZz2ATJQbGHSr
	 RN1n3jkSH6KCBBLkwh69ehqHx3UjOi0RWNBZ2XuFYQtGzMRBeS7YUjPCpqb7STL3gUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=aD4rTXdsn68KfucIZLF2ArLa4ob32Rm7vZ+qOJ10wtw=;
	b=lgt5rcpY8lHjzRlnDNLwhOz0SjDaanmG5jbjU/mnlVWpiKiaEQ1w4bH80qiMsF7vWD6h
	 zUQsfvnvZBoRVP8B4Ss7rRSfQraAXDG4RmkXg1PfjyEDgNbM0fqCobw3EgOSsb1oYxeuo
	 pbyBHi5VlBnrlRNUe5xFWSiLiDesg7QeDmAGWUEKfaJ0BR5pMz/WMIvaHIAT5NPQecboI
	 orAx5G8SCUemG4gKtpapTrbzs+4sc0obSRWZMvQc25TCtp2c0D9/hC0juN6+8rURUT0z5
	 jIlJHN8U0cDm441TifdwOSVXAEhbzw7Mkyx79j30HP8irbVKLTz422a0sCg6UK/h1HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZOCVIDf;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376D5606A321
	for <linux-staging@lists.linux.dev>; Sat, 28 Nov 2026 18:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376D5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZOCVIDf
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9213922de73so63777336d6.1
        for <linux-staging@lists.linux.dev>; Sat, 28 Nov 2026 10:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795892331; x=1796497131; darn=lists.linux.dev;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aD4rTXdsn68KfucIZLF2ArLa4ob32Rm7vZ+qOJ10wtw=;
        b=hZOCVIDfCZF90eqyVUYLcmMBUr4tD5J/cr9gr1BujdXysmHHZCzbQAp2/8MDLhfhSh
         ECI3geu5Bk3Ax/jUK/7BwLhgxQDhHqkiJWaFiyT6BCK/odSDKwW3RjWhde9kV9OSlshE
         jPiDsa5d8hXxYL0JbzCG4kH9Vp6JfrJF60JoEArZ1/qF1AHmjuXlFM3u8PCjl+uFr7Zz
         Hb5Dpk9vg+8V6ehAvMu4MIAKzlPNAq/A8lu/Xw3fhVHenv/07TZZFBx75N8ZDuhVYoRB
         /8tUNeWfqp55XDA9NU4qRDEV0iW481dImj2lyL0D6Wl0Kdg+pjGg0KswwhREEBgIzteM
         xlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795892331; x=1796497131;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aD4rTXdsn68KfucIZLF2ArLa4ob32Rm7vZ+qOJ10wtw=;
        b=f+VmFR7/4URYfMpgd3lWDcbBoSlubxmcJIhioB1IB4iJtcZUiWjsGK8ykMrL9a17j0
         mko0w7IHVxElt3ezmNfKg70mBEzFaPKPu8XijOCbhSmmGVCMLRqsw42BROeYnuIDXlyT
         AG4zNjC1pNDLnI18NLHO65sw3sxvpD4YsO0D0daVRShD1swtJk/1ssH/bnP7xg5+zLfP
         xMaCLKiIPDMYzYhn+ybN7ndQuhtWpeBa7ExjNLLfkTetIbM+EbmiLce1PLddz4pJxM+7
         1ro0e6LueeALsSXw0iZ52GnoTMDcHVm6pJHyI3NXs4puX+enGdCfcI8rCgxjarEX/afI
         k+IA==
X-Forwarded-Encrypted: i=1; AL+hErFI6eiuiG1bu4OK7sERHymrTZctna+aLJTl/6No2/g5GLjrp8JP7LB6jGnichhHRo+6MDXzV0iUUhtH7qG4@lists.linux.dev
X-Gm-Message-State: APuU4Z+wAnt2nWEKbJYbBX3jem+R8j3XAQpTgb2cBp+rZSHV2LPCNOIq
	SSiRw7xC+Y5c1Y2p+12CzQcWDk19QCMe3mei0pub7vT53eBi5TdX8Wya
X-Gm-Gg: AZFdTZd2T7eGR5ggLz/RZQ268K48XgkY9C30SQCG7xhvxcISYU5e4LAzlb2Ymv646DV
	HcdXy3E4PpsDN1wzp8gZrUafF3nciArgSyapTbzNPT19qolaLWUw2jBx0ZXPWG4PL+W9lWCvhUM
	u9g/X9Y+VtQub7+wGkOOXN81epmd81cKS9pORU9VqFOeIJmyS265B6IQRcb0bMFSzI/aZuodmvQ
	52Rui5/ovFamMEH7A2xzWXBJvlAfgH5xGEN6QIoq/mnRgPZUsaTl50eGYfb0J5HI8Qx0Y9W1zC3
	wumXKWk4GeONIpiFdRkdxH/dgUP9GQ8GECmkZzegEJM8CCc4TR/vhDNhU4Twd6EBuMUg9kh8J2g
	YQ31PQqRdSYj9NeRWWutp7Fbat1BhGY6Gnt93awFMTM9GGHBByjyQ+ylFYC8rMWOy7xB30Us+cN
	AMsLTegRUOO4+9XZ9Z7Y5iAxOIZib1Cozy1PtmRXVAIifTGAJyQAgvc/RBi9Fvp2R25SQK4AR6+
	+2wNF9uwRfQ1Z7XLFB0HKNCeoGByiaCfpxV+z2fBA8ybHlshgDZYH7mbMRKIh/Btg+9NC8b0uQI
	rzL9qpGSWMF9RQOhsCCS8ImDc7JDbLc2IDDSOZvz64uY1lMkJeuVuMWuuSXZbVdTvB+c9MiENSK
	etlLmIcz58L0CC/OcoR3mDmxHdoUTcS6xTZk3e2WknbaU
X-Received: by 2002:a05:6214:4704:b0:921:21ed:f9d5 with SMTP id 6a1803df08f44-92134af8629mr451470106d6.38.1795892331142;
        Sat, 28 Nov 2026 10:58:51 -0800 (PST)
Received: from smtpclient.apple (138-51-64-220-lsn-2.nat.utoronto.ca. [138.51.64.220])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm249639316d6.37.2026.11.28.10.58.50
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 28 Nov 2026 10:58:50 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] staging: greybus: fw-management: align arguments with
 open parenthesis
From: Felix Huang <akafelixab@gmail.com>
In-Reply-To: <awqSwYyS4KWsxaYL@stanley.mountain>
Date: Sat, 28 Nov 2026 13:58:39 -0500
Cc: Viresh Kumar <vireshk@kernel.org>,
 Johan Hovold <johan@kernel.org>,
 Alex Elder <elder@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 greybus-dev@lists.linaro.org,
 linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D7833FD1-FC74-4783-A24D-9DF367912EB1@gmail.com>
References: <20261127-greybus-align-v1-1-4c096948e389@gmail.com>
 <awqSwYyS4KWsxaYL@stanley.mountain>
To: Dan Carpenter <error27@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Thanks for pointing that out. I won't be resubmitting this patch.

Best regards,
Felix

> On Nov 28, 2026, at 3:37=E2=80=AFAM, Dan Carpenter <error27@gmail.com> =
wrote:
>=20
> On Fri, Nov 27, 2026 at 07:24:15PM -0500, Felix Huang via B4 Relay =
wrote:
>> From: Felix Huang <akafelixab@gmail.com>
>>=20
>> Align multi-line function call arguments with the opening parenthesis
>> to adhere to the Linux kernel coding style and fix checkpatch.pl
>> alignment checks.
>>=20
>> Signed-off-by: Felix Huang <akafelixab@gmail.com>
>> ---
>=20
> You're working against an old tree.
>=20
> regards,
> dan carpenter
>=20

