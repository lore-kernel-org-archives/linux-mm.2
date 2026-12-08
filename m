Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 821F3606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naTZGg92
Received: by kanga.kvack.org (Postfix)
	id 2AA916B05B2; Tue,  8 Dec 2026 17:36:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2349C6B05B3; Tue,  8 Dec 2026 17:36:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 125596B05B4; Tue,  8 Dec 2026 17:36:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E67A46B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:36:48 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8023C40245
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:36:48 +0000 (UTC)
X-FDA: 85522276896.29.EA74063
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id C87BEC000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:36:46 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=naTZGg92;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796769407;
	b=Bk3Brw2tC2HM/eVJH9ZJYGNzJokX/H90vZOVLTe+8+AkpG8dF0vDc7D8T1Jq4BM0CSk3Uc
	Mptf0kriZX91AhIq/VTP0V9838ltNXiKdEhBWabPwzybCt8X4ZID6a8rEnqVPO396FwBvD
	mLgf+nm506Wf4lZvr6yzatjturYx7nk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796769407;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=yCtXb3FkLLMmf1F6KE2BmbroXBTkUEm6T+NMnB1yAdg=;
	b=2fyzHSc5aNcHxgI+GSutPoBP7A67ZyBulp8FIeUVTz5zrkNWrU9qlXvMacQ9Kj2swsatgG
	yI3YzyNa6ahJ75kXl3bsub5/E/LL2dRMeo+Z9L6vt+5B8rSJhG7rQQK/BfKgsqoGLHgWYu
	BTZMcFC5V+kVE/QrzJHepyjYd7KoUEY=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=naTZGg92;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C93D543620;
	Tue,  8 Dec 2026 22:36:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98C01F0092B;
	Tue,  8 Dec 2026 22:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769405;
	bh=yCtXb3FkLLMmf1F6KE2BmbroXBTkUEm6T+NMnB1yAdg=;
	h=From:Date:Subject:To:Cc;
	b=naTZGg92vEmK5x+ykxmTAEOkQnLIvXuvGCRtnApBMnrWN7IX5YM1/FETcKK+aP3ZZ
	 lA+isAbDw0X5QLse3nLaP1iMfWvZ4tUf4QsZOLUKfucIfdmbLbawy43MibKSQ1mSp+
	 dReWqSHo2zTefXdRsViu8A3Dsc3ND2/aXRaxq6Rv84y0LHKXIMh5T40hlf7/zId08Q
	 KxU7EAr17snz5InYHX5hZnrYvorCsSvftnXkzoKBUhvps9Pi4Pnszfs9UV4O9KAsGm
	 /j4LqI8zylk73JRb/i7UmI/zspwVIwQWsQW24kAmNkHorsFDU0Mf7DDKjikF/6ZciT
	 GWQ065D2zFoMA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Tue, 08 Dec 2026 22:36:35 +0000
Subject: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
X-B4-Tracking: v=1; b=H4sIAHKGGGsC/yXMQQqDMBCF4avIrDsQA1btVaSLOB3t1JJIRkUQ7
 27U5ffg/RsoR2GFV7ZB5EVUgk/IHxnQ1/meUT7JYI195tZUSOOsPKEP/0ADdrKi4aqsCyJyroP
 0GyOn+Wo279s6tz+m6QzBvh+VGZ5CdQAAAA==
X-Change-ID: 20261208-cpuset-nolock-fix-0e8795cccaaf
To: Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Alexei Starovoitov <ast@kernel.org>
Cc: kernel-team@meta.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, "Harry Yoo (Meta)" <harry@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: C87BEC000D
X-Stat-Signature: gmx3r5rjxz73na5q94g35kwaax1o37ib
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796769406-292814
X-HE-Meta: U2FsdGVkX1+SeCcAJ1YDGF/IcYFgLV8XLGO9C5fXiI/82Q8eghx15wpr6PDaQ/0rT/NWAjDkX9EfwE0wA5Scab7++p0nfblyxSX8Vl+RxRGwKKngStpcyVjJp+s6E9yIK+se/q54mqCnG0AxZjb/UyK4PoDc9GyXgiIEAa/IUpQ4bkeqiyfPrULl1f3F92KMzDlERq2wWD2DuYoHsBmAG1oXVwISyVBfJKgO0DThsZTnrNpp+m4hUmhecQnOunN4wZXZJmYdAqvRtKNucbjhW55r6agit6uQvKWW3ngzH1zS2SJO+sNVij4i3NLjPAUUrGchgN4ZJqA/LoZXhXWEHmFKv6ZM/zXax3jiew2SN54FYYZmiCwyJmv2+pEdvPYSM1xCgdfEiMbLE8nB6M/6Z6OGrSkgpu2UWlqWjzi7SiRbQaAhqEh1T+FYsaAn5k04m0nOOoMt5XzoG/zBIHxdmxnP27nbvRh80Xl5Yl5Al4KfXN0WC1BDPl1CuKg0Eu7t6E3cU1FK37Yz4pFkS8JD2WgcQ8wnxmegGgabcmvBCVEhuzXUY1LBic8h4QRsJSYLCbanPD+IYRqzDfU7yMoqeD8BRhKXCuhhWA3VMDIqQHfghJVaZ1oPhoiPoN+19X8wzOaPtEnd2BApM0uOqJ1G96/YjXKpHnNeEngxD7ULvyGzAunZZpwRkvTjtOlWCqoI2MsW+6CUkcaCxL7ig8bdSukFYRcljncIRl5HldbEExmozoMqgqrVzzOMHOQMWHDhrxSnbUjeZb4VpnMpPN16FmXq4KRVQFaaOro9zp9FKx21aK8tyS/3b/ScchwOq3gm5J4W/hDonzq1LZHsMdtzU1LX9RuKPY7q+xYI3zAp5oFTCmShqKSOm7L8Yo+/M8IENQYVACOd+guDR8lz9z0qvdPqzKEtwDRtFnuibmU2pwQ7aeljChXfmAfxel+e+WVq3BiM0ZTsDJayhP+Ngol
 pHcfHwWm
 J0a5rLYGs90pxvG5felLUogHWAJi681TqVoBIfIw51a0xr04Ea+vUI6RKKz8ByLmRnNYmfXptPUX5AzSNVFE0ChkCY0ZInkdqzCXiVCB0oxCOAvipgs9OkawoBNsQlkf8/g9enmOtqI+GEspX7tvTPrrdH/SVNVj5zE+XpaR87eGb8Z93nR3UukzQurIYMjUrTxSCQ7Ye84SplPvhR7EevkQ941zY81s2RFg3caEaTLY01l4CG7k4ZZClRK4UohTXr3SG4/MWiRmkEb0cO4xCtyFyVyFRt4KEBtRf/yg+HaWhddwDknvPIn+x2OAJq19CVw/6TvAuYqzZDw5P8B/qaes0o2MTvQdMeqYLMQbsHSPuWo+1pwPIJQwgtifzh0yTFRmZ6nUQopY/ksd+DiyQRpepjf+GTBliC0boSpXDPPalG2MvVFwS0sO+/dx+l6y3gfqkruO/V0uYTvOIjGANhRbev0EY9Ez3eLVx6bZNZ/T5stsODeUV7Dz2kieVUNcvC/eAZ34rirFs8hRK0WmQcboII7Y72gu4KycR518yQDy76pPcjBVS9oO0NeGmQKl974Q37sNc1Eib7MYrThwZUjqPHKXIDrUiExAl+oz/lfZb804FH6iv09Oo7A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmalloc_nolock() allocations may acquire a spinlock (callback_lock)
when checking whether a NUMA node is allowed in the cpuset:

  kmalloc_nolock()
  -> ___slab_alloc()
  -> get_from_any_partial()
  -> cpuset_zone_allowed()
  -> cpuset_current_node_allowed()
  -> spin_lock_irqsave(&callback_lock, flags)

Calling kmalloc_nolock() in the critical section protected by
callback_lock produces a lockdep warning:

  WARNING: possible recursive locking detected
  bash/125 is trying to acquire lock:
  (callback_lock){....}-{3:3}, at: cpuset_current_node_allowed+0x8b/0x1c0

  but task is already holding lock:
  (callback_lock){....}-{3:3}, at: arch_rethook_trampoline+0x0/0x60
  [...]
  Call Trace:
   _raw_spin_lock_irqsave+0x3f/0x70
   cpuset_current_node_allowed+0x8b/0x1c0
   ___slab_alloc+0x334/0x750

Fix this by not calling cpuset_zone_allowed() in get_from_any_partial()
when spinning is not allowed. kmalloc_nolock() is mostly called by BPF
and it does not have much to do with the task like interrupt handlers.

While at it, restructure the loop to avoid complicating the if
condition further.

kmalloc_nolock() can now take partial slabs from nodes outside the
cpuset of the current task.

Link: https://lore.kernel.org/linux-mm/aw7BfOwVJ0ghUIHT@minisforum
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-8c5a158f-912b-470d-aec0-8abe8a5d329d
Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 mm/slub.c | 37 ++++++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index c0068a7e4739..300c5053241a 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -4075,26 +4075,29 @@ static void *get_from_any_partial(struct kmem_cache *s, gfp_t gfp_flags,
 		zonelist = node_zonelist(mempolicy_slab_node(), gfp_flags);
 		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
 			struct kmem_cache_node *n;
+			void *object;
 
 			n = get_node(s, zone_to_nid(zone));
+			if (!n)
+				continue;
 
-			if (n && cpuset_zone_allowed(zone, gfp_flags) &&
-					n->nr_partial > s->min_partial) {
-
-				void *object = get_from_partial_node(s, n,
-								gfp_flags, ac);
-
-				if (object) {
-					/*
-					 * Don't check read_mems_allowed_retry()
-					 * here - if mems_allowed was updated in
-					 * parallel, that was a harmless race
-					 * between allocation and the cpuset
-					 * update
-					 */
-					return object;
-				}
-			}
+			/* Avoid acquiring callback_lock in kmalloc_nolock() */
+			if (allow_spin && !cpuset_zone_allowed(zone, gfp_flags))
+				continue;
+
+			if (n->nr_partial <= s->min_partial)
+				continue;
+
+			object = get_from_partial_node(s, n, gfp_flags, ac);
+			if (object)
+				/*
+				 * Don't check read_mems_allowed_retry()
+				 * here - if mems_allowed was updated in
+				 * parallel, that was a harmless race
+				 * between allocation and the cpuset
+				 * update.
+				 */
+				return object;
 		}
 	} while (allow_spin && read_mems_allowed_retry(cpuset_mems_cookie));
 #endif	/* CONFIG_NUMA */

---
base-commit: 57b34986b6968a1c8b76361e83f4586dbe586b18
change-id: 20261208-cpuset-nolock-fix-0e8795cccaaf

Best regards,
--  
Cheers,
Harry / Hyeonggon


