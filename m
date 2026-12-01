Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2020606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVhFFshH
Received: by kanga.kvack.org (Postfix)
	id 9EA3A6B065B; Tue,  1 Dec 2026 13:16:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C0BA6B066D; Tue,  1 Dec 2026 13:16:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 861D66B0691; Tue,  1 Dec 2026 13:16:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 689EB6B065B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:16:23 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DEDCAC0FFA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:22 +0000 (UTC)
X-FDA: 85496219004.19.2EFCB48
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 3640EC001C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:21 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jVhFFshH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796148981;
	b=LSuta9kZkNFSjBXqplyURdpMkyrQMvBpEe2xLVfjisZQe52zGWrurMGmQ5MCqaKT9CaDb8
	nGs+WsEzVDfZodpCt8PDLRGu4ePiFFT4CDmPpYTTo4WZzrfOpmYs1iBAxgf9pTnycvZrSn
	MKbDfcZ2j2dEOqs4COcHi06sUDenSfY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796148981;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ztI8h7Ln7OIq2TpRttgWPm/MG37bdeT865BVk72rMxE=;
	b=G9E70KXOMJwvXjjSeqhp4Z4jUR/Ae6TsO36cz8H0VNvMa3FpIMQ3pm92kjFbuKjrNfwvOi
	eQrlodjfvAUl+6DG4TnxEGBQzyJ93zlqDLsj2CGkD0ZsnjRMneIkzMWpsLUzJp9H8oz92y
	enxMF9GTkOJwH9y6PMNvYUdbpl03KfY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jVhFFshH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9D5DE4548D;
	Tue,  1 Dec 2026 18:16:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8841F0089F;
	Tue,  1 Dec 2026 18:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148979;
	bh=ztI8h7Ln7OIq2TpRttgWPm/MG37bdeT865BVk72rMxE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jVhFFshHiZw6IEr4rLme2e/ffKqRbeHDqAYig3oMzvZnsteuJgHdgbabLzZXawtex
	 RMtp63tJ5JPJrWRvSMHCQ5rKZ/sY2+CeizBqMr7wQuZydbJGKaRT3awFnLZ4w5i4RU
	 nFp4mL1qxTW0ltwCC8bKLx1mQwuwjTNcYxD2PVK4s7x4JY1EycCAuAS+APIiWsIKZ9
	 mGtkRdsBBb54fyz4J/j0KLryvra1VzAg+Tv+fFpi9YD0d6YDQO4B63RvuSiq8+FhqN
	 PnojxhgbMKtB4yll37fiYHa+BpzJqbzFzleuQ9PoVfTeXQtCkRDpIW914uQwviTnM7
	 L0ZnC30id+0ig==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 01 Dec 2026 19:16:04 +0100
Subject: [PATCH v2 3/4] mm/slab: keep caches that drop debug flags
 unmergeable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-slab-ai-fixes-v2-3-7419dfbd3bac@kernel.org>
References: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
In-Reply-To: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 3640EC001C
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: m5rng4ocs6p8beuer4zem4e8o34uz4wh
X-HE-Tag: 1796148981-749215
X-HE-Meta: U2FsdGVkX18qIJ3Tnt84D1hgo1MFLX19lj4K/ebKtTUTZlEng1gIM8L7scGfMgxswxG5ESh11wVYtY4/kPkBHhOhWwECjiwFqaSJD3PieuHQXCbs838DI2qjHk+KWfQL0u3SUV3bXAUB9e9IGBUYH2ZEa2SQREU08+61KDSYTGDHVUrhjsUUx5PmZM3sXpKHMQO39oEp8rN2FZaEsWJNaN0iHCk98R51M8tkd4rCoKpZUEYT1si5UC1jWunEf5u1hd5f9JCX8hxmvuuvin2wV2JqAGEpjVZcJYvEAX4AE0y771/zUwzCqeq+bAaNuYB88HrWLlP6iLtBNaIbvGXuBcg3VJpjOIeqC+hBZDEeuIQDK34K2OupQszHrT4CxAnFIVyUZ6o+0HA5+JFGc7ra9pH42eCKB8l7C24ahxUTsIaIsNxS/nNe7OyrdeCBjaEUBY/Ub7BnqAvV4wkiCnPPmSOVatBmrRsdBHMdlWcd3YNxWoMyXSq6yaPIxNMjE9xrwxidv52qNwpN5rxpD7f4q54BDPJ4nQCPGGzpWALzy98+z6LX5/oIBAC0P+WmEQAl7V7s4B9YoSVQkanDHRN8aDFGiI8FUI3pUVCaTBEF09u2ioh3ts5c3FHq2LUqChRZh7yob5gfPfJjywqNG0xhSwZvJI8ai/PZKqmVTOviPxbXxTGin76QK4N7qYwrsq/aAN/OYajamgd60yrxYXE76dcIn0gV+vQymyaxsHC11s+RLQOLrF5ljIOJ8hMHwxBe922S/UOEwiGkbRUT1wAEFZ3xcXWZPqkgr5kcd+fYZF2gvFKXWYkXuZwl6BzrsTfkFuWF9B1sB/fn++iunVnbLeXdPAZnzbgkUqDQYSIlBe2+rQYY/gz7NdGxVeOgrOvyXzJFNvKKMxh1ZSw8rYco8JFFEZvmzCNxCQQQXWQcgkzc478tj9nAn4AsGU9HHaSvBDDrCFiDA88PM9OtJAz
 GVYsRpxj
 kQ9yXcRT7j/CdkeF22bzNU7QWXd6xyb45cTB5KguBdr0GxK+17imgOm0/d1klb5U0EqtdrGMVAGY4HLBQ/8XyjiNYyt85tFXgCGRYLicfUcHPLRjN+ScTt/hcDCcK1pej764BK9m7X2UoHT7gwWFDXffFbW+qxgkjX141ufyDTTXB93z6f2NxnkIegwPf3DfzUHPhvsWsAO4mj7cNwiRZmcshrJIoo6EPYMOh942o523C2uuQaOFy3NueoxhMfT7QsRVWXSnSte//BY5dGZ4PAINvUZwky4/+XvuWzeIQPRE6z/PW0/PGTdkp8Kt3mOJMG/ll1DTaTRqO4pnHTIpZziaTKu80wB1puQ+mgdmqfT6YctGQhezXjaT6dz/6fyaCbZxJJ+3poS/9DVZy+u9yyQj6kfVspHeBgqT3PBzbtzf6GBtyLJgeKDgL54ImtGIqtfnRglQiPXmaA0iFUb4i9zVdU9PSRgqV1fxJWqBkaCUsgdEKKPk2Z0FYp9rGpWK73C4W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

When slab_debug boot parameter contains the O flag and a list of caches,
two caches can get the same id in /sys/kernel/slab, so sysfs warns about
a duplicate filename and one of them is missing there as a result.

create_unique_id() builds the id of a mergeable cache from its size and
flags, so caches that are mergeable and result in the same unique id
must get merged - otherwise a duplicate id would try to be created.

But find_mergeable() doesn't merge a new cache that has (at that point)
debug flags, and with O do_kmem_cache_create() later drops the flags
that store metadata if they raise the minimum slab order, and the cache
can become mergeable again, but too late. An example with the id:

    slab_debug=OU,sgpool-128

    biovec-max   mergeable                              :0004096
    sgpool-128   has U, so not merged into biovec-max
                 later U dropped, so mergeable          :0004096

sysfs_slab_add() has a check for such caches since commit 11066386efa6
("slub: fix sysfs duplicate filename creation when slub_debug=O") but it
tests only the global slub_debug, and flags given for a list of caches
don't end up there.

The fix used here is to mark the cache unmergeable when its debug flags
are dropped. With that, we can also effectively revert commit
11066386efa6 since the global slub_debug is covered by this fix too.

Ideally we would evaluate mergeability with the O flag precisely
(dropping the U soon enough to merge) but that would be a more involved
change and probably not worth the effort.

[vbabka: revert 11066386efa6, tweak commit message, address sashiko
feedback]

Fixes: e17f1dfba37b ("mm, slub: extend slub_debug syntax for multiple blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Co-developed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
---
 mm/slub.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 0927ffbb1b5e..4e29720ee62d 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8873,6 +8873,8 @@ int do_kmem_cache_create(struct kmem_cache *s, const char *name,
 		if (get_order(s->size) > get_order(s->object_size)) {
 			s->flags &= ~DEBUG_METADATA_FLAGS;
 			s->offset = 0;
+			/* Created as unmergeable, so it has to stay so */
+			s->flags |= SLAB_NO_MERGE;
 			if (!calculate_sizes(args, s))
 				goto out;
 		}
@@ -9836,10 +9838,6 @@ static int sysfs_slab_add(struct kmem_cache *s)
 	struct kset *kset = cache_kset(s);
 	int unmergeable = slab_unmergeable(s);
 
-	if (!unmergeable && disable_higher_order_debug &&
-			(slub_debug & DEBUG_METADATA_FLAGS))
-		unmergeable = 1;
-
 	if (unmergeable) {
 		/*
 		 * Slabcache can never be merged so we can use the name proper.

-- 
2.56.1


