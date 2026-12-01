Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92EDD606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZvr4zhS
Received: by kanga.kvack.org (Postfix)
	id 9F19F6B069E; Tue,  1 Dec 2026 15:20:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D7066B069F; Tue,  1 Dec 2026 15:20:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8906D6B06A0; Tue,  1 Dec 2026 15:20:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E70CB6B069E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:20:05 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7146FA1056
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:20:05 +0000 (UTC)
X-FDA: 85496530770.06.7A037F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 23CED2000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:20:02 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MZvr4zhS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf03.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156403;
	b=SbjQj+NzGc8aKIaNrpQYIqQXwd1dkIeKrXs3Coe3HogFVRkSSNoDwnBtGpCm0rJxR5MXBH
	7z/mx6zkt6XBnk4HXRgbgUZHw+2nTLWGpwzDgu1VZCSD575e81DPibXZUnJEtChYEuOz5A
	kVeY1O9+y7k8kwNaGgiSyFCyjy6WhBM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156403;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BcC3WAxsSfVa7p8mHrd8MyvnkFuP05rfjwxmAWRTDm0=;
	b=aYSr/BPYp2Tnk08K/7BtQRgV/fl/qAvpjgMy5oNQStKNlXxB/rh4gJbZ6H4lga264Hf8Us
	KPzeGrh1Jsuk5xVoHyOw6Uaj7jLZ3xM9nLP+HrvNfAPUCd1+CE8j8cIrHogH3ZNygwrJS3
	x/c/YRbKNyF4fuw691C9jE48m9Loclc=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MZvr4zhS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf03.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C4F9410BB;
	Tue,  1 Dec 2026 20:20:02 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156402;
	b=Mx2qyM1fabubkpLhwEg7vC7YQuPGnlSgfpZbGkN+6hcYv9RJrL5HwdU7DCuCm3i6O/36
	 QKyNd0stBR7qMnJcCy6ZskvlEia0GQyRD9sCKjPqAzJQrx922JvF+dWtR6kymC076bEKQ
	 d4cMdIskg0ZBzM3YjEbDa52URGrtFLREiv823JpzpBxBnjx1aGZYf+CVoOPeLGpl8yPox
	 +hr2b7TfXYl48/4jMDmVSq7ogjgX6MlyUr1yN3bWdcXLRo+P2LttBnsWWA9iJ2wY0caJk
	 9UjI9VCQJv51M8E7Slf7SZNGXv3Yly83HtBndaO2rTydO7Cb3BQrJFLdt+6CYF1mHVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156402;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BcC3WAxsSfVa7p8mHrd8MyvnkFuP05rfjwxmAWRTDm0=;
	b=SFNrcZRskc5DUDt9qlk8gQhLirGQE+bKMw0aIRCgXYjXwoAtxOhx81A6JuJ509EfzI6d
	 s5Erz/Oh/+LqUAh9i6TvyLIycUrlj0jOWKEf5Icbj0TB83HQemTE4Uo6upltsKIbz8hQ4
	 ehdSXDRw4CdJ0CRUjytenv/lYgeX6+GzQaKHC7Wuh4RjfinMVSBVu5XlFx9h2dN69BX8a
	 BNG3FLpsl06Bom1Knflc2zNNI8GElNlt6jXKMgsgWP4eMEi/dAVxCGwfpuT0HCsXN3/H8
	 u5xwWImKkIATR4pDbRrXrzFw80x1YG0ywqkIc/VL2io1Hrq+mgAnpeVLKf/SnAjP4ag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFE651F0093B;
	Tue,  1 Dec 2026 20:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156402;
	bh=BcC3WAxsSfVa7p8mHrd8MyvnkFuP05rfjwxmAWRTDm0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MZvr4zhSV+PPiHVcxWmnXp6YSPzb/pAIv2BkZnsuH8oxv4F0ql82QUYwzBTva9WcT
	 Bkn2M7APa06Yp4HWUFWPRoRygjeCdB9CYpd+gwk0CiwwOjYXKOFs7h2RnEAD9aw8mp
	 02XAGDsUOTN0SZvBVeFaCuJCkbHlkrRNco/Mh6zdlf0rCAMP9VOHqYvkKM3UziCQbc
	 8FnqtCHUczWxYBHjE+R1dTx5GPAjWNbU4gl7mxFtc1RQK7FyZxiXrEzGtN4dbSH6TC
	 Y2ob0ODd/lSR7JpuGPz4FQ1fe1BJ5VWXrWN6lWBeSjK5sQDhp9qEwJB1uvZpmYJF0X
	 J3+5SIWQYtyVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41BF64F0DD;
	Tue,  1 Dec 2026 20:19:23 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:59 +0800
Subject: [PATCH v7 19/19] mm/mglru: make folio_inc_lru_refs lruvec lockless
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-19-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=8610;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=b/QvqZypvynVT0XN1J3fdQvKBNNLuXzq6IDd/Ink69c=;
 b=pq724xKNehOerr053JE2UxWYTiSdm12Z/ykWzj6MPdsvwObRKZfztYGuBU6REV7hIddUaKlRk
 gzbPQPb3FLSAKusYq2iC53k+77o9/QhmhJ6qQDW7e5nuiN61yWPIdwT
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: r9137h8oupjjjdc8mr78uott9745hc7c
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 23CED2000C
X-HE-Tag: 1796156402-650286
X-HE-Meta: U2FsdGVkX1+ZvNpeuiQAydl94lqCUp/P1ft9ddenCapzRySB1bkr+k5b913w/zn4KdD+Gv+tRnOdiABZOr6kireqw9XEw4sXlwMQ0XgyPNOa2TwP/0U1YzV4Hxp6rByS0Ni7KGKNm6ZF9cYGhQpbw7R0KhsoUZI66bY93q+9HftUWWn11ZWEPL6jtEoLZEKcQ9cYQVIHNAzpJmV2gQ5rDnXAbDXejHvV4RIa+RNGbJB3BwWwRBUIXMZ/bRkhsh7mfaeMsTWUYJ+yU7UrM0EkqHFUvvPV5Gcy10FeCKdyfa3G9uI6g9X7OsNpgaViysJxcFk16VXbFf0Cl+/Vp15SNZ+baG+pZevIKiqTH7PhdSBBmKjVGhBChcHxhxRB3POoTiGwtg4suPxGJf/uLCRqK7qY49pdql1cHAmRGdZtMymdZoEQa6lQhajQScYC7DKfRAaXjOVvGpiHVOzlrX5O71rCRU6TrTUSrBNAZOoHCuZL6n5eAw4q686Rj9wGwVz7R2Kww0fFByKDYHZ+y0o7UsOeRs7Pn+H740LmSqDxSXIFdTg2rNVNjZsMtTBomNUrrTnT8MEwEwEOOtYoEoOIRc176wLbSJuOjA/+J+pXbqoe2lMPlkos3mC61xMcUCWMqZKpKKzle3KI7f4wPlwGpKjbChDJlJBycqWDpCnTFwv/aWku0AJDkm0tzOBEtvErFMLBm6tHXWQrKpGRI+WZD7WjH32zZ60+PJHSxUcN0LZOxgbiAOaTuCs8WBL1MIqlCqf10YTQyQk1akodf3aYNPnhWXeQGH8yn4fdjjevwSZwWWEYItXczMvSyEVuXZrSy8jRniILSt10jof/okY24WTtVRyThqNqimNmvaomvpc5CFe3ajAATLKKk15VUGkSKn0su0pNZlSia5sYOrqgL7eOU0rc6sS3LlCjLSC2zdO0guihN+qcB4HcKlyrqZ6ChS/eeqor8IU6cbla9mb
 VOdpwH9c
 Wh7FIpmIelBBNc0duOUTmr59djOv2X8VlEQux83vhblDDXDSNMGgOcv8PMuwvGE4lEtoTideFNG9JCYcXi1TQVuj9O1rRF9LinH8+u9Y1EiCin5pZOkj5bmKvJCoeHFwdKnlcOCcM03DkD4OO81LlbX+XH57+wXdGSVciJss4oixMXkhz63iNDQ4qfzakOKBv58dhUlQAGgZDgVPNsRfE2allU6hsD1/RRXOglEGwMSMghkgQXSv5k+5V2wbHQzQHMPXAJbu3KV1Dz4HNYadqnr6E5MuuiS1jfgQ+MO1XOo3fPSW65ND1HMDXk5S3tlojUTREjR9fmEJibVRq/LnjLA09JfSsQftTVQ2TsM13UygVX1//MTSYZJWzoVeqTlAS1uSYGmIbjHo43kt2ysGKNoUrh3QNJEEAhIKE7VloY3z+eJD6Ta26N2APwwBYVjx7LItxKVbRjGXLl7a+EKfJrmr83EFnUAz8SIR3vDYWkwKVI7TazIz81nKXTCmE7+vG73ENjAJHsDlaOQ+owvA2GVg/n+R77hzJcBJxcj+8duGK3JfZvLX/wp0bTpkXFfOk/yA6Ud4ye8LmBcaEsRBRWQgLnXZ63FQnNHjoiq7M/lNxkPj4V+ug1Yw2DcGwicenO35tMjzNjsWVqv2Tb9+RW99ngVGhjMTxTaJyWlEtiGf9xmt7CJHROqgAovyg2z+lAshifuSlxmRgGiC4BzjPKYmXOlnxILsN6kafFLxUhBXy48jgjkvRnRFiYh/leY/gHCzGqa7lpnuClgxf/Zm8096PvaZEezkE6x3NjV7POiMZQxJx1WUf7Qu6dhJZdcu7AFhLRUllRtqvL5yZPWK9Ty6SPiTojpfOq4JXZTAaa3XNxqM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The lruvec spinlock in folio_inc_lru_refs was only taken to keep
concurrent aging from corrupting the size counters.  This is no
longer needed: the per-generation counters are atomic, and the
active/inactive ABI counters are updated per folio and linearized by
the CAS on the folio flags, so concurrent aging can no longer corrupt
them.  The same argument is what lets folio_reset_lru_refs() update
the counters without the lruvec lock.

Use folio_lruvec_live_get()/folio_lruvec_live_put() to hold the RCU
read lock around the lruvec lookup, drop the spinlock entirely, and
update the active/inactive counters with __update_lru_size_lockless(),
like folio_reset_lru_refs().

Without the lock, aging can advance max_seq while a promotion is in
flight.  Generations are indexed by seq % MAX_NR_GENS, so the folio
flags can return to the value read earlier and the cmpxchg succeeds
with a target gen computed from a stale max_seq.  Recheck max_seq after
a gen-changing cmpxchg: if it moved, account the committed update and
retry with LRU_REF_FORCE, which promotes the folio to the newest gen.
The retry may count the access twice, which is acceptable and avoids
folio_activate(), whose LRU lock causes latency jitter.  smp_rmb()
orders the flags read, including the one returned by a failed
cmpxchg(), before the max_seq read.

Also simplify the post-CAS accounting guards: gen is only assigned
non-negative values after the old_gen < 0 early exit, so gen != old_gen
implies gen >= 0, and lru_gen_update_size() needs no explicit guard.
The active/inactive ABI update keeps its gen >= 0 check because an
off-LRU folio has no lruvec to update.

Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 10 ++++----
 include/linux/mmzone.h    |  3 ++-
 mm/vmscan.c               | 62 +++++++++++++++++++++++++++++------------------
 3 files changed, 46 insertions(+), 29 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 13fc8dbe8531..622fd447ac7f 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -358,10 +358,9 @@ static inline bool lru_gen_is_old(struct lruvec *lruvec, int type, int gen)
 	       gen == lru_gen_from_seq(min_seq + 1);
 }
 
-static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *folio,
-				       int old_gen, int new_gen)
+static inline void lru_gen_update_size(struct lruvec *lruvec, int type,
+				       struct folio *folio, int old_gen, int new_gen)
 {
-	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
@@ -443,7 +442,7 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	/* use the refs from the atomic snapshot to avoid raced update */
 	refs = lru_get_refs_flags(flags);
 
-	lru_gen_update_size(lruvec, folio, -1, gen);
+	lru_gen_update_size(lruvec, type, folio, -1, gen);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, delta);
@@ -462,6 +461,7 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 	unsigned long flags = READ_ONCE(*folio_flags(folio, 0)), new_flags;
 	unsigned int refs;
 	int gen;
+	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
 	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
@@ -486,7 +486,7 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 			new_flags |= BIT(PG_active);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &flags, new_flags));
 
-	lru_gen_update_size(lruvec, folio, gen, -1);
+	lru_gen_update_size(lruvec, type, folio, gen, -1);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, -delta);
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 42afb5375c27..14c58bbd1606 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -540,9 +540,10 @@ enum lruvec_flags {
 #define LRU_TIER_MIN		0U
 #define LRU_TIER_MAX		(MAX_NR_TIERS - 1)
 
-/* Access source flags for folio_inc_lru_refs() */
+/* Flags for folio_inc_lru_refs() */
 #define LRU_REF_MAPPED		0x1U
 #define LRU_REF_EXEC		0x2U
+#define LRU_REF_FORCE		0x4U
 
 #define LRU_REFS_REFERENCED	0x1
 #define LRU_REFS_WORKINGSET	0x2
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3ad28b41ee94..ffccc5cc887f 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -876,37 +876,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 	long nr_pages = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen;
 	struct lruvec *lruvec = NULL;
+	bool aged = false;
 
+retry:
 	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
 		new_flags = old_flags;
 		old_gen = lru_get_gen_flags(old_flags);
 		old_refs = lru_get_refs_flags(old_flags);
-		file = folio_flags_is_file_lru(&old_flags);
 		refs = old_refs + 1;
 		gen = old_gen;
+		file = folio_flags_is_file_lru(&old_flags);
 		if (old_gen < 0)
 			goto out;
-		/*
-		 * Lock the lruvec if the folio is on-list. We are already
-		 * doing lazy promotion so in theory we don't need this,
-		 * but for now, concurrent aging would still corrupt the
-		 * size counters.  This is a temporary limitation and
-		 * will be lifted very soon, so the lock here is not a
-		 * performance concern.
-		 */
 		if (!lruvec) {
-			lruvec = lruvec_live_lock_irq(folio_lruvec(folio));
+			lruvec = folio_lruvec_live_get(folio);
 			lrugen = &lruvec->lrugen;
 		}
+		/*
+		 * Read the flags before max_seq, paired with the store of a
+		 * gen, which samples max_seq first.
+		 */
+		smp_rmb();
 		max_seq = READ_ONCE(lrugen->max_seq);
 		max_gen = lru_gen_from_seq(max_seq);
 		if (old_gen == max_gen)
 			goto out;
-
-		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
-			/* Promote second page table access or executable */
-			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
+		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC | LRU_REF_FORCE)) {
+			if (lru_refs_is_workingset(refs) ||
+			    flags & (LRU_REF_EXEC | LRU_REF_FORCE))
 				gen = max_gen;
 			/* First access only defers eviction of an old generation */
 			else if (lru_gen_is_old(lruvec, file, old_gen))
@@ -931,18 +929,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
-	if (gen != old_gen)
-		lru_gen_update_size(lruvec, folio, old_gen, gen);
-	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && old_gen >= 0) {
+	if (gen != old_gen) {
+		/*
+		 * Gen-index reuse can fool cmpxchg(). Retry locklessly, accepting
+		 * an extra reference to avoid folio_activate() latency.
+		 */
+		if (unlikely(READ_ONCE(lrugen->max_seq) != max_seq)) {
+			flags = LRU_REF_FORCE;
+			aged = true;
+		}
+		lru_gen_update_size(lruvec, file, folio, old_gen, gen);
+	}
+
+	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && gen >= 0) {
 		enum lru_list lru = file * LRU_INACTIVE_FILE;
+		enum zone_type zone = folio_zonenum(folio);
 
-		__update_lru_size(lruvec, lru + lru_refs_is_active(old_refs),
-				  folio_zonenum(folio), -nr_pages);
-		__update_lru_size(lruvec, lru + lru_refs_is_active(refs),
-				  folio_zonenum(folio), nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(old_refs),
+					   zone, -nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(refs),
+					   zone, nr_pages);
+	}
+	if (aged) {
+		aged = false;
+		goto retry;
 	}
 	if (lruvec)
-		lruvec_unlock_irq(lruvec);
+		folio_lruvec_live_put(lruvec);
 }
 
 /**
@@ -3592,12 +3607,13 @@ static int __folio_inc_gen(struct lruvec *lruvec, struct folio *folio,
 /* protect pages selected by the tier PID controller */
 static int folio_inc_gen(struct lruvec *lruvec, struct folio *folio, int old_gen)
 {
+	int type = folio_is_file_lru(folio);
 	int new_gen;
 	bool gen_increased;
 
 	new_gen = __folio_inc_gen(lruvec, folio, old_gen, &gen_increased);
 	if (gen_increased)
-		lru_gen_update_size(lruvec, folio, old_gen, new_gen);
+		lru_gen_update_size(lruvec, type, folio, old_gen, new_gen);
 
 	return new_gen;
 }

-- 
2.56.1



