Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7D37606A695
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXAKoymS
Received: by kanga.kvack.org (Postfix)
	id 7A17E6B05DA; Fri, 11 Dec 2026 02:05:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7014A6B05DB; Fri, 11 Dec 2026 02:05:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57D296B05DC; Fri, 11 Dec 2026 02:05:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 072B46B05DA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:29 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D9FC0A09E9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
X-FDA: 85530816336.09.801ECD3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id B5A444000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dXAKoymS;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf17.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972726;
	b=x9/G4Ba0WSDgNMuuPhFIHvAJUQPLEOOEKfa0MdgftUipkQ1HImHDEzD4jVOk19GokQnjFP
	KoNTlCQm4+/vJh9SrnEEky1I9jk0pQJuG994AJw2tbp3GsLNSI5rBSBqky8VEEVqNDcQ9X
	V8p5LVzhN0serjtkTMpdUst+2RF0Png=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972726;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NTsNDMBuz7zPhiY5EdCthhkTLILbhAv/FdI9gjXNQX4=;
	b=bYMmPiltmPqXPReh2M0pJ86M8Snwk8iASLjWyXhE8G4+65HQKV9is5cm5BKqz5fOTC6gcN
	4K+1iBWmkrX9dlRd4UimsI94zJ9jUSnjx1PJtnYmplF/EvwS5YpOhCqJ0J99EfTakuT/7p
	zUhrgZHpN9GUBNNCfgPorcw0HsHng1w=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dXAKoymS;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf17.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A123A451B8;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972725;
	b=BwWigbUbHPy05XEh+92K91F3/+pGBxhlJjRQWwuodwnMEpAHecCb78+1jDMe79H+bqOP
	 34OphJBvBmeu8tScnr1iVCbj7yUnnVEGVKf6Va7XgeiWDL7hh/zKLKowD4pFRH7St53hp
	 IoqbUY7zfN6BMIKh5P9LbnKaEpvOJmo3qwq5KsPHQuFQoowfGdjIeN8oT65/kqfbW31zD
	 vk9MnJnNYmeRo0Nk8/wNcur57JFKI4b2X/8jth5Rs2esFjzFkOxFYXAyplqI6Mt6sVSDw
	 s8HvWSfkkyzAq0uTLBNkFLe9fLyPmeqYnC04gwDEfeGC24wt27V7Xi9Mae9RrW+gsjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972725;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NTsNDMBuz7zPhiY5EdCthhkTLILbhAv/FdI9gjXNQX4=;
	b=KBSvlY2wIWMgAqMNPTu03/OSLiBLIFubi7PspgmgHGNl4UMaStxVRUuqaQeNd0fSesWh
	 syffZkslX7lfJJClSXwGOetWGvRQIvyAmhjIMsK6fTP3wLaeMf9rf8EAuLwc/8wgPqKtA
	 fn4/d2DQy2c294tpXI8kqUEm3pv5Z/4erpHYIilFYI4bsov2Mb+EhUJcuDN/bFh2B82yJ
	 AhA2eoN2bVbJUEMxvE3K/OhzVpRmf1A4Q14p1N3GrZpJwdGNfbrNagz+RmHFYI4WjKovQ
	 ujjE08QhWinTtxPN3gNb41oISz33Rns1uHVvy5bDzze9QRioAbYvaz0YZ5rZkEj2dXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C64561F00A04;
	Fri, 11 Dec 2026 07:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972725;
	bh=NTsNDMBuz7zPhiY5EdCthhkTLILbhAv/FdI9gjXNQX4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dXAKoymSH7Gdt/STX7XttZj0ztoOeJlSPZscUNUfBkjF/FvIzlEUtFsbEb/F77Omz
	 cbvOF2FI4CAgzhkZFHHzk2gQBfVso1NSBy689RZ4ZrhTYztnZhvQTPXaNdIXoPC5Gx
	 GQxzphfkBBBCzyVTCvtgwBQPJARpWFo5hlokg4jEM10lae4+n6UBkx8Jo9IagIt8MD
	 8bkSVV55RcqxDdB41t6T4DtNXC4Hu684Xm1+4sCEj3TPIWX9OqgPQ2AeJSpxteFxJ3
	 UMjOTjmXkUs1Y/Q9XH45jbQ6+ipM4HaOtCffPNt9eqI6tz9kGaELKtcCMAsi9BfLq9
	 vU7lOeF+Q7q8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E890525DF;
	Fri, 11 Dec 2026 07:05:21 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:47 -0500
Subject: [PATCH v7 01/65] nodemask: add node-state iterators
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-1-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=2119;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=G4ssD0bod7vgjZxwR56nCucNo1kgkEnObUnor5Z23Ok=;
 b=tYTjfTAY7pysLl4qdJvCsuMNwSrqXEQs5aN63wd2YevgTF3JF3OtfOpVKU+pV1nM+lmBG5JIn
 KxVGLbKnZ7aAZzvP5Rf5boOc9LKwL68CnM4Hc8XJ0qe4L0YWEcqMNhn
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: B5A444000A
X-Rspamd-Server: rspam03
X-Stat-Signature: gayisb7tm5ngb8rtmczfmt8iezto9sg5
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972726-629822
X-HE-Meta: U2FsdGVkX19R0kz43A65ipoFKWdIGWgLzl4uMcEI/yn/n4pO/gUQMqo3+FLp21ZR0CaDo1JXOf8c06jBAcG8jpSfHMbb2/wCr9/OiFjuLMkn2eCVLWw8ZMJDkIF3Z6tIN3kjE4cxALit6ELbIhAuhKK74pwsWow0JbbeXeVSCgbO3f8kuxm7pzoetdm9zqSUV7U0eyvg4ouj6IxAeOHMhdvrmbeO9PLhSA1E2lLVcweE3be7aWMQSUAM8CYG0bilahPN9d1zOMtlDTxwVh2zeNEzRk5pj1mme462GZHZ5paf9IixbEj18JyV770iY+ISu90tQWdaCq5YSnl0NwYJsMZiSHjzue+GHmqwLpXae3mEtYU/SyBxc9uU9gkrSRgaGruYahXLcPH1CVOhlwwg8kLbRBDStM8cLtBwwp4bjcq3meMh0gG7fvwDHHy6NAo+XHSl2rQuvGjqpP4ugnVG2scAh3fqqzV3TcjBSDe1AehXDspx3U6rhm4XqabVsDldm0e3mIdUM0rOu5T/VSRLPQ8PDbJdJZ+AqldiMkw6cvayabWImka2V7wUV8rNB8eflMkXo0YOsh+pgxtPKWZ81kcDmvxxAvMe9Ogi5Ig3Vu/kmG0CeaymUvPdESwsA+RN/3DoFXmPTvmEAtotA2UmgopN/bOFs6z3i2Ou63X7ynDONsnrORykCVbbkHlf88SKGKndv+fxF6egpfX4zRax3girL/AOdj5I1YGyhCRwAnH4tzMIbV7qjTMCDG53Limd8KVKSDJYJo0y0LxVHl8vnkRF+UH8uO7UqktTTsQOcpzdE4eyZ2KL+/1t2hZRSaHLprvkv/VlAK+h+6/nH7ukjVPHKSkA6fkks5NzHKMtVAwVGzypaXYnhvr1sDBkOumXH2rLNTGbk+i5CQtJMuh3Vwn/DCqGuNg01EShAiLGXYkP1J1LyQKlnIydlmgA8HtwAyKwexu11gS4iHBBvYp
 /y+wbo4R
 Nhw/LYtdmlQW0qL1nHMgOqudOV7pWrZ0YxFV/TOgwZdynYU8qQq9L9n6xhW1GNvM6RRqQ5BNieA+8sqnuSlVyOjnMBBITANAEYqawAfXbP30LS0kUE1LxgrZoqPYfGQhtE5/3hefnH0YSF3equjGYp6WtmEGUd9RyDSmfZx9GzuaxYd2lEF2tuhCQozOE5QWMXGW/q0LA499MWYSDsnXIBmgu3BV9XzEbbYyZzIh+M+UtVAyLVridLwRJluDnPi/Q36p5aYHoD+0wxFmiUiYH9NHsRBmJbEMko3bY+uhu08JGo/17VIMWaUeL16rS5h43Qfir5umV3lkqh6/oIfk6pNzXB2Vvs2MPX3/lz/kAC3bYyjEmh2gwwn39xT9lByT+ZzRvfYRb7g3rjIPgnEpArItpeDJvuW/xhraB3pwEsoGQbhZbHcweBEhG3sTPn0yaBm8EXep4DH3qcpMYBu6atmspjLBLJTdKxAt4fhh2gnAV2G/DmuPoDsURogd/uQNmjnjQAkTRMxEXZAFR3g1wAtfDi3+kio+Lq6JL5RfRYw+JLsiu3YwSWrSl37EAd/W4HyMvSoToQv+vHiCWuJVDbrjRwmY/O8sstoQ/4k2Q5xaoVPJsJBrUgHRmagpONj8GRocZCCHbs0Nkoi0c3kraKYytMxy8TzuPtE1y2pnIyoGs9/wU54PTs2qq/M/f7H2N+icG4deZw7nxIsEAwXhI8jLcBzPR4ncKuZNe6zfuADWMKOzUnG7UxXYYDPKnCmtFL5PVqsrpJhpkaaY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add first_node_state() and next_node_state(), so callers can walk any
node state the way first_memory_node and next_memory_node walk N_MEMORY.

Add for_each_node_mask_state(), which iterates a nodemask intersected
with a node state using the bitmap intersection helpers, without a
temporary nodemask.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/nodemask.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
index 607373bd83ee..90bdcffa42ea 100644
--- a/include/linux/nodemask.h
+++ b/include/linux/nodemask.h
@@ -411,6 +411,11 @@ enum node_states {
 
 extern nodemask_t node_states[NR_NODE_STATES];
 
+/* Iterate the nodes in a mask that also belong to the specified state. */
+#define for_each_node_mask_state(node, mask, state)			\
+	for_each_and_bit(node, nodes_addr(mask),			\
+			 nodes_addr(node_states[state]), MAX_NUMNODES)
+
 #if MAX_NUMNODES > 1
 static __always_inline int node_state(int node, enum node_states state)
 {
@@ -435,6 +440,12 @@ static __always_inline int num_node_state(enum node_states state)
 #define for_each_node_state(__node, __state) \
 	for_each_node_mask((__node), node_states[__state])
 
+#define first_node_state(state)	first_node(node_states[state])
+static __always_inline unsigned int next_node_state(int nid, enum node_states state)
+{
+	return next_node(nid, node_states[state]);
+}
+
 #define first_online_node	first_node(node_states[N_ONLINE])
 #define first_memory_node	first_node(node_states[N_MEMORY])
 static __always_inline unsigned int next_online_node(int nid)
@@ -481,6 +492,12 @@ static __always_inline int num_node_state(enum node_states state)
 #define for_each_node_state(node, __state) \
 	for ( (node) = 0; (node) == 0; (node) = 1)
 
+#define first_node_state(state)	0
+static __always_inline unsigned int next_node_state(int nid, enum node_states state)
+{
+	return MAX_NUMNODES;
+}
+
 #define first_online_node	0
 #define first_memory_node	0
 #define next_online_node(nid)	(MAX_NUMNODES)

-- 
2.56.1



