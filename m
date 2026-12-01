Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A7DA606A333
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAIB2m1+
Received: by kanga.kvack.org (Postfix)
	id 1AC826B060A; Tue,  1 Dec 2026 13:16:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15D0E6B061D; Tue,  1 Dec 2026 13:16:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 098DC6B063E; Tue,  1 Dec 2026 13:16:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4B5896B060A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:16:16 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A6D7C1C4A53
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:15 +0000 (UTC)
X-FDA: 85496218710.09.8FD8AE2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id DF6DF100010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:13 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jAIB2m1+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796148974;
	b=iOVNm4a/PtDwwMoROjFfL/TdydroEasHT3kiJXJxS+HcaUhwIsIQv9cb3kdzEGCsfLMsaq
	0MsENj1Acs9X8cknaLkdVN3yb9Q3nI8d28Y1HNS1ki+k+J4bxOy4OyOnk0tlejrklbBNBQ
	hE7AoKtnLCF4fg76dwW6r8a1sAPKNpM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796148974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9bhmaW+0WS0TiV7z+k6eqwIi3DlWuyrS8fLiIiLhu3w=;
	b=3rwriO08EErY282Ctx03aCm8r1Ipggo98iaYMLIYG3dfAcevqaZAnqtQfbRBgDoqixKgH3
	CI22HRKKL0q+hN93Xwchg9ohNV0CxM4ZXPLmR98owCoO2Gz3RrO5teIMy2GeIWDbC6A0Ej
	Gykf8BqXvK3COVasjICXAhvt7mjzgnA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jAIB2m1+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81D6361D25;
	Tue,  1 Dec 2026 18:16:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07DF1F00923;
	Tue,  1 Dec 2026 18:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148973;
	bh=9bhmaW+0WS0TiV7z+k6eqwIi3DlWuyrS8fLiIiLhu3w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jAIB2m1+F3GdeNS25TcWJPGcKeIwVakm/50YCtapaJPMffA/7xQjEdbe6HJ4K7ziu
	 gppwaO+eqmYslu75l/oCobkKjQyubyvhTM2hWlDeGmwoWLmVlalhNPLsaSAYeikRHy
	 bShz23kyursSLV3cOvmU5/cR+A/HloKteFyKNN+VqoAcJr95/oBTyt/6JyRIJOIPqr
	 r007AoHe0X+XeMYCYIfEt9ZHa5Mfn2czcA510F9KbFWKE8FnAjYndg9QGA9GZwWpVF
	 E65LBcA9sjvSdEDWfXZSMEsI8UvNTwbS+ZhFEI251fCQ2UH6Jgo4qAfsMLRsVdj89x
	 rpPyhIRHPrhJA==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 01 Dec 2026 19:16:02 +0100
Subject: [PATCH v2 1/4] mm/slab: drop __GFP_NOFAIL when refilling sheaves
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-slab-ai-fixes-v2-1-7419dfbd3bac@kernel.org>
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
X-Stat-Signature: 4ekazmnfqoabnftc5ds554xtcwwbzm3r
X-Rspamd-Queue-Id: DF6DF100010
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796148973-298840
X-HE-Meta: U2FsdGVkX1+QBx9kCqeH3EkaHcB9u7d9C6DGO6yH6pAT/xcHqr+TPKsDkzYz+uVopoBWxQWlPsxsHOqrcL6yhPD96QDizHEyvj0iE6pdqjG3P+BIXncbXTjiG60i76JQgmywT0I4z5/fgBUD9VRLpV0AJy/SeV1HpbLnBEE1ThoFaNkHWr+a7XWHKRxrsp7wCgCC6WaWjVzUveNvQsIokJq5TuF/nCVSzYaqgbgI6v63WRqcUhRUgTJ3Qunr8k1XKHkbE1A9UcGPTIHT3qWgOxH83KCWIpU7WfhPZ3ObimzAVLFwm/m0tH0bmKz505WiuvKMqHdbW+soCzr4jydS2WeHE9RLJxnDcgJxd9iDHWm/cfQvZV4KjybVWvwzm80rYQjSfls+ksLUkrVj7oFPscFLbN2UuTHPlha5eXmi2VRWofiHk/0qwbsJ+ZxOt0edpSQUjcC/gbVUEGUwin5VMOFxpnopDlWb//2HialmpXvX7d+h1bI+C7QCV/qpDBGwj7C0B64pPpqDGJlFSeQz1nKHMiz9N84GReqc3WlW+3KohaMSV5dObPjLDcH6+iNIJDUqjTc1+ov7EX3jjWKhZokj/yU690CEd1spfK7do7RJ0kZvaEkCopj0C21mSYGJ232+IPXoBH+XAQ5ce4Bxvn7Vf6kYQk8P70wIgheVI1PuW4rPJxJZyTGhg8E/vj3QVRoCRE6QF64OVliYuntn6kiL1iiyYDz0DErv5WiiK3F5L6wRWPjUSAaUqileqNZR8695aaI8/XjpOgSN8C2+tAjZRcAXdJnQcTsE3p1dW3Bs2/UdQHybepTBB9c3vVjqTGgrECUQshl7NovQBuNUl/CpyagnoDojc2i1lZutDrG2zSQ3f6jh/eMawgvDqijIue2dH2NvJPUqCsql8svs5HxCyijN6wPlHFIA6U5XPn5/f91r33gyeBbmA2Lxss6/Q8/4RgKDDeq5WfnLxw6
 OZdq2+59
 064IQD1/ETcFRf2rbEOKKYqPWGGsrutjtxiLZNnUvH3RDcDdjudRq0AXufddvl4LdUPZjMRzVdQM9CL2uZj2DIg65n6NPMjXlTO3qVMjkLUWF6BcMWjcLRYBqhEzXE59tHme/ztJHJJEL57lokpt91EiW0yc6bRmEMxQohs2v4aBHnY1CGhuim01QC41qPTOwyQm3Vj7wDtZoihoLWzrhExHvFFjwW4Asd3z15r7PJuWoDwRuPGP2INFxajIFqiCKDKJ+e6V60crMNa8QoVNK1IONWceoZX/gqqxNVy9i+furSU5Rz18/2EAkmEpWpy9McN6G7ORei++8EfmgN8vvdKBpIfswmKtx60F0BfIju8vKrmPfFkqEH6Yrbh5EMi92siOO/VVJtfx79yo9YtPolQVCU9Dm990/D6Nipb3RGD/7e3WJYcw409vIHbBney1hbFYFXnnrlCA2O+A41XSY8kc6IVWXoXRVcQ8cjOARfzAL5e4nmNdHjhMQ9hZtV0hBSFelyn3ibLHbl8Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A __GFP_NOFAIL slab allocation in a low memory situation may end up
refilling a whole sheaf from slabs (possibly newly allocated), passing
the __GFP_NOFAIL to all underlying allocations. This can make the low
memory condition worse and it's unnecessary, given there's a fallback.

Given how we use __GFP_NOMEMALLOC for the refill, there are also some
undesirable corner cases, as reported by Chris Mason. If the allocation
happens in a PF_MEMALLOC task (which it should not in the first place,
but there's no guarantee), the following can occur:

    refill_sheaf(gfp | __GFP_NOMEMALLOC)
      __alloc_pages_slowpath()
	WARN_ON_ONCE(nofail && PF_MEMALLOC)
        retry:
        reserve_flags = 0           /* __GFP_NOMEMALLOC */
        goto nopage                 /* PF_MEMALLOC */
        goto retry                  /* __GFP_NOFAIL */

The allocation will loop without reclaim and no access to memory
reserves.

Additionally the slab page may be marked pfmemalloc, which the sheaf
refill does not expect and handle:

    refill_objects()              __GFP_NOFAIL | __GFP_NOMEMALLOC
      new_slab()
        __alloc_pages_may_oom()
          if (gfp_mask & __GFP_NOFAIL)
            ALLOC_NO_WATERMARKS   the slab is then pfmemalloc
      alloc_from_new_slab()       its objects go into the sheaf

Improve or prevent all of the above by dropping __GFP_NOFAIL for the
sheaf refill. Also perform all adjustments before potentially calling
alloc_empty_sheaf(). While that one already clears __GFP_NOFAIL, it
should also get the __GFP_NOMEMALLOC | __GFP_NOWARN flags, since a
fallback exists.

One consequence is that the WARN_ON_ONCE(nofail && PF_MEMALLOC) in the
page allocator will now only be reachable from the fallback and thus in
case such a caller is introduced, might lurk undetected for a while. If
people think it's an issue, we can duplicate the warning here as well.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: 1ce20c28eafd ("slab: handle pfmemalloc slabs properly with sheaves")
Cc: stable@vger.kernel.org
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/slub.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 145a32c334cb..5fd148f11efd 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -4807,13 +4807,20 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
 	if (!allow_spin)
 		return NULL;
 
+	/*
+	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
+	 * succeed, nor to warn on failure. Leave that to the fallback.
+	 */
+	gfp &= ~__GFP_NOFAIL;
+	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN;
+
 	if (!empty) {
 		empty = alloc_empty_sheaf(s, gfp, alloc_flags);
 		if (!empty)
 			return NULL;
 	}
 
-	if (refill_sheaf(s, empty, gfp | __GFP_NOMEMALLOC | __GFP_NOWARN)) {
+	if (refill_sheaf(s, empty, gfp)) {
 		/*
 		 * we must be very low on memory so don't bother
 		 * with the barn

-- 
2.56.1


