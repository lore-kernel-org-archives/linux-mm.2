Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8D9E606A68E
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 12:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=HpPg0+4O
Received: by kanga.kvack.org (Postfix)
	id 770F66B05C1; Wed, 30 Dec 2026 07:39:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D4136B05C3; Wed, 30 Dec 2026 07:39:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EA186B05C4; Wed, 30 Dec 2026 07:39:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3AFB36B05C1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:39:35 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 18F7D120BC6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:39:33 +0000 (UTC)
X-FDA: 85600605426.06.AA13587
Received: from out28-207.mail.aliyun.com (out28-207.mail.aliyun.com [115.124.28.207])
	by imf03.hostedemail.com (Postfix) with ESMTP id EBB8B20010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:39:30 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=HpPg0+4O;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.207 as permitted sender) smtp.mailfrom=ck@hitmux.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798634371;
	b=KpKaJcglTMoI+i/me+M69VHD8s2PtjWhwcHgpOFI6ebPqHFWYVsRVsICVqLpr35QQgoHXk
	aOTtMdYheDDFRwiD2ezedhWvNAscNpzILUOQjcOEiZBSO7vRigABDLN8L3r2EwW4SvvFPP
	914PLOosCcDtx+NBmVj2e0gfaiV+eNo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798634371;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PFbttPbrLeg2VMLbJmfmuqL3HkidwMJ9T5SiydKCC0A=;
	b=7w06/NXu4P0UqgiZKNHvfZXg3kPyadkBfIxEUEyjpx5KkW/74G7BYdkcAct6L6X5qW1iR+
	hZb5YC/QjfdnMYsJLNsSCl3E34EKFHJ3nIBrN49F5Fsyc4lLsGR0eM01DhMxjefP5fipkM
	DJGtTXd/LpSnDYTlx09giW4+O5sIw7E=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=HpPg0+4O;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.207 as permitted sender) smtp.mailfrom=ck@hitmux.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798634367; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PFbttPbrLeg2VMLbJmfmuqL3HkidwMJ9T5SiydKCC0A=;
	b=HpPg0+4O50lqX57YauxyVEnBVAZGavjWhGjLwNE26yJz7hGGa15Jq3GHoCImvxrkOi0b9RI5YPw1ob9sW6dx0U24U7W8UBwZk3rLJIBO7t+ftLabvIazEmaz0t5DKtK18k8VWk4KRhId4IN400HdmT5ng0M58eDHloKjM9YfB2WqSb8qTkCfv7J18qFz2cxvq5FBhZwLLmqdxpxfT9p3iRhpftk2ijsFMjk9NhVg6LucAb9pBnpmWjKGxIV542s6TZ5rsuUOS0FyM4ZHkqkrAhYsu7NU1TVnKLZUQgQ/4sPWk1otKKKwAI7lLTONeZOSEYBvB70oS/GWEdhiQthEsA==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1626525|-1;BR=01201311R101S46rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.207247-0.0683171-0.724436;FP=13680763783316834531|2|1|1|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=ck@hitmux.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kZgDoqt_1798634363;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kZgDoqt_1798634363 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 20:39:26 +0800
From: Cao Kai <ck@hitmux.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH 1/2] mm/compaction: skip no-op move_freelist_head() in fast_isolate_freepages()
Date: Wed, 30 Dec 2026 20:38:24 +0800
Message-ID: <20261230123826.288731-2-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230123826.288731-1-ck@hitmux.com>
References: <20261230123826.288731-1-ck@hitmux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mh8cn7h73q8e4dj6s6d7xisgqbmbswgt
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EBB8B20010
X-Rspamd-Server: rspam07
X-HE-Tag: 1798634370-184873
X-HE-Meta: U2FsdGVkX18XSll7MuQ3sk2MR8TNCxgfbCPftwzqR4RujSyqsjVf94XbHt8IBCXfIkN+FYKMLr5fLxlquWZHq21oqOstAozotXODiKh0ONG54e409Vlx54JnSzmT4QvxhrVcuNSVekjm0uuEYi8jyOs7fjPAYLPxuCTgyMWpdn9t4NwKZbUlJL4JKBjTSTU+RuLv2eQUUoHGMQZ+2Lclw9PPHsclz5s4oMUL1hbbjMKz2x9EJs8iY4p5nVqBSDu2giJIvj40HgK/+jXt5OufYh0p1NpdHkvYewmXT99hlvOFLFPNEK8XXFqAbBkskdHjVVZKPZpZBPGsByxQbJcdzPuVv5+cpVgZASyVJFke/N9NdjVnh3zF0EYGcwOtpHjZIAYja27Z8kLkgB0maLOsNzz4sTbYUhlsgljkPvcYSoEhIqOSEMyFPp4Wybg1dpVKUx4WNo8BLmq/HtIbbRozY0f4BbIlardrH6koIodIMIzNJIVfK2HaZrQbJWjRIuuEuj/ot3WVtKN5i9A5rVuSRRMo6/7BXIl0oNTXyZSRh4drMil6TMC/va7FROi0QR5OdBwrWlLBr3p+675mRSscnR/MQ05Z5sJFeTMntCUH9vigxcioRIWlmD6R7r6+lqFEMPGo6PgVXgOf09FodSxmRl/IMRMsjbkMyCSf0xzFC003r4fwcchz0J/076JPpajjfxc1MhxUTvgcMdWpzK8JOUfpsyyS0I7cfMP+QatJYMl4FsNhjwveEFhYYj9nR1M2FBzAi6bub23IB6+lQGLMrTjRl8EAgTZcGTrLWjae7+kpccTmEDhMWa9Elx9pE9tMD2Gs2YTLqiz6Qg0LNqGRIrpeariW/l85mpaNgMV2I+E4YPeWi/Y9nS6J7JbSJFcdBBwNmjHzv4wsPnrY23CcbVqNYUQ0LbRQ8aOEb5ooP400ZqZN+Pfxve7Ka2mLgdF1p1lxQPzBAUf7e8MSJV/
 vdRaWpzB
 F8+P+Uomm73v/41ZiEvpcyaQMt16aQUGr0VN2Bjof1bJpDQfAoTMIxBMOmQw0K7i43/WQgzOi1XGg0jB3bpXmiBgHMI10sW9hlIXrTfCF6Hjhql5ccEVFZQJO8ZiNgBbJJ7d+Up9C10W6/e4S4INDfSbGmRz7YBbqIHd1nrlze4mLfvlMury5WXH/XE1blNHXnA11TGCgfELhDYGRdlW+PjAI1l1YHmCCM141KZLtZOa40OTWUslamG/aRe5jN5vvIxXHa2qdnz9MTvFKq/Cnt66L9gKMpoyUU+qAAbZgTTOhhyP2MQo/deigBqxiTjRvcg5LMNNlK3H39DBdv+SR08jJP+Bocwi1hiiRXUyKWMCtMRyWROiYOykwWk5qF/mxjI7RkLtYQWRosTRsmwEihkEwbMXufyx0lFjznJ31HgfbmzymFTph6YawqLT7Aw1MyR7zBKb26UNAkqIMt3r9ibKOgIo61wVon0Gj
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

Guard move_freelist_head() with !list_entry_is_head(freepage, freelist,
buddy_list) to avoid these redundant pointer writes under zone->lock
and to prevent the transient false-empty window on the freelist head
visible to lockless free_area_empty() readers such as
__compact_finished() and __zone_watermark_ok_mt().

Under fragmented order-9 THP direct compaction in a 1 GB 4-vCPU KVM VM
on linux-next (next-20261221), instrumentation confirmed this non-empty
head-sentinel path triggers across all tested workloads (hits / locked
order scans, with total fast_isolate_freepages() calls):

  Deterministic direct compaction (720 MB frag, 5x 1T + 5x 4T):
    176 /  9,993 locked scans (1.8%, across  9,778 calls)
  Deterministic direct compaction (760 MB frag, 5x 1T + 5x 4T):
    1,883 / 45,347 locked scans (4.2%, across 43,199 calls)
  Concurrent THP + slab churn (5 runs):
    614 /  8,084 locked scans (7.6%, across  7,408 calls)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
 mm/compaction.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index b4031348a..42e490d36 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1651,7 +1651,8 @@ static void fast_isolate_freepages(struct compact_control *cc)
 		}
 
 		/* Reorder to so a future search skips recent pages */
-		move_freelist_head(freelist, freepage);
+		if (!list_entry_is_head(freepage, freelist, buddy_list))
+			move_freelist_head(freelist, freepage);
 
 		/* Isolate the page if available */
 		if (page) {
-- 
2.47.3


