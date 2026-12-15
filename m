Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313695;
	b=ANF3YGLWb4Xx2XosjU2DXa1YtydKb9N0QUtSWnd9TY/n4VISkIuLvtB0OhaHef9c0u87
	 SzC2JqsMp2+jTmf3yPZ8BoOxPm5Id0QVJZrVLDALMK7CcHVVFarb+21Z5fZnfTVQT2AUs
	 XAqiQqt5+v8hbhLJLe3QZS5Eb+JUanbWHDACAwpQPbOh9yi0G0IK8+fBxmrm06lLrJEHq
	 QQl2s4QPrjLMsjLk2wmfmpGXtmD+me9Nze3hZ7mq9W2xCeIWydFRcDnR5PCZJkB0uS8MI
	 u6oVd53WWtwiPlwJ8TX5yphAvX3HcbZNo1DemktvgIg52Nc7KZSB5mUefc2BbXpdFkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XxTVvVTjs4dgTdzWYfDK2KbzrHWBIzVmoDX7zSmjziw=;
	b=HKaIU8g/kyG8hn7ST84dpvVq3WBpjsRmA8udQCNgyNybAW9g7EHdPK0G2fZKuuid91NU
	 4hePJHQj/Ww9QclgS9br4B94N+MLRCLqN2JwbkjrR4y31NEoq+wqyzU+9LIc4ovwhdkSi
	 r37c0zv5HWNZVwgldCnVgLmoOjbO94HZl94tNcTaw/rAsXBPbNYIHVhyzGH0+hf7EDU55
	 1wLYlN0MXeA6A2IOCCnckNT5+IKKZC6kRJxk6cz28mZWpS+aalb8D0YHOq4IGwdSVsSSl
	 H8BwbZxKDdiP1Twf0lE1I/4YerQAWD87e2oUBz0UD37xvqhJ34vPYYbnr7ugJQ68+ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=octW7XDT;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA49C606A31D
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 05:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA49C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=octW7XDT
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso1871655e9.1
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 21:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313693; x=1797918493; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XxTVvVTjs4dgTdzWYfDK2KbzrHWBIzVmoDX7zSmjziw=;
        b=octW7XDTEnq/0GSIO+OiEMl8EKGjb5OE3wiqzWETxAaYlG/cZMEob+90531pH2dzo/
         kOdWkL20/dm2JE+JmYVDWQivmK0Vi4LroWWw/u89yS9w0Hnw1mAFIP22ctQ4Ha+yP/mT
         hyK+R3RSMKyh5meRg6wgQtEhL+otxfyvMv0sqDKZfhkGqvRsZDWT2snjGq9Spj8Xovhg
         5opVGiLTRUZDN1q0WfNttD9e8ORqQTXyoAd4tn5mfpU3OpI+hzOubwQvzkZRsxnQz+9L
         1UtYGxqG38uPCdSVuWqsHSFDLbydmIx4iJyAq3SncXWMK4FYkHpvaXjs4HjIVGqrvJ9A
         jXyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313693; x=1797918493;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XxTVvVTjs4dgTdzWYfDK2KbzrHWBIzVmoDX7zSmjziw=;
        b=1+gGL5qw+XSf6hrLoFPYywMuXbSSeR2OtWhzx6ndAS/PwRXGVFc+fXVDeQO9uAM+Jj
         QFWSX7LUYWwf6DMDnz62fhveFcKJwdSP5riBfPXbc4jggujjE6nY8jwPLKIuB0mgE4dG
         ElGR1Zh0zkVuUAiugqaCNelbLJ4oBnay0VRnIkbsCUPcIQj0n8FW8lcACjiufdr3HUCR
         Vt3yDBPpc/nZn2RfQmyly53rq9EPGUz1Z1bRemtLQKnGSVwhyAdD+gxh/+ZzCx90j+Gv
         hWlIm94eu+UTodZKuq9imTrl378PEC7ZbktOMfMjrCA2fSDdecg/ZUaGYAfC0gEmbRRe
         cN1Q==
X-Forwarded-Encrypted: i=1; AL+hErFmMOy+8xfeOfJsFUQaLy0OUwJHnTwCYUewRz5rHX0Q5LKhP1nw8MuQ7ZzLB1l2J2kCTSGPmjNCNAdYag0X@lists.linux.dev
X-Gm-Message-State: APuU4Z82LoeOLM5QmjuSwqvdY+Ufqg6AvNhlmWocJPAVRCDK3F7WzuEy
	1K1lun0S5empsEAOP6wZSSFJta/IaU0eZGOzAL2p+YPkUJIBHWQQpCeU
X-Gm-Gg: AZFdTZfcYMTZARRRwnAIBGJsen62bUeLS2yL8PAPV1BrO9i/zU6xMvKYr2NrID6S2bs
	qRkXovbYVCLbzBRWeSAM+TAoOnA2bHtv7VFV6GjLSrfqOF/dRxm4lVPQC0rgVPxuGZ8grxoCP+R
	GAswdtR6Zya1EsbWWastr0pt8H0Avrq9KmPVOOAEBBoS4B93GZ10SoWEi1bf+yeA4UrelZQctIF
	m89OsjnmjrVQy7FtNMDUMhFhMnAa8jVfV5IoKUhFh4k9iwkdQTFsR9irBvz13x97ejiDCxcPO07
	sNDQsS0JO22mbCxVmVra8G71nF6K4zD/8kT/Nj05nhbjGe+xR5nR4Cp6S5e4htLV1Nkp4dnFb04
	ZB66rUzWFUVkubpjxtDgOvuCKfRp7weEamXA6Ui5/cJdsJZY+pV3uGugaohiiUOkuJ/LMNawRpE
	NlhJQgDpz7sWAXkC7ZI+Mc4Z+vNtzv+JSLzpSG5Mv/Kb7osem+40MLorXvmbrIr49wwOLXY2nlI
	a9aemBgUEcW/BpXDHS9d22oPWPJzo3KQB5N6o3N3yij2rXQw/jJDgxAB6RJt0hKFb1a5kC5FWSC
	fBNa0z6CBUR5oIQ5W7/O5GVmeCIc9s/s9kr8jufZ6MEJAGpOexnYlFvDEbpBFNDhcmb130RlWFA
	j+zvsbTkAhwWwry5tmNhzWCOjXZeysbK0hnMg/GhwN8t1Erwpoge/1CTjkBhBX90JSC3UnN8RtO
	rLYCLs4Xd0dF4XDw==
X-Received: by 2002:a05:600c:4e44:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd8c1962dfmr12198785e9.10.1797313693049;
        Mon, 14 Dec 2026 21:48:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295914sm1068748f8f.53.2026.12.14.21.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:48:12 -0800 (PST)
Date: Tue, 15 Dec 2026 08:48:07 +0300
From: Dan Carpenter <error27@gmail.com>
To: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: replace busy-wait loop with udelay()
 in sw_i2c_wait()
Message-ID: <ayDUlzu2HjEosxmj@stanley.mountain>
References: <20261214231256.58043-1-matvey.poloskov.dev@gmail.com>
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
In-Reply-To: <20261214231256.58043-1-matvey.poloskov.dev@gmail.com>

On Tue, Dec 15, 2026 at 08:12:53AM +0900, Matvey Poloskov wrote:
> sw_i2c_wait() currently implements a delay using a loop with dummy
> arithmetic on an unused variable 'tmp', which triggers a
> -Wunused-but-set-variable warning and can be optimized away by the
> compiler.
> 
> Replace the loop and obsolete comments with udelay(5) to ensure a
> reliable delay for bit-banged I2C operations and fix the compiler
> warning.
> 
> Signed-off-by: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
> ---

We know there is a bug here but we can't do anything about it until
someone can test it.  This patch just hides the bug and makes it
harder to find in the future.

regards,
dan carpenter

