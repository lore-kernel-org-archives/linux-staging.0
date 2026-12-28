Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486355;
	b=a6UYXTJnBDrczV9qyBbeF4A7ZDUXeubv4AEJK2b+zpbbKED7ugqW15CgG51dYmy8e26U
	 AP4rRhfdbHjx5wqcNfLkqOqmxNk7WsbcOfzfklaq1apowX+UaYk+vm1wct7AccFHkMZGo
	 dmi0xLPRm73ZAJrUJOISWBCbLJShhH2cYX3OsahkeUT+oaznkhKJROKhpBu5TKvNYubOY
	 y7+UP7ySDKdZiI0HJQbn4FlwoS/Lfqq9+OJ15VIAw0dZL2nIpdITA+mw856r8KeKYMLG1
	 3goc6f3iHPaufDUyGjstvDODf5DseKpZSnYGO9Mp6FnT5VJbbpO9mOgG6IF4v64Yhbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486355;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=mKimL0b/HXNxrRPG51zx8JhoxH84i4b2pZzFyzjX9cg=;
	b=3dUk3qOkwsa9GEgNMEXoNzDzbWaG5JNfsNRqxHPQhDhImMhaAFrC/GUE+1MMQUswyC8B
	 dQydciomfQXJengKFBnas3Ot3UK3lAPKKwPpzEO1RqPDKiKrANTt6SSWUmRSmkKMB9SgI
	 LMn8shUF7PdIxjXgZ7i2TUzdau03u3m0NALTUrpxUnVAJ8wzunhtx2rctCcYR9iROyIH5
	 erjICid92niE/ehDfxJnd2woc+EncEmYo4l3oa6/fMBsGEiEjP6H2L/ISgW+srkJr2xLF
	 j36qyfsHD5Y/C7gsmDVrRSKvWM+/chtGfwQ7A0eidSriXhr3oVdA0hISGP+bW63rRwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AP0eMbY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A05E606A682;
	Mon, 28 Dec 2026 19:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AP0eMbY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B461F008B4;
	Mon, 28 Dec 2026 19:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486355;
	bh=mKimL0b/HXNxrRPG51zx8JhoxH84i4b2pZzFyzjX9cg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=AP0eMbY82Kry7pqfRJKs1pqPlDfDU5jOLrAjA+MpvCtjyqEsvrwaUWx2mFIg0+oIp
	 PnCz3rthhfx/0Q8VZk7Sb6AVoGQIKnkeGjBQyjufG51fIxfQcIJ3u3EWYj548Pzr0s
	 O9gGb7BbDH69eozpPEYGrECDY14mlc1UclxaTLRzhbh6PXB1pgEGWcJUudA56o2PW9
	 tdycGLrpUqiIjULpNn5CpLmqrmuQTeyVCuTNepSuRr+cC0hAFowyBMByFEoOMVOrkP
	 P7d396TVvp0Tr5jc+C6Vug1H43tHP0H4O620EXGlO9S1GnJk+1KVBKO8erMCzFAwZ4
	 QR0QLBgvVidQg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CE883931060;
	Mon, 28 Dec 2026 19:32:35 +0000 (UTC)
Subject: Re: [GIT PULL] Staging driver changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <azJhJrA1fXvcEpe_@kroah.com>
References: <azJhJrA1fXvcEpe_@kroah.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azJhJrA1fXvcEpe_@kroah.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging.git tags/staging-7.5-rc1
X-PR-Tracked-Commit-Id: 56a798102047d888d67c291556c659daff140593
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7112cf659a39c4c32d22ca8a3309d8ca5d983ed4
Message-Id: <179848635365.1943044.198621676662651096.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:33 +0000
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Mon, 28 Dec 2026 14:16:22 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging.git tags/staging-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7112cf659a39c4c32d22ca8a3309d8ca5d983ed4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
