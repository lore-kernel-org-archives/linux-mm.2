Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE172606A333
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJr6hRIz
Received: by kanga.kvack.org (Postfix)
	id D3F906B05D1; Mon,  7 Dec 2026 10:11:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D16CD6B05D3; Mon,  7 Dec 2026 10:11:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C53416B05D5; Mon,  7 Dec 2026 10:11:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 98F0F6B05D1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:11:06 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0D15840A2C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:06 +0000 (UTC)
X-FDA: 85517524932.17.66D1CFB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5B946120014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NJr6hRIz;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656264;
	b=ITT+q6pb3eHvMQzcA8vn47192zMEbhMyEy43+OwAKrDVCrC51LCbHaSlTHP6PXMxtZxvbo
	NIqKJZy05RN/c2HOducv8qb150Un37ZJFfiAYcmz+V6wEAW4x2Vo+2IUTat4tHvVb39EnU
	Hmb1FNCdrn+WVsTSa5dfCqD8FNDr2Rw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656264;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iOau1VPyOak0SHT+CwLLRigX2pcyXCCL4TmTh1tIN4w=;
	b=oOIg7IDpGXSTofGGQlELgo+wMbmwiePy4rLARa9j5oObNp9XNzDUo+eTeFxI12iBDxnc4s
	WtczyODZUnayJ+OTzKoDiSnV765krj8Q/omFq4peMxVhKBXtoXbd16F5K+uqws4h3ll+PE
	KVibQ55i1e8n7XVJEliaYuU4F3ahVpI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NJr6hRIz;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ACC4E43562;
	Mon,  7 Dec 2026 15:11:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51A2F1F00936;
	Mon,  7 Dec 2026 15:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656263;
	bh=iOau1VPyOak0SHT+CwLLRigX2pcyXCCL4TmTh1tIN4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NJr6hRIzP5SNpq6U+w31LpA49ps/Yka5BlVx6xt+Yx2z/6yNMCVwB+NoOnCo8rSel
	 eIs6YzjH3n50NSn+Z9tduzlMQ3K9KH5CdOO9hkN5enZ+YHg7aqS+/FcoExZwhu9KHb
	 CjgF49hVgsdS7Sa/2p3I6B5eKomGPnDoltcy4KbzhFsCE28MrXSqyZwaqe52Rajezm
	 8Nt3Vx4vL/qv/M/EO7pNhDjAJn2Ob5LQTnDz6Qz5hO8U4I0NqyLYQg6YGmPI9bgEk2
	 l/cKNp0gDTKg35tlWx+GZGHb4A4avNz1fbCpmCrd0TzGHkeH8ZHcKJa3Acflq509hm
	 G3xgtHFsZzaIw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Aveline Noir <jm5905938@gmail.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Mon,  7 Dec 2026 07:10:45 -0800
Message-ID: <20261207151050.88453-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207151050.88453-1-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5B946120014
X-Rspam-User:
X-Stat-Signature: ikx5b4upsx3qdpt4gm8bfdk51bq3o41d
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796656264-891234
X-HE-Meta: U2FsdGVkX1+gk0IIOeoMB3tHPXN/bep5+LKyr8eopTLyoJOdMvX6hKJnM/tnzNHtMBKz1vDhqwMnuLnozYFnjhoSaWjcXA3Vz0PgHzv3JK1Q15+RBNivWxEKmUu3yWq6DqWdiM9/9yefZdc516NyuMLW7VsuDkFVciHUdRGZQAEJb/vX6CMQt52d3dUVYruLfYxfqk0j4z5BMNhnuegy/yNvWf4QXl5JplbGtIcuEz+srI1aTBoiiYBe6EM/jYT4Edhu3a+ZQno8280SS0Sq1hetor+h6kR/is+e/aG9qDdkBZ45F6CnOw0/S7mqFeIKcDHzJeqcfcJ3oKXM1dksor1DfDfI3qxoVojEF3nKP/Ktnvb7QiEMe0IprCOjmwJ2Iw6FFJGryiODVu2JJpfV9yXxZrnq5blqtYX8koT3twTPmEeIbsxXXu9T1xu5/IqvDG2BQ7Jj/oYFhffTyk3bAPiWa3mYyM6u6Tlb1+/JjICihyrWlrhtNf36QNcdXg6m4Hb7TkZQycRoTX5RjEB33sMI5ewwGRr6NEjCL/QBRkVx2u1epm5jvx81wZI5rMT/wNceB+Wkgn0EIkcL+WUI1KWGNwUDigbyTzkVRLu4JhGCdlX7ReC3RqHM1ZCklUwnLCQMHe5SiG4dezFQjYVx826Moeo16LUR0fJdaBH3qUKW8LKhaOM94RrS5kDJ9mnBLgV1IJMp1dfu9kmp4xdmWTxWZ5Rs0b57daghwnvM5YvbGTHKwebacteLb1Sye525h6cv30gliiA504N3OhC3zZ7bOKdgvYs8M7XSgwph2nlODkB6mgs9ZKO6A8nXsmQogW0qpCQ9smVsNdRGR2Z9Kq8Q2QxF7Yu7wAml+AGAUqfmtolCWGNb6G69+tUdqCbrFnxx/CsdOv9hqkGEygvD6ndpbOVtsbHzlfo+jZYRsk7Fx1KCfnTioY6YT+YxnGXFuL1OmOWtv/kGsHz0qVk
 /5n+c6dl
 rqyaGFh/lo5ETVWSTkZXozE8beBrGJAFRLHb8bTxIBUdhiQdlsNN+ROd00PiHMriHNfAJk6ulqh5O4oBVA0dtwaM3IyyZpRR2ZoWMJH79+Y3tq3jmqm6wLg7M7d9wOhliuhSeXvAV8ZhXwGUrrweTe8/h6zyCdlWnJkMOJgNWFxPzpU4doydprZ0Cq3eGgHGKYqJh0uPrTRZpTwacOfYAekwmmo89dbkWDaXe0NH69u+apYb4bG3vxMJx/zuc3VtPtPD9ovOKSqpUVi5ZFoJ1Ifu0yLVlhwT7uiqRFOFg/zRRpCTqjW1tBeGQybf6lFwM84Lc0pz8Rk5v8bBKhJPzT0DGmkyxoo/IP1wAEOJnwmnZFLlDG1dFgLyTPOag3Ba9W4++qTRUSckGNi++/Ahulr/M9TyDzq4skI7HnL7psUfQRTk0/oEasHd+H1NchX0niJq844gYEoAfFPstkexSmhqBIDjOP564WNKjUKv6fvH7Mlm7VA9ycOWaGDM+CAWGwGkC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kyuwon Cho <kyuwon.cho@skku.edu>

damon_pa_pageout() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can page out unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")
Cc: stable@vger.kernel.org
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 2cfdc356b415..ecf065dfddb9 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -245,7 +245,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	bool install_young_filter = true;
 	struct damos_filter *filter;
@@ -267,10 +268,12 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 	}
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -288,7 +291,9 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	if (install_young_filter)
-- 
2.47.3

