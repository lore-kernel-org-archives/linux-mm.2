Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6F24606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Rr7Sn9gd
Received: by kanga.kvack.org (Postfix)
	id 279DB6B05B9; Tue,  1 Dec 2026 04:59:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24FF96B05BA; Tue,  1 Dec 2026 04:59:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13F4F6B05BB; Tue,  1 Dec 2026 04:59:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E6D1B6B05B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:58:59 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 80E3CA0E16
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:59 +0000 (UTC)
X-FDA: 85494965598.12.674A3F3
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	by imf03.hostedemail.com (Postfix) with ESMTP id 478CD2000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Rr7Sn9gd;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf03.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119137;
	b=McG8o/roj4ZKUS/7rmI8vq2JNtAbG5qmmOL/lcmj1JWGLcMsw94HZbTgZlpHFigL+FlmGR
	Iu+upu9TorvD4586hp4rr3Z4A+AA/8g8vBBRJ48zJ1JRBkRrbFM9fgTcp267Ma45YIUyfy
	6d27Z80gW+H5f7OFpzfFeVsyI6YDnZM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=af0F+woffAYgODZG0JJhL4ZREsFWQ9mcHs6q7p1bNqM=;
	b=pCD6IXE9TvwXTWaWKNqaSsr7fw8HlzmwyS2V/+2gCL0Gkm9VcRD++Q+K6hD6VnGYGgi4UQ
	d+Xl/0ZWfy5I1ky16wXqMy1Q3WN6NV3MBd7iCWdWQDjMiGKq5o88IS/4C4C3gChhK6ea5+
	WH74FI2YCfzSU5YdlaOQrNwcXcCmxAs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Rr7Sn9gd;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf03.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f03eeda984so62681645ad.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796119136; x=1796723936; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=af0F+woffAYgODZG0JJhL4ZREsFWQ9mcHs6q7p1bNqM=;
        b=Rr7Sn9gdvBOnD7oohp/OvWhy7AVef8efmCfR7U8Jte31Bz9HC6sJv2SSxD+2Q3Ep0+
         ykZVGhUskNzjJefaW2smSYSup6+kdnqbGQ/GEjO0sTW/zIbsXEvPqTjL7VMyvzGagYGl
         jdwGwxwwwaCUtF2KdSBe84nn7MTKrI8fAoSauelkS/VNmtFCOy6OE9FVlyYdvSdUw+3f
         MYAQfUhTJMl7eDH5wKZVny1AAyTIGpJfIX/EdIRa0wU45nRS1FnT/92n9oIHyyyEH1NR
         84fBl0NYo+Mjd7DZhixieUgwqthIzhsSyQpswIv97mZe+ho5vCzZ/FbdCyzH/q/xgWLP
         ZItg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119136; x=1796723936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=af0F+woffAYgODZG0JJhL4ZREsFWQ9mcHs6q7p1bNqM=;
        b=REtmnqx9FrV+4MyPKRef82kVQD/u4bqXw0X6KivcyqYw8UlamjnDwxyoyT7E2qgUAB
         AgZkQgWixLZ3X2z+DgqO1MbNCxuKdNXztRIF8E/cG3jzoidRxsT4emRUoscI5AHXmUrf
         wEWig/FqTpcKZ82LDijOEnzADy2LFrZ1+GfXPnK/vJHomHhpGC2RWj5Sj+p1S/Vn4iWW
         VdgFtfWQxMxcay6Dg6Hg7kluLRc5TWRpg+M0gcWhiPZj9bexdtTgsKgHEIrV4Azs92z3
         dEsSRj9tUvqqwGOMArLUKpSs+SZ6Ar1Zhrdp4+Xk4HR0C9f+Tni1NW+Jl3I13R6dpVtY
         tiZg==
X-Forwarded-Encrypted: i=1; AL+hErF0Hj5J2r5q609GSO42oxSHxDof691POWn5NBxLVTdz1LFzoKRU8Ep3rFA4mKq8GdzixB0U1kCJGg==@kvack.org
X-Gm-Message-State: APuU4Z+j+NeYZSOdTjQm/ecJ7NJa+gkcc2nmRnjf4MDIesCCn2qJ8Pr7
	eX7zPtHei311ZgQLYeRjLTiOOkOpf/kJMnsqAmH8N2zJvmt7OYYPc5vy13mIDxM11m8=
X-Gm-Gg: AZFdTZeWXLuTe2OVOZzlEEVIQ2nS0FrsGjpSmLXyaPb30Ho+ec44o3mR0SxO0tz3/D7
	gsCLh6TuV09i1ciR16jzFpjm9OV2C0XjabUSeHEfBNs4QHFvlS9xWMk6C4eE00tYXsxjJz7yfdB
	3sqkCUhBF3LLj6k1enwvvsj2iE3oredKIYlNZC/CXX2wMGWo6UQPENoCMNJz+Q+f/r4z1bzALOE
	CXKtgt2ZMPf1eJXOq+y/9Tkd83ougdXA5ZUisjz1gUfYLOjuFn8J9EEv3yiFTxOl4DxFojlLRx3
	UvU7mSUXlHVCBrpp4utuqp8I6ugnqQcD3bBYtIfZSYteYdo4FXKDOLC5yGW1j75Vq4HAIhYANAC
	XqEcZHMajfGoU8p5zJz+++JulqbjkeAjtniGxwqLd09u6QWgDxeDpgV/8zto1j0nVkV1uZ+r0Mf
	x6fJd8RgLilWRz2F35b6kl4V2vmehHpBzsfMBE8QSJqoYL6EcdqKRMCSgLAlsTHe+hcC8s4KGbM
	PSRzmFRRm2puVOURkHXee5mtJ7jnzZwi8OXAyVORWjSy8HjzKtmUItEuT8q3Z+UcN96/d/LuH4h
	ZwvIeY8DfmYrgq+2AlNyikT5cJYkEJiJeV/z9HNMaz1BuSgwxw==
X-Received: by 2002:a17:903:2c50:b0:2ef:e20f:3edf with SMTP id d9443c01a7336-2f03f17d2b4mr366753355ad.13.1796119135796;
        Tue, 01 Dec 2026 01:58:55 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm181481135ad.58.2026.12.01.01.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:58:55 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 2/6] mm/hugetlb_vmemmap: fold vmemmap_should_optimize() into its callers
Date: Tue,  1 Dec 2026 17:58:36 +0800
Message-ID: <20261201095840.3034368-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201095840.3034368-1-songmuchun@bytedance.com>
References: <20261201095840.3034368-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 478CD2000A
X-Stat-Signature: 9i3joz4id5x319tm4xr45ct6jhd9t99e
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796119137-580755
X-HE-Meta: U2FsdGVkX18+uYYX1vGhu6RotlnMjbUXHC+RHq0LzHvL2UZ5Nqjlz4UoicKMm0YsSFNvBX+8e0z6TcpXxJzYhZ3okL4Iu8Kle6tvZhvf9QxsCtvhvkAG7PYwXMybR10sBWNn076/bOrnKTJ4m1VUMx2nNxGdR7noFfJ8CPpsVvA/hPfAeuTuYcVRTmt1tfUYiGT5tBfteZC2i3Mi6gvrsiZvGgfwZde6B/ITGzaE+bpOHNClDsJOXZEyjY9nkiVzS8dlOUROayIHQo5BUzIuGJ+od8UEdfCjajRTYQXlLiL5uc2XjzTkRKZXhZ0gxMx4MmJ6I6uoz7qEBz5XYaARILbjEaVUDdheTXRMV11Fe36r2Udh4iV4IqIFSuQ2oU1i8eb7d8TkPI5vQvWMfZx32oN4tiuRtsvaNeUZlFJkXOQHduza4XRxoSXjlFwdz7eKypmqf9P8uVW2Hox2fhxTcUcZdC3WKspvxB8oXmNRatx0TAtOy/Ro+d1Wo7xhSl/X6YojLbb6rUHq7q3VN6gLhtyRutqBiJxsHlTDkgdeD9IoZhhcNSl431cP7h8jYrxF97ay4JWnLQ1QFI9mbjjoya3RP3mupBZOTYTGkBcD4hSe6N1CCfXcK3Uq9xYDubrNmIb8sw6HJRCeJ8+EfyYtYqVz2RswxvPBrw5rxAr69XQoHSnb6qzuIepZm0QvnPYu5i/Mcf5DJyLlbkZ2trfdrzE4PIeDcX3znwsbQ29kfsJsMuQWD+M4kr+mDyIiHYZeeKdbVHYr90ERCc/NZL3qxc1p/HIGTVbkfv2VQ9YDwaHrqQhtpXe+ewfUtv9Z4lmvH/gzXSjhiFfphdz/iHTPmfqPxVajGgmKkg1bMt9DpwKRvOQXW8d7xo8Y9aPMZiV+ypzJVH2TAgL1hOA8OZf2jG1+SOARHmiy3Ze2HrUT4Rdz7G4GRKlggiPEENIoP5sX94+/JWX7KttZyFgGd1E
 WunJfxg+
 mlIDEXfM55KWtcaYpMThLuAqVlgHLg3/ETP2C/o+N+4t4QFVv9gvh7Z06i57Bx06V8H3OeeAH5tjd+2BEzTyCZURKdLyulA+hrLdL+75RQsc6rQDHshovp3Dvj8kMXOTB8o3ygCokar1vMxZZpdlu4V1UNOX+XpWqJmzStkkgFPWe6p8mHyM3Yva9T7Iet37kB5OAi0vpc2myI2Xx5volnYn7f2jxZP4xXCXcDJi1Y3pVZZBLuMuUKs6y9ZX1wgopO8Uvs6SbJ9ltEe6iGQCJvNEsEHYZmUcPM5q/mhwZMgRLKsSb1cnBnJUtpZhBjOQsGSc12yHHRMgSkNLh/TfheuCIFYdlD3S1+8DK0v8HY9KzN6WGscPL1+mZE1H+TKBU7YXbKkv+tqGw/t2oHFgUkb/0yt+5sUHLrEpDO2IDpw/JNnITALWadlvGqzi0PewyaM3i9t21IftzHmZOrv/IeUAX1CwmjrS3EoAtBTqf/WZ0nYUdfZRhr3vKMiKMNUb2EF2YTzd4W4Vun3MUwxcJknq8CwR1kqQRJ10zTmx2tvWr7xQAyiLOJh1tKw4aKWY9p3Qn46FLOTOPr6A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmemmap_should_optimize_folio() combines the global HVO policy,
per-hstate eligibility, and the already-optimized state. The latter two
do not need to gate the normal flow: generic folio and section helpers
check order eligibility, while optimization entry points only receive
freshly initialized folios. Thus, only the global enable policy must be
checked at every entry point.

Fold the global enable check into each caller. Retain the per-hstate
check in hugetlb_vmemmap_optimize_folios() only as an optimization, so
an ineligible hstate is rejected before iterating the entire folio
list. The batch path now reads the enable policy only once at entry
instead of once per folio in both passes.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Mention that the batch path reads the enable policy once at entry
  (suggested by Lance Yang)
- Collect Reviewed-by from Lance Yang
---
 mm/hugetlb_vmemmap.c | 38 ++++++++++----------------------------
 1 file changed, 10 insertions(+), 28 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 09b9fd83c198..71aa340cce55 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -488,21 +488,6 @@ long hugetlb_vmemmap_restore_folios(const struct hstate *h,
 	return ret;
 }
 
-/* Return true iff a HugeTLB whose vmemmap should and can be optimized. */
-static bool vmemmap_should_optimize_folio(const struct hstate *h, struct folio *folio)
-{
-	if (folio_test_hugetlb_vmemmap_optimized(folio))
-		return false;
-
-	if (!READ_ONCE(vmemmap_optimize_enabled))
-		return false;
-
-	if (!hugetlb_vmemmap_optimizable(h))
-		return false;
-
-	return true;
-}
-
 static int __hugetlb_vmemmap_optimize_folio(const struct hstate *h,
 					    struct folio *folio,
 					    struct list_head *vmemmap_pages,
@@ -512,9 +497,6 @@ static int __hugetlb_vmemmap_optimize_folio(const struct hstate *h,
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
 
-	if (!vmemmap_should_optimize_folio(h, folio))
-		return 0;
-
 	/*
 	 * Very Subtle
 	 * If VMEMMAP_DEFER_TLB_FLUSH is set, TLB flushing is not performed
@@ -548,32 +530,32 @@ void hugetlb_vmemmap_optimize_folio(const struct hstate *h, struct folio *folio)
 {
 	LIST_HEAD(vmemmap_pages);
 
+	if (!READ_ONCE(vmemmap_optimize_enabled))
+		return;
+
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	__hugetlb_vmemmap_optimize_folio(h, folio, &vmemmap_pages, 0);
 	free_vmemmap_page_list(&vmemmap_pages);
 }
 
-static int hugetlb_vmemmap_pteify_folio(const struct hstate *h, struct folio *folio,
-		unsigned long flags)
-{
-	if (!vmemmap_should_optimize_folio(h, folio))
-		return 0;
-
-	return vmemmap_pteify_folio(folio, flags);
-}
-
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
 {
 	struct folio *folio;
 	LIST_HEAD(vmemmap_pages);
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
+	if (!READ_ONCE(vmemmap_optimize_enabled))
+		return;
+
+	if (!hugetlb_vmemmap_optimizable(h))
+		return;
+
 	if (list_empty(folio_list))
 		return;
 
 	down_write(&vmemmap_remap_rwsem);
 	list_for_each_entry(folio, folio_list, lru) {
-		int ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
+		int ret = vmemmap_pteify_folio(folio, flags);
 
 		/*
 		 * Splitting the PMD requires allocating a page, thus let's fail
-- 
2.54.0


