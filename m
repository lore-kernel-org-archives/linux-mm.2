Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51B84606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0AoYcJA
Received: by kanga.kvack.org (Postfix)
	id CC7526B05D2; Thu,  3 Dec 2026 12:03:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9F796B05D3; Thu,  3 Dec 2026 12:03:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8DB96B05D4; Thu,  3 Dec 2026 12:03:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 899036B05D2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:46 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 06EC4C083D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:46 +0000 (UTC)
X-FDA: 85503293652.08.CD0CD7B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id D337240022
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:43 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K0AoYcJA;
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317424;
	b=hWl0tYpplv0A78PuFLusflTQ6ZMdUEp1GXa07t9qED20uJZYYfTi827uGIiOIEziCp9z9c
	bnb2mPp56aWghnmJOpyuoum7rDQCo1Qp3RGLBn/L3Z9QADLNZjD5ZyLnMB45gqrU9gPDo3
	ITBz9VUkiRr0Ox84eDviIL10cvHKlw8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317424;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=HvpJvvHSLw5oZ4UNz0xkI/wIPinRUvyeSXbohgQcWftS8LiRldePRRq/7Bj+GhQwMfaNfI
	ZJINSz8f7pnHUAymzWAx/ccgxgp0K5xuJW1g736oxZ9yqkiGgSpuVBEAxe/ga0oIeVuUvh
	bBW2j6t4O9NHcD3vQWb0EW6hQovhZQc=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K0AoYcJA;
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D886F413B0;
	Thu,  3 Dec 2026 17:03:42 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317422;
	b=g8lljsPAmtkUYaIsZ2i2PwH8MjGyfh8j5T26NKxjRTFWBx41YQgsv+6VPFbi4FkhGnE2
	 fkapyvetQSZGF16tHLm7qUdpCkTWe+33DKZvqH0NlMAMmLtZ398+ixDo2KmQP7REwrQFr
	 IxiwUXHN1gsJLAmzCqxWsV0L0JCSkvXhquJr8EXZkY/pjvULSn5/babH3rvvRzE7D+Agt
	 4eNsEE4jdxk/haqCWtV9x2eSrdGz9mI6cI84huINu2DuHolIsPQIWRPxEWxv0haADa/DQ
	 HqXUMKe5DZysy5jc/wTKR13Owv6oVGx9ej6uOIivtKqVsglxQpd2+2mYIQX8CholbIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317422;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=a+mFkK/t1AnzFAQmTMr5HGFm9eejjQM+BchSOCEsk7voSp/TLtfQLqm6eUae0mUTir5a
	 lvWx2EBDY2rTodo2bbAJfOZdfT/DrIF6wTM1uPUHtGbZ7gmdzn3xs7GD6IsdjxnOwmfA0
	 VQLuFjDWEUyi5ffm8f+I2D7XJQDa5Ssu7sB9FGSQJte7/Qf0x1pBxWpBV1c1k3tCcySBV
	 deLiXqtaNIDBaUnf2/D2eOGBh+W1Fq40Vq6BYuy+gKgWdQOFb2QgtZoYbOhiOPZZRlDbq
	 5hYHh6rC6W1UWfAF7ywlV9vKeLsQIoQbodUgJSwKgQRtZgwmkA2VgCbHP0yeyvnwo0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E18C1F00930;
	Thu,  3 Dec 2026 17:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317422;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K0AoYcJA9FB3YB+mAN6OyoMfQSsoe3ryRsikPAlE23zee7NXp755IBOZQCaTRiSak
	 rrRUsgLaQL2LJoUDcG+6T4QTZQpnanwwlYN7zBTDCT44v2cKl8DGk5/jFEknAJyhPO
	 i10RsweKQJaPG/NkZUAHi8HOyKkpx+UGUct0R5ON99LBqGC87SotA1av7H8aLNf76C
	 tLR1JUR1xb8jlwXZXFOvtR7L851dHHxk3hR3cW462LvPrhCp7OQ9B4INTEDdj0lhl+
	 cleStXHXIUDZ17WYLhwLIxkiYT88GeUorSvOuon2h8MGOs/5By4JVDEvp8//d+qJfj
	 brPt0jK7Chx2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E9CC4FA6B;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:44 +0800
Subject: [PATCH v8 13/19] mm/khugepaged: convert to LRU refs based
 operations for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-13-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=1413;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=cQAcnNasFU01mvUvCF9GvuMPL667mUAjek+BDTy8wbQ=;
 b=KW5fcrZMsjEH+zG5qByDnd6B97KlQRhP9Gg050g4Sk2RYJjDBl2BfLPlhSPI2r6oyngNa39+N
 hdxQd3HjDM8BScomuRQP/NUnTkTLGaSrGl0OrTm2rflG8CpCM6zxqW+
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: eej4jumyb4k1rbmuaqp5aqa7n4t9q3b3
X-Rspamd-Queue-Id: D337240022
X-Rspam-User:
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796317423-66421
X-HE-Meta: U2FsdGVkX18BU/BwJ/4yL0Ujj2VW77jqo3K1ia2DA92ZP9KUxy1KcjIsfcWK/GmK85+3HKTwH8GA7Lpf/KtS8bDq+AZYkoj3+K7yoF1t9SjERKg3n+b47nKUDtX1g9uP9cgSUDojN8nOQ2cisPZCs4KvhksOVGjRp0MMACpQYMfr7QNVDTLRBnJG7ORFrU/489rZsxR7/XfuJ0Xpcvf0F3l4SW8osQYQZjMaYPRgXEMx7w6yqN71NLERK1xgYsAwQnmuGjuklwuK7ijlgv3KR5Iweo5y3Mlr10qD7ku7q/WjNxpLxcivswZAP8Rb3ROhJlJIgke1fy3mcVX1dySEQ1EynAkwcytTRliHGhHL7C8zCPJKWtWK8YyKp+lWU/Fv5CuTn/MTkNquoD9Qa9qpRo1xYaDTq41wJiRAVKNXNI3v6RsU3srXHMB74I9S++NVHOIAiK5c4edOhTIfdcVmitBHsYnLTzbEconYkbh9blstzCz6I+C1RhIQHfpKX+X7yo8AOOYVhvjVk4ekVDDx6CrsGo64NzTBGl0b1s3uwtgcBJiu5qG2GNmkGvH0RqhtUz3NkUWFIZ7xvuJfwdMdKJSw/r3iuT70dW4ePxgGYvd9R2ET6upq1cw4bAJizIJKqaqTp+M0xDxLP3+Mx5it6lszjZJB4n425etEy+BI1yaxxhTZ8tC9KClPegPW973hTxwVm6xL+yzSDbMzR5Oes1NPVcusySmBdoGPMAietleaKgAswEDM/MPFWyx0riQWIRARdZyskaIFa0/9VcfEiSMQ7rTGW+1ecQG7IB29Di/J5MEqEFEKfZexz9BI+UshS1sz0jj9vcosh/q3OphyXLsOtzQ6nLlI7t/A5/mGlexLgbSrZt2/OyS3x5Ifl4RTW7Qr8Fg0gppK8+ntvkaOb5F5WfAJYipusJYg8oxVT3ZSbJXDgius/xfvJwJY++2KeON7vCVhZmlhegZMGQX
 0cXZ/TBG
 A0GHj/8GfwwDMJ3YCFJxBelmHEDB2e4oBy4WA+lpAK4NBUn01w65cAGIoEDgzYZbz9jAIHDX31bwtfHuPvI0N3GuVdAdQWvhxsC9qv6vQVyz/parTrtML62m3uXzMHyAoFtDJ5oN0FSJTHh128rF8Ky+5L0wYCjb0RwyZu2q27ZEv4ORELK8dxpqncE4Pk58b1cRTJO4F5H0bbVt+0MWoTsP0SBfPPDeyBrKuNacUxSUcYHHb/7yGicJl7A6pd1F+nCmVvT3wd133NPmMlhG5xF2Pth+9lf7p5USrzUAtUgStkzJ7RSgyx8IF5BCt9CI5LxAnmeBpGjwwHvI5WT+q4rdACEDD+DOk/fAvTGrzMApfcn1bP9YnH63w4w9CNzE728t36oV6ZvqJC+w0FUtPyUcbgLCfA0raJQ9UP6SIqUHiuil8RoSu2ipUT8Xh4wgYi80kSyjZr+mpzBegdtmq7rk0kbqOueID/WcX+zTkpHJVRjGBjSMeS/9EJLDQ3xO7udFJT7AEq/mMSMk7MMW1awRXfBb8Rr+m4OyYAn9YiypES9JhzERjkNA839snUJfjG+4hsI0oqqdF7YdYMTPO0g7fDZwU/DfOJJQYD6A0hRfBc4ENSEcgf9Wkeh2eLuuzQEmVkeLuO3DF5xjxnB7ptAK3/iUf89Y3QFTs0vwMrX9CUfDi4OSkJTKok9E887ud/XhQSyUvQ9sF4tvyimDQLNKR766+0OjFKLWRpDUi8wj8y14bUzgzQiPQQdGsLy9trG7abkzHNQjLFC570CkXkeKlIWTaCD/Ce9NXG67/b2X0cr572MiAKq/EA0d6THH/ZnXO8Bw1cZFFrs0hzFwZ2+GGxM0CRYJv1ehibStYeJSGqiwM9gWkisfsig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

For MGLRU, PG_referenced is only the lowest bit of the folio LRU refs
count, so folios with nonzero even refs no longer have the bit set.
folio_pte_referenced() testing the raw bit misses hot folios at
refs 2, 4 or 6, under-counting the referenced folios of a candidate range
and aborting otherwise good collapses with SCAN_LACK_REFERENCED_PAGE.

Test the refs count directly when MGLRU is enabled, mirroring the
smaps conversion with folio_test_lru_refs(), which also covers PG_young.
The classical LRU keeps the plain bit test.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/khugepaged.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index c27c967d3b66..9fdbf2f148e2 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -579,7 +579,7 @@ static bool folio_pte_referenced(struct folio *folio,
 		struct vm_area_struct *vma, unsigned long addr, pte_t pteval)
 {
 	/* The folio was referenced previously ... */
-	if (folio_test_young(folio) || folio_test_referenced(folio))
+	if (folio_test_lru_refs(folio))
 		return true;
 	/* ... or the PTE mapping was recently used */
 	return pte_young(pteval) || mmu_notifier_test_young(vma->vm_mm, addr);

-- 
2.56.1



