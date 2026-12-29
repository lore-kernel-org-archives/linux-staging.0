Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515062;
	b=QvTcILZQ7eg4rnBsVR8VuaBAtp8TpEYWOQVojt/gsS3mgGqwGQ4fWrsKYQvweOiKdCaC
	 lLAFUdKdgUzP3dCbOKr7Blrp9gKhUkkqP8RGdT688Lvo+eqSrS0rBKfpSjuaWxofn36ms
	 /SZ26nvkXYVreXb40M0iHhnlbYzzg4B51C0VM7OG4NpZafDtJ9X3Fu3w3foUOwCNqwlZI
	 qMkNaRn/HTJYVTslcIaUJmYfqORURYF9wDh9+ZOnPjyj44GYl7IjG6Ts3hdvIXSvPTEnF
	 +c1mR5VnbQ4hz+/6XksFLVjOfF+Ez0ebyxs9f6rOWb2cmXEMPxqE/1fvzoWtm9r/LBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JI0a3u52w23tLPYByH09HFUCItLZD+hqEJ3fQdJDj3I=;
	b=zXuC4iIir/IKHCp7eTB2QVg6/93Ytrl2jgka/Xqt7xpoVpmnXNJbVZIGqJM1P8vcgQ1+
	 4thZGigMg/pT8T/4byNmYiRwPl+ykFho/ujaJE4rvJWKhRlKtsqnMWgWLf+N7JpNFPsr0
	 q6yrrFml6Er3ZsjXkGy84iUKQ/R9inIeY557DBg6IK2CT4cMf1ra8i7JT9nnMKHyRK8H1
	 KJjWU2dBJ2DtOv7I+ybuxhHpqr1WHzpyNnS+zIYpdmEk2PXmakwdUFu/WDhJVeW+qqKig
	 3FEzZZvzN3at+zGSGQbD114mkRzqrQeEa0XS6Iiu9eWwv3yHBG7NZ4PfqjfNhwHFuLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lmT/KWLe";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D987D606A335
	for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 03:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D987D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmT/KWLe
Received: by mail-yx2-f1.google.com with SMTP id 956f58d0204a3-6823536dc53so1078791d50.0
        for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 19:31:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798515061; cv=none;
        d=google.com; s=arc-20260327;
        b=YJ6pS+Bl1ZZqH37y8IymEiClTsPNP88z+zb6WoEq8EvVDjTyxKzp4RS966DEqlBbeV
         AUJQx4euuun6rt4UwY8qxjVEF1v7sjBTRsTLNfri4JdMnnvZa94ZrtGJ+zVsSM2FEWo/
         nno54FkJi4GXXvpPMxDKDnLSNq7JQcPS7Bivp/WmqF9NB9AFwY3V68J5Sui3lVrbGq+q
         7xrtZ7zmvmMe/QvQkC2dtGpRn+3xsxSUiI7WG+rWjoWJvWDJWXhRbuWU1WUJRv7k5lmO
         yU4lF/fYPvtTXw23MUa87jaVaQw2zotGZmnblY4gyWLJlEqJMeul6Gb91c8XaC8gMsOA
         oMNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JI0a3u52w23tLPYByH09HFUCItLZD+hqEJ3fQdJDj3I=;
        fh=xETuXpGT4Nvo1bVXJYtnQY4rediD0ZwfIORFC3THHBg=;
        b=iaAWcSXqqN6x/fu3u01a4kYFxD4My7K4Wy4xTnX7u8vnWWrkG9pIETlgsE/fjT5pr4
         1SROdGU5sReqPMeWWiqhmH2hgW3utYyJRZWdop96krX5bTRaCTl1L0f80q+dCRGwxHNY
         R2axQq8bMRspYSmbXCvEta+jLiMpZS4HSRlOfLEVN49WdnmQxK6Jy2E5bAuRWIxQBIY1
         an9xcwvPtpunyEwV+//CEk+bV5xKioZGhPCUfhDPOfEHylG8z8FZ8wOJrA0CkVZvvqEk
         lv4q2JZVxpcDyagVb2HG+69yLuLPqhwrXMWNSqNe/MAT2SnEWOUK3fSXlRCmrCqQXKOS
         i/Pw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798515061; x=1799119861; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JI0a3u52w23tLPYByH09HFUCItLZD+hqEJ3fQdJDj3I=;
        b=lmT/KWLeNrKHgE6Ows7fkmrfSA9rQ6WPmNg2r5jA7dWEh0dKm+NtEks7N8kKIneWj0
         s4g1+XQQns+nky8DI0ITJ0NYMySkEBIgiGJ4KGjfRw2fKWuyR5MSC3xWTVmR/RoSLlTv
         dndKekEdB+8YCiKhCfqDeU1yjJ8qOZLTAj8k6HLqrIXrSpa9NCsEbj8onIG5D/2Gvj41
         J0apQ9pfEzLxK0j4DgC0mT3J7eMzMssDHpcWNyFvUPfHv8cFsyZ2B43zhDq0lWztOt8s
         9I+NKptxthp0dFbP4jJjyxFIyjYFShYkeQSS2ufvp/zSgkVC61vqURAMQcjo/KLuAPeb
         C1vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515061; x=1799119861;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JI0a3u52w23tLPYByH09HFUCItLZD+hqEJ3fQdJDj3I=;
        b=sZS98AiosemZD5hGz4+A37LBexEQRtUfdMJqZ4QUmgu21c1iN+C2/Opv+320TxmLFt
         HXpOalNI/Gv8sx99Zz0U84p46mlnYusluLUKb4SWdiXYsGWDcVRBIWXpWMp2M/jqmM5U
         ZahEU2SzsFUA1egiComgIx3I712bY48dOqepfuDRxDr6k1GKRLbmx+hrlW4Ato2mp3J1
         9SE2A67UGRHhQl5AgGgmu33DnRcxkNdT7MgXOrrfScDeq+bZ2wf66+ncOCY8XByPvE9B
         KE/wSnnKIteBTbh/b1L3yu+yXLGyFLdNyS8VY+gjRkxLzV+ZLYXWgw/pJy7hGmvIBEz5
         ccrA==
X-Forwarded-Encrypted: i=1; AL+hErH1eSF8wcjRdzaAR40WZPpuGzaPGhqJmiA9dax1f79vxpHDIp7VQUEnErdGtH8SLznmlx5V2EfyZja1XHVm@lists.linux.dev
X-Gm-Message-State: AB4q+uHECUpwpprYT7bmdupJg1yMd6Zu9yJFMK/4sIMrFlZYqFQQHP59
	nKi/1aS7ZY7X6e5Wsqp+XziWlmeGIX01HuX+wICCStEVYEuRZR3bW6kV/3eKrnXPmJkxqkm0yGn
	ZqCm5CncLuAUJPa/LodVVQIeGFeu1kAE=
X-Gm-Gg: AZFdTZf7WH26Uxkt3KylkdesAUCvCH9jnCzIueMeNRyquu+m21VMBiZSipIf+U8ISo+
	XgO2Qke3mpahE7xNyiXhoDqCvce4k7v6FtVSWe7z1nXB7gVP2AtU1sgSRON+RiX3u4HI7kLblih
	IQpS1rWk+wt8v7N4Zv7zXv+HvZvvJQk4kuNuceow47q5Grmuviq43hJVJ7Pq4vWbE7K8dAvW5eu
	YSL3TaK89TRhhzPaSXczrzIp7a7RL1kLuJfss4u+eJO3XXstOxbzoaSZRH30KaHFOck1KWJstXi
	4d6/xwugg3r63yM+Iy3mH+Fhlen8shfbrvq+q1oauCgJcnjTMgz8+3pbdcVOm4PJq82PGFb8vQR
	6vxMss0HMq2OAHHwdXVt/PP6/iSqIwUPLlxFzsJaX0VfNyd8L2++PZDwI
X-Received: by 2002:a05:690c:c3a8:b0:8b7:e433:1a0 with SMTP id
 00721157ae682-8b9193003famr52087007b3.67.1798515060789; Mon, 28 Dec 2026
 19:31:00 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226-iio-ad5933-fix-camelcase-macros-v1-1-2f245a6a02c0@gmail.com>
 <20261228164421.4494e370@jic23-hlaptop>
In-Reply-To: <20261228164421.4494e370@jic23-hlaptop>
From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
Date: Tue, 29 Dec 2026 11:30:48 +0800
X-Gm-Features: Aa3M54pJx_8fH-B8GnFPB8RiX6kbmZwmYQybGspAPQmkGUMVjgQVX9cHJHyXq-A
Message-ID: <CAHS7tt0Zx05S3AsdQ8ZYx4RY+5Q4+GZewax91H4YSkKwff_=Cg@mail.gmail.com>
Subject: Re: [PATCH] staging: iio: impedance-analyzer: ad5933: Fix CamelCase
 macro names
To: Jonathan Cameron <jic23@kernel.org>
Cc: Ram Jhydell Balala via B4 Relay <devnull+rjbalala.thefrontier.gmail.com@kernel.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux@analog.com, 
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

> Check the many many threads on the IIO list for why we intentionally use
> units with correct capitalization.
>
> These are not camel case.  MV is a 10^9 * mV

Thanks for the explanation, Jonathan.

I understand why preserving SI capitalization is intentional.
I'll keep this in mind if I go through similar identifiers.

Best regards,
Ram
