Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9ADB8606A684
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 13:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=N7jlVmqB
Received: by kanga.kvack.org (Postfix)
	id B77126B05B7; Thu, 31 Dec 2026 08:18:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B283B6B05B8; Thu, 31 Dec 2026 08:18:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EF926B05B9; Thu, 31 Dec 2026 08:18:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 852046B05B7
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:18:24 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F10654023C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:18:23 +0000 (UTC)
X-FDA: 85604332086.07.572C852
Received: from out28-41.mail.aliyun.com (out28-41.mail.aliyun.com [115.124.28.41])
	by imf10.hostedemail.com (Postfix) with ESMTP id 45FB2C0009
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:18:20 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=N7jlVmqB;
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.41 as permitted sender) smtp.mailfrom=ck@hitmux.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798723102;
	b=21jA5PDV8/rv5uuyl0TSQLGcUr/MxXXfqohgcbBAodq88ZBwq3QIkB2w+EkH5sTbgcPkSA
	luJOZBVJ81QHt1NNvHgHxS6brH9Li1yDUSm1TN4DjB4/CttLyo0p0BY2uzeWMlRqvSzkOP
	biToprISorr/kp5KHnQhPYGXyrNf8Us=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798723102;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZP0sVCq+g6x4sLtxk6rAprPLjUxoW99A+G1pFdS989A=;
	b=UTymT6aMGuiVgpOoUNY2fcZF8kPmqlEQ/v94iw/xXDwVBxxlY24cNh1SAGOLaSWZ3ned/P
	5YoORaIqEJqxEKbi2Bg7ysMKgIRoAlBA4Zn7IdvBrcwIX0i24IsRvGjvkDyUGc+1VCEntN
	ajUyF4VYNInAxHpDGQVjnhCfQZr49Ps=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=N7jlVmqB;
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.41 as permitted sender) smtp.mailfrom=ck@hitmux.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798723097; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ZP0sVCq+g6x4sLtxk6rAprPLjUxoW99A+G1pFdS989A=;
	b=N7jlVmqBXO+4GTDuDadPwb3z4Xeh1Q9KA9SUjJbbJ+OnQujJVSwjRIS9PUBYuIPoPvj+okwTFuwEVQQhory/I6iIJOSJP0aHlXCdzohvjDVPiWF3wLhza6yM0tlxcz4+luzzeHPPAh3AtO476prUd90qQXAyxTzIx82+zb2/ZmSYEwLbX+DJNIS0ZPNph6+8B1fHiV+k5QMHErCuW0UD6O52DSTAXNOX/UjNZNA06M+U4plwIB0Mu8KUQGO4wL5SO9+3UhHnyz+TFfbB9hPzmWtwf9ySWef98S4wE4tQFC7gfalCcN91i6smRWFZCW2fdjjzfikMmmu+ZKNWf2JFGw==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1278297|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0860147-0.00560132-0.908384;FP=13680202191651481830|1|1|1|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=ck@hitmux.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kaRzqIG_1798723092;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaRzqIG_1798723092 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 21:18:17 +0800
From: Cao Kai <ck@hitmux.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Dev Jain <dev.jain@arm.com>,
	Hui Zhu <hui.zhu@linux.dev>,
	Hui Zhu <zhuhui@kylinos.cn>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH v2 1/2] mm/compaction: skip no-op list reorder in move_freelist_head()
Date: Thu, 31 Dec 2026 21:18:01 +0800
Message-ID: <20261231131803.567383-2-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231131803.567383-1-ck@hitmux.com>
References: <20261231131803.567383-1-ck@hitmux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 45FB2C0009
X-Stat-Signature: 6fbjamfot3pdx11qkebpqi3dskfp9b8c
X-Rspam-User:
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798723100-397042
X-HE-Meta: U2FsdGVkX19ulDelBkoY2mxDqTKg2TKIT6BESZ3DFpkqch2YXax9bIFcw483iYNNvvL7Am2MKW2nBddNJUE/+5APuh4xlNQ/9zzNzXhKwF3YCW9BKQN29Z3yva+T7hhmZO0zvDrlpd8e7WzQGG6CPTMFp4z7ZowBV++/r9GMi+w02k+4W6lYW/GJgSjeeUHR2qZG2mc6cIZUmLircXUJK9rFecyJ1Os/Mo2D4UCGRehBibIknHTEd2sokfEyguzni8ZFv+wvH6pW05TTgrvGCGoRbKmb00yVK3tbsGr0Z3l14zproyMxcT6GKUJ+mGZjdUh4oQqgd3m54y6WRDFnIVTQi3T18d0epvl3MqNUFIK9Fig+kolyk2VbC2kADcQj40heL5BES/zA5Msb1fxy9fI8VnXDi4R+gctEe60euZqRI5Qo0WYJb2iEKles3WzoRNeCFDK4G9IwY8sxp5Dn7/lzKNykb9OTOickjLxseUWuKg87AC+VJdD6mGC9sxOK4VUACRWZw9Btpz5BYHcZWEtMR0/y/4HLSvlWeBeZA/c2/b9S+GAVj6NTSSPjM1GZIhycl2YlexgDQEWUD49QFrBzt340ZJsTYvHttV00g+DWzCgWwe1JiKZ7a0M98EhbBsYv1Gk+GJsSVrIa0F4mSlZMAGsXGo0eLE5dnE02309RzX/2EIn0Y89vpevgYeKEG4PbyLThpqVjfwWzBkHgmh/ovIjUlF2JnEneZQBDKFeGyJhNYvnf4L3aYTj0PEoz/S50GQbx9UylNamS04l5Nl/fI5yTXz/9DRLbjj5uicECekwhTSmdHgy6PmppD5pMsTgkL+f5coqJijF0ds6Kk1JLlUSIQ+sVYcmoupZC7WNRb9FcKsbO5XGyc16QGKvcftcQzG33vWg1K/1DYKG0pbcHEVSE64P88yUb+WIa1q6KAcLRbCdt+xG7Gw+9pphSATUbQu4PZ/8tupZlv/T
 PLd4+9X2
 +/8yxMkLcHjOFsUnDt4A25rag0EQ/LhulMSnfQZDd9auOOcbKpfsSGajDNlnYjBNPOsOBf5KWS0BhjmO8TFevqFipcWSumYKDd6GXFizjSp7ZvD5nPuUiXLgA8W75QTQlxXvakqaehPxgrt4IvlkG0OLCM39DeviajO+AgzM1KpRtMjiCsZyC0BxwgAFgfFn3YVYGt/BI52MrTFZhOemQJNf/RKQ+IHZN0rYUW1ow3Y+33tTbgrbWqFi6asBr+bG1dqO5KtNDoZDs+BrDxNgcvDcrvzFqbwpPO0bPNOEU0oyk6TbAe6On00EJSQBuKYY5DlNQeWT/B+tMf0YUDZQC5egABL0gUDOa2zCOoF3RWuJ9uGW3jnlIbEXJjMJle0WoDsU8K8AuMP1JT0oDc7CDpX6TXa3ibdhEAwzqVqQvyMwdNhs8UHadTJky+0+9hGLdlH0NORpYhKOd3FGQY71XNJBWWgsY6mxmkpLd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In fast_isolate_freepages(), when the reverse scan over the
MIGRATE_MOVABLE freelist exhausts the list without breaking and no
fallback high_pfn candidate was found, freepage points to the list head
sentinel. Passing that sentinel to move_freelist_head() on a non-empty
freelist fails the list_is_first() check, so list_cut_before() cuts the
entire freelist into a local sublist (transiently leaving
freelist->next == freelist) and list_splice_tail() immediately restores
the exact same order.

Check !list_entry_is_head(freepage, freelist, buddy_list) inside
move_freelist_head() before calling list_is_first() and reordering the
list. This avoids redundant pointer writes under zone->lock and closes
the transient false-empty window on the freelist head visible to
lockless free_area_empty() readers such as __compact_finished() and
__zone_watermark_ok_mt().

Instrumented on linux-next (next-20261221) under fragmented order-9 THP
direct compaction (2500 MiB of MADV_NOHUGEPAGE anonymous memory with
alternating 4 KiB MADV_DONTNEED holes to drain high-order
MIGRATE_MOVABLE blocks, plus pre-seeded tmpfs/pipe allocations to
populate non-movable/reclaimable freelists) in a 16-vCPU 3 GiB KVM VM
(5 runs per workload), the non-empty head-sentinel path triggered as
follows (avoided no-op reorders / locked order scans in
fast_isolate_freepages()):

  12 THP threads (64 MiB each) + 4 slab/pipe churn threads:
    4,054 / 51,342 locked scans (7.9%, across 43,866 calls)
  16 THP threads (48 MiB each, no background churn):
    6,464 / 41,900 locked scans (15.4%, across 32,468 calls)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
Changes since v1:
- Move !list_entry_is_head() check into move_freelist_head() itself per
  Dev Jain's review. Audited all callers: move_freelist_head() is static
  with a single caller (fast_isolate_freepages()); move_freelist_tail()
  is only called from inside list_for_each_entry() in
  fast_find_migrateblock(), where freepage cannot be the list head.
- Replace shorthand benchmark labels with self-contained 16-vCPU
  workload descriptions and explicit ratio definitions.

 mm/compaction.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index b4031348a..6cfc3e063 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1482,7 +1482,8 @@ move_freelist_head(struct list_head *freelist, struct page *freepage)
 {
 	LIST_HEAD(sublist);
 
-	if (!list_is_first(&freepage->buddy_list, freelist)) {
+	if (!list_entry_is_head(freepage, freelist, buddy_list) &&
+	    !list_is_first(&freepage->buddy_list, freelist)) {
 		list_cut_before(&sublist, freelist, &freepage->buddy_list);
 		list_splice_tail(&sublist, freelist);
 	}
-- 
2.47.3


