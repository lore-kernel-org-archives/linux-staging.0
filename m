Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482975;
	b=5d97Dw1kwHEtGlavgdzV3w++b4AFiXrzYyYzoqe65d3p6O6V7aZmGvFJekJRbXSKfYmS
	 d3gasFFfQsonxA5PIoNsy8XeD8jFmwj3BZ2UnWou2IPWH8ikni+7acgBLJ6M1zzo9hgEb
	 EN2cDuqIDrPv8hsYY6m7gtt1LtuLF+hbHAqV6Z1ozD8elPSb3yJ2+xXuoL5/T46lolQLj
	 OyaPaapfrmQKp0BajEaUEBvGAA6x93lWJcRorAANuVINyW4qCznQiXB8wqD+IFfN2COJU
	 28Smf7blhal8C9IUVBLsLOmcY3vkUlvGYaHiN193UBddrk0wbbwIJ69KoFMLTSwxKlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3AMQZqpY7lKSOmHEyhq2QILmp0ym4Zkg5P8R3JKmhUw=;
	b=wSup7NXpyvuEBR7OploGbyUuypYqV5ZSlTcE7+xaovWOKwDEBhIbBVTwFrvEylwF7ysk
	 Q4nuRA+5PsbFlyEKZSkeflwMVNmVeMXEGwUlEJgWI5aCCAiqKeA3RZhtHiByyt/kZI/mp
	 FS/Yxd8Uan7wQo5zrq8E6f5W/3wOFnUtwB7PN9tBBfdDWrCj++tr5XDwezenUsAMXU1xA
	 5L9FFyY2cbeoWl+J6AFWJm9dZ1Rrwi3acSBJ5HkiGPBlcaKxf39j+Jf9e3NdhWFk6VlXY
	 EFm66KBMXzuPgBUe+J22zhuWxrXU9W4Tx7tR1o2xp8J+un2CvznKrPSy3sKKXnXbrnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aECboW18;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CDE606A320
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 04:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31CDE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aECboW18
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680a9acf9d3so285166d50.3
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 20:49:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482974; cv=none;
        d=google.com; s=arc-20260327;
        b=KhuqjdCTYYL9vPiPJhvyylphsPHrS1u4vWB4PShGEJ/3vPPUgH+J3VPmuNHqXXjhZF
         JaiAiPjNhp8s9XZKoSO6/CfnbZW48TR4S8DOoy4m2P88ap+R9WIhKicuL9Nn1P5Pm5iK
         g43oIanlgCzBH8Y1S273IRY2dZ6rB1wP21SVVLTyd40jEGgJAreqwkEEV3ijo1Vs/CWO
         SGSyrt4gjaxpMMAyDCRdeHPs/U7HQMfUKtGzInCe7JYfnBo8TM8iw+W7aTMPlRu5JaRH
         /p0iT/eHAWPdLNsKL9Uq2ZGcjlivYiqI5284n6P9yh+fMh5hriq/Bi7kI+HRVxpzTFfV
         g1iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3AMQZqpY7lKSOmHEyhq2QILmp0ym4Zkg5P8R3JKmhUw=;
        fh=vD4I4UBKiZOIhHKbP33edRoZ08mzrEei1ajBjud06IA=;
        b=icoqjPUEZ6hjcxnPtPD/PvNfMpF+Q2qr+cvK0CwAqUuiQUVWPP0QqGAOtRuohtKtjM
         XCDS+///6sdm720WdqWoi9kJ5t13qUfK12H40UdrGY11MQprls4KMY1On+nVydNPnGsd
         bwmvJLTt1p2H7Y5VVcmKf0NKasHzwxn1qyw4IRSiT0QM7vGHyebQImsNKMV+LtRGfm1y
         Pn29ZlZRsYBJf+XM7ksQ5hxhuKF1MUdBXL7G1OW3bA+5BOv8X3gDXBG7V2BaTiMfQxwG
         Nm1aUwkiBjyYp52+s/etNzau+5xst39t62PwGio7kZKzKk8eMwM1bwFn8WQbM839zL1j
         WvgA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482974; x=1798087774; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AMQZqpY7lKSOmHEyhq2QILmp0ym4Zkg5P8R3JKmhUw=;
        b=aECboW187zPeh5iCdowGFj8uBWVSMo7f8j586YUR9QMzn2WpQH/V+gS3UhQm/XoaWv
         ftGl0Uhb/HqBXjaVt6oLpHKAB7ESRus6fAV9d9R7NvKlAf4X0l9lD++fd8wogljAZ1oB
         KMyMprx+jcmdg/ZuUr41J7Oak0GmC4r6+KMcHa64fqz7/0efB+5hrC5FbSbrXbwVCGKv
         lN+kswFwqBIDN2eWsR7S1shWPugy2GEh4TZdt7mA7knWhQNzuB7VZaxkIn8iUJnoqDO8
         XBYp99uDfgr+vXYKS9C3wWj9lGGjaDV2SGMnIRhaq2tP5rQrjVc6zc4nC9R1URFpdfmM
         9GUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482974; x=1798087774;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3AMQZqpY7lKSOmHEyhq2QILmp0ym4Zkg5P8R3JKmhUw=;
        b=gDHna6nTRUi/mRaohAaxOL3aH29U/xVk099ulXm6WnizU9bWH6855M9rqmIzEJSGCS
         CBN3SeSAdp5ZID+EEHBc8zjutf5D+dS4fLtqyd+/sRwJ5k+HjIgrcTnOrpzSOCA1HdV1
         QMhoSh/SPImQWRZWBFDsh1oyPSCrUMQmud59JeuTCHCH3d0nVSPg3DAXFE9yCg0/7b9k
         2e+yvREwuCEPa+fYN25xJJUC7hy+5DEumWvo51c5sLK9FBttnT6OdqYIrzIeofLbVYdT
         l1bIhh9xp4UA2nZE4GjmUIeAOGvSKpEzNzDBqYePZWhmNSEZobSdb/WnZaSBJ4kvQSSW
         SQTQ==
X-Forwarded-Encrypted: i=1; AL+hErF1xmOirUEIFedLu4oDY8fkXkPP6d9a13FHPsHqoiRF3L50K/VarKKfoFmooqkEAbq8ygXoSjGEVsZQ/G0R@lists.linux.dev
X-Gm-Message-State: AB4q+uGjUJSlKgNnZLG+67F8UXDiATw1q3PZp3QU0rMvksvpVdyRW8yu
	XbKjfnNLna75YOYFxKE5AoMgEDgpKO8h+Ovf6819vyaJj69BzMb1csnr7e6UjLj5Nrdwp0jsEw0
	DW460Q56Zltd2y6vu5cpV9Xrjwyo2hRw=
X-Gm-Gg: AZFdTZeJMvgVg4BTryXS2ySZMJdy9Tu8ounBGVW9OtHirrgTsJV9+Nsj13KNsxJ8+Tt
	3zyeYNLIyX5RHLmLpThUaORNCq403lydCfkLnwiXoK4X37kJO/bnY384d01YAnBDlE1LILZzyA7
	wGIJdte6OtqSO3yafh4yswuCS97akrBHwO5UUdhjq3+Dxo5jDxx0PCIdbK18n9vFBdXWP2Enr4R
	7aprTblW3yFCrKTflx9sRGeknCWPv6iwfCbKVTUfp/gnOUt51eZov/TV726VfuKtS0YbY8Avr2r
	1mKv6LaL3jhlLQB0M/yDWTnyQmvhYf7nq8PpF+ViVZL/jMgI15Qm+snd+uby4yMm+8fucNecbhn
	xQEf+hmRRmZCTCBMwtxuRmiwQEdTlp96F1MhVn9Gz9rs8xa08bjUGO5jzarf06nMmBtvvPVkv0y
	LSpzZsSy5sBg5Cdk7UpBeOeB4i87FN7747PrTM80eReB4dMzfh
X-Received: by 2002:a05:690e:4846:b0:67d:bff8:c40f with SMTP id
 956f58d0204a3-680bd5abb74mr162512d50.24.1797482974228; Wed, 16 Dec 2026
 20:49:34 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-4-punnaysharma805@gmail.com> <ayA3nEYZBJBQ5KHE@ashevche-desk.local>
In-Reply-To: <ayA3nEYZBJBQ5KHE@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 17 Dec 2026 10:19:22 +0530
X-Gm-Features: Aa3M54oE2Lgk2ZJ4ds-c0GCPB3gmiGf9bsw9rZKHzLLMLuvpKMRseVNTv_E9fpU
Message-ID: <CANw-i3ns9P2OrwH2+0bQ1CGaJ9QJ_HS0dwWgWs+u3JbeFteyTQ@mail.gmail.com>
Subject: Re: [PATCH v4 3/8] staging: iio: impedance-analyzer: ad5933: fix
 settling cycles readback
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 08:38:20PM +0200, Andy Shevchenko wrote:
> > + } else {
> > + st->settling_cycles = val;
>
> It's better to treat this along with the above pattern as I said before.
>
> st->settling_cycles = round_down(val, 1);
> val = (val >> 0) | (0 << 9);
>
> This will justify the change in the last patch better.

 I'll implement it exactly like that in v5, and patch 4 will just follow it.
