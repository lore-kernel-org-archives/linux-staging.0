Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510289;
	b=RzpXJj5pHMwhbkXpXn1wiAN2hsqJOyAYNPz2/8Wn7RGV3oHs/fb077GAlKJMvvmAz+zX
	 2RB4+rda3X5DbvUl8yyWR0/Vuu9OMlPjKHf7w7k22zFwgy4UzgcbktgnnVkNk8rNBh5Ay
	 lHSA+T+xKkoJWLQlXbsPrn9rrUn6zWJj9XgtE1huLS41MAm5UQkOBH2wn9pJXwpkWRU0o
	 BqJtBF0eivfzmI0nG8hJEAPjo8p/KIzZgNsSIxPecrzfabf3+NWcTyh+12EdKwIbG+cMQ
	 NK8gx7k20FC6abVzQ1o0iLnbuETot+rDhzRSpqjnHRBQ3l9F8jfs4GrnQ7uYaKPo0OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510289;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=34XAka/1gWbWX96P90JfRgf7/PrPCG+u1tUai4ndQNM=;
	b=JzT25pKGKt/pieLLgG3mLLZ83sfCy21nJqPWu0mOMqabG8YMokzU74IymGBJB9OjG/Gm
	 lG6nOG3msOTG3fYLbsPXSF7bs8hmrSdFJqOSHqw1KQNGsBTL+H6j1GlRJjhBWMx23jluB
	 BL34r5aELrqxHcy4EgvS+yxoNcWSEErj6TdUr3Af3Xg7Gt3vQ6CIzTyivnVy3IIHfo0Ky
	 CMvtekTLh8tHbiGr+EwO2JFB/5f7YOnN4ATDd9kfqgt0HJ2tvPLSoni9CcumKku8xUe6k
	 OyvBclkNht8Oo8/+gdbgQukdJfQb13li8hRrgSfphrIJuLECZGCgMTqKMzo2cdn2Wbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LH85hPRg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E906606A31D;
	Thu, 17 Dec 2026 12:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LH85hPRg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797510289;
	b=A6VBbTL24AqOYV3w8AeV8eYTKQKGcnrQWDw0CHHzIaSBJm0rXcAVKn8J+7bOIH3hMb7u
	 LZVVmIWWXC491PV/abSKgbGvdYgqHgVUcryA9jzBPDiEU5mKaVMttJ34bLO4AysAYvEMh
	 BAIXTARYSRWEPB0FsqCGLDLkyP7LJUKZWf68fMTOdN+t/7XGr1PMg0KZUVpDgSuraFdsy
	 UTzQofe/7ETs6KMz9QnHhssuKjD8ceOhkBLp5YpgshJUZVRlBajpi2PnL/l7rSbn/PDCw
	 BGUIcccOAXr5TouhTTvr9z6jBQBmhf72Nmo9mbK53Dh4Y3RzB1qreB/sptxWFbbFQ3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510289;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=34XAka/1gWbWX96P90JfRgf7/PrPCG+u1tUai4ndQNM=;
	b=XRJ2mHKm5nUAOGFd//FouhZ9upM79MpjH5OKAF3rJwegaKI0qxDK7oEOaHrdp+KrOOMd
	 j7r7a21d8AKNbzEKC7TPI6klza2zr8S2Kog6GT3reW8C3ThlauEpbCTJgZtesSq2H9DLE
	 tsWbSBUoY7xhzZ3b5FhQDL5J4mZkPe/I9FGQa9vfFeS920XD+wekmLVWnGyRvUTS9JqWh
	 ir7dRxDeWRpY/4uLc0EqwBRDWPnoGZvU3FLQaF4Po/Urzv1DFPCy0uhM6wpG5sUFFYBne
	 x6pTK4A9cm9PReFdgMGXQlhrMm0oyiJKKmkGiOKRRa6iD6mSDcSr5DPf2BopWBY/3OA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B8A821F00936;
	Thu, 17 Dec 2026 12:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510289;
	bh=34XAka/1gWbWX96P90JfRgf7/PrPCG+u1tUai4ndQNM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LH85hPRgELsLGDQ20hPVE3Mung8sas0hZ0SbIYl0pSJ8Yc/m+d2ohYwEKy59giabr
	 q6ZUaVqnC/jTFn75fdKPXrhxBXNl7HY8eNu2QVGSlBc64kRO4EjvkK8fWU36+2CbMO
	 lupVHZWnSDmqR+ApBlWxrJikI60bfnNbY5ezaGyJVLyOoWcZfJ2fOMWzG8wCBZVsCA
	 rhdrLpCtf38RU01f/z3zghAfJSSlg6RR/bbzw2TttT6rY3o63PaCYtUOHvqG9hipax
	 ZeigG40bbl+NsEgdhqZLNfiIXfyeTQyNHoPTMATzMskfOJ2jXctpgc3Yp2kH+e/d4X
	 +ATUMNdWQ1IRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E52B54C2C;
	Thu, 17 Dec 2026 12:24:48 +0000 (UTC)
From: =?utf-8?q?Jessica_H=C3=B6ck_via_B4_Relay?= <devnull+thedirtypanda001.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 13:24:43 +0100
Subject: [PATCH] media: av7110: rename ChangePIDs() to av7110_change_pids()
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
Message-Id: <20261217-kernel-fix-av7110-change-pids-v1-1-b64b374ed186@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIrUI2sC/y3MQQqDMBBA0avIrB3IRDHSqxQXmozt1JJKRqUg3
 r2x7fLB5++gnIQVLsUOiTdRecUMKgvw9z7eGCVkgzW2IUsOJ06RnzjKG/vNERn8d7MExbai2hk
 fKhoc5MecOJff/7X7WdfhwX45p3AcH0hws5OBAAAA
X-Change-ID: 20261217-kernel-fix-av7110-change-pids-831470cd31b7
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797510286; l=3803;
 i=thedirtypanda001@gmail.com; h=from:subject:message-id;
 bh=f7nIhg5pqQkK97oYAsJYHGXYWtWFYVvGyCDOyB3kWTE=;
 b=CiLiWpQpKxHcK/K+w62dIECJ1nlPGsIGYViS8DXvP6X/eqenY+e4VUMvweTey274cDRIA6M7A
 N2Nn179fzFfB7wqEFu68QY9+/jpcMaCD9N1Ygw8OU2yiMj6wrQnaPJ5
X-Developer-Key: i=thedirtypanda001@gmail.com; a=ed25519;
 pk=r3RWSQDcZ1ZPSZzOZaryoWMxxfJPBDViV6zfaRNeO6Q=
X-Endpoint-Received: by B4 Relay for thedirtypanda001@gmail.com/default
 with auth_id=1840
X-Original-From: =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
Reply-To: thedirtypanda001@gmail.com
Content-Transfer-Encoding: 8bit

From: Jessica Höck <thedirtypanda001@gmail.com>

Rename ChangePIDs() to av7110_change_pids() to follow the kernel
coding style and avoid CamelCase warnings reported by checkpatch.pl.

Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
---
 drivers/staging/media/av7110/av7110.c    | 10 +++++-----
 drivers/staging/media/av7110/av7110.h    |  4 ++--
 drivers/staging/media/av7110/av7110_av.c |  8 ++++----
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/staging/media/av7110/av7110.c b/drivers/staging/media/av7110/av7110.c
index 432404eceaea..d302bb36f071 100644
--- a/drivers/staging/media/av7110/av7110.c
+++ b/drivers/staging/media/av7110/av7110.c
@@ -712,8 +712,8 @@ static inline int SetPIDs(struct av7110 *av7110, u16 vpid, u16 apid, u16 ttpid,
 			     pcrpid, vpid, apid, ttpid, subpid, aflags);
 }
 
-int ChangePIDs(struct av7110 *av7110, u16 vpid, u16 apid, u16 ttpid,
-	       u16 subpid, u16 pcrpid)
+int av7110_change_pids(struct av7110 *av7110, u16 vpid, u16 apid, u16 ttpid,
+		       u16 subpid, u16 pcrpid)
 {
 	int ret = 0;
 
@@ -850,13 +850,13 @@ static int dvb_feed_start_pid(struct dvb_demux_feed *dvbdmxfeed)
 	npids[i] = (pid[i] & 0x8000) ? 0 : pid[i];
 	if ((i == 2) && npids[i] && (dvbdmxfeed->ts_type & TS_PACKET)) {
 		npids[i] = 0;
-		ret = ChangePIDs(av7110, npids[1], npids[0], npids[2], npids[3], npids[4]);
+		ret = av7110_change_pids(av7110, npids[1], npids[0], npids[2], npids[3], npids[4]);
 		if (!ret)
 			ret = StartHWFilter(dvbdmxfeed->filter);
 		return ret;
 	}
 	if (dvbdmxfeed->pes_type <= 2 || dvbdmxfeed->pes_type == 4) {
-		ret = ChangePIDs(av7110, npids[1], npids[0], npids[2], npids[3], npids[4]);
+		ret = av7110_change_pids(av7110, npids[1], npids[0], npids[2], npids[3], npids[4]);
 		if (ret)
 			return ret;
 	}
@@ -919,7 +919,7 @@ static int dvb_feed_stop_pid(struct dvb_demux_feed *dvbdmxfeed)
 		break;
 	}
 	if (!ret)
-		ret = ChangePIDs(av7110, npids[1], npids[0], npids[2], npids[3], npids[4]);
+		ret = av7110_change_pids(av7110, npids[1], npids[0], npids[2], npids[3], npids[4]);
 	return ret;
 }
 
diff --git a/drivers/staging/media/av7110/av7110.h b/drivers/staging/media/av7110/av7110.h
index 797dda437cbe..713c2641916e 100644
--- a/drivers/staging/media/av7110/av7110.h
+++ b/drivers/staging/media/av7110/av7110.h
@@ -286,8 +286,8 @@ struct av7110 {
 	int (*fe_set_frontend)(struct dvb_frontend *fe);
 };
 
-int ChangePIDs(struct av7110 *av7110, u16 vpid, u16 apid, u16 ttpid,
-	       u16 subpid, u16 pcrpid);
+int av7110_change_pids(struct av7110 *av7110, u16 vpid, u16 apid, u16 ttpid,
+		       u16 subpid, u16 pcrpid);
 
 void av7110_ir_handler(struct av7110 *av7110, u32 ircom);
 int av7110_set_ir_config(struct av7110 *av7110);
diff --git a/drivers/staging/media/av7110/av7110_av.c b/drivers/staging/media/av7110/av7110_av.c
index 22f1335d371b..906f7e1cf4a8 100644
--- a/drivers/staging/media/av7110/av7110_av.c
+++ b/drivers/staging/media/av7110/av7110_av.c
@@ -349,10 +349,10 @@ int av7110_set_vidmode(struct av7110 *av7110, enum av7110_video_mode mode)
 			    AV7110_LOAD_VID_CODE, 1, mode);
 
 	if (!ret && !av7110->playing) {
-		ret = ChangePIDs(av7110, av7110->pids[DMX_PES_VIDEO],
-				 av7110->pids[DMX_PES_AUDIO],
-			   av7110->pids[DMX_PES_TELETEXT],
-			   0, av7110->pids[DMX_PES_PCR]);
+		ret = av7110_change_pids(av7110, av7110->pids[DMX_PES_VIDEO],
+					 av7110->pids[DMX_PES_AUDIO],
+					 av7110->pids[DMX_PES_TELETEXT], 0,
+					 av7110->pids[DMX_PES_PCR]);
 		if (!ret)
 			ret = av7110_fw_cmd(av7110, COMTYPE_PIDFILTER,
 					    AV7110_SCAN, 0);

---
base-commit: 75ac49dbd67ae4054bc6e9ec7174b1fa9f0372b2
change-id: 20261217-kernel-fix-av7110-change-pids-831470cd31b7

Best regards,
--  
Jessica Höck <thedirtypanda001@gmail.com>


