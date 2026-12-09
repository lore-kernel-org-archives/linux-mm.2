Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B66FA606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=JeptlYtk
Received: by kanga.kvack.org (Postfix)
	id B70BE6B05C4; Wed,  9 Dec 2026 14:37:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B49466B05C5; Wed,  9 Dec 2026 14:37:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A37D96B05C6; Wed,  9 Dec 2026 14:37:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 768B36B05C4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:37:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E084CC0277
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:37:46 +0000 (UTC)
X-FDA: 85525454532.01.B4C5326
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0B7B38000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:37:44 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=JeptlYtk;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf30.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845065;
	b=yGBiNSmOTfxWdAbX8ZF01XD6Mpq4ZJ3VB0hjiXAgKqxqt8wKmdyxAEkNauJwqLT05k4iwO
	M2x+f0vQOWiCUHvd+rkK+ku/DnuAMdjv2EmyPnTkHg0EnqqvD10nwanCEJ48xGUfm+thKS
	PqUP1WdgLia0MGyWR9waKLakufiv0tA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845065;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IiFT/ijGTKqvEH6BWVyjUHuueXno4M/8QkKFr2zjv3U=;
	b=wes0BwA5riIsB+40MAINAVY4kbw8vAXWMYrWutvN5PzUwvCAkPgUP2b1RtO+1ccuAtKuUv
	Zb43HS88Yhf3TVsTyA+JyJl4MLUiNGfR/0CT5CqJgVAAIc5/CPmc3K6kAuWnGf2pVZ4Hyu
	E9dCa0jcBlouMqNe+7ugnMS4EkfMw/M=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=JeptlYtk;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf30.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=IiFT/ijGTKqvEH6BWVyjUHuueXno4M/8QkKFr2zjv3U=; t=1796845064; x=2112205064; 
	b=JeptlYtkgfBwboHQwDJA/QBfTEiTcH4ANLuN4R1JKRAEQPrz47CVQ4QakbetbvUH0A4aCAJkT4u
	iGihqij3VCNSKy8bU7Czv1pld79twpMENVfLffuUIaqWBA4JE4AL4xIyGcDmlp1j6nMVMRrELxUzV
	xjgtPFgw2cv4bLyIgDiaW2WB5r41DP26wvbAqkTEFCiEl3czoYBYEfVRnptes2MuPJg2AkZrOtQL3
	deT5GzZanBBBEIjKRAuihCkXcZ3Oj+4uxEP6+uXUMH+svuZ3mMQ23dfTskrACiUJ6qrmIHlmi/+CE
	styDtpMlIF/APE5w5UAAchVWX9NQ3WLDqudQ==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=[127.0.0.1])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xbNTz-000000045Q8-04bB;
	Wed, 09 Dec 2026 20:37:43 +0100
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Date: Wed, 09 Dec 2026 16:36:25 -0300
Subject: [PATCH 1/2] mm: swap: do not try to swapin folios larger than
 SWAPFILE_CLUSTER
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mthp_orders_below_swapfile_cluster-v1-1-09af9127b2fd@igalia.com>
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0B7B38000C
X-Stat-Signature: ociwxss6sxmh3tg5euqp6sdjreh1hf9p
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796845064-525468
X-HE-Meta: U2FsdGVkX19wcL6zoBhOzNW5Ex0+ILJ6b/kdMEHF3SyjmFpQJcod7iHWOYjXnEY9fRQZ8uX0UBGXQuRKSGmuKPItdoEnA/51dgoq4R0qQP6T3CHlRvGtzoGrVFMD4748ZastUjOX8TvQsz4YLoWV4og9Z+wIB9ikmQnnglZ1slvd1f0t3qNW28iss0CyF6kuTcxT1TJ9CFj0zSmSYxxQYL8iSRyKk/omymYSw0MSHzol/OxWSrvX15YnQCiiuS6o96V44zoL30igWAQxH8Nlv5RRbQrvh7b+wJzGUIpo0yqgTNOhnVYeJqQAGyt5DqXpKyjGZ9qiEft2xw+XA/TU3osknko0qwjb0iQrIMLfaVGftjXVcPJVEA2yHfUkdyyzBhXxtL3Z5OofXru1BF88+DVG72PucRVsWD19iDwr6cNNSJhPo1IpY655MGhNplvK91Gxj+1DcjtsInI/nNdHrtsC7GhNTHPfpEMLKJJxq+OOwppK0NHN6XdnbOWHL/aEdLOxEqcyDz0sq6RuVvBakht8MekF7qaPsAF0LE2c09UEtDgovY1whfeR77eEOkKm9m+qG0wV4kvB/fI4Po+H+n31O2ByjEEmALIxIfwm0rLqgfg9lO2j7/I1SIynGXwxgqsaqMsY0fZkkrV4wTmsmUOete/CXIg9i9h3U8LFxm9ggukGs/gZWSNeqrgtJCldOEagJTFSUDXm64n0Pw/I1w60IH7gCQXVIiXq00pPLK9kCWeKhxVxRsJPWIwRAmTQKrCUvqylNI7M8Cu9anwY9cS+P0pKC9fie0CAwedrLeYDFYK1Dvw6r1muzBYEAyXHl8MWjiGL6UcYjHRsEjsdBIWh+uaoWMsEGyAQI9bTpgC5+GwJK0pUxKCWI5KNbcJQMyLrg9cZF5F2I31h1vbXcEGA0R+WygmvKe0uALygO0xk6BJ0/SWtqGM2BDjw1sTidgCwDu8DpMfBQEEyyoP
 JIwI7JRt
 yYj3dkdgK2B4HDr/XAvOan/T3X1z3+Yv62Z1jyYLyfc0k/cbbJrhvkhVL0vXSIfbGI7DP9LGCpZITqYkcn65dJt0ZRzaUhYsZZiq3pO4z9chRzcj+JrGz0QhcbH9+KwfmE2vCmU9oQULHI4AEKkVjfNg7I0XOJzTqBfNbOXTP402EhQPM7VxM7U8gRznIptnzT6SJIFGGQ1y/K6soaaxD0esmoGw5yvZvGalMq6SVB1dRT9lHG0y/XuCh51WsA2InNc9mU/KsIPEZ0nANXm6ytrEqWb/sMtAxlqxPPpoEsFzJj0kba2GdO2dXzwrQLdN4qjXYWbeE6gYqff/rUhdVPbBlgRIBR8f255oLRVQ4cXIjjPaJnuZa06Lxr7V2OBUnVd1Z3ocbRRzfwhx9Ucls/9oI1E2TYdVfGgwAsj2pTYpac9MpMeFIkXWb68/UoYpGgPLzl7EtykzwD/JKLb7FLdi1AwlHjrhjllLMV2CReQwYL6vskm9FMRFhtel68FNrM0L5UHdm/OM5UN8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On certain platforms where CONFIG_THP_SWAP is disabled and PMDs are larger
than 256 pages, as is the case on 32-bit non-PAE x86, an order larger than
SWAPFILE_CLUSTER may be requested at swapin_sync during page fault.

This will trigger a WARNING and the fault will not be resolved, leading to
continuous page faults until the process is killed.

Do not allow any order above SWAPFILE_CLUSTER size. That will stop the
WARNING and the fault loop.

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
[   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
[   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF

Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices")
Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
---
 mm/memory.c | 2 +-
 mm/swap.h   | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..174de2a7269a 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4889,7 +4889,7 @@ static inline unsigned long thp_swap_suitable_orders(pgoff_t swp_offset,
 		order = next_order(&orders, order);
 	}
 
-	return orders;
+	return (orders & SWAPFILE_CLUSTER_ORDERS_MASK);
 }
 
 static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
diff --git a/mm/swap.h b/mm/swap.h
index d488a69c2809..4ae8d6e90428 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -29,13 +29,16 @@ struct swap_io_ctx;
 					  SWAP_CACHE_PFN_BITS) > SWAP_COUNT_MIN_BITS)
 
 #ifdef CONFIG_THP_SWAP
-#define SWAPFILE_CLUSTER	HPAGE_PMD_NR
+#define SWAPFILE_CLUSTER_ORDER	HPAGE_PMD_ORDER
 #define swap_entry_order(order)	(order)
 #else
-#define SWAPFILE_CLUSTER	256
+#define SWAPFILE_CLUSTER_ORDER	8
 #define swap_entry_order(order)	0
 #endif
 
+#define SWAPFILE_CLUSTER (1 << SWAPFILE_CLUSTER_ORDER)
+#define SWAPFILE_CLUSTER_ORDERS_MASK GENMASK(SWAPFILE_CLUSTER_ORDER, 0)
+
 extern struct swap_info_struct *swap_info[];
 
 /*

-- 
2.47.3


