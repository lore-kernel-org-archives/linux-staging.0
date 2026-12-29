Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798543652;
	b=RCFVY5NDrSu2eOA5q0gTYKZ5c80xge3jI9+d9yq+GGxjetE0FVLpPY68thaeVmmbh/+M
	 wS12hxgRQuaB6pwCQKHr/aF2vwzDy7WRx8GKVVsOfzeTscH3kQBpCTLQ7DTk5TlDCuAdH
	 RHB8gls7recxaHCAOCGGK1iuxQjfwHdTOuoTro/4A7RnFz4XK4lz/9oxJcxG04/LJLB68
	 y9zfxb7mio586UwTG/SXjdukJocfa2nstz39BG1cePgKQj8c1dQ9aUzbZWNMtAODZqIxr
	 fwzVuVvtvgLCDDVY5/8UNuH9zNvsukToOZDSk+sJVW83yUH4jPJj8GdcJsMiOF/AmJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543652;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/IsHgDDlIsY72Imy56maFHjcezEE2wEnLQIFzSjzqvs=;
	b=e5Ya0dRT/3k6dcU8ruuD4mmTOUBNMryYKgWwIfKNVFmUCBfb/NFCAyMVCAXfQnJFzCEu
	 3Wo1o1zmz3DU8rSUfVAZTwY+ZlUODTLibduuIwzZw3eC6kBSmA+Ywm7vVQDrVfySa+7Nt
	 U8lD16IZWak/8P5TXzawvjMc7bjqgNSUsDoTg+1T3zdeep1irbi4k8ZA4d/4cLOlrfKTz
	 loarn1qrvGnqprYOggbFSG/LhOUkt7LS0JO3c5IgzQgjasSfHiJ4f0RMHJO7iww9cfTD7
	 GlYiPe423PGe6Xc/5g3T6I8YLMhYfUxX/iKmod1pwpZkp/It53cY0I86p2Z1V33SjuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGTvsSA2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18F3606A31F
	for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 11:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGTvsSA2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798543651;
	b=Z1kSWP7Oz37KTSQMpQKmsf0G8ve56nHSSGobg2fEQtu/gO2cMf80LP9qOcewTWgOVuWm
	 i84jTpIZphu5fTAFR1QeQz1VmnVhnVkRWeaZBCxwIwW25oO8d8QClvGK+T08U7RXwVmnC
	 odryz/4s/PRZKwNIPnVti3q833bCkKybTWDcCsnNhAYas+o7YQknOEdQQzLz2zGPX2oIY
	 ScrKNrPqMdym+PtwJjLbkD+utqoEcmCcOvXES8aP9TRHYTyJloThxv9vFhPxxbnsB4gO6
	 VYjraBMxKROZqtiQ69BPnsiHahsRAL4DAzhSQiK8EcPq5bE++ymVIyvdTnmqEtEQnrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798543651;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/IsHgDDlIsY72Imy56maFHjcezEE2wEnLQIFzSjzqvs=;
	b=Wfo/4R5VX9YBy2otFny+1ja3Xq3RCcUIMGqpE7OB7rqxjFTDMNHjbfP8YVJ+CGV0TJDr
	 gB3WjKl2Sod8wiKllixNKgFzvwg576LUs/u8tmrVBbQTiwzQN76cbJCqIfdBvvYqU+eh5
	 22JAI+gvJaI4YVwj5Lt7Az1TJlXr+kMl+zKh9/IRZ1qi/wiucjjuGpazzwI6FhzdwxOY+
	 8T0olIUcDF8lO3bZDDaUeGwZIVcEasL273eqyLf7/hGk/Ym8TWxspacAVLHQ+pVQCSn4b
	 y+dO37RkpQseT0HxNT4/k/W2Nn5ZzJd9a49eIFHl+v+J5NVi9+wuejruv1wudbKe/wA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 09A6E1F000D9;
	Tue, 29 Dec 2026 11:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798543651;
	bh=/IsHgDDlIsY72Imy56maFHjcezEE2wEnLQIFzSjzqvs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GGTvsSA2O1OJk9eWPa1H/x/0SU8X0XSDeA50xfA5bxKyNp+mm87X1NlHxTw1fJ52A
	 CsweQvRKL8ANHr2Ax8FPXlnAhUPVdaPHL+LXlpXOoIs9Bx9r8JX1pEhjMvYXNumWF7
	 O9b73qjEY/Pd06YTbdA5oMbLSxiwUmeqmVRurlmZ4GvvvD9HawZ4l0OMpmJpDP/i7+
	 UClJiFEJ6T3odV8bhKp64w6NQFd6p3SlA46D+EuLld07OG4US5DVWakTMHg/gF+soC
	 q+vvZuBVAw9BweRh6uf9jpQ1jfB7XEqs/SicdJQSMr2ekVCJEd1n5+Ydn5o9w98vRH
	 lTOegW6lEM+xA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E0865861E;
	Tue, 29 Dec 2026 11:27:30 +0000 (UTC)
From: Yash Dodia via B4 Relay <devnull+yashdodia.work.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 16:57:23 +0530
Subject: [PATCH] staging: most: dim2: fix DBR mask for 32-block allocations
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
Message-Id: <20261229-staging-most-dim2-dbr-mask-v1-1-3fb549078719@gmail.com>
X-B4-Tracking: v=1; b=H4sIABuZM2sC/yXMSwoCMQwA0KsMWRuwAUW9irjoJ6lR2pGmijDM3
 a26fJu3gHFTNjhNCzR+qelcB9xmgnj1NTNqGgba0t4RHdG6z1ozltk6Ji2EKTQs3u4Yds6ziMR
 DEBjBo7Ho+5efL3/bM9w49u8I6/oBY8KkgH4AAAA=
X-Change-ID: 20261229-staging-most-dim2-dbr-mask-b51aefffc8bf
To: parthiban.veerasooran@microchip.com, gregkh@linuxfoundation.org, 
 christian.gromm@microchip.com
Cc: linux-staging@lists.linux.dev, Yash Dodia <yashdodia.work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798543649; l=2012;
 i=yashdodia.work@gmail.com; s=20261229; h=from:subject:message-id;
 bh=v4wmVsfjhRyIexf4Wh8g5rNtGfaeyufsB5+v3Xi8FuE=;
 b=+5Mt+MYEPSljhApkpvKITIGH55O5wqutNVvEj6sjR1Iz+2Kpmdv3vH7Pqj2mFlYXZfImWf+nG
 X8wZc0tRQkuAgUU8wx1iBKopFozpDcUXqr+ZZ9/EDjRUjNDfYTFqhh7
X-Developer-Key: i=yashdodia.work@gmail.com; a=ed25519;
 pk=vnRHepKlVkbf85YE5Ezl7sOt3v1G+La7pLheK41pop8=
X-Endpoint-Received: by B4 Relay for yashdodia.work@gmail.com/20261229 with
 auth_id=2037
X-Original-From: Yash Dodia <yashdodia.work@gmail.com>
Reply-To: yashdodia.work@gmail.com
Content-Transfer-Encoding: 7bit

From: Yash Dodia <yashdodia.work@gmail.com>

alloc_dbr() and free_dbr() build the allocation mask with
~((~(u32)0) << blocks).  DBR_BLOCK_SIZE is 256 and
dbr_get_mask_size() accepts sizes up to 8192 bytes, so a size
between 7937 and 8192 bytes gives blocks == 32.  Shifting a
32-bit value by 32 is undefined behaviour.  On x86 the shift
count is masked, the mask becomes zero, and alloc_dbr() can
return an offset without marking any blocks as used, so the
same DBR region can be handed out again.

Use GENMASK_U32(blocks - 1, 0), which gives 0xffffffff for
32 blocks and the same mask as before for fewer blocks.
blocks is never zero here: alloc_dbr() rejects a zero size
and free_dbr() is called with a previously allocated size.

Found by reading the DBR allocator and tracing the maximum
dbr_size accepted by dbr_get_mask_size().

Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
---
Build tested drivers/staging/most/dim2/hal.o. No hardware test.
---
 drivers/staging/most/dim2/hal.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/most/dim2/hal.c b/drivers/staging/most/dim2/hal.c
index 4f137ef84..9abb1bc95 100644
--- a/drivers/staging/most/dim2/hal.c
+++ b/drivers/staging/most/dim2/hal.c
@@ -111,7 +111,7 @@ static int alloc_dbr(u16 size)
 
 	for (i = 0; i < DBR_MAP_SIZE; i++) {
 		u32 const blocks = DIV_ROUND_UP(size, DBR_BLOCK_SIZE);
-		u32 mask = ~((~(u32)0) << blocks);
+		u32 mask = GENMASK_U32(blocks - 1, 0);
 
 		do {
 			if ((g.dbr_map[i] & mask) == 0) {
@@ -131,7 +131,7 @@ static void free_dbr(int offs, int size)
 {
 	int block_idx = offs / DBR_BLOCK_SIZE;
 	u32 const blocks = DIV_ROUND_UP(size, DBR_BLOCK_SIZE);
-	u32 mask = ~((~(u32)0) << blocks);
+	u32 mask = GENMASK_U32(blocks - 1, 0);
 
 	mask <<= block_idx % 32;
 	g.dbr_map[block_idx / 32] &= ~mask;

---
base-commit: 56a798102047d888d67c291556c659daff140593
change-id: 20261229-staging-most-dim2-dbr-mask-b51aefffc8bf

Best regards,
--  
Yash Dodia <yashdodia.work@gmail.com>


