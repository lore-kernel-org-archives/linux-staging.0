Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318859;
	b=e/Piy3TO6Aw1sYjlSaO7oahvm0ue7fOyj93ETW+5ZYpU9uERV4RDtS3phN28zOoYW4qq
	 Dnf4w0+mmJV5JWV/Stu7MBOdVQ6jNqNegmYC/WKcRpeFwkYZu28GKjqKh9NK7iueFsX0f
	 xqfResTahfgXNhbNCo93n7JDT54sBaEW2SzwvmA2uCmZEdZaoj4CnWs0OBT9WB2QhUeHp
	 BKr1QpvHL/uKQDkKLvbDwKEl1uXlxp2bYaG94Tdqtkn3pSsdl0/euGuf1qs9zY6axsg5H
	 5WbMZYTuczZK61VEBKRHR707Yfo6A2JaSEY18cAlOG4s9J+AXawQB7dQ2y4k4kDuL4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318859;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=AkBT1UhHFDd5ZN1Y0icT/6ob4NzZoLYhqmzDxjkQX/E=;
	b=t2Kh5yTVHo7+0N3t4loa2w5KHbw7dn7SjScFEC2KrOzNLCB5R2OJy0YUH2Ffm91nTOkC
	 EnwtFDbccHtAFCWny9YoD+bxpwb1zlyr4cktmh0izPCvI+uSl/0qYO7jU6GVGrbBdhYS/
	 SrwLXriBzX2IoIXwtKFmed7DtbpiqJAF2ggV3H1aY8igXjBb4Qvy/Nfw6qHWaCUBM17eR
	 n5WxqyiJgfwz38HaYx2GfPSqvH+QycpbYlVqOXBsG05W2q4K4JgQBsR0B8V6O6NG+4jhL
	 V0GoP1PmEkTj3YTl1VgxuO4HjhsoISvGMI3lvDI1hTD1NAu7HQ2KhN6I/fbdF9xlMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BbZdwgJr;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38C3606A32D
	for <linux-staging@lists.linux.dev>; Thu,  3 Dec 2026 17:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BbZdwgJr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318859; x=1827854859;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AkBT1UhHFDd5ZN1Y0icT/6ob4NzZoLYhqmzDxjkQX/E=;
  b=BbZdwgJrVe8uSmoH73tZ9ozlQES0Qg9B5PT+p+u/LaSmqMhr9VQkYt56
   zojEvHUIqhNdHTF5QkBiwz706LyKXFHxLB/UwsZYRzGT2b9JpsGkGUuAb
   IzRyS/tdOWWn8wTdkth89NsudZKfCqz1NRuLh/lW5LAbjx2WqSq058nzF
   QkMNEovhbCskfpVko4N+xCgRbsm1UeZPl8stAiYfaiSYZB1ER896xwdiE
   4HIlR4qGqZiX06kvyHFVBGLw6uJ29RofWXY1TOM0RA+JKlxegMQd/Y1i5
   PozkNBkQJbxXIJ3l7o+nBU7E/CUAF7eUy37Cty1gUe8rQ187NGKzY7UAo
   g==;
X-CSE-ConnectionGUID: oJV0wOr8Q3qkC+4IV66X5g==
X-CSE-MsgGUID: b1VKRwLxSZSqTTLUfezZjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5305132"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5305132"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:27:34 -0800
X-CSE-ConnectionGUID: ls644Nr+TQS0K+wOB26ekw==
X-CSE-MsgGUID: L/907BdRRrW69pRGT/owcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5344619"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:27:31 -0800
Date: Thu, 3 Dec 2026 19:27:29 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Atulya Vats <coffeeisworking2409@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: media: atomisp: replace leading spaces with tabs
Message-ID: <axGmgdVj5Bh5nvTW@ashevche-desk.local>
References: <20261202174038.33789-1-coffeeisworking2409@gmail.com>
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
In-Reply-To: <20261202174038.33789-1-coffeeisworking2409@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 11:10:38PM +0530, Atulya Vats wrote:
> Replace leading spaces with tabs in function parameter lists in
> atomisp_cmd.c to fix checkpatch.pl warnings.

NAK.
All the details you may find in the mailing list archives.

-- 
With Best Regards,
Andy Shevchenko


