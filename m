Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225771;
	b=z4W1wu6uRTBDegLQNELO1CQMJRlP1pnmtxYxbOYcfs3RWN0lVqUzFzfLn093yHN0QPUh
	 hQFlunqBGyIZBmRCFcJW9P9G3KNEJ4p/mU90vP1gzDDRl8LoA+1vZ50CaiD8x9GwYZyZG
	 s9AqFa3lV/mVBaGgc/N6+0BBq76YjSvFBZC0Bef2XSW4ikzaQ4emzRilupopmllxY15ai
	 uipJ/h1viU/H9tQMTK4LSZ7CJqy6zv8W3+P46jJo84crWCvDA/vLPGIea0QmVj9jnNRK4
	 TazFYCPLAw1b8zdJBSEGtSLXCZR0mWMK7+8sKAQ16zUtdKo0TKVcgrSGDfaP241bDyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
	b=ZzohNjOnRJLLUKX+9ytM4aO1kTOiVDsM3AKwLAZKUqOC8ZeTn6MrMs1L7iMhnC1gjORP
	 sWetMub1ipykxQIm05LJZJ/BAjcurmIe0qV/RDWNxBHmSGx+dJmsk7eP04dAhBWJOBPnZ
	 vAU1J2umVgzhbBFASoekg7qkeHhdLbxcE87mc6n+OHg6V6Hc76ha7FZtCSBUO8uvtCwlN
	 urM7iXqc91f7NtetGOaJpL96VpE9iXgpdpgNCT+2gspxutGTc9/Ll1loSaXPHbyXScgua
	 sMYyYsfuJjM8xEaRglXBsf0JgO/U4v241EF6db7rzRHcJp2voXJ8QXREO9ju6QoHXog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8mF70+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBB5606A690
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 15:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBB5606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8mF70+S
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862df509d48so9656194a34.0
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 07:36:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796225770; cv=none;
        d=google.com; s=arc-20260327;
        b=VnEthKBVmA8y85xDZLrcULJLp06eVKBxN35macmH6LL6KYLgGJ8sIiXGDPF9uQk1TS
         UM1EvhzGfSW/0NdCIFpP7rJIsNvHYxQy7wpAOC8rWEiCMwCHq1ajPYQm5ocmOaZIac/L
         CGOKur2jifhFxBLwvlEYKJLc2w5xyLsEoGp9+0k+iMMjF9QXfN3441jTto5urrckePCS
         WYlkeThBR3ILqCees74V+HwlO2FCTgSkpM6VuSKjHc1PGfhfe9HXIOiAYO41V4guiVzj
         Sls3qb+5UeT5UEDSCb2rw4N/JJSpkASqJbexu0fWkxufopG/gXiShaw91EYG2saQNLYi
         S4Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
        fh=b7D1sJwSHTznh/SJz5fU45srjXK4kovs75ms0BbiOuY=;
        b=DYBpFoeHXvNKG1wmNoFEfWFm937ub02oA3IJ+p6FmDQHGup01lSDi4ZgZt3yOn2vhH
         Np1TUAKudPI6l/L6Sn2793oJvLDezcN6aB7V2nAaVg6Pgxf+bylmYT/JIHjH88RVqalP
         rphygDkGimtE1iAoXlvZ0oQNUkr0ueKtvmc0iQMgtmC1AGMEor59oy78YTVTidyFcWJU
         aBg7rdQWTWVbH2oZ+8cnCLRj2oaMDop5Dpb0MqTDP46+0PWU5IOexcBDhyXx+aBKZ9LJ
         c4zexyAAfmoTvCReTOojBGRT47iDb3sxgu4IW0CO0pLqUsaK6/B7g8FY8G8/rRu+DjwN
         +1jQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225770; x=1796830570; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
        b=t8mF70+StrHqUTmzQozSoOqZm2H5V0BavwYzkugROUq/cN7I6qMUCBhozfckWt9Wmx
         qBdmzGlGI8JWhRulCsZ7R5F2QDafDJP3Pl7aDkpCg7TQe5JX68rWZi6jlpDIg6jovoI6
         tYJl/MY2AxUhU7hkplk0SlKpmqVEyEdoWy9QYAFtq5a+96PUldfl9dcCQV94Uqma4KCK
         cjewzwFmOaolXZhKKH6PgYvUvy7bt9WnaTTQnFP4KWC/xRNLU3VIHp26qbjbD55YIO4r
         o+NzLlCB1sGckwcu9AZCC5oIvvGXDiAh49fFmJkVxP2upqEI09BRQ/vnlv5LZRo7/za7
         KcwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225770; x=1796830570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
        b=bqpTM+rZqqvZWbUovgiuXAxsoMIls5Hus10UhqyFrrMNTswtfhXBG6MAJfRFWtk6Mq
         duO0baqk1+zGSpVydlD/Q6zCnVjEZf1rYYloKtHs0N9NHeylfKENKlu5BDUFkan+fTGA
         y05e1I+2N0pP35z9Lf9AZdD1HqaD5vrvF2cj1ymZngsC/D4mSgu9Yq+k/0JMwd2G/FyJ
         Xpe24TMB6eRatTTW9G9vTjHomuRUFilpMnqjpnbSGMNSxJP7sEcn3EJaW5PE7Z8WvqUn
         B0Rnlnk0iBZdzoGUTnzXaHFn7CWvLk+40M0WO5tC1T1lp6cjcHtlleNAnnie5sy8AMO+
         X37Q==
X-Forwarded-Encrypted: i=1; AL+hErHuOHGwx9on7B2/H8mffvvW2zirOvxzGOEhOR5igKzoQHAb60jqfEmROHXUK45utMUvH28Vn2CaoxXF/glC@lists.linux.dev
X-Gm-Message-State: APuU4Z/ghK98YFQtAa9netLJc/1UtbW1KKpSGc0U6E0yUV6swtbVUZI0
	SVNISmQZnOCR8WusDQrZFJrGm3mGR129JYWw65uQbAOhS2g9XprIpR+wSENoqh0WLPqIUYW/r5f
	HB3e44xB1aB4rwrhucdyq4oqe6lLKoUM=
X-Gm-Gg: AZFdTZcteh4Z8qzdm+JQgcApuszGCmpScuX7BNC09cKFdfpGaZH6lu9PM2vQZiMWwjn
	k/3snTN/0jnoaQifSr8sXFPIjnnbOn8jPzpHYfMojAxlEO/zuI9ePRAHgaw6vz9xXiPZvvu8ogz
	Fl/me3J51djTLkeYaMCaofRX2rvM5lhrLkf/u/53afWBSS+6sQrWJvMN4QN2xWBK+i29LJ98424
	WzDL2Qh+5nRIN+Q0Xwjp4nMBElb0PuTP9a5jDs3aAp3b617Uo49cTqXqOLrtsoLv9r6SgqOo7qT
	A9NKRZ1Tqb3AWK/8zKbCV0oPIYf8vmSKIoMgCVTm3soYu3/boeSadY0lG1Eok9J6f8vQZRuezIL
	1IbnHl7Tm0IbHR9X/xkTjZxr6NYlkUtn8/o0lqA==
X-Received: by 2002:a05:6830:3491:b0:863:3892:70d3 with SMTP id
 46e09a7af769-86338927828mr25585775a34.14.1796225769965; Wed, 02 Dec 2026
 07:36:09 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
 <axAzp_ANsU0bbCqv@stanley.mountain> <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
 <axA5HMGKTQ-xIi7z@stanley.mountain>
In-Reply-To: <axA5HMGKTQ-xIi7z@stanley.mountain>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Wed, 2 Dec 2026 21:05:58 +0530
X-Gm-Features: Aa3M54pzHRoYsPCusTA33-EfMr8m-5pHO0Ler2LEjscE8vysUY4uORrmbwz4kOE
Message-ID: <CAGLmz9+zqiY61xpuft93RzkH23r74U7-QGYjkzR-3ZKZyMGeag@mail.gmail.com>
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
To: Dan Carpenter <error27@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com, 
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dan,


On Wed, Dec 2, 2026 at 8:58=E2=80=AFPM Dan Carpenter <error27@gmail.com> wr=
ote:
> Great.  Have you tested this on real hardware?

No, I have not tested this on real hardware since I lack it. It is
compile tested only.
And the patch doesn't get flagged by checkpatch. Real hardware testing
is pending for this patch.

Thanks and Regards,
Himanshu Bakshi
