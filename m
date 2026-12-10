Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909704;
	b=lQ/+EIZuLvXTjAVYWg0jS5PTDIiVFTWxiqaN/EprzG0TSmuqrR0JoBaUfaiLJWRFT21n
	 vLOUbCyoKTqFe9lmkYkTMSHM4/E+Hx87xJ7LLjf+e7mJNVlMNhKnMPgs0Mt4T25p2iuOz
	 1Jp6mfeiLyQFZE+Jrdo8EdHDNX9pT2CH2ygqPHhHxFyvXRkunfDz0DaY1QmfTzCmWZRGX
	 BFyzV3/ZiZNpfx4vXdzbvfZ2urcB+9tckt6Gi+rnqZ2+bEywGmpLbM3d7ZgcXNox/Ccos
	 jip2gZZ0kiy86lYDBSvwfGQEC2nsSxfkmuVJHjg+YWFvOxBLBw4Y3gndy//pXWHmT8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909704;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=DDiBazYa+fLZP2p+QHWVUpaxkjj1FF9trtuhCgcPjCQ=;
	b=iU0tCY3NkEbWWygCDNDkHgumSsh6t1lKJNQhNHSYfUXphA5F6oTbbNV60cXQyKfjzPCs
	 QAKjYi3/IEwMVICKwy+zAmyjcFdGW4/JdEJnbjnZ+esyfqb3lEkozhyquvr2b8k5xxIpI
	 NiHkNKvtR4PzMhSPEHEpOdd6xvXMp2UhVbN0EwBrLH8NdLCzjK/N5V48C6bHVeSrsfkrc
	 T8jP/Who5kzf/cMA/QT0IasHhYbLTDLdmA7mXUoW9pYNP7GdLTqtm5KDXW83ZXX0LLHK9
	 rW8lhBHDn7OY77QqvDaZviKtUjhuVGlM+MySHpFNY5xuI3dZpGGXKL59QdZttWZ5zsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=km9zllCh;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446EE606A69A
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 13:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 446EE606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=km9zllCh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909704; x=1828445704;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lCEAuCop3YwVCiOR6CHrUfy9MTEIsI9rTxOn5KEIwjM=;
  b=km9zllChh36ycazXQjJS74Uvt3sxRzqUnZbPaXKj6dsrTMrNvqe0ILaN
   Zfce3zf0ZOYoxmlFOnyXfqbHMbHfr2h/GSHTD5+QX+TdShuuqbAMHPAnd
   VLJsHr1MzpSN2QaG9CRUzc/SbuNqmLPOGK3KjJkSDQh9HqEWPSLbRdO0J
   JchSVFJ7zNAadLRHLW6AsHzbKs2Pz8M6OWBK1MRRI7Cy+SjOWg4jASgrs
   8LR6ZkCzbxs8KRaJIfXDLBZuYzQr+/m23e6V5PKzrbe4XU9in4enK3rPE
   M958GzZ9cPyADyYrYU2agHPTx0OI5bi03itiLcEvvzZQGD/Qqv3F6t0oz
   w==;
X-CSE-ConnectionGUID: +fIQUvgdR9ecyiTSidCyZw==
X-CSE-MsgGUID: IXyb67RiQCGzH721o7BrFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="373259"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="373259"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:35:03 -0800
X-CSE-ConnectionGUID: wZQFUB3UToWg2wk4m9Du4g==
X-CSE-MsgGUID: /u0U28SYRxusUCKJKbczCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15777494"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:25:13 -0800
Date: Thu, 10 Dec 2026 15:25:10 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: andy@kernel.org, hansg@kernel.org, mchehab@kernel.org,
	sakari.ailus@linux.intel.com, gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] media: atomisp: Fix potential firmware leak after
 partial loading
Message-ID: <axqoNoS5tBcITPCM@ashevche-desk.local>
References: <20261120173523.3923967-1-liguangshuo@mail.sdu.edu.cn>
 <awP20Wbc1Fh2dWpN@ashevche-desk.local>
 <20261210124508.151073-1-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261210124508.151073-1-liguangshuo@mail.sdu.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 08:45:07PM +0800, Guangshuo Li wrote:
> 
> > Please, test on a real HW.
> 
> Sorry, I don't have access to a machine with AtomISP, so I haven't
> been able to test this on hardware.

This kind of patch should be tested.

-- 
With Best Regards,
Andy Shevchenko


