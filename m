Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=JN+JLrjZ0vGpPEfFf0VeoDQBGNxowhQShAHUbeAaZ57koaZIlVlF9N8WiKxylCNrRLn0
	 JQLQWseimslYCboSg5zUlRf+jaxN2p4kJssi7g0H08lp7embKi6PupdfuWtBI1b4CuBMF
	 lLj+Rpj6FayiiskwmkyYJxFbLKrLeoM0T4p85GPY75/GF2p8nUaYAfVy+ccIaGTGqKwNf
	 I3PpoCTzMBkXtBOBGIVCQIa6jeMKdxLRcgnpTePCBt+3VUzKRIqn2bM5X1ZfTB0TjOopq
	 0lGWE8iU+Hr+fZie5s9uUn089UQHbC65CHH+NLl6V/7sRHrl09EATFGyakxX+2oftvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=r6fyuj1mr8bk19edrCkxpnySIZfJWfAQhzzon1m4tzNyW93sjlGoKd3R0qV0MXJXLjPs
	 0J5JA2St6sCeFKWBhBiR88txgfI+0snst2gMqNILKgItBskba53vP47sZWTRJzYgG3DJv
	 ipmVDR7eDxrP3WBvKxrKylKo96sqz6UzkEtqDhzmHJZvw6sSjfHZ0KD9QsbpfVyXQfEGe
	 gIxhyUIaLZmnVo82L1AZ9R6YWhU0Fk5fSaN2/EEuzaZsCO3CA8bNL5D1HZz09sapcE/CS
	 3XvZICa6AfWysRtKAmFIKmrY+gQ9UzA41Fi5CjgRT7N/tJmbB2SeH3oZxnMLY+Q7rMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JOK9/y9D";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27368606A339
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27368606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOK9/y9D
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so271464f8f.3
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=JOK9/y9D5h7PqlAjKSrhB9mNVOXdT1JM80t0jqCOywpsIhso5Xyy7ALvVwkaa7v+Ug
         Syz5y6UEk624lJK6CrQ1IVEEI18tbbi5SW1GzxKJfKN+CzxW+NyFQ9v81t6LVdUU+0q3
         ZKh3rokitG69GZvqlEXM+7RBPy6CT+a513TmmjRUpIQAtrnafa33bEKb+CkN+1U61pg3
         hk4k4uAOaELXRMg/6/Indu2//s6gfDlLyVHNuSlmlhavhjak5lmF1jJPMC/nthhwJfPN
         AtnGutSE4fB6I9Paqgs+391MSusFF9EhbyOllyp6voxtjzfjh3/TFI+N6IEhbeNNCYrL
         +cuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=Pt7yg5wxhFtW1cgVMW+gp/AbQv2Pb2tZax7ESLOWy17DyIy8r7N19p19rEMJ4g4t/9
         QVHgbVkUTvLweRprKaSCwwIq+R6WmB8WYg7pYhIAfmR1GHsm/apKQp6AS8XtDeentvhq
         /u6aLjXB7F7F0tyhuRud3DThvsY7/wZWm5imS5kPqNM8gIB4Hrxxxv2P6P+u1wM6UuCb
         Bo0P2ynlSJKj9p2Jy917KQ169xY3x2encleNh3Z48R+MaSiIWe6NAbGMRhKbjALzxvmC
         MB9TQcP9yT/e44b1a1/l0IrvivQEYuP00yFuEpuu12XcYECzprBRRpmXx2wg06kzdpux
         1KiQ==
X-Forwarded-Encrypted: i=1; AL+hErGKi//WigtYipsKggCKLTC0xMv/VQeyZ4qPlpI1RilJetXQUZ15AlDxCSgV7ZRuGxGuJBO2m/arhazOHSqo@lists.linux.dev
X-Gm-Message-State: AB4q+uG+LGi1ebireySQ0zJpEwMf/4bkL8UI01mog/DeNA7aRZ3iN3wF
	q1KX9bCdIif9h5r3uzl8+Abj8h5C5rn9O+Es/bG7eZ3w2EXQJgi2TD5t
X-Gm-Gg: AZFdTZfwQOxMtV0/aG2sPfAvkP/wmnACr0X49KNt36IBHdIoWeBBNBVYkae//v5KnHX
	2SXNEFPdgFxC1WjgOktk5AMv1xwPRHri1oNDV5Nx3gXOgemuD2+jkp4S0VHjt/cbPcafdCfErQz
	NLQ0fjhdgtDTONPY4gcXybn32IXOy/GHVNcNFOxpcSQwAZ4OfDqBH73o/qa5eXPyuzoEKejAImy
	j3v8yLd+COQPlfokH7QmW4RhXTnmfSAcwzium77pKtC1H20zqPaZ/WyWtdvfa+vcWPwZI8LgClB
	x1d09ZIi1iY2z8l5omS0H4r0mrHwQTZ1Uk2Sawf9QvE/xi2VWBp709ENcJBr4+uhZsL4LQQ3NWA
	8gyuhvlFq2pmU3Uytg2vIKKyEqeuKX7YklzAnvvW5cxxK8eZvXDM2wAqNxNvxGxwVBMbVwqLlCl
	EIvgR7cwt8e6iTBnhIr9SvlCxHXEV6HGq4NAnRYJi3x83wYz8AbOT4CpWNKXYKFxE32xbtx3q/s
	6GAVKrHLzzjntRYFkzjm8QcOsliX9/mUctLw45bTjwlogwSiknUeJwhBQtMdYhti87Xn8xUPVH/
	IOetPTrHx5gx63Z1KPdEo+Jag+XH3uk5cdv3S/bEQD4eXOo9Dod+hXL+MD7v/xPToTo9JtiNzdq
	eXgenadNt35FdJaUN3aivf8NmenD9d9+8E0hq/jRPIGnxozciTaE3QAABpG5zdbKFtVgL6LpZZz
	uykdCrvLrMXSIeqg==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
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
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

