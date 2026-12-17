Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19000606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P1PmCi1z
Received: by kanga.kvack.org (Postfix)
	id 09D4A6B05B8; Thu, 17 Dec 2026 09:10:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 075576B05B9; Thu, 17 Dec 2026 09:10:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECD976B05BA; Thu, 17 Dec 2026 09:10:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C6FA26B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:10:57 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 46726A02EE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:10:57 +0000 (UTC)
X-FDA: 85553661354.19.7EEB2F6
Received: from mta1.migadu.com (out-252.mta1.migadu.com [95.215.58.252])
	by imf24.hostedemail.com (Postfix) with ESMTP id E2CA1180011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:10:52 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=P1PmCi1z;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.252 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797516653;
	b=wZW6Rf6txLaNxX7LU+2rk3iE4OpEyZT6T4Y8GWdcc7w6udqYsTVWJ50mRInksIqwYoJkMJ
	aL7uEFk/Pn3ml+8lN06unBcWOrRZIzA32tsel90QrVXXNG6sm5qFt4qpO9mJd5YWlVWyk2
	0Yb3MVfasTLRFAB1E/N9hlsat0Scc9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797516653;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=UenvK6BOQ0bNAv2BHbtBtDsZg6tp7B1f0EKBk5muBa4=;
	b=64ckqqc0QxE54L+3LwX/Kiwt0hZ3xwocs1Iuq05VkbxVEDQ0rPw0zzsd2c4zdIKm7/dRTI
	o1o7loORtR/ywAX7lg602oCMxsTQjkbdbsumugmxoTrP98xMjCPbd/6WaD9ehXc4K6eIL0
	eWYO6s3SuxMI7668UXXWH/PegG8n9Ys=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=P1PmCi1z;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.252 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xqABpg4C2BcZABxz7KWCOu9YXFJOwoR1ZJJ6dVOKpO0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797516650; v=1; x=1798121450;
 b=P1PmCi1zbo9ioUoIKEUzjqHqbfANs/PmO3wpTVHp5388PPm5ys911X+2WN39Um0K5U5ugJpl
 /adXtqX9YA98I8HaZY4/QPIPRgNphspqSBma94hj2wyyVImk9LO3/CkNWfeAL0xCBTM0CCK1jqX
 cilW+R3S14Xs/pmw1HUHRU8A=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 2163cee4e1bdcc2d;
	Thu, 17 Dec 2026 14:10:50 +0000
X-Mizu-Trace-ID: 2163cee4e1bdcc2d
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: davem@davemloft.net,
	terrelln@fb.com,
	dsterba@suse.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Usama Arif <usama.arif@linux.dev>
Subject: [PATCH] crypto: zstd - Reuse the compression context for one-shot requests
Date: Thu, 17 Dec 2026 06:10:46 -0800
Message-ID: <20261217141046.3875611-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E2CA1180011
X-Stat-Signature: 3ejxpbi4pydmsr9gym8tfy9fxgg9zji4
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797516652-719718
X-HE-Meta: U2FsdGVkX1//bkFkiESM06VXnj26WHShEmvhABqw0tssnAiEw+TcqEq9KMaofcKBV/QbNzGumzEqMQ0Ipxy//6zR8NlgtmLzVE5qPPds7FYpDHWF0c/abUAHoQ5H+1a8j4X026EFUFjPJ5VoIwrlMFDSxnAvEFnbPpyuNuvHcr+g5K5Dv79bG2mJ2rs2mLE5Y+Bj707dZ+vXcogUCp+3XMhL9Rd/4QB+c34ZnfnMo6AJqJGk67uygNJ9erusM/AX4V+NFXkWrvUfexGSi/moVWxcBUokqK/ZVg8rIQne5ogHiobOk/OJb3jaMOTTMxehkOmawUZ8R9ZcDcjwdxoeUBQ6+YuCLKz2bDrP0dEuQoS/c83U5Pmt/WPfzvKbbCQg+2DEsCEAvpbM1Ti8u+eiORBla4UaYMyF6jTODs3yc9ZENA1P4vi4bH0Zx+cLXG1LWHTmdjfHoWlbt6ZNVPMCWTr+hGKX3dVOi0n2BwYEyzZbeUk0u9ljMfZh29t61cfi/ywQwhY8CxkA98FEc8ClDRv7Q5VYCsJd6xVdblC/vI3Cg4weAM3LS+ltmYsz1JDVqWSx3Pf75N1h2aUJAs2nf9pYbVoO7aD93ienz/Px+pcdnF6PBWUqSZuMRR0RbH61Ps/pNPsDk5NZGnOcgB3Ua4dW+gahrvd/e1/Mf6vday26Brb/im0wOew7r/e3sF/BUZy20o7zwYYdwR4qmgfVxUz1A067iAXEaRYLSxBR3+bfon0Lmshlg0+l0U+rMqgCUb8vpYmWdtYTvUJKxZdv3RPxV7YjoX/0Y1Z8/9wpk30cXBEZiGS3J9GcVmZQK57tMrhVLvFVEJG3hyq/EB8l3FFS3W144SRqb2Sxe/lfocd1ll2MzFxDV39i0rq4pIhAo8xcA7YF+8cRD9VVOrfWl6HP5Dc5NbTkz3xqN9V4nMn50T1lNH42H8BEo1F7pIUfaA7upNjqxqqZkmBj6sO
 fi5vyBGi
 qflFysbCq+nwQm+tm46vqGZHYM/hsHAFE/uXtzfX+MH2hMgtm3GKDR8udfpcg3tI4uWqUrgyluoTYiFtXrVO3R02XyYARaYhNDPLma6l/Komyu0/P/md+x3hP+PUkCV5evh1Ix2t7+l3QI3mVS6vLcbZtFZFS/wZ2FjjZE9ju4xfGTPZuPnEB/V2SKnTPP7LKtXJs7f3C5XvwTm1kOFYzrCmagBuHNCJhlRMvt4dw2vOGfDsfu3n76K88N1CidfHBM1+dX6FAvSY3wpXYCEVLOWgSc2IahHLkKHwQqxG+YpjASMimi7slR04Qg3lHb25rDaN9grxNvLanjL8IGf0COkVzxEhsPzbTNDYwkD8GuUWFI8k2NdRY5mFH9NjafYSPDrUQDozxCcr+d7CTD2bkO1NqSMj3rxW8HpNk/5CCTQsJ+zw8cz8IMIKK20XqMDy9jb84
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zswap compresses one page per request, and every one-shot request sets
up a new static CCtx in the per-CPU workspace. That is not free: a new
context has no valid match finder tables, so the first compression has
to zero them, 48 KiB for a 4 KiB page at the default level.

The next request does not need that. zstd_compress_cctx() resets the
session and the parameters, and every new frame invalidates the
previous frame's table entries and entropy state, so a reused context
produces the same output as a fresh one. zram reuses its CCtx the same
way, and this driver did too before
commit f5ad93ffb541 ("crypto: zstd - convert to acomp").

So let's keep the CCtx after a successful one-shot request.
Decompression builds its DCtx in the same workspace and drops it;
streaming compression and failed requests drop it as well, to keep
things simple. The cached pointer is only accessed under the per-CPU
stream lock.

On a Xeon Platinum 8321HC, which lacks fast short REP STOSB and
therefore zeroes with a store loop, paging out a 128 MiB memfd of text
that compresses about 2.5:1 to zswap with MADV_PAGEOUT took 7% less
CPU time: 2571 ms vs 2763 ms.

Where REP STOSB is fast, the tables are cheap to zero. In a KVM guest
on an EPYC 9D85, compression gets only about 1.5% faster.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 crypto/zstd.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/crypto/zstd.c b/crypto/zstd.c
index 76bdaca3273305..58d208208761b4 100644
--- a/crypto/zstd.c
+++ b/crypto/zstd.c
@@ -48,6 +48,7 @@ static void *zstd_alloc_stream(void)
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
+	ctx->cctx = NULL;
 	ctx->params = params;
 	ctx->wksp_size = wksp_size;
 
@@ -80,9 +81,12 @@ static int zstd_compress_one(struct acomp_req *req, struct zstd_ctx *ctx,
 {
 	size_t out_len;
 
-	ctx->cctx = zstd_init_cctx(ctx->wksp, ctx->wksp_size);
-	if (!ctx->cctx)
-		return -EINVAL;
+	/* zstd_compress_cctx() resets the session and parameters per frame. */
+	if (!ctx->cctx) {
+		ctx->cctx = zstd_init_cctx(ctx->wksp, ctx->wksp_size);
+		if (!ctx->cctx)
+			return -EINVAL;
+	}
 
 	out_len = zstd_compress_cctx(ctx->cctx, dst, req->dlen, src, req->slen,
 				     &ctx->params);
@@ -185,6 +189,10 @@ static int zstd_compress(struct acomp_req *req)
 		total_out += (outbuf.pos - pos);
 
 out:
+	/* Reuse only a successful one-shot context under the stream lock. */
+	if (ret || stream_initialized)
+		ctx->cctx = NULL;
+
 	if (ret)
 		req->dlen = 0;
 	else
@@ -229,6 +237,9 @@ static int zstd_decompress(struct acomp_req *req)
 	s = crypto_acomp_lock_stream_bh(&zstd_streams);
 	ctx = s->ctx;
 
+	/* Both decompression paths overwrite the compression workspace. */
+	ctx->cctx = NULL;
+
 	ret = acomp_walk_virt(&walk, req, true);
 	if (ret)
 		goto out;
-- 
2.53.1-Meta


