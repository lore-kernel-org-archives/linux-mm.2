Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B14F606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S90cbrn3
Received: by kanga.kvack.org (Postfix)
	id D46656B05BE; Mon,  7 Dec 2026 22:46:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1E9D6B05BF; Mon,  7 Dec 2026 22:46:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C33C26B05C0; Mon,  7 Dec 2026 22:46:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2B32C6B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:46:29 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 03637A8843
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:46:27 +0000 (UTC)
X-FDA: 85519428456.17.AC85AAC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id D3E271C0004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:46:25 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S90cbrn3;
	spf=pass (imf20.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796701586;
	b=qGB83jpdIM1eOzIvyWTP9z5JigZMYm3ZRIDxSSFYWE40UwQU1+lMCoJPaUdiCRVHjy7Zy4
	RylXRLGd2RphnekrL/rKCkT0KQxQvvpGSx22oGDonWhksL7Qu4yVMyIEAO87Gej4M28wGj
	qf54RnS1/P2qvwGSamFYqG37ek3LQNs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701586;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MZVnu/SQNiQiIqbNqAU3spQVPQjjK4gsRwXCinCfeqQ=;
	b=7xhKkhgCQ/uJu2G5xS1A1y2ybX1hB9trFMLS+BiqznqNRqm39HNumklMvqgOF5IrBC9csz
	jQBvTYJshHxn3q52MLUTVRAIEt2EF5xJjUI1uFCI3WkD5j43CHnIEGyIoYA3lDaUfiTgTg
	098aej7y4RB8UDi1mdSZHm1LXXNXdTk=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S90cbrn3;
	spf=pass (imf20.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D596D4568C;
	Tue,  8 Dec 2026 03:46:24 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796701584;
	b=Z8D4rVkSShI15gKgzAM4HpppfdUFMoWVvFcDYjreF/FrMNZimmrQZCcxkk03EPrpNQLh
	 f5tsdYMQIhyBpbNUHcqZShJ5UAPIBE/HIwLeUpbMKrT2m9ncCoaAKGJQmd23+8t6S2Xrm
	 OOAj7r8V8mX70nG2JN7Joi4b8c/o95VvImFyWBuqEUv46KQOjKbcIvax0oLmmT2KDrK6z
	 cvWJ7qYsK/XArVPLF5l3f7KyARpXjrfCkSeDb6fan9F6iuxne4sSIl1f0Am9ga4DlKLV8
	 pShYur659MLlzC00/pLTB6LTbQiwBRUsyMHZ3g77HEXdjeaCBk1JohLhIcJ/7GZf2Mg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796701584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=MZVnu/SQNiQiIqbNqAU3spQVPQjjK4gsRwXCinCfeqQ=;
	b=YTH3cpgmDPGqdnrglBrAkSX3xdjbkpuLOpYMRiQPufYOyLhzdKLVV6IokjO9o0+K8gAp
	 0M0QG1s4i61i/wF6gBnSceT6pWuTByaa2DlTWyW0fkKSNXQtJlN4XMWQWBffOpbNaF1Su
	 wGqAJvcgr4oEZgxpFYohssgimCh0falOxLjMdtuDrTVoiBm1O6G91Pfk4odeNw5FbF6ec
	 zBvtS5Yb296mCgqaODhYyn81N9ie5zB+k+QtGqElNe7Ax/MAHK/yLR5L4RAl492hZOnPU
	 NSoD9PogaaT+n1DoH8EubrZaZwW8fTBJSDQ4pTWaSCX2h3/gCbiqvafs9UVpQ4zEl5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CC791F0092B;
	Tue,  8 Dec 2026 03:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796701584;
	bh=MZVnu/SQNiQiIqbNqAU3spQVPQjjK4gsRwXCinCfeqQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=S90cbrn3Dsb5kLvSDJt3buClArcFl9S21ws8wDXnFYfQXiOylAXJwska7+Vm8d4Uh
	 l9RFBjEm34svBLLo5kokmcBW51nRBxChnpHGi/9eE9uyhh+eUBGrRaUpx23+hteUZh
	 P4gyX1ttMTYvOWo6C3biDCZMYt/zUdkT+NHos+TwDz7vPyN5uCFkytiSdTbschh/mc
	 h/lDfybNW77pRiqKah72QCUDsJ9Bv2hS+m7Bi86NiMpfnWkK/+ZT08VvvYNIa0oIVD
	 TKSlGknkRL8jCLRUdeKrqY+InR220OmCU41KBwXB+kzqoUgxzj/aYHpLVQGh/Ba8T7
	 T4j7EjGcGAHUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 88AE451103;
	Tue,  8 Dec 2026 03:46:23 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Tue, 08 Dec 2026 12:46:24 +0900
Subject: [PATCH v2] mm: fix /proc/kpagecgroup oops during large folio
 allocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-kpagecgroup-alloc-v2-1-06a9ba0f700b@samsung.com>
X-B4-Tracking: v=1; b=H4sIAI99F2sC/32NQQrDIBRErxL+upYoxEhXvUfJwnx/jDTRoI20B
 O9emwMUZvMG5s0BiaKjBLfmgEjZJRd8BXFpAGftLTFnKoNoheSiVey5aUtoY9g3ppclIKPOjHL
 sUEwKoe62SJN7n87HUHl26RXi57zI/Nf+s2XOOFPE+xqpeoP3pNe0e3vFsMJQSvkCj5SixLQAA
 AA=
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Matthew Wilcox <willy@infradead.org>, Zi Yan <ziy@nvidia.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796701583; l=6289;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=SL7IMzbTeNZJdEE1UZRbSPP5BHs0jgkcwmvcYe43VXg=;
 b=jb0BfLiAP62dCjbE+xCL1FlfFdWNsDiNdFX7zr6izKG8L8eDsJ6zz0b6fX5S2nlZ40jlPZMoz
 rRDsW6Xo9nAB6SZeJ/wdByGG7yRtp+ATPXu/kLqpXZJCWxQSGgUe2/v
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D3E271C0004
X-Rspam-User:
X-Stat-Signature: m76i3kdc4uy9fzymrmscjeox63yzfb1y
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796701585-735962
X-HE-Meta: U2FsdGVkX18aKL8oZHNTL+4GioSB6mFwnKS1GwPUVIvGBD5TKP5EwxJJBKVsLUC/N2GYmhc1d9IhkczHJm79zEcRwnbT8N3l2xVIXK/LIHl1rZnuiAAzFJXDnH8WtlDHKHFq/MD8AqEs+2379eBcYrbcgHNnUsLYXLxIPh5VyTN6z670pDbO1czFfa1T4PNRGVO+H+PyYKfG+yj2i4xUDAhMnRdUTC2Tcv6fZnJK7vcwp1Cn05tiSypVIsYXG/JAZ3eJ/RvA0ZKVG15nnMcx+rpNZg5CWys5CTLauANpGb2Kg0LJqQTMS19Xlz3jyzm5i+TyTT0EfU2xmws8aXqLbSeJkwkFAF08PKLVDF3V4C03JrrQWleqHDVDDwFXgP4jGLfGoSYwUUt+TVNTi3APKF4x9cZptldkyisWmd3QIgbLm03mZx3W41I8/HZQUmOZoV5sjsL8sqLxI9+J8H/6xgiAt+LVPylKM5iRz6B/3EPBoVSReOzmALHRcQzBjP6I4z6TChswqMsC9tx5G6fxs7wAMDNe5VjWhECTroAR5AZjS+qLHLnkhEkZF1W30YZQ9rdqe/on3G5xqbGYDCPJmcIKX0k6tODwUObvwg/8xXh9ZfSY2Z7jjcoMKQOOOLLojNDSjF3gA7c0QjN7aebyNboFNPkZGwz+d8DfIyVP1RNA2veFd9EBagp7j4cY5tIfFcwCrCE6VDUzcUWue6OXiIrHRcND0v1m3BKWsUEhVrY7AhULhDXYimHbBxK5e/Iotjh1htIhFgmXDsTZBFPwwJw75UKgH8GypeMBDINor6m8v/731r+q2HayyJy9kGHmqJ+KyQ2kBebst7knb2aOima6YwAgNFdFMV0Qs2LcqxyzGv8KDIGw17XRJL+zpqhMTcx+D1CJwJ2W4FlJHiIrYdN8QXJhFe4rKpq1+hvVEJYUatSpdNAsFWXGLSr+b2sk2nGMEwCuxXFbPcaqv2Y
 inNfZ0dd
 IUM6N+e6cvzk7KJXQDyMlHmWGoDJAdLmveh3ikSMhYJ/x8yVIYeCWDPgc43B/OlFyY7Vx/pjJPlO8PkPAU4ufBlY6HklLKQa5XVJyfl5WJ3cnc9DEorFwY1bNigrgJpt+QgWNqIWOkmp6rB4sr6rG2jeEQaMD/tKJ9KxDvmtDBo3lkvOQbK6Ma9CkN6q26/QAIMBT8wCxJhwHIaKRz3+RI/H6Urlo1dXnqgST3zQQKtlnfTp1jajzHLBLS6/bJrn3ivnuMamlY9Rv4eXqIbwTI7/mqaMJQHR1ZnrRcc7xf+SraMPyvkiDZdhKr2KZCS8RXdJuZrdNAFDDuVnRJPuHhV8SrG6tdAyiO+USZdaML3gQaAot4nKekpWjzKEOc2TDS7tgfGWrgHsxwCn3eAEG0mKxfWY64cLsGqlouCFkm4FI1OBn8GWc7IiS3JJb4N3Y67/o710MVdCnt9MzZ2HYaXewqxC52MTSpjdx2c6QYEwCPNYu4kigHyLb8v73dy0yozdP4sK4dKD6pwca69/5NPx5wosqkY5UJIjrRpKpVNngqfRpCriPwDw+gF+DWC4UMtfFVgY9zjzC5tI98xXIKfP0atcf3mgkOlGAK+xG92X2VXiNp3yJZCzuGxdo6dyKgpZf3HEJ9tKwJuMppnX0SxcAJ1w7LCv9C9ztukyFgG1wmjgNzRoLnjK77Mpsd2qm40faJNvd9XWxsZ1IANjUA7SuAUFH/si06BkmHaKqZa0h/MU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

Reading /proc/kpagecgroup can oops when a large folio is allocated at
the same time. Reading the page_owner debugfs file can oops in the
same way. Both need root.

page_cgroup_ino() can see a free page as a folio and then load its
memcg_data after prep_compound_page() made it a first tail page. There
memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
objcg pointer.

A PageTail() recheck after the load misses a folio that is freed
again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
instead, so the reader gets no memcg. Make _nr_pages an unsigned long
to keep the bit in bit 0 of memcg_data on 64-bit big endian.
page_owner tests the same bit to print "Slab cache page", so also
check PageSlab() there.

Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org/
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested on x86_64 with KASAN (mm-new) in an 8-vCPU QEMU guest: six
threads read /proc/kpagecgroup at head + 1 of PFNs where another
thread keeps faulting THPs in and unmapping them. Base oopsed in 4 of
4 runs of 300 s, this patch in none. With a test-only udelay(200)
before the memcg_data load, base oopsed after 0.23 s and this patch
ran 300 s without one. Not tested on big endian.

The huge_memory.c hunk updates a comment from "mm/huge_memory: set
memcg_data before a split page leaves the folio". With this patch,
that patch and "mm/page_owner: also check PageTail before reading
memcg_data" only make a split report the memcg (by code reading).

Changes in v2:
- Subject and opening paragraph as Andrew suggested; drop Cc: stable.
---
 include/linux/memcontrol.h |  6 +++++-
 include/linux/mm.h         |  2 +-
 include/linux/mm_types.h   | 14 +++++++++++++-
 mm/huge_memory.c           |  2 +-
 mm/internal.h              |  2 +-
 mm/page_owner.c            |  6 ++++--
 6 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b35..2ac07098ab4 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -365,7 +365,11 @@ struct mem_cgroup {
 extern struct mem_cgroup *root_mem_cgroup;
 
 enum page_memcg_data_flags {
-	/* page->memcg_data is a pointer to an slabobj_ext vector */
+	/*
+	 * page->memcg_data is a pointer to an slabobj_ext vector. The first
+	 * tail page of a large folio also has this bit set, in _nr_pages,
+	 * and holds no pointer.
+	 */
 	MEMCG_DATA_OBJEXTS = (1UL << 0),
 	/* page has been accounted as a non-slab kernel page */
 	MEMCG_DATA_KMEM = (1UL << 1),
diff --git a/include/linux/mm.h b/include/linux/mm.h
index abd427c1364..7f03468a11b 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1913,7 +1913,7 @@ static inline unsigned int folio_large_order(const struct folio *folio)
 #ifdef NR_PAGES_IN_LARGE_FOLIO
 static inline unsigned long folio_large_nr_pages(const struct folio *folio)
 {
-	return folio->_nr_pages;
+	return folio->_nr_pages & ~1UL;
 }
 #else
 static inline unsigned long folio_large_nr_pages(const struct folio *folio)
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 4c576e24ce4..026f8de2b72 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -462,7 +462,14 @@ struct folio {
 			atomic_t _refcount_1;
 	/* public: */
 #ifdef NR_PAGES_IN_LARGE_FOLIO
-			unsigned int _nr_pages;
+			/*
+			 * Overlays memcg_data, which lockless PFN walkers
+			 * read when they see this page as a folio.
+			 * folio_set_order() sets bit 0, MEMCG_DATA_OBJEXTS,
+			 * so they find no objcg pointer. unsigned long keeps
+			 * it in bit 0 of memcg_data on big endian too.
+			 */
+			unsigned long _nr_pages;
 #endif /* NR_PAGES_IN_LARGE_FOLIO */
 	/* private: the union with struct page is transitional */
 		};
@@ -524,6 +531,11 @@ FOLIO_MATCH(flags, _flags_1);
 FOLIO_MATCH(compound_info, _head_1);
 FOLIO_MATCH(_mapcount, _mapcount_1);
 FOLIO_MATCH(_refcount, _refcount_1);
+#ifdef CONFIG_MEMCG
+FOLIO_MATCH(memcg_data, _nr_pages);
+static_assert(sizeof_field(struct folio, _nr_pages) ==
+	      sizeof_field(struct page, memcg_data));
+#endif
 #undef FOLIO_MATCH
 #define FOLIO_MATCH(pg, fl)						\
 	static_assert(offsetof(struct folio, fl) ==			\
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15acb509d3e..2b19b56080b 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3860,7 +3860,7 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
 		 * clear_compound_head() makes new_folio visible as a folio to
 		 * lockless, reference-free PFN walkers. In the first tail page,
 		 * memcg_data overlays folio->_nr_pages. Set it before clearing
-		 * compound_head so readers cannot mistake _nr_pages for an objcg.
+		 * compound_head so readers get the folio's memcg, not none.
 		 */
 		new_folio->memcg_data = folio->memcg_data;
 #endif
diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a..df0a04e9207 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -785,7 +785,7 @@ static inline void folio_set_order(struct folio *folio, unsigned int order)
 
 	folio->_flags_1 = (folio->_flags_1 & ~0xffUL) | order;
 #ifdef NR_PAGES_IN_LARGE_FOLIO
-	folio->_nr_pages = 1U << order;
+	folio->_nr_pages = (1UL << order) | 1;
 #endif
 }
 
diff --git a/mm/page_owner.c b/mm/page_owner.c
index 4c040a06f31..d249c2fc4c8 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -575,9 +575,11 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	if (!memcg_data || PageTail(page))
 		goto out_unlock;
 
+	/* MEMCG_DATA_OBJEXTS is also set in a first tail page's _nr_pages */
 	if (memcg_data & MEMCG_DATA_OBJEXTS) {
-		ret += scnprintf(kbuf + ret, count - ret,
-				"Slab cache page\n");
+		if (PageSlab(page))
+			ret += scnprintf(kbuf + ret, count - ret,
+					"Slab cache page\n");
 		goto out_unlock;
 	}
 

---
base-commit: 322dd7b72d346339df1dbcb3fd48a9842b8fa2a0
change-id: 20261208-kpagecgroup-alloc-e5db6b5c2f8c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>



