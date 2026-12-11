Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C51B6606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iHJ16fFS
Received: by kanga.kvack.org (Postfix)
	id D1CD76B05B4; Thu, 10 Dec 2026 20:24:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF4846B05B5; Thu, 10 Dec 2026 20:24:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0A716B05B6; Thu, 10 Dec 2026 20:24:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5F1B76B05B4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:24:44 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 54730A095D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:24:42 +0000 (UTC)
X-FDA: 85529957604.07.A39491D
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2B5481A001A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:24:39 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iHJ16fFS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.147 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796952280;
	b=8n6p0KNwWnajdVno5/Kneq+mRI/Cnb3uZazvy2aKRV5ThysxR+gGrtJNmPhoHFOrO5VuxT
	wCZwRNcMAYRwJR2EIBLdL7HG1wJxhpSpXEGHTw9BS660RFDUr/4QjgX2Mg2PKoamj7yVdb
	6yBba9gMD/FYA1Q0iBg38TsgKnPvVXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796952280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5vdXQ/TwR2i4R2JaLETLPSE6RVQQ/jfZ8uQhCqG/ix0=;
	b=6zf5mEEHUtR4JNtvsvcVnfFf1Fq0xcWNe6Zef4157iFdidOhh2QHxhMmT2Q9DBNdT2Q0nw
	9T2Pv0P/P9rDuoExtb8zuh717p6ywCGBi4HOrcrxriFnzApbz2+dGOTXo1BI6MK7YAQNoY
	coe9p+pyEFwipuMpwxgG87Dy6cgVphU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iHJ16fFS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.147 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1sHr0zq2pCy6D0mIcjmfP+U1+s7Rif127rvXnRUmZ2k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952277; v=1; x=1797557077;
 b=iHJ16fFSFNGvkKD8tJONV5/A/KjQ/MucCRNoazA5WG5y5nG4cJbunNZlVG+DS5vO1CSAqGFc
 lDRECZnig5xGBzhFoN8BmVD75vpZQb10HoV5BrSXM8oAEoKvF3WGUfhDteewjeLY2TAqK8chSUM
 1rIH+vpEqMW13quKtFgvDz9w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c5707c4ca9cf1a3c;
	Fri, 11 Dec 2026 01:24:36 +0000
X-Mizu-Trace-ID: c5707c4ca9cf1a3c
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:23:59 +0800
Subject: [PATCH v2 1/4] selftests: cgroup: fix unsigned comparison in the
 50M charge checks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-for-selftests-cgroup-v2-1-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
In-Reply-To: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1651;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=LBLJtdU9zCEIQnGgwq3188uWYBiYrX3aMv5NVrxQyLs=;
 b=Whxds2Qi0BF4j3Qj0KryZoe7uYxrIVRDqMBOYusg8jRWCSdzTld3pYY5MIBUu764d95I++Lct
 9xT/La11ToYC2BPNuGJDZxQswAmlVlEpvjVg2C8T7ssfNYTH8cLsH5E
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8nermbm9y9idmu6sa4n5w39ennph7ixi
X-Rspamd-Queue-Id: 2B5481A001A
X-HE-Tag: 1796952279-691886
X-HE-Meta: U2FsdGVkX1+mC2MvTqMpqMyuPrPPK2JncQ1DHPAOa8hSnoX9UiUNQI5zAdFoRxcJW+TmVIEYU9Deoy4PMVXCwUqim4+5K0fRWcgcncbrqlkqbMzJZgIcfVVpzzgCmlhQnT93KznwNtHWFFTjpiSOZu7oSKKC5gh4Wh+TGl99LoMo9jcHkPSLr5f/FgIudXjhW+huJ59hmTZPeT01oNmsaVKdMJo2FAeUbI62RcVcXPDJqzwr43hTJClZVK7S7kZT91l3e9bST5TbCBFSRQl11USQDMnezIZxJAW/U/PZy/xN2c0UZHPCGZD3vpniQ/1AlOJMInKPJH9oBrl+UwSHoJpB5Ly0FedQ8TPkk2bRdmnKEIHjNdOo8PfmLUg67VMh6HGjlweRSQYb9ghe2857aeOmiTW+NgX/IkWNMsyPJHzNwXo+vEZn1zK1zW50FiyWm5m0WnGpepFVoPbXkJNPNz7XerDHICGktETcj7iL5dKPLtJJ8sNwFZuvB6YB2Gghl3fZQow7UTR9ICxNw/ZXVrvhFNFVJNErutzBGno6bRS7Y8dzwFADajGashgiMaeiBcIgu2T5hxU1JzDVG9ynIZHTTjoZ1V6u8jvAb06yrFXDQ9/0rnIsod9S975QAw4r9kwZlWI4RFlN0lIlbMNtkjFl9UzVF/lBA6nLKWRyGaJIGgxoxOSckymz/QaoKpRU1hItdRYRhFGrPd/MV0iosIUUJYcmOZEs8B1by2XElMZo44fNEAVQgeu/T4tvplRAujaPOztVwNVj4oEPIROq280CKaJ/0r/vwRAe1GR0PNRD2W3gz35NzfTan0eUxgMp+TE/BEPrhwA3t/txnRC9OxSh1V5S5mvaYefGIbpPa4aii32YwHfl5GZUKROVrT+LmJpjtYvzvlFhd09UJdr9el21zr263kHGh25p7dc3gO4nVmMeCHb7YV90rtB/L3nIFeOyAK7kM0elHo40eZ0
 L6zDCpRb
 jGXZRPS9FRBCnl4DLLnwddkUDhdnod0jDmb5P79hS6gC8eivw2PP35OSx6c2Y3h9DwDeaTnMikIhWNibfvogmtYyrvARCt2/4TC65EeR4stmSFPLH/wx50N1tSiVGDqMK39qjc4aM/ywW6A2pH9N9gQsFpbXIxyCjTP9mJtBZNfmb1wDVp3iewyTKouxS34eYiohJyPn4Hffv8URalSXR31J79YuLalmfPqB3GNiW82HlZIRtEg6gdZxPHTKDHKjZiLk2JTgY9jJ2Tsf282fCiePxfJC3B1A/GzmvNaetuteZkB51qSjaH132j4xybB4RHOUI308YpnllOx0+q5eQPq8K7BkCryHL39OBtBnG8xDEAccVqhgaqj73WDbEDHEITVww336pQg9Rs/kRqQ2TSJ8kgEtapGqausu6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

alloc_anon_50M_check() and alloc_pagecache_50M_check() compare the
signed long value returned by cg_read_long() against size, which is a
size_t. The usual arithmetic conversions turn the comparison into an
unsigned one, so a failed read (cg_read_long() returns -1) is promoted
to ULONG_MAX and the "current < size" check is bypassed. The test then
compares the charge against an invalid value and fails for the wrong
reason.

Keep the comparison signed so a read error takes the cleanup path.

Fixes: 84092dbcf901 ("selftests: cgroup: add memory controller self-tests")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..e91bd6f452a1 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -203,7 +203,7 @@ static int alloc_anon_50M_check(const char *cgroup, void *arg)
 		return -1;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	if (!values_close(size, current, 3))
@@ -237,7 +237,7 @@ static int alloc_pagecache_50M_check(const char *cgroup, void *arg)
 		goto cleanup;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	file = cg_read_key_long(cgroup, "memory.stat", "file ");

-- 
2.54.0


