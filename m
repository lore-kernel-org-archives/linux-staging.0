Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423807;
	b=2qSinnjXpJp1whfA8gFoXVBaO1Tf4sQ+OSlkEoYkTyqO66UXDmoQ38l0FEoBTaK/x3rI
	 aijoiyQJJVsLK9e19eGCM36Q6MeTixdeEZZGxzWhStcJQqyQDapVQ/PCOmZ0k1g9RSUXR
	 /AofH1S2x9mBo1udHMDhFl0wHL0TzFaXIE90KMvskGTBJMBtOIYXAP+ElgHXlXZmX78Ye
	 pT+oEgyDE4nF8ynu3LHgZsrqo3RKjLlWNP5Hg6QlvBkY56gIdc/hY509AvtwovlfyoyG1
	 4ZY0kfdm5Z3ABTXTDGT/pRpE87fGX+9HN+mSW3vXJE5SNjGi7eEzP+Kpza2w/MJe7+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5G/mbkMXRtLl22/fpSYJwzaotLCqYOhNdkO9GqhGLkA=;
	b=YkOUQ+lk3AxCNQEh+9yTGIqj89A125x/9angE/xzudLvU16pQismtTpl5GixxPsyyyaN
	 lFAYC599WIJ6kV/HoKllWVWdDa/HItqv1dWF2wclBHVPuRchEiDR6D3XNFBLwFhehmyPG
	 IhujydpI8mrZBaSHbsdoqpZXunDOH4YBJmxQ3bwbw6riUjnzGmQaqeTOLuAHuGRGZnQJV
	 3//QtNdyNGc0t0R2UE7XQLhB9/IM6grEysEX5TkW6u3XKE6WSuFCt5zQq9488PuTJluEz
	 meHu1z6szSguzhQ9OZRVuYAzrVyLGRT7n1y3Vvh4710qwNB6+f4irbR+meDykbZiarA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcOCpikX;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEFE606A31D
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 12:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcOCpikX
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1494949f8f.1
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 04:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423805; x=1798028605; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5G/mbkMXRtLl22/fpSYJwzaotLCqYOhNdkO9GqhGLkA=;
        b=zcOCpikXcA7OZfVlydijfsPmeXi1J34bOgtdIqkwHCp9wS4HTaAwD5TyEl9TMG2qpv
         0uESDLMamLYRXeVdLCqN09jbo2stq01Q/RqO0Al9fWnwKkiAWnmYdAqcyObEIyIwU/xa
         5PLhhS1u4Cobq7HRWkNxiFDA+7/6QusjFCEAFJrXIppytcrE9cK4YN9rD1WmHgVWpRif
         Xc5PzJqPhfiLzo3Bv9cNrfUWO57aUrseQw+ZCIcQvDt3p36HCMUiS1AJBkEmvTuhttOm
         y9amSENQeGNz9uyn3z8gxEFWt/ZWrEF9Ra1iBF6Hs8Vp55q7DC/rHsEZVjnBADGs6Gc9
         vg3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423805; x=1798028605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5G/mbkMXRtLl22/fpSYJwzaotLCqYOhNdkO9GqhGLkA=;
        b=dT4MKeDBJ0tzocYkd78Cfu9Pmyw1NHFIrGH/DvepPn9ivSt1Kk93dqpbKIsQUV4Xvn
         aRpnAcOOp4o14LKGgC2uYTvlX4BWFa16iNyWko2WV7kDU0NyKgnmMcmHep3JEVOuap7U
         f1XxmG/m1u6J1KOb6SxPa7NuQnTgs7ku8k7TfyJGYyZU/XAar6YTDOcmExo25DDthtQZ
         YB7S1wUzjYKz/NUqLjvNALNQVVDYwM78lEUTRSEqPcojMZVl/CXI8nYKU4UkKDke1Xre
         6fMj9QMR/yWPowL0PD8tyyhfquUpqBJF8tT++L9ELT1EkpUtvGzjKPgV54T0L5ATb/3Z
         4akg==
X-Forwarded-Encrypted: i=1; AL+hErGyc4LNCHfRQ2VouRGhDAyJKrA9kL9/I9k31fDjIlZonSp+2svTf0YSQEJcokLRBeT8X/xtAZX0/mJ6TzJo@lists.linux.dev
X-Gm-Message-State: AB4q+uHXobTBNzYudHAUgTa3LGXp4JBNQcXDpotfmqhVyqJnBSZyylMO
	RCvtV424dvlIxgZQuIQJJ66CKvLdq+xer5vNcI4yTiPgsInHmsAEWf5G
X-Gm-Gg: AZFdTZfZd12yBo7bGsOgWDa93v/JsDwdyYXJeA97pSf8kbCyFa75+9PliqtDx2Bd6Bf
	SvqrXESxgOPGd7vhmsovy6TXK4us345gdNfbvPcgQjdsS9cTYuJKqVc28pLAI3qsgABgVbbzb3c
	8T1OtXvjilggEcwre+mlUT6UZHLxgDREcPqivrXttSUept84ZMU9B62eGSc3Ls9ZfTWvyAKX1k+
	lZ/lRxQJHnhxYJaTRcwkcYU1KXGytHJhPSdf2qdU6cyfsIkMplJ2cJ+kVozAdguVt7KDGolqMRo
	w3jtdxSfGAvDoWw22FRnAiYV+qWcR7tMUw9DZ7o2q7K9vq2A7HbUolzoXoQ2//snFd/hMUCmKv1
	cchfry6/R+CX0Jik137ZGK5uDwsispNWGLpLNAORqVLKdL57QwNNdEgEinXSTGiX9YWFjn9Znca
	af3Rk5sbwtC6apiMnfyYxtav+VOEvQ+FEoxdEQP7HEZ8iBCs5ojdBEPEqKlArPSfwiO/B97AW8M
	zWjvM7xKh4tVDBd44+YHtUH08I/J52LS2dD9SS+EUjaCKEkAEIyQ6EyCYqtHh2NYzrYgKuduMas
	1131JtWnwE4qbcxUlN59kTw9T3DXYWz8SdS2H0GbjVTrSGbMaOMSTELVF2j3n8iNSGOzqh2gayv
	/vr6dz8FDtfj2RcfKK3zLRq/xt6BFzRwqFGnjzJFz3WiOpB0OVbtAoovem7VFi/xBldwx8lseLp
	P9NeFzggbb1hVS6HOIqfox+7sFy7fjmdRXQ7w=
X-Received: by 2002:a05:6000:2f8a:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4ea7f94d48bmr3930466f8f.27.1797423805045;
        Wed, 16 Dec 2026 04:23:25 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm5526514f8f.8.2026.12.16.04.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:23:24 -0800 (PST)
Date: Wed, 16 Dec 2026 15:23:20 +0300
From: Dan Carpenter <error27@gmail.com>
To: nihil-sum <pxyforeverlove1314@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mike Frysinger <vapier@gentoo.org>,
	Sonic Zhang <sonic.zhang@analog.com>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	nihil-sum <dylanliu050903@protonmail.com>
Subject: Re: [PATCH v1 1/2] staging: iio: adt7316: fix adt7316_set_int_mask()
 mask and error handling
Message-ID: <ayKCuOZPw9IHAIo2@stanley.mountain>
References: <20261216111122.166865-1-dylanliu050903@protonmail.com>
 <20261216111122.166865-2-dylanliu050903@protonmail.com>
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
In-Reply-To: <20261216111122.166865-2-dylanliu050903@protonmail.com>

You need to use your real name.

On Wed, Dec 16, 2026 at 07:11:21PM +0800, nihil-sum wrote:
> Fix four bugs in adt7316_set_int_mask():
> 
> 1. Define ADT7316_TEMP_AIN_INT_MASK as ADT7316_TEMP_INT_MASK |
>    ADT7516_AIN_INT_MASK so AIN2-AIN4 bits (0xE0) on ADT75xx are not
>    stripped when computing INT_MASK1 or ignored in the mask check.

Why is this a bug and what is the user visible impact?  Split this
patch into four patches.

regards,
dan carpenter

