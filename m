Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 752BE606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXbOdaz0
Received: by kanga.kvack.org (Postfix)
	id 6BA266B05B1; Mon,  7 Dec 2026 20:11:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66A976B05B2; Mon,  7 Dec 2026 20:11:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55BBA6B05B3; Mon,  7 Dec 2026 20:11:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DACAD6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:11:13 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7BB6D40B83
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:11:13 +0000 (UTC)
X-FDA: 85519037226.29.FCF9A0A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6AF09140002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:11:11 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZXbOdaz0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796692271;
	b=zp/TeLEXna4JalPI4Wk03nqpqxFtnMsQAO9SjMkd5aPQn7I/kZ0YgTk5SMHFrZ7zt2S0S7
	81CVzDMbNYBlRSkSsffg98gB+bl2aqEOYr2gnp8/u0VGns2yLwk1f8ODIdMqZUbIFWqWgs
	ONsvvRuVtXNSg8SwIsXPsDmZJv/TTJo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796692271;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=JSvMYD570R2KiMstxqTfHdin7H29ddOBjZcCEAv5Dn4=;
	b=gbK13kMktZAkm8Hbt5hU8gAvZJB+FzOoovxeXzRX6FYds63QBFrh+2c3R16cgHX0MzgsFv
	Gzl5GQGWJn0y+AqX78y4Pxin3jY9fLzv3OdFC5wu0u8Rg2qJiADd7E4kJ8iWeJUZCAXNOw
	mzwUDQE9HCT+usFwgzJu3x6qER/mxKE=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZXbOdaz0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D671861244;
	Tue,  8 Dec 2026 01:11:10 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692270;
	b=l7cLNCLOCdveESFV5eNwYAbqexQHcHsKkdTS4CGO1Eh5vtJI/SNL1KYPk0KBUicrQPY9
	 4RvXQD6iJiLWi9LLsXn4aXirU83zKfNmklfOIfNnIT/1659Iti48zeJrRIE4J8i0ilLtz
	 0qJDZgdaxk9UBUbVp2EIq8zJFc66VUOHxccc3cz2skeWwbQ8MypujbIuv5vV3EjpNtNUK
	 PVd8cbkUyKzoKew+KqeobiXYzGF0G0Se/2rgIcUwUeibJnc96D5rGwrIaiaVdDm36Si6u
	 4hUrE8t2aRAr0kfyXldfVwE6OeSQLlI3x6nAKuaNBpCcoXwIxkIz7Ly+uhs68tPxtAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692270;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=JSvMYD570R2KiMstxqTfHdin7H29ddOBjZcCEAv5Dn4=;
	b=d1Qey+/pz7dGUdFER6miPfFJ9o04/uI5zbMFFUDCfKm0cUL+W2U844y72fwLpY1Y6OZh
	 P/JbQ5d56fdq4v5lXIqUWvZngJYSM1mlXdGLoqcXSYmzmcsEtTXyepjqEsO9k1jnMmiFh
	 HYJhtgZq8IPa7qqeNPB5kG/azTpqhhywNRun/Mwpg7uxm+huoZYiKasi3Zl0HZW285ul8
	 YgYuwd9XPm38Y90eX6JOlFvawBHXJVWyuaL1WY9EiDYOTIS7UkS0B6fHMigR0MxHDBe7k
	 Y71YSNaVnrpPs7zNUd6WQ8fQ2i2qe9Btuo2FrcG4hIYLe83ntsR6V9JmLahyWehwPKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E304C1F0092B;
	Tue,  8 Dec 2026 01:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692270;
	bh=JSvMYD570R2KiMstxqTfHdin7H29ddOBjZcCEAv5Dn4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZXbOdaz0TEBaoSAWIkyxb+hprapua+Jz/wJ9UbsHwi+kX8Xn0gZ+F1I+TcoWrDU4g
	 6A+qJHKEzECQ2VJN8zNUsZZIzWFi8uFb+43FC/gF7bqysV1+nXlHC6ukVw2ZjRZt+D
	 W8efc2QWQnqlZ7mrQXFPjMwM1tcr2L1Ctv8Vqd63tbHpKfAx/STKshgrZdZE2vPwQ2
	 Dq0VK1D0UkeFwOcjCawuMvgRhStFfLK1iPZ7LMNXH/+6U6cp4B4ta9bJ06t/x2cSQD
	 n+jDOMCCbzbqqA9fyj4YNVMrhf4J54wFS6LgheVbOnMQN5Oj+uj+6IzN1B3JTeg/8v
	 JPKtiLIEevJdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F4C250FD5;
	Tue,  8 Dec 2026 01:11:09 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Tue, 08 Dec 2026 10:11:09 +0900
Subject: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
X-B4-Tracking: v=1; b=H4sIACxZF2sC/x3MQQqAIBBA0avErBNMKKSrRAsbJxsSFaUIpLsnL
 d/i/wqFMlOBuauQ6ebCMTQMfQd4mOBIsG0GJdU0KKnFmYwjdDleSRjvIwoa7TZtI6pdI7QuZdr
 5+Z/L+r4f64biAWMAAAA=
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796692268; l=6152;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=XfPSO/9D/2FqqFJc2ZzYWOZud2Pv3eGadVkuniQymRU=;
 b=HZS/hIMQd7cKeOeRU0EzwusauJHooOXFomKvCzfRAingXrDUhVEqiZjZonrAkN1LxiZt+jeEw
 SPXiElxEJx5AruWMXj77Y4Xta97Co9swVk1/BUlXThE9QBb4FxUBnc5
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6AF09140002
X-Stat-Signature: an6wgcjdhkntbww63kd4cb19c89qf9a5
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796692271-265612
X-HE-Meta: U2FsdGVkX19U5i/UgWgymHL30YRlytl/F8lTwPnr2yYy7gndpl/0bIrVSLYzi2ePG1nTo4u4iO0vZHtQ4SF+csQgJQ8nlXwM/UE2blWOyC5YxeCMaQ23PA7VZdCpLy7QGNhKJKHz5+GqBfI3+jGS32C10pyxA3w4fFB+XhikeGcah2pJ/M2IcQCFTl4/sSHAFzYH0B3PEs/VdjkFUvqy8EqeATEwdVF0312pZPlBI1xUA4kZy9eqC/yZYkJsr6otqcy57d4Hoyra1FAAwBC92tIGMM7MbkdO63ElPcN3/xSbxkd45gvJpJo4c2g9xoweuIJitiCbivqIUyD3HjJ2T959fHjLLi9RcAcjpNmBxsnm+5smq3AOx3zgWo0J4znZyaL2U1inAMHU4TqByXcVVoAQyQw389arupYwQ2Ya0TlPBTEBPtciv3uPC6ZK6fgZgYtT4hlTLFu7+kdORaYrlLHPB16EzvyKrRhmDX3R9gC3b8Ft7vKxfT7PLlwG9tHOu0EPT3EjwFArM8IcHgnn6I32VD0c5aJWGDgwgiag26pQ+j9SpisMhQLDeuBvjNkV+gH8x3G+2kEDTjWFUCl9LPazfZJXzUah5x9sQn3xyfABU7ruxXQ/qR88euIwZFlvMEohd4a0j1chhTG/cvf/BqN3ulAEU9MZrGToIKvw5m2VFxzF/7JwLxrre16aYkSJa6o+DAlvqrd9WVbMh69k6XyZ51/i58HghZcR28UBEDFiZUjOos6JFBGK/f89p0u4juU9wPrK4crMwdu0iWNXlehSf/MrMAVm3m/D/VVittRiTgsYZHomNAisk+ogHWJa+EaBILVPVNgAR2KOzK2JaL4lvrkZ1LhO+OrlcbVo7wz2L7cLkKAtceW/BJx1SjQhtUuC/n4UqcWympJQp8xYySDDlpyIEosFRvmc8CkNioi3+L2aZHcvXvhr0H66QctH69/Z07Sapc+EjcGl/w3
 XBusGauK
 oU27Aj0A7+rAA+lYDyLwhWH24YuKx/iVKaCvT3RweVn40WvQg7gTDdLgMGfWoMcaKA1DdZxFxYtaBND5/FIK9XmsCmF1X8hOIcO/CZC0eOgRpT3IaoO/5we+qboeJrD/NnNFodkPvN8niCq/D2z/bGqXv+H7jXqqmN/eZwe+6xtOYj7TKOnM+TbCynVHHnt8v2FZ60Rr+tPkVsoNqocTPLNjtdBcqogScsuGXUXL8XaQmFp2VXy0f4FMIUVBbBU9Iqu4LkLQLnuAtaY247M4YPDrrdynVUgrVxTMXFUd1NqBwcZ9C7q7VGliCjpe29fSMxTJ0nAWYI/38nMMey1LbWc+SdClmW51YkFxZS+kpFxwjXDbe/LEskeZF5OmIaaQDEah5EkVx6h2na6Xv3ekPs6vZ5cZH1AMPBDxoTnynG2BES9b1DnRggMacybWmA6IjC+rmmp0Jn8dbpHW1/visPYSspgatMqyE8wso3GN+E6wTORcc9rZUH3Q3QCWFysVEp7rIBQWj4c868/gDja/yopAA3TfF7iPf7kfrKdF5diHEWF2XI2w2whvnMpA4Uy2y2h1r6CcVpElGURZqQHsaEZNs3WhJmACVk0yutIV4U+YuUEOoAG4wxfZ/dS8ssa1eHr/XJA9LJubarEDDZx4ife7dnQgh7JOqrlurgx+CKaZNKCHtGYuBb+3l1PF3cl1vHRE+K8hjtM1feURBnphNkWT0P0dLaWIA9TIZGMeg4KTVupB/dMbv+YbZWg3YHK92Q7iqfFnSAFvdbam05U9mHu2OvnU1LvX0gml5IsXRTWeNi1N+yZ0dh6uxnw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

page_cgroup_ino() can see a free page as a folio and then load its
memcg_data after prep_compound_page() made it a first tail page. There
memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
objcg pointer. Reading /proc/kpagecgroup as root then oopses.
print_page_owner_memcg() can oops the same way.

A PageTail() recheck after the load misses a folio that is freed
again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
instead, so the reader gets no memcg. Make _nr_pages an unsigned long
to keep the bit in bit 0 of memcg_data on 64-bit big endian.
page_owner tests the same bit to print "Slab cache page", so also
check PageSlab() there.

Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org/
Cc: stable@vger.kernel.org # 6.15+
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
---
 include/linux/memcontrol.h |  6 +++++-
 include/linux/mm.h         |  2 +-
 include/linux/mm_types.h   | 14 +++++++++++++-
 mm/huge_memory.c           |  2 +-
 mm/internal.h              |  2 +-
 mm/page_owner.c            |  6 ++++--
 6 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b3..2ac07098ab 100644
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
index abd427c136..7f03468a11 100644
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
index 4c576e24ce..026f8de2b7 100644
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
index 15acb509d3..2b19b56080 100644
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
index 8942e57744..df0a04e920 100644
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
index 4c040a06f3..d249c2fc4c 100644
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
base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
change-id: 20261208-kpagecgroup-alloc-e5db6b5c2f8c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>



