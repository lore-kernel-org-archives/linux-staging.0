Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403428;
	b=NSHwa2k7wgOmeUM4WPoeJTeElRorwkje1zsTOVP6RYdPOl0QStmgRoW6j1LEIcP5Rka3
	 cO0F4PZ2E/c4vo2UmJJZr6pLpRCImTeZyHfw4h0gsM8Cxl6QJDg6MkzC3Sklh61oAYLKm
	 0WbL0dgnR7DFUg1Gqw1L03QbanY7LCd3H8C0U/Ty7qQ/Bnf0Ae/5MRewvjVrgUOm8XnyE
	 n2zoJvVshDE67PMG8HlMORzUXQw0ZuqsJ4NqC9OK/KRrjfJR3qOVt6C0oaSNE25tkdpKn
	 kX3HAkVC7v9yG7kBqWOAG6YRWiQ6paABHWvCDXTXduz1h9AQHHHGijLV7j5cIPC+zIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vatYM2DaT9SQakyeTG82ksvlJcOfsd/L00iOciLOYUs=;
	b=vz/1KBalR5J0K6NLadelX4MJbuFao1y5TRS4UwVX7nYcI0xoECC/cUFjUE0GhIKGndVJ
	 ZoTgX1ZestGEUAifX4OZU8g8l9/kKLy9IwqImmrRWiRWkYK2ogRjN5J9zT7/0DGPw595h
	 ZwSvlUiPlZw7/eIKsfOtggvOCDusxeDgtupNME/1I1MXSOiDZJT8+vP09Hg/JiXhfVwIh
	 id9sR+L3tdvDSvoSHrvNokAvRRLx7N4ETLfqf09Qm/HFUNuRf6vf76JJyk82buVc9INF6
	 RqkltlfkZ7myffJ/zxeO6ItLgBoZdBM2+h1U8TU8GOkk8eKiiNrnbNMPF8t2biDjIEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SenCq25y;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC260606A31D
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 06:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC260606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SenCq25y
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso14941935e9.3
        for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 22:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403426; x=1798008226; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vatYM2DaT9SQakyeTG82ksvlJcOfsd/L00iOciLOYUs=;
        b=SenCq25yD4ajjC5b80ha4aCZm0IK4ZISTzjwBDaD8DjnZZphA9Ns9vFdtMhY/RzAZ5
         KPvjCXi1a1/WNIthMuY0A0xM/29STsllZVbkk8CxwcyZrM0zmzjyy7FX4tsMwrh8tP1K
         XDvEi/PFEdLWUBtrj2sARresnySPc++s9fhVzOVde1vHwkcCuqIdkPKyr8S07EKxWIeu
         +gat5HYnrtDeQKETa66er2LJwe23xx9NVVQqJXv3lO3GSWt5pbLPYsuD5mybdTzyfBrh
         9qZayvTnE4mWK+EAwHZh90ZeOQmuhJPEdEKrhPuiOVKDgHoze3KbNLJhiAqF3kI+WJh3
         s3pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403426; x=1798008226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vatYM2DaT9SQakyeTG82ksvlJcOfsd/L00iOciLOYUs=;
        b=VGg0Ho9cGnedfEA5GZWJ+fUcLfLHhukB8b2B1ZFb+vVE6VvtdPgytiGRwBhv25KMj+
         XQG3X5P+q5VqxVApM0iClKMhXE3c27WExAGex64Kt9Bx6g4795He5vj62lVRtiK7zSqZ
         n82tGtNIfqu8TpUkeA3O/CaPXvLhXmVujbWO+eff8XGvaDMPETj/osLErbh5rAKKP4Ru
         E5jPReWvttZrMbKN4/6atEc34bwI0zQV2/VFEFeV5t/s1a+H5K1dr+A/q9h1Ca4x71YP
         HExRNT4SAAs4zkRDbz2oK3GMz9leKSxiOCwAbdkK9F24nS6xZJ1PkKp7O5nT44dllBUx
         03oA==
X-Forwarded-Encrypted: i=1; AL+hErHFaxHblKbCKOPl+2mXulLxXPTG2ZvLpzNGZ7RZ9erhQIB7ihU7Rf2TH/rYuMv0IseFBN673Zoq5gCD6MCn@lists.linux.dev
X-Gm-Message-State: AB4q+uFnezE1h0pLACWWMxtg34lTtT2AVHFqHSoGOHqynXCzlLiWtRmq
	6YuJoTsE6ZTmDGUduiksW5v/v61a+cL2YDh9WrihhKXWVwRHu0ZhT5Os
X-Gm-Gg: AZFdTZdvq0tZ5OjfO8qibpriufr6a/f/h2CgtEgiAdzNOQL6s/us7Mxv+nk6Xvprq/z
	TjWykJWdXepxgoCQ1ArZzU3s69l01Tr05f14LK1EbAeg1EtF9BrEKNUPbwAgdefLNLzal22+3Fc
	OQd3AJKYb1I4IHzbhrkV5ZgwTwR8z5oXBHDArF6LQSZQcYkzo6NsShj5o3DzATPK6ca5ZGkubJy
	2YMJ8nEkFPYK1+CHi7oOGN+UrmeJZ0zG9r9xUlOpuldEcTl5tDIx62wkmWkhe8LkhmiGzfAlr+F
	cg3JO5Zf85C0Vih4KzSthRdTkVX02ZHxLtx+/inC//BfaFQDvlDH9S+BVdtMggw27Uj7NfU8g2w
	IE51YlaNQr1nKQO59kgv88HvpNXfiV84mglh87s4bQPhDk7xK1tAtFdDHeMCHCIpQu93+O0IFYV
	QilvkHddqhJDefucpLzcVQqOX4NuXK2xc3wh4gJVRpkmWs+NhGsZACoYs3qGCMwF0OKqL7LsJgM
	yepCbQtRGLwAAVqy+90qm3QjrCmcbThRD6Q4NfQuwSt8Or6Cu3FKnFibRKMMAfUEZMlNbaty8vn
	usOVgxp1rImt/wm0uaI+v72rdnMKhyPA1E11USTZhzQTRwapP2ttBZACOBpRRaEbbWrV7mGTkwQ
	tZ/ZddDBlNaI5yNaIan4SM4qtvlUvdvIpuZ27IcA+K1ZQ487dmekmTk5eAw/pvOTh3XQF3SWTaJ
	E50nACHMTvYq2Gng==
X-Received: by 2002:a05:600c:e556:20b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bd92d3a055mr19506895e9.28.1797403426110;
        Tue, 15 Dec 2026 22:43:46 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm111505875e9.2.2026.12.15.22.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:43:45 -0800 (PST)
Date: Wed, 16 Dec 2026 09:43:41 +0300
From: Dan Carpenter <error27@gmail.com>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: andriy.shevchenko@intel.com, dawei.feng@seu.edu.cn, hansg@kernel.org,
	mchehab@kernel.org, sakari.ailus@linux.intel.com, andy@kernel.org,
	gregkh@linuxfoundation.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v2] media: atomisp: Fix scaler descriptor leaks on setup
 failure
Message-ID: <ayIzHX2j3tzhE4tZ@stanley.mountain>
References: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>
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
In-Reply-To: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>

On Wed, Dec 16, 2026 at 01:50:01PM +0800, Guanxin Li wrote:
> The single-output scaler descriptor is local to the video and capture
> loaders. A failed allocation in the constructor leaves earlier arrays
> allocated. After construction, both loaders can return on a scaler
> allocation or binary lookup failure before destroying the descriptor.
> 
> Destroy a partially built descriptor in the constructor. In each loader,
> route failures after construction to a common ERR label to destroy the
> descriptor and clean up, and clear the capture scaler count if its
> binary array could not be allocated.
> 
> Fixes: a49d25364dfb ("staging/atomisp: Add support for the Intel IPU v2")
> Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
> ---
> Changes in v2:
>   - Route all three post-construction failures in each caller to a
>     common cleanup label.
>   - Correct the Fixes tag.
> 
> Link: https://lore.kernel.org/r/20261213082129.1503588-1-202635561@mail.sdu.edu.cn/
> 

It really is always better to use normal kernel unwind ladders.
https://staticthinking.wordpress.com/2022/04/28/free-the-last-thing-style/

The name "ERR" is bad and vague and doesn't say what the goto does.

regards,
dan carpenter

