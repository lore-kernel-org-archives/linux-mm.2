Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCD45606A335
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcf+T2Go
Received: by kanga.kvack.org (Postfix)
	id E0A526B05DD; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBB376B05DF; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C33B46B05DE; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1F3A76B05DC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CCF5F80982
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:41 +0000 (UTC)
X-FDA: 85530816882.05.E0FA162
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id AA4D81C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:39 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fcf+T2Go;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972739;
	b=czGlHhKwnGt0AD4OPDfspffCy0eAcKDutAk5oI4UdJ1t5VO//gYVwTCAfczzc6YE4gMOX/
	9nsdKKbTX6O+fAR0lPtiez1Ok0aVQ4JRAgmycAYUptqCx24XLoI14vXA3o3wzJZF4U1UBY
	6Qv552qJLWpdYQx0hDNaLlXCbcBe+iM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972739;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AeqmhIfrezJskZpyEpsniEXgp7kuuMY+eyZx/CetZmM=;
	b=jBsDflJYN4i79I6nV1I8gA6PMlOYI9gSBKk+qCHWzeXjv8OdqNbFbEWZDj1T3XbTJI3C67
	5jBj3YGUpxnuHhrhBcKUoU/LAqkOrAc7nNvld9qGwg6Vw8g6gTl0rh+qJZ/UMuWZLB5/pY
	6xxbv5gdS4mDYTWtTYd78Y5pIBCtpLU=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fcf+T2Go;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDFE1407A5;
	Fri, 11 Dec 2026 07:05:38 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972738;
	b=PTwU1FQ5u7dHOzJCrcIgOLYPzOM9PjMgPvWG9G5rdPVKGQwOS7OSepr/TfMjLlbp2B3n
	 KWXArMxdoae2PMFaebZ36weDKI2ymba1VXCDloUCiz6/P++MUSfI4xn7A5EZrdMj+0h4r
	 /RErx4TjJ51AXBzT2DT9iSJvr5r9ySLEKSXRuqeR1PhIuuhvcW+z02rlnw9K9IrlDJkDX
	 cVWM9+Dm92Jau05o5RsLKxjzV84MKSbQN+J892uPDowt9yYE24mHJdhHjwN+0vH9C3kgf
	 Zph0tYq72YG/SlsyIyX8J7qFHBGw/pw8GHxvrWkvnESePWX2W+e66SSBcAfW9nLhe6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972738;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AeqmhIfrezJskZpyEpsniEXgp7kuuMY+eyZx/CetZmM=;
	b=bShjh54JM3GTsspg6TdJ9GghP9/3TalMAzrzK8F4ri6eFFyG0/iPgWh9MhRenNvHVaKO
	 Fcy8hiluF6QUOWAAL3VbGUri1xXgClFqPGR5M4P9/5HnfmuBctOxVPMEd/hy4f0EEBVwh
	 TK0Jr6K1K0qYuRpEykEwB8eYRKeroo88JS6ctm0wpSFBM/89+Xa6+nurRnc3uO4uZB5JJ
	 aZpWL58gCkAJRxLOwow0606bkqIjG1zwlcndAjvAUeGf/1gT8PlGxZx074DH/6Oy/eceI
	 bGrmDXQSzloe/jIzAyeAMrgSJ41vQi7siZFwbNSJr0fA/3a6JbfvxtlLKf8BMaBjzIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD0A81F00A1B;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972738;
	bh=AeqmhIfrezJskZpyEpsniEXgp7kuuMY+eyZx/CetZmM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fcf+T2GolFxjQwhIWQ0JK5LTifI0jZxxkkWgUUaeUh/6uEsXz2NCWWFiRmbFNxAXO
	 phlwch/LoRpA+5v2H4NuIuVjGE2aUk4IepDR7V1QBErwQHsMd6VfACR93/UeBis7MO
	 JOtbPsnmpINkvusMGu/Mxmpe/FTJiJ3c6hwWh4T9S7oH0u+UaKuF2kr0Fi2Pkiu3rR
	 CmFbQ+QPcdCTUMNcLQDWpN34sAEB6EepKYNweYjP7aJou0Zr+pOAIoTKhrgowokEpE
	 ViZbAkeTrdXSiIAXuMLjpclKTS0Xb5dHx4wfxqZ6zXDBB3R3p4hHXPZAcT8hU+rxB7
	 Dg5Y4l1nY4ymw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 557F2525EF;
	Fri, 11 Dec 2026 07:05:22 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:52 -0500
Subject: [PATCH v7 06/65] mm/memory_hotplug: migrate offlined pages to
 common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-6-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=1800;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=FIX9jOgIOS+M+djtGOLs+6LNXa9knK7V7wV8euSZ3bg=;
 b=mAgskFFgpXYSHL3hhLCC+E/SUD3DExp2HeMchNK3tTyDPcysoIvFLOPOZ+DqUov0LCNTkTJoX
 QYYXyl69WrGAHMdRw2Eum6YuuqQUbezmK1a+aV1HDlQU3BDYGYa1xyF
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: gj3t411hqaatkebn9wo8w4a9etk75oqp
X-Rspamd-Queue-Id: AA4D81C0004
X-HE-Tag: 1796972739-839487
X-HE-Meta: U2FsdGVkX19XaK1ee6OTxdfMPV+aA7KqK2LBQXSeZi9Fa0JcgONY4hDTQ7GpePVRr+RZWbcn6izzJ9S6CKJstVxpTAnIhBPiMSf1OGOImZ+FRubPUIKZbg4duSyN2BOmX8d9ORiuHfgLoQKcnnU/uwKh10jNqHaWw6DyyRpjd+cC7ztiN0cCZTvBN3pqIYyXGhBwH44qtKZiTAtfWNv3luOQLYJZAXZSFbw7uHhuayBBKjlaGMflVJ6alyFhTa2gndez4dsx7/pct6b9ko/T5X9R1WTJfuyvj05BPnPRj1KroTP5xRWTY+9CVo/ZUQ0z2KmBQAlnZrVARlr3OjqoMsrly3OMQWf2u9bePNzJ0447ldylLbmGRkQ7cguPPFRiesQCsVRXKGVXc5m2icdZ37od04ieseVC+e2trUSJrm3izcDjgBJlSdcaGnO6eJ+djqHZci71lHcotH3R5JDS6XvyKKvM+lHnT8QpogVVqkPWbMti25ELsVd1CzC9GYHFqruVVOgWKATu7Hv3y+Xi0/hHJPFIM9Tizgz8G7Ll7yk/VOJxO/KTbn9r8Jy2zvyloD2NP3NN+Zja23nuilJqwJk/3GlDmT/fBBxH7DOE4cqmqWRxh/I2XyD9LAIACwaO7eIUxafGbfMHgfEp6KFLa3qRlndT2/aHD2EE0wAWyahscvJuSaLs1JH+O8AMtPt0BNt04JP4oz6pXO/fO1xjtSFtPQvSkeW3sUUvwBhsNmXWC0TtwwTj9UFSXfFFS3LvgCpiSLMTpftCxUSFqiWSwGg15f2n3YcGa/n+NmeHmoLaTHU/fmvBHuVQf4fzLYNkjqX2um16GfKlUC6JEKii1uXvXpsfyGqUi4hC0RfqvF6NCoFvTvDMC3RxAQUMcHkRAR8Euz8QCNX6h5agrngocdgaVXH2WIG69qKHYDYnNEUzx2JUhFsaebMyYZk2Iz6i75jYZBbG9MLf8GH0DCS
 8DUP9+sw
 RksykPFC5jozGi9jxhfxkPLJUZumifBoXiOVq6paFhABjkFN/ZP4xrjier9BUXhzWk3rjhYRXU7p91fQbU8HdPXXmCz5fFxNWmCUuyKXwqhcmIYlB3c+uJns+QWNK2caj3PgSOz5Cya0H5xqjID2F1J1JkKcD5jFRJOTMj4RtrWg4QqFr4nqVDIQqfSUPIJiYkzSG47QDaKYJ3LHuVJgn33vQKMUYWhpBl242jXodDynzEpew1+FGS/S3LucGFB+/B13ALwSW/BxwYjpFwZjngh6gS0fxDQb3zGI2pib9cyL6ec53WSOmIOENH4rXvBiRKIZcnnKT6yGclxae72P74qXi052qBsXHSJelVCdt9sIsBIffHGdxCP/CCu53OIrDSyqwC32vhaTy5fX5HqDq3oZ2u5n9Bon5i9UTngPLyTBehgpWV7uV/kVlY0MKOpdbPx/VfyeltZTFBD2DinMrz35k68YCZSMtXG5bYsH/TAF9gHJGL3BIBT5vn7UBqy+RXEIGBlfTJgLwWycNpcyArbMShBvfDEsMDkagB8vjz+xqsjV2qkJ2+RhkYHnYyaG+O/VjPb4MgPQOev64vyE3LPFVnexCeTetgLHnq8cQ4JgzzXrSiht+8lfIEoyZVnsRKEmUqO44Eab2Iwj66omLvAeTDpXgPAeYLfi1vXe4F+q+gd3MZCL0CrkGUjjSI+f/ad/fukXkJlNqMBYSEwUExt3l8uZHGd5WHhkgcsiw13sgpUTgXQ0MRn04wXJIoMw9S+ugFgqcgfDBihjrlIUoPJBMCe0bEgokXVLaya/f5xOmIvY7y1dpV0UnzCnxxERmhWPg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

When offlining part of the only common node, migration may need to
allocate elsewhere on that node. do_migrate_range() removes the source
from its destination mask and adds it back if the mask is empty. An
unreachable private node keeps the old N_MEMORY mask nonempty and
prevents that fallback.

Start with N_MEMORY_COMMON so the destination mask reflects the nodes
the allocator can reach. The source can still be used when offlining
part of the only common node.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory_hotplug.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index e5cb770e4b09..1d3d1792074c 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1926,7 +1926,7 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 		folio_put(folio);
 	}
 	if (!list_empty(&source)) {
-		nodemask_t nmask = node_states[N_MEMORY];
+		nodemask_t nmask = node_states[N_MEMORY_COMMON];
 		struct migration_target_control mtc = {
 			.nmask = &nmask,
 			.gfp_mask = GFP_KERNEL | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
@@ -1941,9 +1941,9 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 		mtc.nid = folio_nid(list_first_entry(&source, struct folio, lru));
 
 		/*
-		 * try to allocate from a different node but reuse this node
-		 * if there are no other online nodes to be used (e.g. we are
-		 * offlining a part of the only existing node)
+		 * try to allocate from a different common node but reuse this
+		 * node if there are no other common nodes to be used (e.g. we
+		 * are offlining a part of the only common node)
 		 */
 		node_clear(mtc.nid, nmask);
 		if (nodes_empty(nmask))

-- 
2.56.1



