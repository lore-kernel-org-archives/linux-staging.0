Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=DHy2chI+ktvYoxeSeHkfTfexMjBV39Zmm4WiVAH944L0TgFfgtWMGDLASCn6JRoh4ugU
	 rZntPvbWnYx442wO5pVJ6xlTtGk54KYPvWJ6mnVnC1Zh2J74QQAO12R7jXEyivvuOxSaL
	 O/00z+tLDiUyU24b3dMQAuhbb5MOjoWjxxbmR4lkmaSTUB5n9tHhDCrHid7ymMerOHZnJ
	 gU4ukVsrYFYj2re3+ySff0T925N+FwGVECo1B7d55u6bDELZE7A4xAMMBEutjtpFRghGp
	 he9i8FRfM7oVyt2WomskkuM6Y0abJPd/LtbiIq306mCPJbn76w25XQsyl4OKlPzmChw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=A4MF5sgTZOcropN6DnJFjUm/s+JzlkJpgFv++NNB90oT2mHB6jaAyB8Mv/210LZKg736
	 nlzP32tt4W4FlYZnOTm1n08H5HWmlEXswcRf/ZBTHk92GbfY9OO+N4MkPNP366UID4Rh0
	 o5Q/XjsywvZmE6gFVPAoOvP3Opsr8Wr6walkGOJORO+SMKvTgejKajCfFioXGr6o33UKw
	 wxoEyKDRI1wWECAckhfnmB0fPyh9/sWT9P4iYIf1602jamZQbbV47WmJXdHxoRiFhYzpy
	 h3N2p84cPNl/0yVfLG/oPy3QJCRYIxw1fFKyuJrlhs23IROqLlwo04xEodA+H+UVeEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2W1TJzT;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925B1606A333
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925B1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2W1TJzT
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso312135f8f.2
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=f2W1TJzTG/grM7tegotAUKjoqXxEOdm7OunEKhr+7uHLMcphUgxAS15KGxW/K3eMBA
         di17cgjJd6PskQiIwSio2LKHMa8tCq0mUyUwX5gx+N1knXy/mplL/ttfD4gRoiohYWtX
         bpCA7xLPNb3PSv2FttJgN0G9QySgTuA/S1EA6xKe558WzmgEpM8oaoV35kGmMuu5bt7R
         feenUXfywxhietok08EGSIkmkItBek5Ldc0r3gspP12DaAXiV+yCU9UNJGypge3AB6SS
         o7gtuOBYrz3D3o5NMbzFPaqOO4w9JFxuHbSVI5kQk6B0rDZeqm1C2FQZwrI+e6YajOGD
         lQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=S2xnPKIdJV4bRW8xfTLwdcrXrZafrPVH/57UFjyhT1XGRvWZ9i9RCeglUtAE6QETDn
         qcbWfr3TWI3kQhkHpEjlHnBTMxKhCvvwFTdgqyt+xR4xoIa9l2rtZ+Djixv8sgL1z4OO
         6jUNSedQJMHRpiwIUvsxzCx8KTRWtV6MpUgVgJFbxdWRNxxa/LkiUli7vQttV5YdAZar
         HICc8+URWJOBg6TD4yBJg4i3VIzOBgX0r7wA7It1XGjaZl4tps+yLtax3KLJGwh3b4ei
         8en16h236LsE+LxQTFwKzeDdweX0SDaci20DWn4+U6DMHtcsM/VyMAr/26QPwpzviFnT
         lcKw==
X-Forwarded-Encrypted: i=1; AL+hErEBuKRfYBg/kEMPFS8GrKS9z6DzbtaV3aSyhB12D7bfNePU63vmN7umye0EBurqDRAGCvfCJeoBag3ceW+s@lists.linux.dev
X-Gm-Message-State: AB4q+uE6ym8OuyKWSssUp1XC2mV1f4wCbJjJ4NobxyZW5NLYTHiaZ9X5
	w1jPWTBY4pL/o5DGLdS4KuluRFjvD27olJAGxrMtjkCOI4NjqDCdmmac
X-Gm-Gg: AZFdTZciZtkCLpVhtKcnaQun0Y3OVVjdwa8S+MNfphSMW2MOH+1/nm1fF65RaZoRhRh
	MR6v6+9HFeGo1ioc5U1poGceVTA4o7cc6BWYZe35CPBI3B/A6qIwFflCIMBpjMfkPlQPC/h95Cb
	Lghn0AmOtWae+cx/6riZwz2bXjBw9FAA7lnizFQ0TWM9wELqz9MWZcFa6vArC7vfgM4PmFTW+Qb
	tL+gZUDVZ8e59hBLm3ykEwApZ2UoGS32p3bovwkFyP9QiPaRw/I0sOP0+pKyIHoBCwBOzAU01lW
	lGp97R+2t8+XMleWl9GwEt6pC9HzGlkUIQqv84rMZsoCawz7hqZW2bQOmxkF2DqFAknMWnwkVtZ
	PKepvI8uzshiQEbGgxYWi5/UMznA6ExSdCHD99wzaV9zFtDal0+V5kcB4s2a45JANELZRPjfX7E
	k47+ek2MgFDglAvRiSjWz+iKgehsClg/YiQJ52J/FsmmLgkbm5qFPjlUGgBZ6LtGTrWh2zm/VV5
	iXM+3LZuOQ7bJ8likdPP6EXFtg9DwfsfD5uF1VgSPJlRcjgM0bUtk6v1rUt3TJPp1Hl0pFC00h0
	9x7J39kJOaa4OkBK3wnZFDP7C+JxylOXHDvtW4OAd3uUXVx1Dx07R4GKBqFQnXZnbnVHryS76eH
	Ato40tKzeTKUBIlVr+rYwneYUqXWit0AMA33gNPqzF5Boc6DVsLTW6e4ohYcZ5BzFvZ7+IMK5Hp
	StwRaRWQnj7b+N/g==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


