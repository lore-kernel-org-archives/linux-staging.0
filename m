Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687294;
	b=OABJEyo6kXg1hm6ib+8+VC+a+6rQ87yiAUemeE0DSySRP6Yj8gJamTEUbI/g60SMPUD8
	 4dpAiDcETvlJF9M2pSJ4GYGuGuZ+srYENM7zb0qFE1iYUBySEQScggIZ799OB9LxIVWYW
	 IgBLYRCuiGDOJ+aTMz7UG8T7mOPVsXdPys8SAcxs+al/SUfABSWCuumqA2imHRAOSSOux
	 M5jKx8ByZbemZcqidJ9nGSBBwqmJSQ95h2Pr4JBkJAaKrWGWcNovXV6UYAp4qMr0QT0nC
	 7HEQ0Fsg3Onk8Q2lDNJDzPMiZCs08gdelxVDgPBtn5QZKEAntv9PT0k5E96+c2Cb0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
	b=wd1bUgRW6X+ftZ/uysOJ45rvwJAbNX+FnjXVbuo9/c079j5GL0hAjPpMa65MZXXr5Omp
	 rSnTdndcjXUBNSdW6Mz0/hfqIu6AVnnuentEVx/UI9F4YPjtnEQaU7cyVcZwGpneADoc7
	 MrtepShGqNGPSrvCBk5vXBMkzzPjzUp9BUXIXKbsJwPcQp1yf5/xVqP7fAZUupM/7cWeq
	 VDjeXcprhWsQJI4dae66FcNg701m7mj7adHvOWGFs62pBmDlgGTmrApFbHwGn9kOhWnYg
	 gflPIRgYhXZFYcDxvzQYylhl8kz5/W04ErC/UtOQjMGTtZZ2/EuojvdoIvLxTQ4KcBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9cfOfem;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7015C606A333
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 23:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7015C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9cfOfem
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso4952525eec.0
        for <linux-staging@lists.linux.dev>; Mon, 07 Dec 2026 15:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687293; x=1797292093; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
        b=K9cfOfemLdapaofo/MJI3U8NUBlsxbc7WBZd1CWjH1g9p2N1rkxfDn6jzSf1htRytf
         qxzvwFP9jWHWC2yuURwqqn912MzUF3DBCXTS3Vuj0HyMWz3go5XvJi0lR+hU3YUL8+H6
         sxwQPq4VTfB8oaWe1uMC56EfmN0Wnqma5THLRO7BvKPuamr23juOb53xPpgL6v+aClgf
         3JlB2v7WAkmcaI9GmpM5EMK7CISyviDr/er6wiMRZwp0Aq/U0NUSvSQ+90DKw5DO/tZs
         ueYDz9Lx1UiWVH1pfd4YCCA6FQ+NvsEc8CHTrDDacogI+IZ4SLhNiK4s6A2KDofbeT+o
         IL3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687293; x=1797292093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
        b=ASY4j10oTCHwXLJ+cghm9Ihg0lI8snYqSiWFhIzyBzC96/7ectrM44OOQdv6T4FYqm
         V1grng4hyn9SVp4de6w//HTN8nvzvku1EAXAV7aFQvFaKW0MirCWVLPK23Hvo3Xjb21g
         KNwEFcCZJNYGlcvkK9Wrqx+UplZyZi2VhX+DKBKOka63X5lbeiBKYVvvqtBubu+uXagU
         KOChxGA6Of3lUQK8lFC/qkocC3hgOOHXAWR9YQOfHUgESBS44IrrhBb99fxbGE2185qj
         1moYJLUGhx8FMMHwnzgrLROZI2fbv52qa4U3nI3kzo1NlxTelqgzlccb0y5fHa+jhUSn
         VZhg==
X-Forwarded-Encrypted: i=1; AL+hErHDwH8Q8bHge45ukf7xxy4XeAxB+4W76oPBBMqYHtIOBU6bwuwk9gfQuuypexfZqHIdubcsfv1RuNo/FYRs@lists.linux.dev
X-Gm-Message-State: AB4q+uHNOLPuCXtYrxqOhvxJn/5ggA8QMHZbTYu7qPdVDAo2EKXq+BjC
	KSOzHpfVLgS3QT90QiWdwahH31Q5msReeWHrIqA+IduNoIlYYMXyFmcL
X-Gm-Gg: AZFdTZcQtpIaW+n2yafiGKb5WG/TeMzcSgy3V8g1EKVn7rNn7TGdHcoIledJkOaaJtE
	1gkZFaFHhzrHpeDGuOgmW6pnfhwoAJmcCOjv230IkmK7OxdjwzPbiFh8k7nO0vABWzU3wedZpj9
	zDciDD6YoWM2eUAyhT7+Wm/d8wzlFfXzWSxwxLnhlx+uFAD5jcUet+ywyfH61WpeD2BIfQmcOnm
	Fq86KrFTmKmScsJvtEFjXWhnb8A8Ab0ppNL2+pEwBiBi4yKCIEnVSufW7VHFuuvCJS55TaHuWlZ
	s7oEzztaCILlkgw8OCr5J3R6zQIGH1Ma5so+wVKNL1VwDf4nZ+s3V587FOZLDHZziRKNQOA1Tom
	9rX1Kk1dph9onMwXkfJ6T/3YpHbWmgmh2mRFfElH5wjxB9nflMxXJpmWDSTx+rbWRqUyJ/mV6rR
	/kbMzPu6qwpjJVi6+xQ992vz7SyPZiNEUycmd60x+79t5WMp7/IHwY51OrDmPOTYw1YBamPAeqR
	ZNfUNq677I2gk+GWH04D8Hgo3OT/G3etwGqFL+V+/KTJf2C0WTcMTIIF2QHcL4M3fPObuMRP3x2
	wDAhAuZ7uBLk/XOaAL+wcsJJMACRFkcyhJtemrkaKX2KQLCc+v8DdhW2K74Pm8thyvJuKWkbPKH
	RXEM4XNhgW99ggh2ZF6gRosznjSFgwLRfl68xU5D/PgGtjgh2LgK489Zna3U=
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr12992869eec.22.1796687293282;
        Mon, 07 Dec 2026 15:48:13 -0800 (PST)
Received: from ?IPV6:2804:14d:4c64:82a2:c2c9:ec64:5c15:14e0? ([2804:14d:4c64:82a2:c2c9:ec64:5c15:14e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm41278537eec.17.2026.12.07.15.48.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 15:48:12 -0800 (PST)
Message-ID: <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
Date: Mon, 7 Dec 2026 20:48:07 -0300
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/3] staging: media: atomisp: use kvmalloc_objs() and
 drop redundant OOM messages
To: Feng Ning <feng@innora.ai>, andy@kernel.org, hansg@kernel.org,
 mchehab@kernel.org, sakari.ailus@linux.intel.com, gregkh@linuxfoundation.org
Cc: ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev
References: <20260714225235.47134-1-rodrigo.gobbi.7@gmail.com>
 <a848c700-f1b4-4975-8c80-27b8c81160ec@gmail.com>
 <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
Content-Language: en-US
From: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>
In-Reply-To: <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/20/26 22:17, Feng Ning wrote:
> Hi Rodrigo,
> 
> As co-author of 2 of the 3 patches in this v4 series, I'd like to add my
> support to your ping.
> 
> The series is still marked "New" on patchwork and does not appear to have
> been picked up or delegated yet.  Since d178c7ca8fef has already been
> merged, the remaining changes are small cleanups on top of it.
> 
> If it helps, I'm happy to help rebase onto the current media tree or
> prepare a v5, subject to your preference as the series owner.
> 
> Thanks for taking a look when time permits.
> 
> Best regards,
> Feng Ning

Hi Feng,

Thanks for the support on the ping.

Please go ahead with the rebase onto the current media tree and the
v5, if one is needed. I'm fine with you taking the series from here,
as I'm short on time at the moment.

Thanks,
Rodrigo
