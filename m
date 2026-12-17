Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490172;
	b=t/jymWxCwVXKavGSAVHa7lto1/Vf+IlJaB7rLTTmidWQuRo1OJoMjVOs1r2iSLSammjP
	 EF0u3+Rx8jwWDzVAgCc51okPcuSqx6ubr57Ex/VGwTepe/613kjGcquNoMeeJbBpqreND
	 p7tZR7iwEq+b57XFe0HXNgg/tWtXxGtE+wZ7ub+GmYSMLTK1nG7/0G3hhqmQMueCcdIPm
	 vs5bM2b6RLfyVK3mJsKujblZ+bzN8OV5nrB4+QCP1U8saia0P61/zblQTUJ/7aECupWC1
	 ehmWtyvo1OkwCDKSwH/NGPLbAgyn30DmpcSCjIRCKPh51p53RqzrZuIL01w0k4iE+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uehMosjFtIblzZvJZOmypJ0LQ8CibCuwnEnod9V/aPY=;
	b=RR0l6/NyGHh42XZf0Frc+jyeakm5lyLAj7t9ReclwEdSC5hQFnfo05of96Auek9F0H8A
	 /8FR/cKdtiRIg+arOpclrOZg/aGQgVV0YdPq1XmTGWdYAOXhiXYW2ULH/oPHeESHIGxvB
	 2UKCuTd92R9wYiUjMhvvvN60mHdaZDAfBCVBy5YWR1OZIuPZqTPfGFzDIFIb1XVpqeFw2
	 QJIzB3r4PUy+3H4fjP9TdLoDCOpWrC9N2JbaIqcUzQLj6HGvf0dHosrw1eGriJaLrdGPK
	 x4r0qxGsJLePUlfSrVDIkQNIGZvg35ZBrVOg2QuVt0auJZ5ngQGme8R7AAsmzsCoOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3plQ29P;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7A7606A320
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 06:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7A7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3plQ29P
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc28257948so2905825e9.3
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 22:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490170; x=1798094970; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uehMosjFtIblzZvJZOmypJ0LQ8CibCuwnEnod9V/aPY=;
        b=X3plQ29PVWghfHiD2A3qTs6qb6WTDECn2EL0Dpdu2/qf5jfko1uB3Dm9jAhYgoQc/5
         MSF1Rh0ml5thmb2JtKfa7Q1ShJ2+44RTQ+3kMqXvOXBsgve32plLyuOcVnlyGAf6/i1d
         Pv4/oimh1SDm3CzeZyIF4m6ff/Uf7Myt+exSi7fef+E3L7e1El2BSBjVDAIaXg5Zsm8Z
         AUM7YueMkcUok2VeT/iyq9KbUF/XwjgdRUsFtsDgx5kI1nJCUaZV70jCjxscMRzzWnnv
         1xRAv5PbKQv0ec6HQvFDV4FiXcdoIQi41nlziF6IFdAGS7aweiWQ3ccyrLOx7MaxgmCU
         prWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490170; x=1798094970;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uehMosjFtIblzZvJZOmypJ0LQ8CibCuwnEnod9V/aPY=;
        b=RF/o2WfnRwI58LSwT39wp6f8qXxbONXbTL7O3jV7LxfSlS7EtA9IN993sOwYxowbWJ
         YG++mJ6Wuy5jnxGlRO7WA0G5ONw+K4V+BBGNiMQcKZKe6hUImOLV1cXHBibBF0nUZOEU
         wmc5L8yAeHTqhjwoXI1bBOaLCvymYt23TLlUceHODR24jdMto0UPPFeIR/Z8G0X+JhIG
         smcIDrzHwfX77qxWPqNw0Ui7P8Ij7I9WO1oJnR6D6U5Jv/RwiGlu+hBACFdOSGEz/wlU
         sJT131kFxsjEXW1FXXv5TPsW+MEbYRF01ZnMBS3EFH6JUfsPV6SPE7tMaAwuKI01l2jF
         4sCw==
X-Forwarded-Encrypted: i=1; AL+hErE/vBgFcqlBEzsE7uop6IDvn4CoxtzQp/i113YgDbWsljMx4i2I1kM2jN1+4YXzdHUZx2/nJYJ1sCSeGqKu@lists.linux.dev
X-Gm-Message-State: AB4q+uFVmAC2I38D+hluVTI/3fTqD9ifPqxhXD0jZ9Xqp5rnzU+6BN+N
	0aC0TSExJ4ZhJ8BFJmCetT1GcFShFclHil48m5lqEGnw4JeqPdLIq+24
X-Gm-Gg: AZFdTZezSjjY8ZcBUoLrxyKUviqFoZvbK5buK5cB8AIF3rZJ/NBEdAgtuSY+TdKYtSj
	B5qx0swVcNGCtNrQei45mpADIiXMyrwUTYrgvQcjJW+aB4Ls6+6CQsmn0OCaHan40dMybPtgl6P
	6jzeK53TZPET0Zh6+cFVp24eHqIi9gfnpuDINzjOCKokWIxKlsCQk3G15ctPVSduaXFjs9LxoPv
	EfVtXgeU28+9FzQJupAHR/JZh8P8TXF7J8cEBiHtgcHwOJnPoQSGnUboipjZu0DvUUokWyCaA0y
	6zDdecuxNihUoiUjTGByww0Z2HBEx5H6bDU08odTIIvoEz7U/FFyHtwZ+rpi0jRsUlIwSi/asPJ
	hyBTAveNJIMwgyNPV143N3jj4BTjdA2+5FFf9LG/3yooZAm7U6FB7NI1gXX+nq5gkEX+7B7rHcB
	HgDrt1Tns02IeknVIp57NZwh2xxv/HyrP9nyJcLjStL3ZRTKWQiv1bBZKJV1+vMvcihzuOp/QVo
	MAXg6aJ2/IJZiMTLvQOGR0hXykEoGxXI49u2b2Og/bbEFAjUisik21A4UrPDY5ZBlLBsHFAfy2T
	1EkLB4JcuWWqEbTHM+6KDoT+MY4ZrUZ6V/M6FPYg1sLzF3LUsKIjZJLvpQA+tKbfn50DWca8Qbz
	1S5gif7G3S2Vz8wZGUiEUJFMJvhAPdqLGc5eQW7Gymj14qXpiguhAQ4CiDFCsoCpsDVgmcE2UAB
	WIMrjo7IGsdCpBhg==
X-Received: by 2002:a05:600c:8b81:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bd9e0cc901mr12706265e9.15.1797490170469;
        Wed, 16 Dec 2026 22:49:30 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm6079649f8f.3.2026.12.16.22.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:49:29 -0800 (PST)
Date: Thu, 17 Dec 2026 09:49:25 +0300
From: Dan Carpenter <error27@gmail.com>
To: JustDrven <petr.nemec11111@gmail.com>
Cc: gregkh@linuxfoundation.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] chore(octeon): fix style
Message-ID: <ayOF9RcyCm0AnCRP@stanley.mountain>
References: <20261216194826.42686-1-petr.nemec11111@gmail.com>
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
In-Reply-To: <20261216194826.42686-1-petr.nemec11111@gmail.com>

On Wed, Dec 16, 2026 at 08:48:26PM +0100, JustDrven wrote:
> Signed-off-by: JustDrven <petr.nemec11111@gmail.com>
> 
> - I have added functin to register interface name
> - Remove duplicate code it message for your changes. Lines starting
> ---

You need to use a real name.
Copy the prefix from how other people.
Include a commit message.
Put the Signed-off-by at the end of the commit message.
Work against a current version of the kernel.

regards,
dan carpenter

