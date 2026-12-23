Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010923;
	b=ISqqxnmL+hKBDToDv6LWzJ6d9NEsP1QURZnAVdN1nINqoR3jV2JLirBjZ9vQ44gN+l9B
	 ted/gGnjPTOaAcSnGlfl/PT9RIkEDB8gRU+4sVpQcILyDkKmOuPo9RYuOR82A60mRU1HF
	 QNncYHzZUSm+wXUYJLszuMt6igOIzyAJHPrZTHED1Wmj2MdDXyvE9f4a+6BofXybQ/w73
	 91LrSQMKNNCKn0gzaN68ng5Bhl0PNNnOZZARcZCIzXQgO/YgyNtWrfhMGCH7xD/4zAXC4
	 9dBWDYtBz4a+YgmOkvcILsXuO6VL3OAKLwtnB2u1PdAOU1pqB3Af+Yq6RMLsSCHPOvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vFdPQec/aACLBEn1kIs9fMD8a4kDipBtll3HPGMHfTA=;
	b=sd9tYHbz5RixpU9IA+j5ww6QI5vt6ee4QXAqyvr19wRP84zME51hsZRqDacig809RH7b
	 TWmisrVT0HkADynTSQpLoXEnivkuLnp91my8aMF46oxegexfQcr40f00uLi9SqmN23jhj
	 VoRAksjnWrIw479pJXCSVolGvJxfxSiYsKcop8J0UmvL9t02Ej7HW50dX3qD6n6riRcw8
	 t4G00xLtRs2YtbVhl2QPBM0H8IBcC7zimlvahBaaA1KRke9xMN4FJLPz0PSQDK9r9Fbxk
	 0an78b/DWXVyiaUhtQ3oJFYNIvYzg1mCKwhCoFnbiplT+fA0rpWG8+8pxit6emFwOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaOmeUke;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC812606A31A
	for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 07:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC812606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaOmeUke
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so13999765e9.2
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 23:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010921; x=1798615721; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vFdPQec/aACLBEn1kIs9fMD8a4kDipBtll3HPGMHfTA=;
        b=JaOmeUke0rs154Gj2SIVqrUFe8mQNF8N3cCgOeomWMM+eqp+qpW4PNR0pCWwsjxV0r
         LQFqP5VxzSpT2c2ZlM58WmJ9DJmny33NwpA2rfzi3MeTzBmT4Ar0hnAGdwy3QO7pjxLX
         VrWOc5lm07ULksjF10TW+IB3zF4ecCZ/DukyHj+tztZmvUGSPJ8lpaBzRcbKBCgaTF3v
         Vraslnea/lrX7RyqSzWTS99I2wBssEAaTRSDU7s8Do92lvCHrYzmZWmd6LhdHtnBDjDD
         a8cOpBBS+4QFuTr7rLlpfPYlnlsLeGTTwNVDEM/w+thHJqOn0cyRY3vJqLdn9YYKz8BX
         dQMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010921; x=1798615721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vFdPQec/aACLBEn1kIs9fMD8a4kDipBtll3HPGMHfTA=;
        b=IT9wkASESXudmsCqRvYIhKAO/wFy5JbwoJWDGDnh3RcOeqtwD9RHQLo3f0C99l6oU4
         u3HuKkO9PhtipmCYRsE2yS0b8jCNEa29hun7cTOOZVonmOCTxF+KIDEZpQfiiN0CZnvP
         olekK9idBIEfw/9ySe+Vv9B86+fEYGhd6SOH0a+9NqIG67v2N2RMRqgY96iMntm+VDcT
         il+oUwJWfVM34Th1UOnR1EAnr701L/1BzbP2vcR45n4cnsgK8ONBTDBJAYVDh3HC1ZX/
         0MVrPEKYKsqSsQtzP697SAW9Gl0ay0D5j3Ls74ha8wPy/cSUF7X8ElNPAE/knYX2JJoR
         sbGA==
X-Forwarded-Encrypted: i=1; AL+hErG/KYeO+m8UpTxi064WHLz8GJDHOzVNcpsK+/zpdw+AfF9UGX+FwmW/Br4ped5rQ0b1+wcy5/4V9bB2KTUa@lists.linux.dev
X-Gm-Message-State: AB4q+uGPl77kLDNwTCyuLHN71lxer1gAqLalt8I5hpDFCFB85wGOYYWX
	aQ563T+0o4G087WZ8KJzx4+UXfDRIWKWrfED2AX7GCsGx/FdXpoWlmAM
X-Gm-Gg: AZFdTZeh4zMevtiO1ttv3rjAWpmlXaBSPal7wbf3QcTcM8mQv2ETEJhhTdyvmYQaApo
	wV6VK/eNYAVACGyxDC5kW3F5NU8sAYd9r0rXp7Uk81tDrFQaHksizMUVpOFW6p19IGKqeiwdpy4
	Hql6guBe30Z3/R+cTaL+yyum5ZtwkkJNGUigEOAEITTW8dONOQxI18yTmSoqi8N/3WEq2zyyufh
	nbRIFJvYMWVpmpRlkpsWcBT1X1skOdbk8wNJ4QIkiXHr3SXyX3JgMP1nzAPOXfkZ8/0D69tpF+h
	LbcTYK7Tojx7EZLa+tTQIK61toK1sFJIC8rXYAMm/dx1enHs1K+BbAAm9BewQrfSxwE3fJudAs0
	vsh8izNp+xbYz/zPlH5v7GiUbSkV7xuXYo9L1AKCMc2DA6kRnPg5IcR3t489/zQQDvd0Ey0zPI5
	Aji1NoxUHr+xQud8j0oY9MqG7Q+Fq8kgeIh3ulYpDDl6w5f5fXAtEVAob7u+xgRrxx0srP22O62
	lEBqn98i4kbisGnQTYz9ahsofVo07L+sWkwuCfIT8Y8OAxuxKXbxSxBc5AE5ARqG3WQLBjqNjf9
	5KYbi2bMBGzI6GiQO8JXP2fYL/nx9WPzlng0LGyaWmQ0JOIef+95tDzmwE0GwHfXj1J9MRt0TND
	ueNrmBE8FIZa7No+nNGWAZ1vbM2tuZTKJvWlkLBFIoWXER9O9BExceUGvZoxCmr+WtySNC6gaHi
	TvYGunAib2E0od
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr91157175e9.31.1798010921102;
        Tue, 22 Dec 2026 23:28:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm274381075e9.12.2026.12.22.23.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:28:40 -0800 (PST)
Date: Wed, 23 Dec 2026 10:28:37 +0300
From: Dan Carpenter <error27@gmail.com>
To: Mohammad Thoriq <thoriqmohammad89@gmail.com>
Cc: vaibhav.sr@gmail.com, mgreer@animalcreek.com, johan@kernel.org,
	elder@kernel.org, gregkh@linuxfoundation.org,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: greybus: audio_manager_module: add newline to
 sysfs show functions
Message-ID: <ayt4JTx18pGfjH8b@stanley.mountain>
References: <20261223053158.135075-1-thoriqmohammad89@gmail.com>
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
In-Reply-To: <20261223053158.135075-1-thoriqmohammad89@gmail.com>

On Wed, Dec 23, 2026 at 12:31:58PM +0700, Mohammad Thoriq wrote:
> The sysfs show functions in audio_manager_module.c return values
> without a trailing newline, which checkpatch reports as:
> 
>   WARNING: return sysfs_emit(...) formats should include a
>   terminating newline
> 
> Sysfs attributes are expected to contain a single value terminated
> by a newline, so that reading them from userspace, for example with
> cat, produces properly terminated output.
> 
> Add a trailing newline to the name, vid, pid, intf_id, ip_devices
> and op_devices attributes.
> 
> Signed-off-by: Mohammad Thoriq <thoriqmohammad89@gmail.com>

Search lore for why we are not going to merge this.

regards,
dan carpenter

