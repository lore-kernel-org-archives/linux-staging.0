Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277522;
	b=QaEh1snfSPthFO5hsp7lrn38k7Nd4VSOT3e1set+2IgnwfLSqUJAJwr/FTCp83V0+Md3
	 YYEzvDrJrpEK8btlRCAPz/E4DoYJqIAfQ8fVH6l3dvec+gihZpQ59jyIofID7tSO9ptEc
	 AzjvUjL86MvRhht9iFM0AhLnbeqJL9r7ppWmzlJ9iF2QG9mLeFXvmxAjDMYD/FYMYPsPC
	 N2kFf5GwYpUJ+m9SEf/Rsyk49SnPQyJNGi8kYyoHy83WRvTrpWFRPsLHT0+G6Q/fCP2dK
	 IIqpJJ8Ebmnhr7b3HFBLVbe0+DI4x//phI0qX4Cnx/zk//WVFUDfaE+sX5rTKbDAzdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AFTr4kfRa3RqFe0tOHoR45ayNl5pmG36BhRyyTTp/sE=;
	b=GnNihlCGydsA2/3ucvHh9g6R0PSeH8j4Q8FQMwDFGx/4TwPlyx9DfyeTsgLdR4BXvKjJ
	 yCc+12JLWuiQhHXdRQG/3TyPa2owT1DKlJYBhl5sBxyMsUh0k5hCLbl4wgMaejzS1+vU6
	 jCsBx/POllXvtp8CFQJBwUokqdJCLG4hpI5O6z9tFu9oO7/M33tTVZYCo1W3v9mxja2iP
	 5HrSDy9vtcXME6f3OIggqRMPNpsd635Gq6axIkGzvV800e3tCsksTB5SJnEGGGnp0YX3H
	 Q59rdwrcMPLVAt9nOrgB1SYnX1YHgCHr1lePa886lv+xYTp4NnYI5aExpIXCoQSAX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phtouW66;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B818606A322
	for <linux-staging@lists.linux.dev>; Thu,  3 Dec 2026 05:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B818606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phtouW66
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so127573945e9.1
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 21:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796277520; x=1796882320; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AFTr4kfRa3RqFe0tOHoR45ayNl5pmG36BhRyyTTp/sE=;
        b=phtouW66cXh7Mg5SN/9zsmyioq3h4LQ9oXy+WHCSZIRUNleC4CS+ytpx+KWBcNnYrh
         6ixl/WJtRSHNhDpgVQQhaZo04PfsetSFzinLxHAV5k0dgQyoS4nC5HWPj7NNPzZxUxet
         WAr2s7oUlkf/oFNdys9ucRnGpvOr/ukUebUf4XbvT6pc4WKipCUK+nzg59+O44QH/TNQ
         hQHbzOb5SUuI/yOBGc2Yb8dYHFImwCjT/Dl6ohpoKtSh+G4Cm+JXTMM/3ADJdPfplXM7
         cn0V6AOP30XuNvQk+q7L9+YANz0LvRWjRhH0qrJBcyFEEiZ3QjacNdDmWPCTyPg5oHmC
         AaJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277520; x=1796882320;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFTr4kfRa3RqFe0tOHoR45ayNl5pmG36BhRyyTTp/sE=;
        b=iI+2lGe3IvYJ3YLptmV2HQ/6mEv3zhISVbqMyYb0zUug9djBk5AUUIg417Uu9Bv/8B
         AOIABiCRloqKXWCJFzU9Etl9LyVVQKbmV6kUqBYibQmggFiT9dmFZqtd7mnTNv4Zlwq7
         jOqqmin6wH7dtM4Lcpasic296BCYqUnK+ENl1v3GNpsvd3lutb17bYwB4+uD40kajjLD
         gYcYeb2xv2WNdqUp5b03UiPuQ2Y+j8PA5cEWMK/mg2jIjhBpZoWfgjqZRvY4TsfiKOfa
         E4p9DYDGSsiDinmgwIILZkaKfn3SCcldXPUaWMCfXJzDRQkjq7EcbQqrCDP7r3fbqJY7
         1Euw==
X-Forwarded-Encrypted: i=1; AL+hErGgeAhJMP0cgbTm2kC00/G0eVPjWm3cZBqVBN6CrqE9sGcZHixdjLzRkcwy8qYIa+WH6qLa+ptY3Xo62P64@lists.linux.dev
X-Gm-Message-State: APuU4Z8iqVtnFOviilAdC3z3gMaXligdNTkkM8gZbpMIO0DgAzuqPU6Y
	uyi8HG5je5gR7hFRwU6e2rYjqMmjv5Pbh0hWz0dlghV/8N8BJ4pxTmDx
X-Gm-Gg: AZFdTZfeUqLX11fNJVwXlsxQx9lYVT5YT/PQWmUvw04Oxt3qXfU/pcY02LgXxiB6DGL
	lzyTh+cQ05Ssk8q1YGVl3/biS/vAz2toYRVmIXPvlqlj3hexrNtkGUAp67TewoOBBhn6tvHVT4P
	86EojbOjaSjlkCgYREmTyiPzeGumIsiYAI/5m+mgmnSeAFtmWeXc4k8ZKy2zZqM7Pp6oKn3WGWn
	LHJ6WYEFjMJv9fci7rHylQtXc7HtPC77F0aM4fGgyn7cApRDHVZqrM4SQJo/mrOTlOvwjWp9PQj
	CPazxsK9OPwFHzZ2EMYJPRXk3LX+NzZjs/IrbevoF13TSbuxIVdu7NNp1JZ2f+7P+J7q61/ldmZ
	DP9wPr89MFMQkPkR0qZUVtSx5tcpLyW3E0ZqZfQK/h//b8QchgyYTj7HdSlv3PCemiWPCGQxR3A
	eMWtk3EgOk8OuSuYai2v52BzxvEgCOKRmXT9Ruu/41efhR4rQ9d4i2sK0/nUU+ttSIqyKL/pF1O
	nerQtC8/MXLeLQY02NLjFC5FFE9S+0i2MyodLir8ZBW7ZZsqzAlsSkryM319ac7apPHxnIU50KM
	9nMwi9vDl8w1/b4Xk8MxtHZOkfsv9xMD0jBJdx83/NuLbgu3lunlrJ5Hp1b4qqPmA7sXTr8RPkM
	OKGQCeomkWXaNHLKsUvhX9H4eung7fDYq2eG+9gmjjKaqZgVlMmNuWDOtOmiV+TTWo04Ci4MnFc
	slLHGvADHp0hA=
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bb8881c741mr991255855e9.6.1796277519845;
        Wed, 02 Dec 2026 21:58:39 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm93908661f8f.14.2026.12.02.21.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:58:38 -0800 (PST)
Date: Thu, 3 Dec 2026 08:58:34 +0300
From: Dan Carpenter <error27@gmail.com>
To: Liam Georgiou <epikman20@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: atomisp: Removed unused custom V4L2 control IDs
Message-ID: <axEFCv7zDCBF4csG@stanley.mountain>
References: <20261202220848.76736-1-epikman20@gmail.com>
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
In-Reply-To: <20261202220848.76736-1-epikman20@gmail.com>

On Wed, Dec 02, 2026 at 05:08:48PM -0500, Liam Georgiou wrote:
> Removed IDs:
> 
>   V4L2_CID_ENABLE_VFPP
>   V4L2_CID_ATOMISP_CONTINUOUS_MODE
>   V4L2_CID_START_ZSL_CAPTURE
>   V4L2_CID_EXPOSURE_ZONE_NUM
>   V4L2_CID_ATOMISP_SELECT_ISP_VERSION
> 
> This works towards the "Remove/disable custom v412-ctrls" TODO Items
> "
> * Remove/disable custom v4l2-ctrls
> "
> 
> Nothing was using the IDs so I removed them.
> So they are currently missing
> if it is perferred I can come back and re-add
> them and just comment them out.

This kind of meta commentary should normaly go below the --- cut off
line so it's not included in the permanent git log.  However, no
would ever want you to comment them out.

> 
> Signed-off-by: Liam Georgiou <epikman20@gmail.com>
> 
> Date:      Wed Dec 2 16:47:12 2026 -0500

Why is this here?

> ---
  ^^^
This is the cut off line, I was talking about.

Wait for 24 hours before resending any patch.
https://staticthinking.wordpress.com/2022/07/27/how-to-send-a-v2-patch/

regards,
dan carpenter

