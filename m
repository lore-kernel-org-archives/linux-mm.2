Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 626C9606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=YnxlxqNH
Received: by kanga.kvack.org (Postfix)
	id 52F7D6B05C5; Wed,  9 Dec 2026 14:37:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DFF46B05C6; Wed,  9 Dec 2026 14:37:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41D356B05C7; Wed,  9 Dec 2026 14:37:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 062046B05C5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:37:52 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3C1218051F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:37:52 +0000 (UTC)
X-FDA: 85525454784.06.97F3A31
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5BC09180014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:37:50 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=YnxlxqNH;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf16.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845070;
	b=IxwvkpxQKi53JKU0hRz7+0nNPVw7Jy14/qMHfeQGhAJNo/qLZLMrJ1LkNBps1/N2HSzLLv
	rZsEAy9Lv0+Csf0XmUHhVsJNypfjpunre0WiYZDxPvSCe4FHAHYnbfyYJwA8Ydq5p1unLA
	JPZljHt4HAirZmaluP3H9bKT02SvNk8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845070;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zTPaaIFPgSCW6gf7kv3LP2+oL3pESNuDCB0VewoYSfg=;
	b=Qh+uj5IF0pWHp7mnNeOguFQoFhi++gPu/2brxwO9uf8TVytV4z2AoBSF4ozbnMRIx7RNoO
	02Yz+AVifu2dtC4CbOF2/s6wR9+nISQaK80HdLOu8iq1r8C8CDi3wbjfrbzGAaIxvPMBvS
	1WqxD+G5iDHNpC+eX9j0idrzeeoZF9o=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=YnxlxqNH;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf16.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=zTPaaIFPgSCW6gf7kv3LP2+oL3pESNuDCB0VewoYSfg=; t=1796845070; x=2112205070; 
	b=YnxlxqNH+qjoKbIP4zcxpSus7GCbkT465VikPPjcTesLNiMS0EGfglzvM4EEtIFwDr1EdEDHoZg
	m2rpnQkh3zVzAgLJ4YsLeON9XiTe1PC9M3WUbwZ3HjzmQm18X91Xx2cSqNnV5CySYtLy6KfgAeRpq
	QVQ0Aduzi6x7SdO81ht4X/Zy3P8Y5Nvuy2yusJ3dSlab3SeHLAE8v7XLyccstg+KpcLF4QCE3VNRm
	BEae70+7bBBFIr3WW1blxpfwEcNaAlG0z8UDSUVuD3FR1lNRM8h2JTQJYf1t+GQFYksXuMRTC3fb1
	TJUMrngrPII/w5uLWYxNDx6USI15mjIfMPug==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=[127.0.0.1])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xbNU4-000000045Q8-2VDe;
	Wed, 09 Dec 2026 20:37:48 +0100
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Date: Wed, 09 Dec 2026 16:36:26 -0300
Subject: [PATCH 2/2] mm: swap: try lower orders at __swap_cache_alloc_folio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mthp_orders_below_swapfile_cluster-v1-2-09af9127b2fd@igalia.com>
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
In-Reply-To: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
To: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Chuanhua Han <hanchuanhua@oppo.com>
Cc: linux-mm@kvack.org, Thadeu Lima de Souza Cascardo <cascardo@igalia.com>, 
 kernel-dev@igalia.com
X-Mailer: b4 0.17-dev-04696
X-Stat-Signature: jdnc61b45neyxc6tresz1wxz1bouczh3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5BC09180014
X-Rspamd-Server: rspam07
X-HE-Tag: 1796845070-874675
X-HE-Meta: U2FsdGVkX1+j2sLCX2BChDFP055dbOfWq3/ILiv92v/a8dQYqxrSHcDCfChqgCa83EmB4HmyBQdBKCb1DrkuRUBiFKDjyzo60paGqtzeu60TDXsR/XLrJC3LP9gC1tjiYZSEHBJNOMmGsk3KTtjJEi1dv3V5ozbthp/vtZz3Tfuv/ULL+bSX2KF7bixDk0peK6bDlrdomHmoR84J7/4BfUa1fz4RnBzKxNyEU0f9goiYKTYWn6ecSQ2BZ75kEH330KLzXMOBxMYCp5SxG7i45TMVaFbEgImJ3RmSm5jgsziJK9SCQiHRYb9H1GP3BWWydmcp3pAO16SUxbbYlc/9v6JZAne3W3UgNDcvPu2Ag47WnPvhaE9iU0M1R11MvnY8V0o30DhDCVqP80geGvZ7nHhdiWE5DdcgHPk+PWkDn+dHFofOMDt39JaeLGE2oLN1WOT4SOhhpDd2wQIZdtaN5EzLY4so6di1dsXuMdjVrFfkougVhnVDhGtS9gxoX7qpFt7dZYMVpwMyO+uLGjyhGc+t/WGIK9IK5z+/z9ahHvj4n4tqosnpMp941nK0VOSe28H9dkCCxxbmGKCpoXIS3V/s74E53UPqwJ8ej17CrsGsag0o2dhx33x4An9aW0FdxJa6KU3PLhvOekcq+ano0qMalQfYcDmOHCuvtWg5nnbyMhgNLBzrlKQOZGCAj3e5NT4iRH9rsKn0Ku+5Pe6xKy5ihW4BAVBpRAox+CDeLE9jVPWa5/gk+Q4wBHWgvgrAU2JH+WEXpdj+6zGfBwkgNq1cRDtjzM8z3+RuXiJ7w68B1c+xVJYabFBYIRc0+eMk8S7JK9kubjcursWfP+QkkLWMA8CbveGjSoYv5NSwJFrNo5POYMjJge5PZk6fYclMGLZOE2zK/vJ9WVC25qLVjvBM486Kq9ZOTCSuCMTLaoyMOO1L7ih43u9gtJyYCeGWguYEgYQ7bpVDG5Gs2UQ
 7KqTXB22
 mCs5eoGsCGR+FXEK5Hv5aaoxqfMjHPOis7cp0zqbIphi7G3IXfM3SFK6HFpFrRkYwk+QwQrrBzX2aSiDsdko0ExrCZAv++2Z94YWyvY3QO1xwXX92/pcAiNzWJQkEj2RW9BS8mifSCvx2azpJOTUyKO6qJmlpAxM6sfRHNNHtmdU6eEoSAxiTBv85R6JxZ09i/KbH9gnI5qChrVBpSIs+F69gGX+2iivnBSXlMun6dleXH74/oFYKpvICh8swqvfkx7FW7O9kcRrM3UyvGFjO9cWtdRht/AtenWIUL1HK4/Rqx6k+/sD6x9NxYC2LxrcgIFgZ8o+73zRrGIvm6V0mvCqSvvGEMoZkFOaYxdjPnoQxhOLwHTy33KJ6rsQ7F0LzkycjJXflj2TJ3D2NFGgBK0dKB4fEunajJ2kThyA2MpJbXxtrA27r5XT41wLvTRmcrhH+3DhDY/ntxXdtumlTtcs8PYdttuaKdt+F
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a folio allocation on swap_cache with order higher than
SWAPFILE_CLUSTER is attempted, it will WARN and return EINVAL, which
might lead to potential other issues.

Keep the warning to catch any such requests, but attempt lower orders
before returning EINVAL. With that, we still see the WARNING, but the
folio allocation might succeed.

[   51.828467] ------------[ cut here ]------------
[   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
[   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0x88/0x5c0, CPU#0: swap/49
[   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #239 PREEMPTLAZY
[   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
[   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00 00 000
[   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
[   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
[   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010206
[   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
[   51.832762] Call Trace:
[   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
[   51.832762]  swapin_sync+0x5b/0xc0
[   51.832762]  do_swap_page+0x223/0x12f0
[   51.832762]  ? madvise_do_behavior+0x190/0x4f0
[   51.832762]  ? folio_add_lru_vma+0x2d/0x70
[   51.832762]  handle_mm_fault+0x790/0x16c0
[   51.832762]  exc_page_fault+0x35d/0x7b0
[   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
[   51.832762]  ? __common_interrupt+0x44/0xd0
[   51.832762]  ? doublefault_shim+0x160/0x160
[   51.832762]  handle_exception+0x12f/0x12f
[   51.832762] EIP: 0x4f2278
[   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe ff ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45 f4 997
[   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
[   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
[   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010286
[   51.836781]  ? doublefault_shim+0x160/0x160
[   51.836781] ---[ end trace 0000000000000000 ]---

Fixes: e1e6750df3b4 ("mm, swap: add support for stable large allocation in swap cache directly")
Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
---
 mm/swap_state.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/swap_state.c b/mm/swap_state.c
index 886b58bea86b..af87707d3cc4 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -548,8 +548,12 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 	order = highest_order(orders);
 
 	/* orders must be non-zero, and must not exceed cluster size. */
-	if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER))
-		return ERR_PTR(-EINVAL);
+	if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER)) {
+		orders = orders & SWAPFILE_CLUSTER_ORDERS_MASK;
+		if (!orders)
+			return ERR_PTR(-EINVAL);
+		order = highest_order(orders);
+	}
 
 	do {
 		ret = __swap_cache_alloc(ci, targ_entry, gfp, order,

-- 
2.47.3


