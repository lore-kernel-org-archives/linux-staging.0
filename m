Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223917;
	b=lxqXV+5B4YQ5M+cbvhuJ4lqqtdjPTJAC1B31l346Yoyf73uViOGAt819FR1yBNG3Qm5X
	 gthN5YBy03tJ/dV5TB+A+mGrDjAhHrBcVF2LSCchgyFeHiWtq76NF4hlu+vquopWpAIoj
	 I6DprpqKLJ/kzyLoKdTKCASDhQc6AJiYPuqVo5YmqPZJaT6FFUb6XiEL+c4bQhGgukWcr
	 xx7F5j6KTNAXf/uUCoX0IVkf3e2a0Si6TFCj21uiSZRjQYgBiipkl1AdQjii/LmdnALAe
	 hkgPi9MmBPl5lTsjZpVDgxMsl716lOyUhKtJYKFFxl3meUat4JsUHofi4OJ11hThdRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=B73SxD44/9IL3ddbs8iwRRtSbJXlkJjn0m/PR8HZLIk=;
	b=C7w8COzi2yMCDASxz+I460KM/24roRm7EqJJxKL15w5t63tFYdWIafeYB3PUmmkTzhH5
	 Dgu7Ye2rru8rLZpbKT0UCiT6ZdwXz8TS34j2GK3pASvYqi9xe5mQTjMhACFbfCW6hpx1c
	 5LGLvNlQEUZObu3oPNVfy41heeUbNPHjBxVGDe5cnsNFeRPPbBhqnAzIcXT3ibO9QQzaS
	 xhXIte3UnHu3nN1qYiTqhavDzElSpCntlYqdWgSOR2pruhCBNRQOyUoGGrO0CmQ2c5enV
	 EBcQ77GMVbEWEvOBj9vKgzu0zeSZchCMzE3CWqI4Gd1BVzI8VlE5nh5f06+wa9oJduw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGxmDMwR;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E928E606A6A0
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 15:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E928E606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGxmDMwR
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8414964f8f.2
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 07:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223915; x=1796828715; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B73SxD44/9IL3ddbs8iwRRtSbJXlkJjn0m/PR8HZLIk=;
        b=CGxmDMwRpOckOG1zuE10MITzGodTfcv9EKdCLqXSUYq3ha57Td0lD/L6YIEjCOS7PA
         CzA4Xs9lHChVonGgRhdpgy5tRBeDJNvIZLoZHrk7DRgOri4RdRQpGtSicG6IYHDWEr27
         CbnWCNMEk/iS2EWlccSWNnojEuO4suSOZ57fSeABv7ZPyy4xbE28+WuvdjxmYhypKeAR
         faJH+S0z+TcbdfvIy9GsdwiIA5yNaIKsGCZbMTNr4CDHGesE+2XygmjY1odKOw4c3rIM
         /tgIilyGeOKUlaQ23yHQkXJeoMqzGB3rz9s8ZWwz6pgBqy6G9jobIOAiuj2NEEYTK+XE
         SJEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223915; x=1796828715;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B73SxD44/9IL3ddbs8iwRRtSbJXlkJjn0m/PR8HZLIk=;
        b=1aWlON1Mty4wWMu3r3zp3iAYFdzJEd3uZgKYTB84gbrMCZYIaOF6q1cvA7RDW1gnVT
         HB+r7I3YtcfysN07WMHAC5mm9ip90M4ZW5h7vzaRzwkfqXuOU/Bt1Gipw7CBqYG99LcB
         OWxNuYFgDNvKYJFYutHAKSfBBc/qKXCcpFL1E9dS3qZOa5Er5lkyq3L/cgRmMAIfk8fp
         Jna2z+LxZc5plb1SAMvG8IVY2inbr/0k/wOpT4+JANHNFO3IwO7RKWb9SJ2EI3j7lmg5
         rZzz1/DABk4zAcxA6q7zL7MXz1znV5nsMjdPM/K2uSgJDNyDhQbV+iH7G+O33YNDXb0D
         YNqA==
X-Forwarded-Encrypted: i=1; AL+hErF4uHN0l9lhpXzv21D91/kXPx6RzPh75ISfiJII9uvPKXyy3+fD6XC1qMF+Yfnp7+LiEiXXcplFY01fjtHs@lists.linux.dev
X-Gm-Message-State: APuU4Z8sC7dMVaL4Of8NIAXiAIwtB/8gEVxY53YvmLm0O8E0f2GLfOvS
	0EOKayPIyqbyQkGIrCXfIPWKbH5VUu52lH/Ve1DVDJ2wGJwY5C/JmdAg
X-Gm-Gg: AZFdTZdRfeZxo4b+eVV2eMf/3RiYC6f+BGNIBjL/B85hq6I6KasA3aIVT/ytYl7Tfs3
	LHS53ZbKbtVAH50T3cUxyBZ8BEuUpvgq37jepVr9XzC7SRJjEdkqGP00e/s0X9wOQkt0VVNUIef
	AJ62vHdmROglXIX8xOKm2l1lf65sic7113YWw/2Kp79cAJ2uOBYx0OI+0OtEbO8M0q2sGb85m9L
	qpHYghW6BxenH4xcMez+D+JJ0sf9afhW8CHLbSn+ajc9/vUXL6tqWzHMYGBu+fsTm1gq/yXYKK1
	X5ttayTfFoVGf21c/FxjpYAQLapuNAzwbxuXTxYn+qIwZz5xmzyNU55XHLK0Mpl0Pmrzfj0TMYq
	a4kj6tl9DuqWSTOPoUn0Au5auUoQ/2K+pGLu8LsnqZRqib2wWMHEfoI+W5QTaZxbVpI8wcOYEKG
	jkc9g7MlHAtRmvonznEHOo1fYlF3MguSt2/J+q8sFLRvHeRMDsUyD3SjrtzYis37grXQxqQRO2I
	fyrK5097AmGXRnhpzCZuSgCI8PsyB0x5lYVVJ+JIqgW9zM8DBNz2lY140H75GEuJayWSNXJO5n3
	S80/LP46C4DDseac5SOzfb26fglplH1fILYCdB2WpVR96U5MLZde8FPUyis23YWH2J93H7Nup2/
	Bs4hfqT7lz8LV1CIw1pZpfJGpDslnZE+DQSg8e28eT59EIV0Yj4ZYdvitDtCP+4Jd0g==
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr79847205f8f.28.1796223915179;
        Wed, 02 Dec 2026 07:05:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm77762945f8f.10.2026.12.02.07.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:05:14 -0800 (PST)
Date: Wed, 2 Dec 2026 18:05:11 +0300
From: Dan Carpenter <error27@gmail.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
Message-ID: <axAzp_ANsU0bbCqv@stanley.mountain>
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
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
In-Reply-To: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>

On Wed, Dec 02, 2026 at 08:25:43PM +0530, himanshu bakshi wrote:
> From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> 
> Add a hardware-accelerated function for color imageblit and dispatch
> imageblit operations to the monochrome or color implementation based
> on the source image depth.
> 
> Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> ---

This feels like an AI fix where the prompt is find a TODO and implement
the code...  We're not accepting AI code in staging.

regards,
dan carpenter

