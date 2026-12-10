Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06365606A690
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igITDnkq
Received: by kanga.kvack.org (Postfix)
	id 31B966B0819; Thu, 10 Dec 2026 07:47:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F2EF6B081B; Thu, 10 Dec 2026 07:47:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 209686B081C; Thu, 10 Dec 2026 07:47:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 043AE6B0819
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:47:57 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8705B406CB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:47:57 +0000 (UTC)
X-FDA: 85528050594.14.6104E81
Received: from mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	by imf24.hostedemail.com (Postfix) with ESMTP id 8BE3B180017
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:47:55 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=igITDnkq;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.125 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796906875;
	b=CaLYwly+bArCake31mJ/0lA1zbnAbAVxgzfs6jSVHEg+ZMOUqBeWMlg8VcBMF2BbprXgaH
	WE4KNAIWwRVz1B6alRAU6dLaJg1Y9tsKOyIrXA+rBsXBFPQaNMtUfznVtrz8RV9DSV18R/
	/nzzhThpnIyhkv/L69FYigqg8cemoBs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796906875;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=srl/ZONVt785NBfFPhG/3+nouhmdNJsTjpB8m/2Ct9k=;
	b=O0LnKNHQSiN2/jf3ku3CVxAdHup9lDuuye+Hx/epbipXySVcxJ7NnVIQq6pJUI/LC6y8DF
	vP3QB5pOgLQWFiNa9RrcxgmYdzTJqP0fVujA0mBVKg/A5S9rWac72mLFD/argqNbey1Eja
	PAaseAi7vLKEErht30iWgh4+VVeBCFY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=igITDnkq;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.125 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Zmol6mhRBiwaJpF8ctV36ZYMIk/J1NkrmHwCk8GmGyY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796906874; v=1; x=1797511674;
 b=igITDnkq2518GTRjs3xuRuBCJ0lbiqhjB3Bn4hQnbyzvBW+kfj1vZFeMUaCitbzAZc9eVXat
 unBLTyEVFnWWh249LgAatOvfJzs/CUQ68bBmTxQelKAz6Tp1r7iwwVS8br2GTNvC+RwKFIa9MVE
 zt8PCoEbOAPfFRsBreDLzHqU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1e33b43482e40207;
	Thu, 10 Dec 2026 12:47:53 +0000
X-Mizu-Trace-ID: 1e33b43482e40207
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org
Cc: cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH slab/for-next 2/2] mm/slab: simplify conditional logic in new_kmalloc_cache
Date: Thu, 10 Dec 2026 12:47:06 +0000
Message-ID: <20261210124722.154275-3-hao.li@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124722.154275-1-hao.li@linux.dev>
References: <20261210124722.154275-1-hao.li@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8BE3B180017
X-Stat-Signature: w3z9ewyqm6ys3wanm68wshtxw33646ad
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796906875-289027
X-HE-Meta: U2FsdGVkX1+XzPc55JNyLChkQeusrRUYe+B9JsXamGj9qXj6Trc9iehTX5LrGSt1gYmKKozY23IafouYlImv1QnLZAA1VjobtpVxN1cgxsGLVmmjoqZ+MzUuDbuqTosooZijuF2bU8oSnWes4dWwTROiATUnyGIahiR0SbJiLgDA0GJUYdbF50sqI4RUuvkMVEr1zam3zSZopvRJ0vNfbcgkKLrxij7b0Tv/TQaHhq/XQ8MEWds7L9ZQvGHuc/N7LpeUxFonaygBb49Paa8YGXRrlD4CACfBBGUvTbgoPshDRlx2b3o3xxfmit0ecIO0w9vdSHYkEDZTUveDxTxrW+Bwbr+w6MGBmWZ7wEH4YmAhisv2ausLRlL17bECWpLj5CUEyNUz6w6G4gx96t5RSx0BYvMecQcJoqPCriS4yilS/yQuudFDJiPvPfoyWjAudV0t4Uz/okelho0MuHvCiNv9KU9mJXXpmx9TKeXYyTIex7Dzr6eqRpN/kNV+nT7i4AbNOwecogc5gnwOMbKwPpOBYCF8qXX4t4r5lNpg7jKlg4SeTzhFPvKtleaPPH92e33BehMOaGPJnyTg0j1u3alPji1kD0blfaW4XVRYrm9jT/XHN/1VA0VuHPKRXjfUGQJbLD9kE+hIaZ7LQ1K9YLmnwL7ARwWuUi8JBrST0rDNoOe7Cp++aUSGMXN6UGIAbAUuOm0/LH7eqMVdzt1FE40ExsNy4s4KCYlFZE6n3OQWGYrq7JNuA2p0/gL7kMybH3b5U0E6MUkktXpGDZautA3x/3O5a5Hrg5mbHQS1F+uAq43Y1wDQqnBEIvMm2MlJXXldCgKuMSF0X105YTInBFkUq/6XL9nm6prJCKvXeSSJxjXQhEj9qI+w0UREab8uDacWtjZMC4VKkXcVPB+vbNLxn9bxTxyzZ4Exmh+gs8aEtiF8MJDFOtsFFVWcAcd/ec8tTgSZlQFhSf1kSG7
 n6P66VQk
 3lRgfM3KEnt3LPTcFA5oIM7bHaE8xPsspxk3TvxclEHvj9xkVYA1GdHzRXHtkqvQZBtRNnR0OMQfBSVHguMSNI3h96hwuXKCg/wdgYtDi939z/WZgOf5pTjPY92T0qb/pBaRnxXxYvpbFu5sbEBlQYJWWtD4AdVhdDV14py2+w+qg5Uy2GMo9Q6nPM2H+fBKRiGL1JBK+7mJN/57pG2ikGlguwcFkECPNJRy6awZKoFOQBnzUYBdg28Ra3fKAlQc+btZKyI2hg2hGbyCxiJW+1dQCFjmKnTYQR962ZxJg3isGDm7q0SG9QJe9A3lTHHmhuvtWcFdGWSzbV5SWs2o6TnbdKl2r/BbtNSvO033K83XRwDnspUi97yWl0tQMb5hTeNzWZ2r1jihsWJG9CwwMM0CZxUa3OqqcGk2bWxxVt6TlTU8TQ7YNeWxfgNmcc2VsiGCnCuetTO8a3Ie0hPuIrdnPTeoz9WhuSkMtK8t7iP6LYxY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For KMALLOC_NORMAL and KMALLOC_PARTITION_CACHES caches, SLAB_NO_MERGE
serves two purposes:

1. As noted in commit d5bf48574699 ("mm/slab_common: use SLAB_NO_MERGE
   instead of negative refcount"), it prevents these kmalloc caches from
   being merged with a cache that uses __GFP_ACCOUNT during allocation,
   when slab_tiny is disabled.
2. For KMALLOC_PARTITION_CACHES, disabling merging improves security.

However, after commit 7def2e8549e5 ("mm/slab: add cache_ and
slab_needs_objcg() helpers"), SLAB_MAY_ACCOUNT is added to
SLAB_MERGE_SAME and thus already prevents such merges, eliminating the
first requirement.

Moreover, the CONFIG_KMALLOC_PARTITION_CACHES "ifdef" block in
new_kmalloc_cache() already sets SLAB_NO_MERGE for
KMALLOC_PARTITION_CACHES, eliminating the second requirement as well.

As a result, we no longer need to explicitly set SLAB_NO_MERGE for
KMALLOC_NORMAL and KMALLOC_PARTITION_CACHES,
so "flags |= SLAB_NO_MERGE;" can be removed from that branch.

Additionally, checking SLAB_NO_OBJ_EXT in flags is equivalent to
checking whether type is KMALLOC_NO_OBJ_EXT.

Putting this together, we can simplify the complex conditions into a
more readable form.

Signed-off-by: Hao Li <hao.li@linux.dev>
---
 mm/slab_common.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index 2c36aa74787f..b949c03a60c6 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -1005,21 +1005,17 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
 		flags |= SLAB_NO_MERGE;
 #endif
 
-	/*
-	 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
-	 * KMALLOC_PARTITION_CACHES cache and not aliased with any other type,
-	 * make sure it's never merged with any other cache.
-	 *
-	 * In other cases the kmalloc cache may end up being used for a
-	 * __GFP_ACCOUNT allocation so mark it as such. The exception is a
-	 * KMALLOC_NO_OBJ_EXT cache.
-	 */
 	if (!mem_cgroup_kmem_disabled()) {
-		if (type >= KMALLOC_PARTITION_START &&
-		    type <= KMALLOC_PARTITION_END &&
-		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
-			flags |= SLAB_NO_MERGE;
-		else if (!(flags & SLAB_NO_OBJ_EXT))
+		/*
+		 * 1. Unconditionally set SLAB_MAY_ACCOUNT for
+		 *    KMALLOC_RECLAIM, KMALLOC_DMA, and KMALLOC_CGROUP.
+		 *
+		 * 2. For KMALLOC_NORMAL, only set it when slab_tiny is
+		 *    enabled.
+		 */
+		if (type > KMALLOC_PARTITION_END && type != KMALLOC_NO_OBJ_EXT)
+			flags |= SLAB_MAY_ACCOUNT;
+		else if (type == KMALLOC_NORMAL && slab_tiny_enabled)
 			flags |= SLAB_MAY_ACCOUNT;
 	}
 
-- 
2.56.1


