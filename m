Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7BC8606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNbJEThj
Received: by kanga.kvack.org (Postfix)
	id 8620B6B063E; Tue,  1 Dec 2026 13:16:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8138F6B0650; Tue,  1 Dec 2026 13:16:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B4486B0657; Tue,  1 Dec 2026 13:16:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 409FF6B063E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:16:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C7DA41A049F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:18 +0000 (UTC)
X-FDA: 85496218836.14.EF7B9CE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 10DA7180011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:16 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MNbJEThj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796148977;
	b=o4gpjL2FFjth1kWuhnzWVbTA7CZFon5MnY6TBkrrmTbfIZl6t7PV2nzDgSHh9gTdHle2oB
	YAHDpynfhUxvwbXMyXvtaIvtP69QSg3DyR/k8mEi1BtTrEEDr8EQ+yUKC8dCuxQ3DZT800
	x3QNatlXi8To1DAu6Y+c1eeSE1MjLaE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796148977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8ArSKJbEGH9WiyddCxdhjinZZ+mKG8BuPGYv2k6rZyE=;
	b=02obXPCz+kPiRpxbWHE982Sf5AEaVqa9zSOnuU9kXiR2u6SoaVn35NT81S6+IP0t0xF6vf
	5VFjCmVyHDHckjifXIiySqB4gGhRF12TTdN2O92doEArtyBhEqzHqTtWQQqu4q+G3KIRv/
	5jb4q8fL+R9OLno9abkgkooG9MxRzqs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MNbJEThj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9A9A261F15;
	Tue,  1 Dec 2026 18:16:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8A6B1F0089A;
	Tue,  1 Dec 2026 18:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148976;
	bh=8ArSKJbEGH9WiyddCxdhjinZZ+mKG8BuPGYv2k6rZyE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MNbJEThjeguSDxrnAQt4unMXUMNM6tcrr3dJ6HLhnvEFMXPtD+/zedbhcT8lM8SNq
	 xcW7bppAScTd/gpJgHSOJuLarsFcXm+puLrkXF4BTV9R7JUHptkHtDX228AutOk7FS
	 PXUVRCvVktEUFXUjnr/lPT1RsFrADs8FlLRZOO9lm4Bgfh+NVvubBycppLg4HcI4mz
	 z7GSsI6xb/icXuwDr9DVHozT+RlMhcSkoRW5y/pQHww9NIn24/Tc8LJXoObMF+x4Jj
	 9ynT5IIGs3DV0H1fctVLqA0ZdlFjEE1ETxoqFXUEWYrF84clPQWvDZbH3Vh9pLoJN8
	 jW443ZcZ3N/ww==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 01 Dec 2026 19:16:03 +0100
Subject: [PATCH v2 2/4] mm/slab: handle __GFP_NOFAIL better with prefilled
 sheaves
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-slab-ai-fixes-v2-2-7419dfbd3bac@kernel.org>
References: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
In-Reply-To: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.orG
X-Mailer: b4 0.16.0
X-Stat-Signature: uw69fd7hygjj79ddqm6igbuw7c45gw89
X-Rspam-User:
X-Rspamd-Queue-Id: 10DA7180011
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796148976-509351
X-HE-Meta: U2FsdGVkX1+VslZDWehP6VKBNmt6LhSB/RTyWhB6RtfjuYKYRIHvMyZ3MtyGTJM7HmpJXIbtC/k6qxm1N5nRDFPQCZ2Krffv4u5xB2BkK66ixJsV4vc3hFCadQfD6WWfvMPxmS438YZcUZ34YRbEg+Ijo88zE5odMDqNwhXWndqU4CRzeb19kihoPOQf4UybVcYCXdh9Hw5jB1NiJM1l2EIxfmG3XRvm7taxprylA3oLX6yyzZ8CV9TsNfKYQ+Ud5hKDlu5M/CIpPpWOOavaGYq01gyIplR5okjmNy4ZdlfdglISpGaDVad1XXuokiM5vRQehdU5WWV6w8HoCQRBrKowm6lqFuKxNq+Ak7E5YU4yO/rGsldpujN2eQuH+VObYIqIYGm1xnHXFAo+5yRYTzoZFE/ditdZ+Q2+qXtXuHfQTsjx0n7Qjv6MNQAzyQ42mGIYP50wLRLRHquqKhDQF5rqllL/PBd/JaSwv/4PD8iBycOeP5glDDFLXv4Ve+VniEEJDl7K8OThm9HjITvzhYKMtCLhVbH02z+0Rz5dQPUJRHkdkEU80OLUP/mf1JRRoODIEndKTTLC1BMJ0XEGlLMBC8vmTgvmj3+PXamotKwQz5gN/4oLXD6VdxB0758qBpibzttOMk8WYDoa4YTUbMEzmZT1WSA1bFYBJxLktSKo+xDnmHXSoK9WuwMrfP0A794ljAtTT+NAzXXwIuYHvljg1iGPWR67dpcGX8Qfizow2hlBT0Q99oo8KUa6tuGN7F5k4+ShLyylXvgUXooyptVuWBIjYy+I/N1HNdE/it7L3z16DFVHohAH/a3lmsrIn2L5m1szqft4k4lEgVjhXLpwE2apxQ6OZu/jRKGZyQmtmVMdceTG4it0SA3CrFfPC8vcSh79V80vr/dbFcZANVE4is64N5FLdq8OhqxnJ9iRT80KwYirhF55JJirsYHNqouGl1GSTKzibF7QS0f
 SdcV1cLG
 TVp00CFb/XBIdaNms/VshGEMheUzxSKDO8+fdovT7/HOFNEsarb3v10jQIjVAtIMCEOaLTZGOf6QCKL47QMrnSOMDDjledwnlzb5Gwy4PO9Mwxsgpeen0IGKzzBhwxrJNdSB0AqD3p+a/K4d2iPBI72ijpTm8YxwI54I+PA7+95rQsTnsKtL/OZEXxP1A7nJ9SjYu9SERVH9w/GwKe+bwuU3rF21yNe+GKqTvRcgbUZUVz57tkecJVEOr/qVpAjoc7pwbrp2E5lgE5hgY4NHOh5UZoLjJkiGsGpKfyU32eKgbkPEnSzxX6eZcAFRwnSSJyEMsv1c25CJWFAQEv6H/UHahOR/xpqvqU0vG33RB2Ey3R+accVxrcwTMrstzZ69M4eU59O5Dr2f2ruQUMeT8VEIA80v5VeoRdtKBKVEN+Fw8R2RPFVRY/0fvK45hvxLHR9dJW7GMpacYEaRCx8oWaRnxfua0PLDxDis/EKMf0Nl8y2gGmVlyfvoEn9+KlAcl3NSIjiu+uBwGmtI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a prefilled sheaf is requested with __GFP_NOFAIL in a
gfp_pfmemalloc_allowed() context, the following can happen in the
initial __GFP_NOMEMALOC attempt.

    refill_objects()              __GFP_NOFAIL | __GFP_NOMEMALLOC
      new_slab()
        __alloc_pages_may_oom()
          if (gfp_mask & __GFP_NOFAIL)
            ALLOC_NO_WATERMARKS   the slab is pfmemalloc
      alloc_from_new_slab()       its objects go into the sheaf

So the sheaf should be marked pfmemalloc, but isn't. Fix this by
precisely determining in the refill path, whether a pfmemalloc slab was
used to refill the sheaf, whether it was on the partial list or newly
allocated.

Additionally, remove the __GFP_NOFAIL from the initial nomemalloc
attempt so it really cannot end up with a pfmemalloc slab, as intended.

For consistency, also adjust kmem_cache_return_sheaf() in case somebody
would hypothetically call it with __GFP_NOFAIL. Just drop it
unconditionally and also add __GFP_NORETRY there to make returns
cheaper - in a low memory situation, keeping the sheaf from being
flushed isn't a priority.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: 1ce20c28eafd ("slab: handle pfmemalloc slabs properly with sheaves")
Cc: <stable@vger.kernel.orG>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/slub.c | 51 +++++++++++++++++++++++++++++++++++----------------
 1 file changed, 35 insertions(+), 16 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 5fd148f11efd..0927ffbb1b5e 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2909,7 +2909,7 @@ static void free_empty_sheaf(struct kmem_cache *s, struct slab_sheaf *sheaf)
 
 static unsigned int
 refill_objects(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min,
-	       unsigned int max);
+	       unsigned int max, bool *pfmemalloc);
 
 static int refill_sheaf(struct kmem_cache *s, struct slab_sheaf *sheaf,
 			 gfp_t gfp)
@@ -2921,7 +2921,7 @@ static int refill_sheaf(struct kmem_cache *s, struct slab_sheaf *sheaf,
 		return 0;
 
 	filled = refill_objects(s, &sheaf->objects[sheaf->size], gfp, to_fill,
-				to_fill);
+				to_fill, &sheaf->pfmemalloc);
 
 	sheaf->size += filled;
 
@@ -5197,6 +5197,7 @@ static bool refill_sheaf_from_barn(struct kmem_cache *s,
 static int __prefill_sheaf_pfmemalloc(struct kmem_cache *s,
 				      struct slab_sheaf *sheaf, gfp_t gfp)
 {
+	bool memalloc_allowed = false;
 	gfp_t gfp_nomemalloc;
 	int ret;
 
@@ -5204,20 +5205,23 @@ static int __prefill_sheaf_pfmemalloc(struct kmem_cache *s,
 		return 0;
 
 	gfp_nomemalloc = gfp | __GFP_NOMEMALLOC;
-	if (gfp_pfmemalloc_allowed(gfp))
+	if (gfp_pfmemalloc_allowed(gfp) || gfp & __GFP_NOFAIL) {
+		memalloc_allowed = true;
+		gfp_nomemalloc &= ~__GFP_NOFAIL;
 		gfp_nomemalloc |= __GFP_NOWARN;
+	}
 
 	ret = refill_sheaf(s, sheaf, gfp_nomemalloc);
 
-	if (likely(!ret || !gfp_pfmemalloc_allowed(gfp)))
+	if (likely(!ret || !memalloc_allowed))
 		return ret;
 
 	/*
-	 * if we are allowed to, refill sheaf with pfmemalloc but then remember
-	 * it for when it's returned
+	 * If we are allowed to, refill sheaf with pfmemalloc or __GFP_NOFAIL.
+	 * This will mark the sheaf as pfmemalloc if it gets refilled with at
+	 * least one object from a pfmemalloc slab.
 	 */
 	ret = refill_sheaf(s, sheaf, gfp);
-	sheaf->pfmemalloc = true;
 
 	return ret;
 }
@@ -5345,12 +5349,18 @@ void kmem_cache_return_sheaf(struct kmem_cache *s, gfp_t gfp,
 
 	stat(s, SHEAF_RETURN_SLOW);
 
+	/*
+	 * If we end up refilling the sheaf, don't try too hard.
+	 */
+	gfp &= ~__GFP_NOFAIL;
+	gfp |= __GFP_NOMEMALLOC | __GFP_NORETRY | __GFP_NOWARN;
+
 	/*
 	 * If the barn has too many full sheaves or we fail to refill the sheaf,
 	 * simply flush and free it.
 	 */
 	if (!barn || data_race(barn->nr_full) >= MAX_FULL_SHEAVES ||
-	    refill_sheaf(s, sheaf, gfp | __GFP_NOMEMALLOC | __GFP_NOWARN)) {
+	    refill_sheaf(s, sheaf, gfp)) {
 		sheaf_flush_unused(s, sheaf);
 		free_empty_sheaf(s, sheaf);
 		return;
@@ -7377,7 +7387,7 @@ EXPORT_SYMBOL(kmem_cache_free_bulk);
 static unsigned int
 __refill_objects_node(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min,
 		      unsigned int max, struct kmem_cache_node *n,
-		      bool allow_spin)
+		      bool allow_spin, bool *pfmemalloc)
 {
 	struct partial_bulk_context pc;
 	struct slab *slab, *slab2;
@@ -7400,6 +7410,9 @@ __refill_objects_node(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int mi
 
 		object = get_freelist_nofreeze(s, slab, &count);
 
+		if (slab_test_pfmemalloc(slab))
+			*pfmemalloc = true;
+
 		while (count && refilled < max) {
 			p[refilled] = object;
 			object = get_freepointer(s, object);
@@ -7450,7 +7463,7 @@ __refill_objects_node(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int mi
 #ifdef CONFIG_NUMA
 static unsigned int
 __refill_objects_any(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min,
-		     unsigned int max)
+		     unsigned int max, bool *pfmemalloc)
 {
 	struct zonelist *zonelist;
 	struct zoneref *z;
@@ -7478,7 +7491,8 @@ __refill_objects_any(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min
 				continue;
 
 			r = __refill_objects_node(s, p, gfp, min, max, n,
-						  /* allow_spin = */ false);
+						  /* allow_spin = */ false,
+						  pfmemalloc);
 			refilled += r;
 
 			if (r >= min) {
@@ -7501,7 +7515,7 @@ __refill_objects_any(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min
 #else
 static inline unsigned int
 __refill_objects_any(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min,
-		     unsigned int max)
+		     unsigned int max, bool *pfmemalloc)
 {
 	return 0;
 }
@@ -7509,7 +7523,7 @@ __refill_objects_any(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min
 
 static unsigned int
 refill_objects(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min,
-	       unsigned int max)
+	       unsigned int max, bool *pfmemalloc)
 {
 	int local_node = numa_mem_id();
 	unsigned int refilled;
@@ -7517,12 +7531,13 @@ refill_objects(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min,
 
 	refilled = __refill_objects_node(s, p, gfp, min, max,
 					 get_node(s, local_node),
-					 /* allow_spin = */ true);
+					 /* allow_spin = */ true,
+					 pfmemalloc);
 	if (refilled >= min)
 		return refilled;
 
 	refilled += __refill_objects_any(s, p + refilled, gfp, min - refilled,
-					 max - refilled);
+					 max - refilled, pfmemalloc);
 	if (refilled >= min)
 		return refilled;
 
@@ -7537,6 +7552,9 @@ refill_objects(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min,
 	refilled += alloc_from_new_slab(s, slab, p + refilled, max - refilled,
 					/* allow_spin = */ true);
 
+	if (slab_test_pfmemalloc(slab))
+		*pfmemalloc = true;
+
 	if (refilled < min)
 		goto new_slab;
 
@@ -7547,6 +7565,7 @@ refill_objects(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min,
 static bool __kmem_cache_alloc_bulk(struct kmem_cache *s, gfp_t flags,
 		size_t size, void **p)
 {
+	bool pfmemalloc;
 	int i;
 
 	if (IS_ENABLED(CONFIG_SLUB_TINY) || kmem_cache_debug(s)) {
@@ -7564,7 +7583,7 @@ static bool __kmem_cache_alloc_bulk(struct kmem_cache *s, gfp_t flags,
 			maybe_wipe_obj_freeptr(s, p[i]);
 		}
 	} else {
-		i = refill_objects(s, p, flags, size, size);
+		i = refill_objects(s, p, flags, size, size, &pfmemalloc);
 		if (i < size)
 			goto error;
 		stat_add(s, ALLOC_SLOWPATH, i);

-- 
2.56.1


