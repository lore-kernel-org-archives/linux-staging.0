Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796589807;
	b=cGYDeIrKFxZGT/5kLN5Uqi/vkt1+LwJezSDCK1R1cXdgwNWZyFNEj3IUGQWXqtvoMsVx
	 XsPi41b2yrDCS0Ab/lGwHm6Y0wX31wWhdOBqVjgtfYWylbGvzFdbbIjih0L9h3VOK90sD
	 iAebFYHGmwRIOdDbC81mCYcHTcUWREF0uzq4CQacdJqUSX8xCiRzA6kNQwvnjAKHiXr5o
	 GJPX5a6F5cl8dSS3Z5kjIUS1kmenWca0bntrWkIxOCeTojQk6Ty8G2lkaHcqJpNd7f7jd
	 6fZxNjtzLXODZMtPqMECJsg/uA4RKBikPaETwaUFG8dFOJQpckylkNnDXVWdy29wx4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589807;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OqZ7sOfNRQ4rvqvrP1TEcs8+A10Ukc7Qb7GreLQv7cg=;
	b=gK2MIHl+j6EoJbPi33T4Wjidb7O202pPxxGA5PmEy3+iBmMs82mqFqe6GjEoIDv1vLB/
	 mNGNgaFY4XpFsDRyr7AMKBxa8xCtIWwEm3IXh6AVBD3DqS142+aqR3ob0XvDiPR5KZzhB
	 KStajphHqM0MPAC0LF/EJ7+HPiI2Cn+wvcl7g1QhQ0p1sdsmVFqOKT1KW6qiEfv6lD3YX
	 4wS7EHlKL4Cc1k4/FR1fFIeuv2u/YaK1jVWDOcLG3QAysQUO3taUS7MN/DMu+8dOff/r2
	 sUBhTiQwik69cqoR2JTgemIWUgTmWclaG44g1kqrEMZZ8Z0d1xOojVhp9Gq4KBD/nMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD3wStDT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E351606A321
	for <linux-staging@lists.linux.dev>; Sun,  6 Dec 2026 20:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD3wStDT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796589807;
	b=ommbSjrWhCpy3dVQvNpGwnWrmGX5vFVKOihUDkXzXPi93elOLoqfxFiwoSxPYuzWfPS+
	 SQYwUs8a99UnLwAyxuoZITlt5y8iKtoUxXw85gVbP+aNNcEuEjiXlaFfYJy046CAgeipd
	 D/V3LKDwynPu9WpTEqGqeDw0cRE4SXqBMazaDNr0S2dT0keQQU/URdpjgm4ARSKRX6ZdM
	 Gwg90iWPwBjOYTBeWtqfuzJ1kGGyYvR9dUUmuJ3fNuLIpbg1146n/xsimd9IK0KZl3Fi3
	 z6H+44zQbAgMa5aj16p7medmohmSZLUPd7fgg7xGgLJPVEz4JYLzMYQR/Pj1H7UcYwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796589807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OqZ7sOfNRQ4rvqvrP1TEcs8+A10Ukc7Qb7GreLQv7cg=;
	b=V4wZWmpi+d5YESS2qUwbYeTq1sgAUhKYfFjsHFHdFg8D/jPObQfN0dMUuwPVXzNjVTU+
	 wdwvpFs+PID7U/nBHlNb3iPhGMq11vOLxDe+X8QWIhTPHDygCzLrXpXJvcskz1C8c/G66
	 n0Ji/JJ//c1E7fxPn77mnFn1QpGXasdrB9orKb8cvRrDL5m/Bcj4xwrk0jza1jfio7TDr
	 IEMLG9SEVtqE20LTynHdAP/a/b6RAbbAVWekc9cUT29bjwcPeb29fhQ2ayJKIzsvVGgol
	 LNvzYjtV//SyGIUaVBFGkDtCIhdV5hjYt8wQkC4gEdI3m2e8ExQOeK45l6u0w2XZEww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B11901F0093B;
	Sun,  6 Dec 2026 20:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589807;
	bh=OqZ7sOfNRQ4rvqvrP1TEcs8+A10Ukc7Qb7GreLQv7cg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AD3wStDTD4ji4WrCUd8jiZc93izZBSHu3JycI7/CEUq74aUrVUXKjzt7jZkuX/706
	 Q3dgXOwbPU+VK2lpJt42kgWPUQAXSNZZ9pQ1hMTsWbnVklLU6LZ7gydGnZJ2iEzXvY
	 UFdA7G9ICbjlcxE6+QUVzUPR0S4YkkVBI1zV8Fbi47GpQjKquN1JoJhApjzQiZdWNS
	 RIW6h4cKYwxXr8ay1o7rQeOlOmUJuUBbuX0Q4Ni5HNJ8rSvIvURcxSSaYTletmhHQZ
	 EfGMJp0f1To6c3LnXL0Vcs0S/bVhkyZ2i4a5ucjOZYfAUmfH5XhlYho1WBENDYyk8M
	 XS1kyuh0P5Juw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 416D55090C;
	Sun,  6 Dec 2026 20:43:26 +0000 (UTC)
From: Aleksandar Ovcharov via B4 Relay <devnull+aleksandarovcharovcorpo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 22:43:22 +0200
Subject: [PATCH] staging: most: video: add comments for lock definitions
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-staging-cleanup-v1-1-2461396736b2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDWhQspVxKKtUSNS0kEk4u6K5
 Vv8fwFjIGRokgsCHsS0+Ig8TcCO2jsU1EeDzGSVy6wSvGlH3gk7o/b7KlDpwtS1KaVSEKs14ED
 nd2y737ybCe32buC+H8JJrbJzAAAA
X-Change-ID: 20261206-staging-cleanup-e8a3b99b5288
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Christian Gromm <christian.gromm@microchip.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev, 
 Aleksandar Ovcharov <aleksandarovcharovcorpo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796589805; l=1342;
 i=aleksandarovcharovcorpo@gmail.com; s=20261206;
 h=from:subject:message-id;
 bh=XJoK1dfi9RrwrBtdNoBxXQlYbYiVy90gqNrCqJ00y8o=;
 b=PgMosmifzH/vINHQOvp2hLBygJJV5cLBNhJVAtxcfDNmDrUJWnJ4UQthkOFbGVHcVem7maC7G
 bkcGa9FmFfjBz4phNLA8ofLe27RDVi8170ELDpPYfXkExfvPkk7URhW
X-Developer-Key: i=aleksandarovcharovcorpo@gmail.com; a=ed25519;
 pk=fZh4C9I1JWYP5rT4JmvRNmiF0V8rjuEgvK0EJKRsRBI=
X-Endpoint-Received: by B4 Relay for
 aleksandarovcharovcorpo@gmail.com/20261206 with auth_id=1771
X-Original-From: Aleksandar Ovcharov <aleksandarovcharovcorpo@gmail.com>
Reply-To: aleksandarovcharovcorpo@gmail.com
Content-Transfer-Encoding: 7bit

From: Aleksandar Ovcharov <aleksandarovcharovcorpo@gmail.com>

Document what the spinlock and the mutex in struct most_video_dev
protect, as reported by checkpatch.pl --strict. No functional change.

Signed-off-by: Aleksandar Ovcharov <aleksandarovcharovcorpo@gmail.com>
---
Add comments describing what list_lock and lock protect in
struct most_video_dev, as flagged by checkpatch.pl --strict.
No functional change. Build-tested only (W=1, x86_64 defconfig
with MOST_VIDEO enabled), no hardware available.
---
 drivers/staging/most/video/video.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/staging/most/video/video.c b/drivers/staging/most/video/video.c
index 3a0445ff6..f89e22e10 100644
--- a/drivers/staging/most/video/video.c
+++ b/drivers/staging/most/video/video.c
@@ -33,6 +33,7 @@ struct most_video_dev {
 	bool mute;
 
 	struct list_head pending_mbos;
+	/* protects pending_mbos and mute */
 	spinlock_t list_lock;
 
 	struct v4l2_device v4l2_dev;
@@ -40,6 +41,7 @@ struct most_video_dev {
 	struct video_device *vdev;
 	unsigned int ctrl_input;
 
+	/* serializes V4L2 ioctls (video_device.lock) */
 	struct mutex lock;
 
 	wait_queue_head_t wait_data;

---
base-commit: 75ac49dbd67ae4054bc6e9ec7174b1fa9f0372b2
change-id: 20261206-staging-cleanup-e8a3b99b5288

Best regards,
--  
Aleksandar Ovcharov <aleksandarovcharovcorpo@gmail.com>


