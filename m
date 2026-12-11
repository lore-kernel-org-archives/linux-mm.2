Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CD58606A68A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3n+iEtR
Received: by kanga.kvack.org (Postfix)
	id 66AB46B0635; Fri, 11 Dec 2026 02:06:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A6156B0637; Fri, 11 Dec 2026 02:06:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 447196B0638; Fri, 11 Dec 2026 02:06:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 16B736B0635
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:26 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A451716082F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:25 +0000 (UTC)
X-FDA: 85530818730.26.39CBFEC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 739A7140002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:23 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j3n+iEtR;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972783;
	b=F1RwvH9JXuARXvpXf1sPWwcJlHfihrAsGlZLcoaMAjR/beYlrJG9XS7wX749ba+a42C+V5
	taesQhIM+KtKWglYIQVc4oBkD9PMAhnRU+0C7Ek2l8fkhgof3RMJdepueVUtbkJAIUO/go
	/AbVlPx4Gd0ZXlG/U99quebgbiRhcfM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972783;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fml8V+o/Ai8KXxsJJngrDOWx6KIWpz6y4NAFcNyP/gk=;
	b=UVyh57TZztRaPx1tpgLmSMvqL/9LIbVpMVajnMQimudjbHera8mkRI53OLcW+PBu/T9uKy
	I58j5MP2tlmXZYEkvR5MClDUcyAfG3UFW5OE+1KVB1U7xuNPpwCt+y3PvBGy6XcdvbxCCX
	dU4JVqdmYm3lz8RVyItI/mq6Y7Jrbao=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j3n+iEtR;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A93CC4030B;
	Fri, 11 Dec 2026 07:06:14 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972774;
	b=LgwHGR/FLHvxFeP2K2wI1bkLQburm8yQ+vY9ZmALa1V/AnGMsSulwc/dGZA7Zg8rq3B0
	 n+Jz9q8z33HpGqOX4KbZ2E1AyUl9sMmQtSVHXtRYfCnZFF+vr+3DgdKA5x7bDnLGCpGhh
	 Z59IuvsqzKU7aJaBKSTgqKBeBS8mOBsBFBrfrS0aOVtNdp/ZtKiko8VwYbBVrdRHvGAxT
	 sUD/2wdEnq76GJh69DeRY9RL7DouaffkMywCe6qR17J0wffdv2LuU1kUt4HwJIwtKFwYS
	 iz3KCIxl0Xjic+daFgLvbS6D0PM+3uu/p1qv3MYVFTNQS6f5Wg/7ErASzsHBSi7QQYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Fml8V+o/Ai8KXxsJJngrDOWx6KIWpz6y4NAFcNyP/gk=;
	b=qYU2B/4aDKn0mFgLcLvuD/DcoIiO9R6n/JJ3BnL5nYgaf+D4NOJOCOMlV91z80um69KY
	 OR1u8IFQFKMs+eCoZwXhRYDVK2FNlL94lh/VdnnUYMEMGM1E4/l/v9BEAzf4s2erdngb/
	 2+SITYpK/bLMtQRvs+MTOvyGdv61wMPYq19ADr/lvtrXvmtNliBbY7zXyIDrIIFHn5bcK
	 iu1r0Qalv6qLRftmfMYeWpqtRXptvKuAGUrJnZ9CGthU216asN2O5prUmtjF0dOyVe0DN
	 DU9Ehx3NhS8sgZuGi6WLylnGIgqxCV8AMnTQ5KPj5rCP1rT/jXKnRDoBhdIX5stt3Qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 86A931F00A24;
	Fri, 11 Dec 2026 07:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972774;
	bh=Fml8V+o/Ai8KXxsJJngrDOWx6KIWpz6y4NAFcNyP/gk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j3n+iEtRQWbw3uk5IOjLdG+1onl6NiCQeZ7YPbAOSiQwUKMwSzDAfjy0iCKNfAg8c
	 iaqf6XHPAxLwwR9EubEtXkFudzoZBTqwR1bB0SU6TxYavZ4wr/+9lnejofRTZ01bmC
	 rhvQR92HtSDxJhF2tLOxKB9uNu2HzdYglvjwrqMrPMXXTwh9OFnTD31gdmvBZ+Xswb
	 6PDiVKlLuI+sY2+arhAiGrw7uivyamqGwQUtNfvFh753cttXfH6mG72qXst2yGcq+n
	 VTZrnSAtwZ9VanWhMOjT3R7LchECLWgtL7r+TxuFaxArw1UZB3k9k1hhu056cGov32
	 39nAAR8SMe/MA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1DC6E5267D;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:29 -0500
Subject: [PATCH v7 43/65] mm: fail private placement on exhaustion instead
 of OOM killing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-43-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=4477;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=F0/B3EEdrnaJJVuqxfqZUnDifFWWead7crUTJFXpsIk=;
 b=1ZhAa/g3FSIhf84aGhVNipkQ4EhSVRahcKxNLkJn9TeFmo/7zeMgEVW/Xa7fPwD5scnc6NLzy
 0awwOR8NjYnAx00UdOJU9gNPtLewtnE2+EPMgnEmf2UX3bxOXf+C4lO
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 739A7140002
X-Stat-Signature: hnoiuthipw1kdw7f7exdruomfmn4tzxw
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796972783-447934
X-HE-Meta: U2FsdGVkX19EKZ8bMwAYVbtToBA+R3EuN5ggtGWmiOjgc0yfESdgFn4Viy0iCCMlwAu4gvVd1kV9W/nImMXL1QFn2GS2VmciJVuErtxzpR9sGkStfO03Fa4kYOLIlLX1v9NwJjCmIxCc5N5jDCbNRwXFHpCRY6uGy3yvCduH8i8CquEfIBcg8HzjbocGCceB6kioEHIhkZr7w4Vsord4R6eyJ+Fo3KEMMenLosS0D/mzyAbAC65Nj5P3zcePvOTg9jTCO2bhx76dJtntUx66ZavlVKVbkxD9jTYi0qxqqe3cVp6E0Z7Q8kuQU+GUVuZzSkWUWZXp+1PuWUpL+ZYkqkJSVFryEhRcc22xpz/MV+iwLS5Uo8KEY45ZSIi0SnyUHCW+oEIDlErGjgXe7cF9TtWUjql89YFqB+/3MKJ8bgvRgMhvR4/6rfDKhCC+vyifHQJj8I/lEyZqhrSgCWJMAEDfEeMgWMYGewraSyix1svGn/Iv2kL9EhaP3tS3HgaaqWeFWZndEcllTFCBd7VP2qjhiQMyuuBaDnT+UbrJpKZBVxd2rc1zfl+UgfCLjEz+78CWaTpG7J4nHFcH3hdVzNStkXnILVB8qyg8+KodHP+dm0rwAyxeqig8fwFfULsx9suZ6yY+H4yPgOp1G7qYN2nS8BZG90kQ7ueoS/5bY7qtkJ/TmAeLi3eIyWUmdC6GH1QtMnm0Le7G2YtNA+JkCP1oyoul2vvitjrLKapo/5891Db9FwhHFs+aLnUztbYYMJ/9KhAps4ZjMz64+z2X1NMXcx5K6GBorPbEQ3/IxP/tE3JzZ9AAdIhlmV1Y4EZqs8QT50UQ3Vfwo5gsm3WN92K33tlp6btKEyGuchzxeydX3yt9wIc+VGAMAtI3uu+WC4WNgOCsLfiA2I4Wx5O53JoNSuRIZ3b3ciiCT2u948EEtoTMmMXew8JHZr2upL3eiHVVB2iw+0t/p3jPJJq
 WiB1p/gr
 FO/9qT2YOurhEsu5kMnOVOfLbXVWruYTb9t/w+4Gc41lUTyQ4vBV2WDY2tye37vQPaxzc37Oialb685K4VojW6Xi7Y4r2EZM3QV/FBgStupURP9ttpWH9OutV3n67Em1Bf0gPqpDZ8kmILJewRcxjNMBG6gGu3FZiiziSsWrp6pm5WbPlt3T3yapnLIoCrSEB1UJDzQyY+GWqCh9kHt6Y4A19Da51tpjfjf3zBYEHAfBjVkDw+dS7U4tTDSX/gXoUOx8WAXEWmSuph6yfV3qf5NwrpQlz/RF+sW/srEriWHTDtIGmco4IDgKxRCCiq25hHwFpz++LqHYwfhDsNW8MwG21pMoEWH2y8K3UPncgeEXJGFpBr2f0cyRHU26bbl7q8O7OBoXseXxQDjMVuJEPgVI2ZdRL4+y/2HT/d+4Kf7+WSeuU1MbxdmOW5Bh9gFP7BVL5xJKvII2/XVq+Adqxtjg36aU0Fwii4oWOG5pT+OavDVU6PvCIZlIKxq30RJI5fULfG1Ayf6Q/D2NeO9bCTXt4YO8xXTOemjgF2QFI8RFZD//i34/mrvA0Yd8g1IzxqTSpY/qgR6JBNzpx5/jLHBwfNZbLkkqYmPtihVUueftVlbZMBdx//XU3ddzcIRFojmvom5SoxAaoqU8rw611FLJ6Uft97hn3QbiFutu2Ih1/qPdHwcJyisJNPYNwRGXs7hrnglNU8Xq8LB9UFygRyT2NXNOchJHYH43Qd4SThtG/Z6j5OLX0VccQlDQOd9NIzWTRfXTeO0Ylw18=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Exhausting a private pool does not indicate system-wide pressure. The
faulting task need not own the pages that filled the node, and killing
it need not release any of those pages.

Skip global OOM selection for private allocations and SIGBUS userland
faults that would have otherwise caused an OOM.

Kernel callers, including GUP and unshare, operate normally.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/sched.h |  1 +
 mm/internal.h         | 22 ++++++++++++++++++++++
 mm/memory.c           |  6 +++++-
 mm/page_alloc.c       |  7 +++++++
 mm/swap_state.c       |  3 +++
 5 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index adde12445b41..97f2ef76c454 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1387,6 +1387,7 @@ struct task_struct {
 	short				il_prev;
 	u8				il_weight;
 	short				pref_node_fork;
+	bool				private_alloc_failed;
 #endif
 #ifdef CONFIG_NUMA_BALANCING
 	int				numa_scan_seq;
diff --git a/mm/internal.h b/mm/internal.h
index 3113e10f6fc0..ac7bc0873ff4 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -66,6 +66,28 @@ bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings);
 void node_set_memory_state(int nid, unsigned long features);
 void node_clear_memory_state(int nid);
 
+#ifdef CONFIG_NUMA
+static inline bool private_alloc_failed(void)
+{
+	return current->private_alloc_failed;
+}
+
+static inline void set_private_alloc_failed(bool failed)
+{
+	if (in_task())
+		current->private_alloc_failed = failed;
+}
+#else
+static inline bool private_alloc_failed(void)
+{
+	return false;
+}
+
+static inline void set_private_alloc_failed(bool failed)
+{
+}
+#endif
+
 /*
  * Common memory is available to generic MM services. ZONE_DEVICE folios do
  * not qualify even when their NUMA node is common.
diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..17f41078b652 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -7010,8 +7010,10 @@ vm_fault_t handle_mm_fault(struct vm_area_struct *vma, unsigned long address,
 	 * Enable the memcg OOM handling for faults triggered in user
 	 * space.  Kernel faults are handled more gracefully.
 	 */
-	if (flags & FAULT_FLAG_USER)
+	if (flags & FAULT_FLAG_USER) {
 		mem_cgroup_enter_user_fault();
+		set_private_alloc_failed(false);
+	}
 
 	lru_gen_enter_fault(vma);
 
@@ -7038,6 +7040,8 @@ vm_fault_t handle_mm_fault(struct vm_area_struct *vma, unsigned long address,
 
 	if (flags & FAULT_FLAG_USER) {
 		mem_cgroup_exit_user_fault();
+		if (unlikely(ret & VM_FAULT_OOM) && private_alloc_failed())
+			ret = (ret & ~VM_FAULT_OOM) | VM_FAULT_SIGBUS;
 		/*
 		 * The task may have entered a memcg OOM situation but
 		 * if the allocation error was handled gracefully (no
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 49fef3a6acfe..927059cdcffc 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4147,6 +4147,10 @@ __alloc_pages_may_oom(gfp_t gfp_mask, unsigned int order,
 	 * failures more gracefully we should just bail out here.
 	 */
 
+	/* Exhausting a private pool is not a system OOM. */
+	if (unlikely(ac->alloc_flags & ALLOC_ZONELIST_PRIVATE))
+		goto out;
+
 	/* Exhausted what can be done so it's blame time */
 	if (out_of_memory(&oc) ||
 	    WARN_ON_ONCE_GFP(gfp_mask & __GFP_NOFAIL, gfp_mask)) {
@@ -5190,6 +5194,9 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
 fail:
 	warn_alloc(gfp_mask, ac->nodemask,
 			"page allocation failure: order:%u", order);
+	/* Larger fault allocations can fall back to order 0. */
+	if (!order && (ac->alloc_flags & ALLOC_ZONELIST_PRIVATE))
+		set_private_alloc_failed(true);
 got_pg:
 	/* A rebuild during the walk may have handed out an ineligible zone. */
 	if (page && check_retry_zonelist(zonelist_iter_cookie)) {
diff --git a/mm/swap_state.c b/mm/swap_state.c
index 886b58bea86b..0ef795df4418 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -802,6 +802,9 @@ static struct folio *swap_cache_read_folio_sync(swp_entry_t entry, gfp_t gfp,
 	struct swap_io_ctx ctx = {};
 	struct folio *folio;
 
+	/* A failure reading a neighbor must not decide the fault. */
+	if (unlikely(private_alloc_failed()))
+		set_private_alloc_failed(false);
 	folio = swap_cache_read_folio(&ctx, entry, gfp, mpol, ilx, false);
 	swap_read_submit(&ctx);
 	return folio;

-- 
2.56.1



