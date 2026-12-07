Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655369;
	b=pAchops3OSrYjfVjcfq+mgsUlPtGeTnmD7n2ytt1BdwFatV6i747Mddkk4HnNczndwaL
	 zopPOtHU4W4exv+3OEemCyzvZJcSHsXObMs9lHaNtQonvlQb2ehIsLIfcSVrwb36iwaZk
	 jEaf5+Bf0vcuUiHykGeldK+Mdk43iEmYC46UdkkhgF7S0gKL5XGyHZ7ZMkvFrvtPJazaJ
	 Ft8F/dUYOcGeTOfgndJk9QF+dcNdfBvdMJVAyfhK3NqQcIaxLlWc+nVN38kqOZwllzpVI
	 Uvk+hI1oXEDSX/ueydHu2tBKk2fx/GAf8P0OhtDbBaART8mbh7S/aLdNPa1CUL8BIbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=jeJgRs3dz+qU4qxuUhr4oO+CUXTS/4yE83hPiEjuTRE=;
	b=bAeOLLqJyr4De6FRDyMqk+vNbyZWQ4fQOWkbB3Mi3MKkY3Ocq0ZPBAR2/YzvQ1b8N4Vs
	 msatpy2PyXmkqPliQBmNr9+DCUAuylakbwKZCWl8wO3y8KXwdupLIT9ZvevyNoDyCQ2OG
	 4MRvJB1RKR0kdfi1e87agjtTPICXs/nbqo/P/TXpLt0KLd0Y6IBO1MCc3u3wI0EtT9+Fe
	 ErJlW9wPXIWeQnCLVvUKX3zLi56pA6CuUrx26OUwNVEOADx3YAj7mysNXMelKj2SZyuZC
	 f0nTXUpD9V+E004KBQkEl5G0iqDk2LgZgbvJga7CoslTtKGJGYxXSvZBSCadNPQBh1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIBBK1JZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81207606A693
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 14:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81207606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIBBK1JZ
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67ea52372f7so3710408d50.1
        for <linux-staging@lists.linux.dev>; Mon, 07 Dec 2026 06:56:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796655368; cv=none;
        d=google.com; s=arc-20260327;
        b=Es97Jd+MHgsUH2y04AqgWH1v9k0LFCIjCeTtgSErhd+0SeVG4XZLHYe6uvWyZCfzCk
         E8LTAJ++yD+YNvS4WPSsu5Pj/5qRBCrGLXiv3x2Oz1zWaeTeNvxTOaZVtmgUs9Emuk0m
         aKptGYJw8l7A0IWptigCDB7MF0xAGWnoftksMNuCKHu83PyIbevI8GBM2YOkg4eoQ5Fl
         5k7IIvA6bCcRw/88FiaNWXmEYOdnuPmgYcgr0XoZBxtMUI6Vekqt3bD1vO58phgnED2W
         eZ7cES8XmNrsePzAs2bgn6F7ehdWxZVTlrMXqPdOG4qUhAr2CKlkGqS0aaI3rhCaAQ9p
         lGBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=jeJgRs3dz+qU4qxuUhr4oO+CUXTS/4yE83hPiEjuTRE=;
        fh=VmtInG0q+1BYHFmok3C9hpvEvqgG89Y5HDcFGovN90U=;
        b=rWv3Dj+a2lC+2k9nNP3DLrE5naYvYcXSRlBzJefsCJxe1QRs2N1ptiTBG/31YzGodI
         cVDATXQjP/yAAESeSYaaDq9AhQHSS0+RC+S1Ah9ZoB6RauU8g++Hh2vA6qwKbsIH085m
         sz+L6oFUVonBfoDbwq7OU8RGEUDQ640XHQ/8VbT2flOxBHzAKU5uk1GgplK2JgzjVNTj
         nEAi8oVohRUDNGSQ/YzwduYB4As+/1Yl8kDyxV2idY4HJ5ZumP7KPGVFlOLE/9oEilKX
         0vO6I+ILFjgB6i4TNQ5uUUTEpGCdZ+ngu2uqmDorIPWWZee7HiknH4mZ9//rvW07t3jg
         kEGw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655368; x=1797260168; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jeJgRs3dz+qU4qxuUhr4oO+CUXTS/4yE83hPiEjuTRE=;
        b=dIBBK1JZ51ilaN355+xDMHF1RqKhf56+rkr+HZZinXNuWlVbEKIYWdwO5yMJ4DMY+r
         PRfLgCq0nLlnzBON5fVtp94HaNwxdVQzrWFPRmBr0/K5MU74ZVy07HcjSH9CUTW60Sim
         PIIJ/RXmDHlrAsZ7+KAwAjCXGtllXVAZ9ys/OItH+hssIBlXR2Og+qzHqBEsq/VheEpV
         57brdbJEQiA/Cs9N2XHWzkSAbn8J5JvaPS8UbYDSj3Rha/iLKvu9to9/ENr0Hsd67yCK
         vXh2rrZlXouusrjOWUaIXk1rpDNLrIdCYUpSDeUvSObWgHXuxpXoUcSjD14IMK2/WZvw
         wLIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655368; x=1797260168;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jeJgRs3dz+qU4qxuUhr4oO+CUXTS/4yE83hPiEjuTRE=;
        b=Rik2sHioSwm8ex01aFDjxm5UNlQVj3jbHp5bCA4MkH8InD0kSRMGD9OhS+lH5c9mVh
         8dan4GnMG/FgXoGEM8tidu/REFAILX+hP8pPt+x5ojq0VXqHyMyoV0hC8tf6sK/RCPso
         3sZNc3ZXzmvqyqZXrHDpZaxEQ9ZS6WTwjZX7xJmbkCY3CwN6BKL/mdqPZpn8KzBMPXAO
         0rHK9u6mH2u61gO6L/Qj9LGq90Igx0TGH1znYLa2tC12kFDYTvaOpCIvFtriHfUfoXtV
         dhcCikXN/GKBZMbTGADTkGzLlBDslrcn1NT6VDnOcQ4STGF0ThO/WyyET7PaJ2C1Uj51
         iNaA==
X-Forwarded-Encrypted: i=1; AL+hErGfbw/6wZ6JMkIksS24sKp8DQR9em7eIFTFVn17Tjl+WKsqYXMz1u1rkhOc3xYnt8mMoZWmih8D2Ro3M9Cm@lists.linux.dev
X-Gm-Message-State: AB4q+uF9pQAU9g60n7Qo0uXFokCP4D5LyeUft+PsbLcUKFVtUP3muDrX
	UNAEARP6VCHpOcH5+MevNSKZOqWW2/s43NLOGilHG79Dld1elk8SM7hX5tdgPOxalKHNsddxotS
	lcEWFI+FoZETOZPPV4AJZ1Gg8tyMO3Qs=
X-Gm-Gg: AZFdTZfVQEYKHjRSY664FcPfIHcaiXp+z4G0I3Spu/uQA8hUs0cccExjqFQLk+asWzu
	YnC4djfz7PxN+kbFLo5+3eHMWnZRl7EnigJu0ZL3118GFxHcabdwGzoGVQP8Owv1/hbw4Qs4t/+
	XwLaCgzItAfmaTF60/bdsiFgGNQ1csmAB/LWlyDcI00ix+tpoQO3g6pHOpIt9058l7VNAcEhewN
	fwl7Vhio0rkUadNPUPE3cyKS5I1LV+YDFyFvKl8VZDyvisNbuyf4/H10PhMqgqGjYKMK9bdlTfB
	6EE0Sn1RA3lnd/AIMr/6AqDbaICzeNjRcWiTgivt/AOSbc8ooCpiS4o/u7o6qgdL0JwtQ+hLVWF
	8TzAD3iArkKuBDGCLxCQyHmfQkMHDDWCgElm5xzjSG8IbpCZSlj1ZUBH9YcE/GjENPdQ6kAljGl
	Zph5dptRYeCOhyJ1va7g==
X-Received: by 2002:a05:690e:1689:b0:67d:a102:b8f4 with SMTP id
 956f58d0204a3-67ecdd77380mr6549304d50.0.1796655368473; Mon, 07 Dec 2026
 06:56:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 14:56:06 +0000
In-Reply-To: <axbFBNY59tBnQ-yx@hovoldconsulting.com>
References: <CAE5crmTiX4GJ+BHry3G017r4U2t9VWT9Gw-cAyX13ZUrxDOkxw@mail.gmail.com>
 <axbFBNY59tBnQ-yx@hovoldconsulting.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?T21hciBZacSfaXRjYW4gTWVuZ8O8?= <menguomary@gmail.com>
Date: Mon, 7 Dec 2026 14:56:06 +0000
X-Gm-Features: Aa3M54rafBCONl4nvshNC3VEDhOPA6OtT9LiQ2cXKd1fxA3dovUyxIo5z9tW6VI
Message-ID: <CAE5crmTOADECX5NBY-+jKy_RC9KAVp4EoUb234AVjMsbG4i63w@mail.gmail.com>
Subject: Re: [PATCH] staging: greybus: bootrom: keep fw->size access under bootrom->mutex
To: Johan Hovold <johan@kernel.org>, =?UTF-8?B?T21hciBZacSfaXRjYW4gTWVuZ8O8?= <menguomary@gmail.com>, 
	vireshk@kernel.org, elder@kernel.org, gregkh@linuxfoundation.org, 
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Johan,

Sorry for the line-wrapped v1. I set up git send-email, verified the raw
email with git am, and resent this as [PATCH v2]:

https://lore.kernel.org/r/20261204182529.428-1-menguomary@gmail.com

Thanks,
Omar
