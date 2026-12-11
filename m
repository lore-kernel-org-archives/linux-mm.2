Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 259CF606EF47
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zt+dbtCu
Received: by kanga.kvack.org (Postfix)
	id 6DE2A6B05BA; Fri, 11 Dec 2026 02:05:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 667436B05BB; Fri, 11 Dec 2026 02:05:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 493086B05BE; Fri, 11 Dec 2026 02:05:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 051E66B05BA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4D799804DC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
X-FDA: 85530816504.14.EB6934A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3348118000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zt+dbtCu;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf24.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972730;
	b=QnFTMZkwoazRnKBA6u9nYgkEeWYz4EP1Jffr79EUQWUX5vVfqfG5/QDYDwuwR94fP5N39X
	J9x0Q4psv3ftO/D6TF+agkGAatd+cNBL2atLG5KnlA+2foBe2lw5IqPDKqcbFEoP0f2bF1
	g+OWywCWvp941htPH0fQLj+MI3dgqDQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972730;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gDsNzDaZ8cuYaVFdBNYO5iSffv4qOcDIiWrAAL1matk=;
	b=t1OmmeQvoNNvtTf/W//Q9KitSviEPzv12Vn5P3NhgMjGDqjJeBH4jwk2fcDlh6m75xv3TD
	MuMJSZ9qoTxceJbjdTkqfGGRiAgeQXt931rnfY9f4rMDsqDQChbBLl0Qy7auvM1xHa4kil
	l/ylb+R8hmihdb6UEgb09p4e50HK5Mk=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zt+dbtCu;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf24.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 012B4457BD;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972729;
	b=muWlPjpHUSfCIJ58WUCELeVI4O95phtDSPgXtFg+nj2jCmykMLXMtH8cegRHaZwnxgZM
	 olmQW217gIsaCyAuQewAUqfRS7dL+BHWVvXSq2FePCtCXbIXmLqrWfcy8KwG2HDmJLgGr
	 94JT0FP2hgBrwxSuSx3OHGtnXKXiD7sFSZaKWH4kNOV6f1RhPcuqIn0R/9I20O6z7lUaC
	 Q27svJ5hEOCKTJwriaQ2DZbd0FuOefOTrUR/KRS/h4KwbYL3Ya7RBpcDZTFdnhnJ/EN0t
	 GxDFWFlrwpstTTUN1H2CLxlLMozSoBqmr94b1/k28uEP1zqQb93kE4s/05+uHTPweXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972729;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gDsNzDaZ8cuYaVFdBNYO5iSffv4qOcDIiWrAAL1matk=;
	b=X2PfWx/6yV0BJQTCrF3XgSJJDJJU+2QjHF836FrHEarObNzRsVBEbKnojxoCZeyIa1hb
	 h7D5ryhUxWfe0hgmec08wMfE3Getioj/iImWoJaFypNvePw3onvmY+WtJ237ENkWh4hZ0
	 AKfpiIe9bJyDzpoH84f9Lo+IQy206YVw2TQx1b9/e8fJw2saH+mjKSTZpGjKc5fHiQifW
	 Csy+exLZkUXaCrlEH/SfHwMXpdVqnyFIoQRZoS1sEo/2b7EnLErc9ay5PZ+IYcS1i9A8A
	 Lm32pXE084gcfGi1dXBagePq5t9KCZE9vmBTz1BvF2w5Po8N74QF7VivdRvyjxb2WpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD6DC1F00A2B;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972729;
	bh=gDsNzDaZ8cuYaVFdBNYO5iSffv4qOcDIiWrAAL1matk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zt+dbtCuBssU5CRKZX5d9fIBozE4evw3hCtM1f4psU6jj2F5iqayyV66lKSV0rq1i
	 ZTo9WqCk/lmKAUh6LgyQtq55GfMrWOfMvNVSU+WVlpwwK12+7j0ganskrd6maPuoW4
	 V/p/R1Xn8//JEvm/oOT4b8jqSEgd2dYaArAuvQQzbxv7nHA+ZdOeLpOYOsAXuHZZUH
	 +BaUUW4XJW/SWpqPZQowXEZxP6dmwKkEJ7hbi2x5HTJzo3/LOVbtWTokzvBvt8i1dZ
	 30fqWhT4jC4DfnOqmllFWJw14d4MWL676cNcjQ5oowl6tORKoblIMeudhx5AQYjNkX
	 z+EKeuhE6JSBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BB10525F3;
	Fri, 11 Dec 2026 07:05:22 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:53 -0500
Subject: [PATCH v7 07/65] mm/memory-tiers: restrict demotion topology to
 common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-7-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=4041;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=Kawcf9tu6ghvhkYGW/Umh8oJnKzIhBKNp2oPp0G5Hao=;
 b=AyP641iUIqeZHrIRieZfcVbXGNOgSqgCSXXxfgZS2ubOS8j3I/3WBv5k9W6w7HQ29wcIEtTmP
 JrSp5uy/My0B6xViqMJSZa+DCYjtJ19EcX30uRxTMUQqX6vsJlhxeSL
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: o7grw1zgrmiec7ofb6pancx4ry1izmqr
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3348118000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1796972730-963059
X-HE-Meta: U2FsdGVkX19dSI8/42X+jOXIkvE5vVyYR9YV15MkFs9mmBk4efxySKPu3dN+2B4BTkn0g+E8yZ5T4j8lc5TL1RwZIY7p+KaoCjB5wUIkPD/W/qJcgYteVufZEwvmRQypakJgqyxmlhDmvIitF2DtaGaji0QezJd/jfg1d9oIx+vC8gTH/6f+nEmKhCTljJBsHnhpEgBP8uB97F2bp2CWzb54bTEz3J+gQeU/UpGANYqo4J/IU806s1p3YV/92G+Wi/9XcRopSS8Z2LiZ+jlendleLs9qgiigIlkToXjTsToZka+zUvmd0ebtkaFmqtZsdaAQFkf+DrUbMQAEw7uZSOQhGWheQKcYiaRgitEJPCXFeWZqKL+4gpkGwBg7BYvvlYL4T8FwOIXUIEQWkB3o4Oqzq51L0nyf+ixl3R7UrwPq/DavZS7LtAIaFJ43MrUSGEz6r/WCBvapn23jthlU0Em+AZHXAGE/pAGpask6ppPMjwRSN6PhlrVm7k5aPj6uDKG/G/RJ/iMrEz71wVMYMRJapSzZbX9l6+MJZq10rFxIbVPxCVwM+0g/qb+KSyJWedh3AUJPloHJ8jpVRSMbowYpBGKCxf//gkZMxAcWsOVRVJeeVlmJTHZ8Rijyb4/oNH5NU3HGms07FpS7vXVT5j6CVQd1rS/D8gIoKmnLcDtU7nrjmYhoOGPw1ur14c2NVAeKeB2TRQhNbwXphKF3756qA2Jd8MaIwRn6dinkJ+7h5B/6diBdTetX9cran1cg7YO9na2uVabu+rV22Khdfu48BRoRVVLQ/4fv+TD5uHPnVeE/cFrmCzScT9R3IE64WxREWnLoJOkgiwv/SJoSnFp6UnOff2yIBEKT5z4L3X0GcbjW901fV8+IRnw/VcuRz2UlODwO0UWTW8qUhdB4sheYisohL2GHlenAqSUTR2cirzP4FZ3T/U9QLQ5g1PjrFhVTc20Rpv8FwKM4owQ
 fLekcPX0
 8JpLMR1mnYXJm1maitRl4jQ9hzfCCAnbAZPdBFhT8ZGW+LfohAXSrv92xW2WYPJvWWGabswSDU1zr7IaCnEdTQ+9ZsyYkBKzBktkJYrYMg8iTqBOqXZD5bgMtKZ/XK+iAwFvfidC5X8hw9PAkGJLo+kinLMH0670p3UdfEvahPH1syNP5dJVVAC+4m2LjTcML8asrvCw7yk4rr+7kTVbDKtoKhCNZpsTSo9vIabBAIKK99/gIvAuyOao5fYTsF4vUImosZ+lf1g1AiViG0OEXo1MXMPoAV/6kx09S3EV7JpSwASUIRAc0FUHtITTTHNSfR5oH1o+tMlDSWSXeMEDC0ZVcyf7ciAedx2HrRq0Vmoqn3ocUB4yUMtbbpkmXiUFiK92PN0h9Wd9WqhgouN+oyP5fWEBJd8JWpcn+a6EwMAOstCbOVQK1wRnyxJFG+CSlE4+60M/q7meFheGItU1HdO5KKUTBLaGxnXqYNTOAVfgsb9yik6eF5evL1Qlei0CTbaP/z4pYjttuPNpSMoEA5CRFjzv7XxmJGxOxmQGjtmB4WlmySou7RS1yZ+IgX0zve1WOBclM7S0CRUM5iREHArwdS4FqHkZzgeSbPhACibPdQe7GOoWtWGzcL5bsoke8l8+9ZFBvvQXrMh1ukOBd2t2i2MfPnDCCeh6dz+Gl1bp/XCXP1AMS/zsaB/bA56bYWq2nlUEkIgN8Twc0syksZ8vLxOn0mW8ahCtcMOYqN1hmPx+LRvMsYuz/xsHxL8SydBYUkBocUWpsUpY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Memory outside N_MEMORY_COMMON is outside the ordinary allocation pool
and cannot be a generic demotion source or destination.

Build demotion paths and the default DRAM performance reference from
N_MEMORY_COMMON rather than every node that has memory, and do not
assign other nodes to a memory tier through the generic hotplug path.

Removing a node's memory already resets its demotion targets, so a node
that unplugs and returns outside N_MEMORY_COMMON keeps none.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory-tiers.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 8eda313cf619..2bf156cb617b 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -370,7 +370,8 @@ int next_demotion_node(int node, const nodemask_t *allowed_mask)
 	 * closest demotion target.
 	 */
 	nodes_complement(mask, *allowed_mask);
-	return find_next_best_node_in(node, &mask, &node_states[N_MEMORY]);
+	return find_next_best_node_in(node, &mask,
+				      &node_states[N_MEMORY_COMMON]);
 }
 
 static void disable_all_demotion_targets(void)
@@ -401,7 +402,7 @@ static void dump_demotion_targets(void)
 {
 	int node;
 
-	for_each_node_state(node, N_MEMORY) {
+	for_each_node_state(node, N_MEMORY_COMMON) {
 		struct memory_tier *memtier = __node_get_memory_tier(node);
 		nodemask_t preferred = node_demotion[node].preferred;
 
@@ -437,7 +438,7 @@ static void establish_demotion_targets(void)
 
 	disable_all_demotion_targets();
 
-	for_each_node_state(node, N_MEMORY) {
+	for_each_node_state(node, N_MEMORY_COMMON) {
 		best_distance = -1;
 		nd = &node_demotion[node];
 
@@ -455,7 +456,7 @@ static void establish_demotion_targets(void)
 		 * nodelist to skip list so that we find the best node from the
 		 * memtier nodelist.
 		 */
-		nodes_andnot(tier_nodes, node_states[N_MEMORY], tier_nodes);
+		nodes_andnot(tier_nodes, node_states[N_MEMORY_COMMON], tier_nodes);
 
 		/*
 		 * Find all the nodes in the memory tier node list of same best distance.
@@ -464,7 +465,7 @@ static void establish_demotion_targets(void)
 		 */
 		do {
 			target = find_next_best_node_in(node, &tier_nodes,
-							&node_states[N_MEMORY]);
+							&node_states[N_MEMORY_COMMON]);
 			if (target == NUMA_NO_NODE)
 				break;
 
@@ -503,7 +504,7 @@ static void establish_demotion_targets(void)
 	 * allocation to a set of nodes that is closer the above selected
 	 * preferred node.
 	 */
-	lower_tier = node_states[N_MEMORY];
+	lower_tier = node_states[N_MEMORY_COMMON];
 	list_for_each_entry(memtier, &memory_tiers, list) {
 		/*
 		 * Keep removing current tier from lower_tier nodes,
@@ -550,7 +551,7 @@ static struct memory_tier *set_node_memory_tier(int node)
 
 	lockdep_assert_held_once(&memory_tier_lock);
 
-	if (!node_state(node, N_MEMORY))
+	if (!node_state(node, N_MEMORY_COMMON))
 		return ERR_PTR(-EINVAL);
 
 	mt_calc_adistance(node, &adist);
@@ -702,8 +703,8 @@ static int __init memory_tier_late_init(void)
 	get_online_mems();
 	guard(mutex)(&memory_tier_lock);
 
-	/* Assign each uninitialized N_MEMORY node to a memory tier. */
-	for_each_node_state(nid, N_MEMORY) {
+	/* Assign each uninitialized common memory node to a memory tier. */
+	for_each_node_state(nid, N_MEMORY_COMMON) {
 		/*
 		 * Some device drivers may have initialized
 		 * memory tiers, potentially bringing memory nodes
@@ -925,8 +926,8 @@ static int __init memory_tier_init(void)
 	if (IS_ERR(default_dram_type))
 		panic("%s() failed to allocate default DRAM tier\n", __func__);
 
-	/* Record nodes with memory and CPU to set default DRAM performance. */
-	nodes_and(default_dram_nodes, node_states[N_MEMORY],
+	/* Record common-memory nodes with CPUs for default DRAM performance. */
+	nodes_and(default_dram_nodes, node_states[N_MEMORY_COMMON],
 		  node_states[N_CPU]);
 
 	hotplug_node_notifier(memtier_hotplug_callback, MEMTIER_HOTPLUG_PRI);

-- 
2.56.1



