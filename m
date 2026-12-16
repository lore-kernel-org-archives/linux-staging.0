Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437840;
	b=B7HBGR7Q6GY+8Io5TANI5P57T0w762A79/A7MCOF2iLq6krNmR4NN3SSaUM032Yq5I0F
	 qV2mprzzLjXoLKxVdO708AQYSdKn7AKFIuIVmCpgQAJgqDhP0hfUJ/kN7GooI7KyFO09+
	 xeqJWAJmM36nHFSmAeEjs35hLp7wv84g11IkexNsKAW7EXnAbwpPBgD1+qmjZSyqbHbyJ
	 IM0iOoDqZskBmo1bgHIBSGcfS3PLQFGAVE+b4xLh7TAVsRPjlwgi7byW3y53BR+hGLfHp
	 a3SIFZ814xmGMXNCf1fQC1qD3VuBa/a9XF/QxwgyyUaDOG+U9Ev5HvRgyVI/g8SoNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437840;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=CUoX+qf7gEQL8DThkncE7OKtEi6zkrouOllV9ULSDw4=;
	b=yTyxZvEhDPmHJwJC9onOQ7zO6XetquzCY/dp/Ax5lxo16Z2QFzcmbiDXgPqIQbwfAUQN
	 MeDF0X7VgH8LCXeQRcimuzw5c38EfX7e0K9q4KL16+xEW8TyGlaS3yfCFhyYxOudnmn+U
	 f0INMPPdv05Hd2UIdq5egi9cpNCcTTfOqRZGywEjFZM7nu3HN46yxCdOvrDSq+9PQwosC
	 bIGnLNTdY3oCcH3m97HdVt9toMCSYuWbby/Mk2dPj1Edapxh+fQA+eW77juW/FIncasl5
	 Cn6K7RHSdxqyCQRB4VADfQBlQLmgCtLFeG1Il7HS4TcKHzplx8HB8oF8eM09YoeoHvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkKPq7Pv;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8E1606A320;
	Wed, 16 Dec 2026 16:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F8E1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkKPq7Pv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797437840; x=1828973840;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CUoX+qf7gEQL8DThkncE7OKtEi6zkrouOllV9ULSDw4=;
  b=OkKPq7PvJyvs0YKd1JH5P6ob843eQaQWQyddQZBNx/xxiz/V0XK6XCRf
   uOEhzT9XoxCvBrlQn14Ngb2G0x5xqmIaAerpBZBz3x2ads+quEqM50IUT
   pu0kFED0eHtrOoQZZkOwAHAg88ykUJbKlTfh2KsMzmR657LW+36/GUgtZ
   7u9TEroGCJT/8WQ5dkKdbbrpKnOafJnZKgKaAOzPr0p0cGAFTAN06eYwv
   c7uTZlqa6o8Utdw6tlt2kHe7H8Bk1nM3i9vi8Y51ngIgauyL5hLc3A6bV
   /GTyisXTcJP1toj2rcPBPlxQajuE3JuU19VDbYzX9zCLOu/tV7XIO1jlp
   g==;
X-CSE-ConnectionGUID: fjqZrGueRKq5sFEZMAEtrg==
X-CSE-MsgGUID: aZDTPCPxS4SomIAFSopY2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6553273"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6553273"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:17:19 -0800
X-CSE-ConnectionGUID: AOgbPjpwTEu7w/dOtWE1OQ==
X-CSE-MsgGUID: 63AwrNmlSqaRmizESUR2jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17628843"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:17:15 -0800
Date: Wed, 16 Dec 2026 18:17:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Feng Ning <feng@innora.ai>
Cc: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, andy@kernel.org,
	hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com,
	gregkh@linuxfoundation.org, ~lkcamp/patches@lists.sr.ht,
	linux-kernel-mentees@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v4 0/3] staging: media: atomisp: use kvmalloc_objs() and
 drop redundant OOM messages
Message-ID: <ayK5iUtjGJReJr2E@ashevche-desk.local>
References: <20260714225235.47134-1-rodrigo.gobbi.7@gmail.com>
 <a848c700-f1b4-4975-8c80-27b8c81160ec@gmail.com>
 <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
 <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
 <hJsjct8uKjt_k5D8QCtv-ehNFlwZBuNa6jN2XRATHaddC-8jg0knSrcF834j0vhtOAmqOhYkEADxbl8knwuk_I1bZOUcc3nR-oTLIr5L388=@innora.ai>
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
In-Reply-To: <hJsjct8uKjt_k5D8QCtv-ehNFlwZBuNa6jN2XRATHaddC-8jg0knSrcF834j0vhtOAmqOhYkEADxbl8knwuk_I1bZOUcc3nR-oTLIr5L388=@innora.ai>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 02:58:02PM +0000, Feng Ning wrote:
> On 12/7/26 20:48, Rodrigo Gobbi wrote:
> > Please go ahead with the rebase onto the current media tree and the
> > v5, if one is needed. I'm fine with you taking the series from here,
> > as I'm short on time at the moment.
> 
> Thanks, Rodrigo. I'll take it from here. I'll check the series against
> the current media tree and either resend it or send a v5 if it needs a
> rebase, keeping the existing authorship and tags.

Thanks! Will wait for a new version.

-- 
With Best Regards,
Andy Shevchenko


