Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797095064;
	b=VeDyuu1UMvz5VdbiXq8CxYlkdiAAam4Rt3PZRHcVlSF6GOk9DvoE7juaBI8Ibnq4nnlV
	 dgcb+9HfwhEIRefI3Mmo9xTB+7e+cYB9FlYQDIYk7e5L87IS5r+yY+90A97yXwa+D/a3z
	 jjjXFD5sKBotXD5o5fOhtz1XfXPvJInfjdRJBvXZddzrJCPuim28SRcQJfLYvipyE7Wkh
	 8oYVm/Bolt49ENj6cCZX3JT8Q3kbqIPQf0OFtyIRCvfWPX5tQt6gX1iE+BFJMROrWjIjJ
	 1vY/U1uf5K/yyFTQVZBWe3JS2H7WSBizPi1aHwC1e3aYmSRE/Ss8YBCWfvKSjSRjPwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AZcphyINtzZfibbWudiMtCwhjRnPiz8+DiOAOUpPoKg=;
	b=jvl9REh7n0jWQn7SuQ5BPF/kfF+9AJgehb+IbIQiMZrMxEv5dS9JCJaffiHTVtBskHWX
	 U/ra8X7aZnl5xo5wU3jxKUsZQLjp2TMmTXpHGYqKaE8RMlEiaLJpxLZ0XlZR1+quRTaPP
	 0wsQV/IxnfQEuE0DBJgQ1rTcOdg5rK229XRCX6EvEAXdxUWvQXOEmBIMP+6oQqc2LP4xh
	 ksjs8Il4yR8Sd9FuwddjU7tEmrsQKFR9tsVEvr/EJMaJxQxN2K5uq5Y3alYx7WJPHV7rs
	 8gZJIKFRfHRl/Lk5FXiRal6Ok5g6Ec9Hlq5T/EFjkiSEYSp3hL5uBe9QuzLEyzJbbiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGKSGZs6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87932606A31D
	for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 17:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87932606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGKSGZs6
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68048ac7992so1867192d50.1
        for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 09:04:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797095063; cv=none;
        d=google.com; s=arc-20260327;
        b=XD3Tyt95vsNhRaQOQHbC8ad0dhjoWo26aAYUCk9/HmIxgYF8Gnr91oa+OY5zXGZg6I
         N0N6nwNByRob4SbpqBqOW1uUKMHNwVLmrA8E7YPWySgKZC+Tbi0s0uri6q1UMdZToFRI
         Yq88g+djL1EbhsR3ZxOop43SKo66vkbSlyisz79IpAuGXsuk3c17eW7zx6fdJ1wf4Grg
         O05K49BYCjmHnF16EN+ovZtWM9kuy5GuM677/A81V6/kTURqDYZdvpdSTXhwTfHFKSKW
         TXv32FPStTi6U2frMPa6o2Iq9VkYkJRlq/X1+xMDZQglO0AFDe1WLL1pIwqclUcb3X8e
         iPLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AZcphyINtzZfibbWudiMtCwhjRnPiz8+DiOAOUpPoKg=;
        fh=icOGQgE5ovz0Gbwy2vMnduP8sWMM/A6xMVhFZQwl52k=;
        b=FTl1I4c3hdhBKUyPz9P9vdtYKMI0LpO2XiLiSkdPw3ydZjju9o/JFFqgFMi7hBsef6
         MpaxaSz3XNGdVFgmBEyKYMn0Y24qxCa6iMiz3MFr8y2K+X4EPPjINSapgRM6lsjgVdDS
         RXCQCNyuEYUHx4u0LRzvKjK3KXw/IjOf/pgadOTjlQuAD6gMZG+1nPS3su/zFfNUM9yM
         cZuAloIYoiAyiy3QS2iumnew4OVA5V1kSGEFgH+djkaSPG31GDEX6vwOkyx3mMybg+3q
         EVTzBYBJfy5StQ7Lzr3tc4M5hsqHVGjzkXZiXQdkL/STKCpm2ENG8goCauoF9cjboxf4
         ifyw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095063; x=1797699863; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZcphyINtzZfibbWudiMtCwhjRnPiz8+DiOAOUpPoKg=;
        b=AGKSGZs68W32RfLRhSxM81JQeUhRidtYrRNLBCn5AxjU27b+dA/pFZBZaYdFC9kziz
         hUHRooUPnFYqkPW30g1pJfsPFdeWySo8KNLJd3DAiNNLNH7npybHNwlHByiOXS/nKWuM
         vaSfIgCMYIEeiLuLNwsu74ikndDvUWLkc8fMTdm7iUmJXTm5jgp1RctBzqMeU4TVkcNW
         4iaD5FLfjbWoFg/5MNcFuTvmV0M+D4WRl0VEJYgiyfiIu4G8ezuy6DWZUJ26FeKcXY2j
         5r1e0UX8VFBTBrD+Bw9BZGm2a1bts8M9bgszEpmHEUgLYaQCWT+L+Bo3KjuaKGsy+puN
         3oGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095063; x=1797699863;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AZcphyINtzZfibbWudiMtCwhjRnPiz8+DiOAOUpPoKg=;
        b=aEr4g2uqzY074xbdIbQAoxw7sCRuhb27xlMGyVVJhid+XZSuRuijpYfc7kxugB6mnz
         27O3yogiHazPamCLAYUsnRQTcUYtgPqXppYjMvzHynjcNLli3T+LcCHWXrLGUxEwDxhJ
         So7+b5b/Ql4jutTTrhAMgBdSEQKjTXDyFXdGCR5LfYMctCQ24nmedoHrpCMVB+iwZUKo
         1jmMllOFpePGrW91Wwysq8p4GKja0uUJIkYMCuo4uRRDQQv5fW0NsN7zLeCdBoIBK1ez
         VmVCj/HlXmg+k463Duw7TER+DCL6GvoyBx2ijNqfBqR8k689nVD8dudC9I+SEdIVtmkb
         81lA==
X-Forwarded-Encrypted: i=1; AL+hErH6ECMpxcL8sr39+6IXg/xPrkC+Hkem7ink+anHN/lFICO/hdrLAdv/yMoU4sBfTjX2E/G9t3rqUNaaZ/LO@lists.linux.dev
X-Gm-Message-State: AB4q+uEw6zPdgJDHtP0VFlxfLXJtL5WgYbtjJXgdYplIsRCBn3/izePH
	cRthSbP86NbOSghmtGMmhfj7WZZfebFAI5onFKNcOkHiRHbF77zMOb4RZ0BBoLHVK3Mxj4QBqgV
	BpA1KFrIjybiHq372R87FQh1QbDO8IJSGRl78Kig=
X-Gm-Gg: AZFdTZe+WnTmbmV6BdPO42pUtZR+x9pinFWNEZtNC+Tv3p3JSxbebvOv6BrNXwmZ7j9
	b9uamLhmPvyr+3diCVArCFVNOWLqEZdzmjAZSkBtCGVdAKk4LD9WffjLwQAk1+31P12DogRT+/i
	fAi4/pvSlnBSArpBJyR/8RNDmQmyoWVKvNwWCYEQd5kZH2N0hVDFaWxfG0UBtEm8PW+SOo9tWon
	3r8IbqPBQHqKrT3uzgtLn999P4kNY0rCy0hVzkC/rem58rZveA/O8B06UtNuqjZwLRxAn8TNddB
	74CCnK/RguSPTL49jhgUpbRgrrE1j6hIuRBWVcjr+WUiV1vKsV3iIty/UHelGxvC+UtY973KvmO
	ExN49oJCe/3JDZ/oAN9vcqeIlsojIKZTh85HkTNrNyuatNk539R2kgdtYCFZQY3dVMhyPIg==
X-Received: by 2002:a05:690e:4791:10b0:67b:e78c:43da with SMTP id
 956f58d0204a3-68067e1f8a1mr180030d50.122.1797095063286; Sat, 12 Dec 2026
 09:04:23 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212140701.156692-1-kanishkasolanki456s@gmail.com> <2026121252-corned-deluxe-21ab@gregkh>
In-Reply-To: <2026121252-corned-deluxe-21ab@gregkh>
From: Kanishka Solanki <kanishkasolanki456s@gmail.com>
Date: Sat, 12 Dec 2026 22:34:12 +0530
X-Gm-Features: Aa3M54pxRRYJTTc0PS6CB0ZqVeV5Jz02SsJNBxyt5wO7gr8P0oAaxWFjrYvIrg0
Message-ID: <CA+khhQu88sRDYQa1W4o2_KtvMDJdY3Fy3B-gqLtwoRa-4pKk_A@mail.gmail.com>
Subject: Re: [PATCH] staging: sm750fb: remove redundant assignment to info->screen_size
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>, Teddy Wang <teddy.wang@siliconmotion.com>, 
	linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec, 2026, 21:40 Greg Kroah-Hartman,
<gregkh@linuxfoundation.org> wrote:
>
> On Sat, Dec 12, 2026 at 07:37:01PM +0530, Kanishka Solanki wrote:
> > In lynxfb_set_fbinfo(), info->screen_size is assigned
> > line_length * var->yres_virtual and then unconditionally overwritten
> > with fix->smem_len a few lines later without being read in between.
> >
> > Remove the redundant initial assignment.
> >
> > Signed-off-by: Kanishka Solanki <kanishkasolanki456s@gmail.com>
> > ---
> >  drivers/staging/sm750fb/sm750.c | 1 -
> >  1 file changed, 1 deletion(-)
>
> How was this found and tested?

It was found by manual code inspection while reading through
lynxfb_set_fbinfo().

It was compile-tested only on x86_64 with CONFIG_FB_SM750=m;
I do not have the hardware to test it on a device.

Thanks,
Kanishka
