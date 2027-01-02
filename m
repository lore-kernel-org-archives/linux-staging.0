Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907434;
	b=YdY3inJBuRlIEnICkI3Cl92LyGAUOuCblODlm5UWAlHT/LicwhkSODZOELkJrFhnvgWs
	 UKU4RPtKR+DLsq3tKRZcJEoieBFQ1r6Ps5V3q+dTKg3N+OD51I9uFKDK2KtKcKuV0xiS9
	 8J4fGaXq8pzomzM6YUVejQmAg2pA2Tj4VH6Ut5Vcyyyqpdqyi0L/X+E9gnwZpsqASMJEB
	 ypFCuNOgMvTmm30MRYeiDAFMSiFwQKVXNeICKZAxku3367vWvWbPChdh9PskJ6gPwLYU+
	 pyruxiwlMivP4F8+1L59keL5LBGMDSGiuiXiklfEnY7C9cXcHnYAU+2zhkOfs+bBlWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=srQ6+O7S3gns1rXlgDFcanEqZeRUy3vC/nrZr4PE2pc=;
	b=lW4tpnoQFHMpGWV5MHwbWOHhO7MNG251Xt8N99tJQnPTyPmL+EONokuu+uKxuPngW6o5
	 70EuAL6eGqjQqLy2U9b7CR/tyePca7AzAuJbEMphuevQbVvLrWvnLRTWt1H4kvaIcPcKF
	 j8QtOoOZXmp8Vbslhda5+T21XFdCNlUOLBzuCLfPqUUV8iyYvGyiikb3Icgl5+G3eo2AP
	 9rLHM1XrHYgTbStH1P27p/SSTPzi9caTS/z/jM8EJmRBn8fVmvANIB40Fc+9KVNQ4m1xz
	 yeEo32FYs+YOk2iVuZ5PPF9mxDEukZWSa3wAuuWvOno4Z8PhHsKGnLF9LJoDJIr9IkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df9yapFW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6DB606A68F;
	Sat,  2 Jan 2027 16:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df9yapFW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802F31F000CA;
	Sat,  2 Jan 2027 16:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907434;
	bh=srQ6+O7S3gns1rXlgDFcanEqZeRUy3vC/nrZr4PE2pc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Df9yapFW9Y5WQvoRwEfkoC+HdXheBN3kvsFUwwgv1VlKvF1TZ2in1y27UP1i9ahoy
	 50DOPjKOmDFycdAeLJs5mFakkbi/+igwOFDD6p8bQlwP0lLj3I2FrLvJcDnJ8Wom+o
	 AgGZErAOBi4MA1bT3zZGFVHCYeTgNeadtBXZoyJuv2WeHBwYobpqTvUYlvyThIPzyd
	 c7yJ9TJCMrafKXcfMzJvjlmXCHjynKNnr7FXSyj0rgaci/gixbDS1t0bgyjWDViOWZ
	 ffsmDqsQuchxG3ME7i/lrvLScfFblXwvfvBFjuNr1fOjq1xYvaPg7uLHmJknYzopbK
	 8ufOsNNv0Drog==
From: Sasha Levin <sashal@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	linux-staging@lists.linux.dev,
	me@cipherat.com,
	luka.gejak@linux.dev
Subject: Re: [PATCH 6.1.y v2] staging: rtl8723bs: fix buffer over-read in rtw_update_protection
Date: Sat,  2 Jan 2027 11:30:09 -0500
Message-ID: <2027-01-01-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101074558.606-1-liu1298662399@gmail.com>
References: <20270101074558.606-1-liu1298662399@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Jan 01, 2027 at 11:45:58AM +0400, Jiawen Liu wrote:
> [ Upstream commit 514ab98364595007d4557ecc85d7e5f012c504d3 ]

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
