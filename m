Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483219;
	b=blUOQnPX+LXWMfRZCSZHdd4q8+MfXy0nm3q6Rqhqs24C21/IO4SOoa0Yg9e5WePiRQ3B
	 EiiWyefOSMA6/TfuLaAfept1ydI/RC94BQKIWj1iUl6KSMrONAVUMCu2dLsoaMF2/1CQK
	 ON8NUGitmUk/wdrA4m6Le20zyIpe583N4Q+Fouzif+wL/ocCELnG8a4zLb1Tz3E+QZtVa
	 lgIdf6zvQKsLRYdHermB1I+bsMoQi1C8MywerfwPZICjGMCpr7MggDEgg7pf5kFnvtvnB
	 VRl4hZudo0/qdJSvwMsP431siu87HW5nbugPWyLpMU2rld2GtWB/InnRmK0smNlvneA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0R68FUUpteJ94XFwA6sy67D94+gllOAIaUOo1zeiG1o=;
	b=Yfzuj4y0PlCJdOW+NyIl3n1WyXiGy5CVrAgG+oJB4y78TNR8pG8QguotYmft19oVtbiu
	 tuznZmipFebXvUTQNDn0IUM6Wr2Ymz+JSaNAcnbHoe1omLT1CBD92zAs91NZbVxeHN1Nn
	 91KFlz/iHjqif7SN8rSIJ9wTGSGDi4zTs/+eEtIChGauyL9o14dRnaWnuN82GfQCzAw9b
	 x4DVKTs0lwQzrT9PA6EOgQJRMyUmy5TrI2eEQlH0Yg+QJW6tNRiBeERF82bA7rTpL1A7z
	 fqwkDMyGWo86CgZ3Bhi1YZaX9l5MTQ1C/JSLCt3MJ80aLqSmQzFDbYMuVWNmyjQjVeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="naBZY2Z/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B858606A320
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 04:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B858606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naBZY2Z/
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680b4095ddaso348692d50.0
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 20:53:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483218; cv=none;
        d=google.com; s=arc-20260327;
        b=MheHQafd0vv36FZREY1wYjlF+1KqMnB8cRrHLDbEmM5kqNF5NK6e1wnK9POfrOsfgc
         HMR3BPECoFxUV1+pJ5TWKrkJwhYD+E6vQrTHhBz+xxKrNLzFTINGdYqHy9dqIo6of2zw
         AzUUqCTn5U0ymqir+Qw8TJVmCq0BAoTxS9UtvuG6g9FkLwEkxsZgXYyRpm0Im/yWsBB9
         QCsygYyvV6AUM2ZZQiVHZM9eF1/R+P8FaAHx7IrCxILGh2WIFrzRpcQgxoT0Q1irnW3u
         IASn4RZA9QpPpcR33nziTWBNC7s01wL0MdLQIV5z6itMJuZUiqHrq5VfD/yHxT22luAZ
         V7uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0R68FUUpteJ94XFwA6sy67D94+gllOAIaUOo1zeiG1o=;
        fh=qtWbw93o1h8E0IoZOaQS32tXXWuYNyKyQYUT6J8/mnc=;
        b=A1XqLw+iDmE2+DG1zuIQ4uUoHWcGrFiqEXqLKWkC7wHExZjvqZbtYqPcivWqToDzUj
         Q8lY25P0T2dLnnuq/rc8SCyQx/HQVARlEqFEaAYLoBOnWp5KO/GKJCZI3K3AQPoWHd78
         mBAFLX+UKXkjxit5KO8h2GgravYEpe9xqyrKPL4cH5G5+UQC8+fVKz/pZ393+hAQaDho
         rqSN3vTBabsQ5zHpK5u3tq+DgflfVYRWSNunX24EqK9HO81+1MUdI9+y2gb5FIi+wk6t
         wjcDxpXQMJinHtbjWK7kUG2RTqIbmq2qfMap11aQycNtV4Yh5ZebJT5J/CFh0tV2RLn2
         j4IA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797483218; x=1798088018; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0R68FUUpteJ94XFwA6sy67D94+gllOAIaUOo1zeiG1o=;
        b=naBZY2Z/SSrwnUZW7808TuHt1N+dxbC0mdbE3HKL5CEf8WhUVyfHs2Lx4k2QIJzF83
         ZpnUBKd+wkG2Tc6xfRYPzVAhj3iSvIl0W+moFj4EvtmP0CU+9oehMZcTa8e0m+bQ6K8p
         w0iydyO3jgGf3efqyj0FKzkZzftxRZwc0C4qSklUL1ZL0HibLNO/mT0HV4C7j3csQwIE
         2EDNqaLnbPNoAk1qY+QSpwdDSQN6SFn6LVnoxCLwI7z89G00C+bUnbBkE8hlXlLA5Y8o
         AMxvQf0SuzJnQlb8tD3vmgsAjGKnEqJFE/xR6dfaVD9MowFU+jf/q4/O5o2wrC7qa//y
         rDJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483218; x=1798088018;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0R68FUUpteJ94XFwA6sy67D94+gllOAIaUOo1zeiG1o=;
        b=v7gToFXAo12dtTrrRq4puRl0GLqpdhDy5ieV8oC1W+8UgdHGuWfzyAGL1LaspDEZLy
         AXYJZ1gNVLFwTr/JhQXg4a9hiMzhAzs5rDrMB4Zhg245Atsxq2FIFENliFS7XBly6Ydz
         usuzJ0zr9kxIT9CDv8XGFlgffLlz/TgO7ZP7Yc+9Gan0srv4zIUDr4kaP4/b/F4jCP6P
         x6NpL/rmKLwzLEkf1/0wIxVV771pgfrDc2PqQAFGj3YCTlWAWJPx6DaUGAgZ8p9D1lUI
         ViArXhDx1FmS8C9vA/OeAtXT129m8EkYibEnFCF1D9II8qgmvEopwT2aqFuoLPrEOwbV
         A1lQ==
X-Forwarded-Encrypted: i=1; AL+hErHMv0S5P6KWLaCYOLYpOjCAIs1JM94zpS7rNbsCw8zOausR7qn7tGTa2U5DLqyAnsbb6R44caFbIbGm1AJx@lists.linux.dev
X-Gm-Message-State: AB4q+uHDHWDmU5ukJYY1QEd+3fnBMOuELz/wfMXZ3tVBvy0iXkHFtd3P
	g+3M8EB07+u7RfzlEKaz+CnmuR/H05KJggUIXucGIK/NilHlJv14tc43E1i02d/fXa5fq61wKfk
	zcZrv8T2On/ha3FbOKdV3YJeQVuacm1Q=
X-Gm-Gg: AZFdTZdNa90t/MKfGKZjcEr+iW177GRrRraHerKDyPL1KbJ1YBYQZ9YykQt0DMbHHsW
	hVZyleYrckSbOhH5u8XvCj4HKiU8sg//DNjGbOmRlVappQ5qhkKndI2TYz4ASmr/95aL0Zh2bvA
	lbOjTjq/T9P5U+iEO6eiZ5dvI20xd1CQDs/eAqYlLaKHgNn4kAexluAT+HLtzaSVq3+qpg2Ltux
	AwKDbmzQswOEZOJ1BKvWBdxW3V6YmptH/FoBLEhskUyKnCwyG0MDBXf203Z9Ma379nly9K3i4E+
	GcxWfByBdqyTOI2KLqpDBinEiubMUSRSxSY29wDKEutsAtVWyvRRTeyQDUvGyEK9vYFexL4bb7H
	5OrXca4YuphMA5KgKtOPbycrIgwpFFw7YJI7SkZ9FkKVpY/3TLMVk6vyQ/LuoGbwXxZ9E1+tfZx
	SoQ8Gp3KIKo0PSmqFdD0hqQHruvawibM7TwTALkwT7ZQMjMp6y
X-Received: by 2002:a05:690e:1904:b0:680:68b7:30be with SMTP id
 956f58d0204a3-680bd5d5f12mr245700d50.64.1797483218414; Wed, 16 Dec 2026
 20:53:38 -0800 (PST)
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
 <20261214145256.196744-6-punnaysharma805@gmail.com> <ayA3XOU4KexMSvyX@ashevche-desk.local>
In-Reply-To: <ayA3XOU4KexMSvyX@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 17 Dec 2026 10:23:26 +0530
X-Gm-Features: Aa3M54p-kV0jivX4PBA4K3QQljC-ix00xr-IyuYrUCmprVLFaEX_jA9pMqixmiM
Message-ID: <CANw-i3nQZwQSbxu=T+0rZL=dMyg0Mod5R1TuWN70gif8WHq4kA@mail.gmail.com>
Subject: Re: [PATCH v4 5/8] staging: iio: impedance-analyzer: ad5933: drop
 casts in clamp() calls
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 08:37:16PM +0200, Andy Shevchenko wrote:
> >   case AD5933_OUT_SETTLING_CYCLES:
> > - val = clamp(val, (u16)0, (u16)0x7FC);
>
> Have you read yourself my replies to the previous round or you asked AI to
> summarize and miss?
>
> I pointed out to the inconsistency that this one should also be decimal.

Tbh Yes, LLM moved this one to the last patch, and v4 was kinda
rushed too :-( So yeah, my bad, v5 will use 2044 right here.

Thank you for your time on the reviews, I really mean it :-)

Hopefully v5 will be the final one.
