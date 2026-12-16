Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443372;
	b=HPJdxAwIY78Jz7Ab/cUZApy1qHy8X3YB7LOrG/3VfO52GeTmSoOA9o4XWSxqy+jk2oen
	 PhpHKU2lDuT4zoXO6ggx0G2FwM174YDw6zAQtiGXT43gcp1xqnwsF7xcw56hFgjw4qZtx
	 djNJd5Ctcvtrp31LXs8xRzNKWT/o99U8g64a/EQf0hV9JKwGBhHxYJH5xMjq6RpUum5Pb
	 zuhorg7acpqD8cFdm0O7vBcsVzM/JZoiLhOvPUAGc6ui0OXUJHrYRl2Ojrr94ogVieYNL
	 s+o0vh33GZRKGtxQUBc5Yf3MepHOqDx6FGrcWDhtASNLJ/g76ewL8yuDEulx8x0y/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=0kDXKXhz+5rEEBvIef3QjD244ubm2e2OtzrYwmPRPaw=;
	b=t/FMh7Omag45jAqfWXGm/uDH1C2jebTl1l2SBtX0/wsccLSVR8px+2IGKatKIHwot3Sf
	 ilr9zlFzveH6IH1C6V5KPXjOV1Bl5MEa9ZqJhJwnkM4rfeek6/LAtQtAruuWrAJgESDHd
	 WAq6/NQvRqmwii+sMCBnrk2T8GCtr8U2jd45EI3DJGXT+ntiR/NIimB9gNAJo+59Fe4fB
	 MK5Q9+OUG3azmr7X6OPkwmbaS9RA3PRrYMe2IhnMS7vpTIkASrbBkWujUlm7wNUa90HXC
	 rIu9t8VK3btRF0iHcjN7HvxH6xYB/UfitBRWHdOuYZFd+mMoSkhnvEpP7MiH7ipvXtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gT9/3GNu";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F950606A31D
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 17:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F950606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gT9/3GNu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797443372; x=1828979372;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0kDXKXhz+5rEEBvIef3QjD244ubm2e2OtzrYwmPRPaw=;
  b=gT9/3GNu6vNbnO4a6snDqs+EhTK5G6dvwJrs+Tq4z+0ZvY4cEBN9/IPT
   yfzTl7qvDwKovxZGe7SQPH3X2VPn4CJmw9lKeQPwVmJo0yJTf3qdutcjr
   42P/+ZnkvQYSmAJHOdY2k2aLuAjSLzMgBZNJiSCF1FhWS0W2fKMxmQxxH
   IHhnQ1uidYlHdfb1qb4h4DlKmv70y3Lheg10gWDSZxTwSYRAWiDEsTwTm
   8PgUY53noreBgpB9vQaJ+1+U0wKobEoTfdqg7gzoVhZiKvJap3CWWSAyA
   Xg49eCi+5CyFTIfQ/xMIESJSxlKjmdLqHhU5PjM3XUB16zqvNdh8Am6Mj
   A==;
X-CSE-ConnectionGUID: rhEmWglgTreDiYyvxKdW/w==
X-CSE-MsgGUID: O+NhwRB9SQ+c7xWrK5YIhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6566595"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6566595"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:49:31 -0800
X-CSE-ConnectionGUID: yxYm4XfAQzqQEZgSS8j6Rw==
X-CSE-MsgGUID: 7ODjJ0hNQr2QhGXQ05xGwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17931699"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:49:29 -0800
Date: Wed, 16 Dec 2026 19:49:26 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Dylan Liu <pxyforeverlove1314@gmail.com>
Cc: Dan Carpenter <error27@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mike Frysinger <vapier@gentoo.org>,
	Sonic Zhang <sonic.zhang@analog.com>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	nihil-sum <dylanliu050903@protonmail.com>
Subject: Re: [PATCH v1 2/2] staging: iio: adt7316: protect chip state and bus
 ops with mutex
Message-ID: <ayLPJnuMyPHPBy9e@ashevche-desk.local>
References: <20261216111122.166865-1-dylanliu050903@protonmail.com>
 <20261216111122.166865-3-dylanliu050903@protonmail.com>
 <ayKDdhCShSnVmU7_@stanley.mountain>
 <CAPwSWOUUNehZAPXksRuBLAhCeuS-1sLaTSO9T+heLhyzVx=BSg@mail.gmail.com>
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
In-Reply-To: <CAPwSWOUUNehZAPXksRuBLAhCeuS-1sLaTSO9T+heLhyzVx=BSg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 08:45:44PM +0800, Dylan Liu wrote:
> Thanks for your advice it's truly my silly noob fault.I should consider it
> twice before I decide to make any change to these serious codes.
> Do you think upgrade the current code with modern iio_chan_spec a work
> deserve a try?

I suggest you to buy some sensors that are not so expensive but have not much
changes for the last year or two and try to test and get them working first on
real HW.

-- 
With Best Regards,
Andy Shevchenko


