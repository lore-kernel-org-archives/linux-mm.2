Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E41F606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFGLTjSD
Received: by kanga.kvack.org (Postfix)
	id 5CD3D6B05DF; Fri, 11 Dec 2026 02:05:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 557356B05E0; Fri, 11 Dec 2026 02:05:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F6C16B05E1; Fri, 11 Dec 2026 02:05:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A6F2E6B05DF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:46 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1F45DC0949
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:46 +0000 (UTC)
X-FDA: 85530817092.04.2CFAF57
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 00B5C1C000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:43 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eFGLTjSD;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf18.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972744;
	b=eNhC8Vqb27S1lBd0lDK89M2QQLZaLWLXaYGcjWDRi/CGagbAmsLzJJegIVnwg1gx9GllVb
	Dhoy5JScZ2KSRONHB24W8yLYCopZ1RQk6NpkK1RV/SfS0IH7j6E7sNmY8G8MyBqU73LJwB
	PD3mLLo0S0QRngFVbBl0a8K66th60Wk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972744;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qeZ1TvsRlR/CyUtIbdZWVDYkQ6HPud7qb67iAYFzraE=;
	b=4J6J96BHjyDC4APn/5+sgnSuVO8kGPy8RLDU+5KsGDC8cWX59xTM3zDJWTlzKSrKVEaxnY
	KNLZ2qSsA/wk3C97PFqSbt1bPfBjwoBilz6rLCAVcUbLwzo13xvEDgeMQ5YAVPzhw71O9N
	UTw5Od0nV3+Cr5CuecNsUSPO9OrSyqw=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eFGLTjSD;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf18.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93CFE620B4;
	Fri, 11 Dec 2026 07:05:43 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972743;
	b=z/DUFEEdF2lK+1uyDuZe5YSI3A111HtXhIRlpmJSCt2iX4sxGucHXnHcIVzK4R38PZeK
	 jQK7d8dZsQ0Roi43eLYnJ9HAY2deeUp6bVRejZNoufhC8bI2aMHypijI350BLeVzA6dAm
	 HISEkahAxKBz+Vtp1dCy6rpwyghcF4PTbe3WDGH9U1y4omx68BzLBBOmgzsGYUrGHKTE+
	 U1346VqikTR7d/1lXPLURe4bosRrH2cCGKs2356fz+U6S5SJ7Pt0fC+bt491UKnRx1n30
	 IoXZufMGYdSHrHKUU/OQL0J7Gr7UZFu6WUELNX6fRiQaDM/myAuNlYQJt7WTAj2DLNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972743;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qeZ1TvsRlR/CyUtIbdZWVDYkQ6HPud7qb67iAYFzraE=;
	b=y3ycghySj5yEgnB7lExNCpy8qk42UsUppT5nr7VKTnDIt03ST6zyRL/5fM3Te18yoX6T
	 N6raLqvJ5/dWTJ0VturoAsfL2jsLp+SbHZ0odY0hBDIEs69/UVPKx03hL208g6ZpSXZYu
	 7QynZvoRrm0U99c2BHYOT+Vz9DtJtiE8aXsReQbmo/j/eBmb7BfSygJHJBP1KOwuUjm0B
	 dfuHjZIEF+MKSPFTFB6W+tIwP0c2ntpKb2SNu53y6jDhevj54Kaa9q8t/EGh66+JSM6DO
	 tMuAgi8ZdiPEsQMIPb0rd0Vi1HLf+IiqxfgyKUWHy2i+kBbmgq0C3neF74roxMDHvPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C1A81F00A11;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972743;
	bh=qeZ1TvsRlR/CyUtIbdZWVDYkQ6HPud7qb67iAYFzraE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eFGLTjSDZ3vF46A990IniCPbP0tdRjeTHdGGJJ3FyWkWwqzW6lXPXHRLDyp0iQfFO
	 qxegsAi8t72LCW2YsLbAGyRguff3oKCimdja38qc+E5OchuGV7XZ50S4dsLOVxumgV
	 MhrY4JIRJ5hekctBSiN0W3iuJJfjOA5l1vmYFBrji9KX7oyOsyaf7dmq2dXCrpddjK
	 I4FgvtHYTB5bFMQUEnrbIpHtMLf5jd1vq+OIYnxQaH7LpHuyXX+cosJOzfhvGW5pGQ
	 WjeK4umdXdddWkiEewOkJRMWyLz9ZFuZqWcyngodAJTFU8PJPB21863fnFpuu0xF5k
	 Gi+7IFhD7qEiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EF5852603;
	Fri, 11 Dec 2026 07:05:23 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:57 -0500
Subject: [PATCH v7 11/65] fork: check cached stack locality only on common
 memory nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-11-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1024;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=85HHvjnyPIH49dmzYKU40TS078xrVeGlzSFwudcy21I=;
 b=wAUxEYQ5RJuTL7MaInO3qxF2PJJoDJ4/lHURF4r2BRtcxk8EvnEhGRDOw0HG50JxEklPcfFYI
 19jgawsmgvPCDyfQwN8TlILeSKoc/ALFf0Tr4VAlz7eFlJGX5zicfpo
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xraqq9q8qdt4t6yhf335ca1f3p9krfcj
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 00B5C1C000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796972743-614884
X-HE-Meta: U2FsdGVkX18Pn3uwzc9dT77NqVybeSF55F7vfQJ2OsNcg/yshtnPTlDiYx2JbrO5DQbF2lHm544SwnXqz3HvHlCkjWeeR9P4LoXlFUxPVOb1xi5wnSsSxR9XrtplLu//uTceLELGMoa/ip+nkIC/YnGoVe5XvkCSTaL7qD6plI58ANQmJ9D865yuSOWFQmQ1RQhI6xLR8EzbUtJQD51V1o0BJByXLn3w1ADgJlt4QDdlgOyC/jWYiDoU6DcRdSR9qTHbMlWU84QhL2+FG3wxJACf0VwOxhNYCJapdn3Lt5B0wsqKLht6oiU8kLTuFXGf/12Ng2SwM34d0LKdNMkqDnGPjaGeaAk2uWbqCIXRmTRT6GYiLGAiRnCleijSH1rzwNmp8im4OwCX+m19r45L+NyubftXQNp2Yu4wT047iHziIehyR0pege+ZyaEsnEvmWtPwtdvRkx2ZfAEMnIb9pQvm4MSTIa4FiOZ2NqADG/BpYnPBG1tKurXcFS774GAOb7WP2XtyduZIAW2rhxXmttAog9hJtl4QAeSglSeo1DUZUVu8GOwwWTO+/6jQC429kc9nQJvSiSsjfEqO9h9q0goDI+eJ8VM5NF9Id/VvSsBgaCuG0PrKqIQbxY/u+vTB48qR/N8ftWFUPqMUmnILvGDtZlDH1eTUfpZXyJnscNwTF2TlL/BPKJlXMjT9gSqL0+mRfd4DZEEVRA4mPaTYzYYsuXlWC44Pso/PyCvLAgRYsDtUgKeicLXN43KMeBYZMM9ZxeyDeCwC1g8vBx1mGjaMKdmjq35XlQdaFGgt2hcQbTq9/lzkXEKHOOhyzKnfscBbzY98M1/epX02jL1KkPalo/asdDgYBB1c2v0ieefLbcU0rbjtn3/OD2nb2RYtefa28O9hb7hp2vZ3ZVrLvrLRjIJ3N97HJNy3WWRDklfmwOoVJcA0oMYDPU4S0BAAt23IGeYKumpYEzIy3nr
 6EOErx0K
 QHJKS3KuNZiQKU0fvNjDghCXmGK69zeow015myencYDqvskgxk9vFpa1oMkT1qZsqWa1u2Ayg4BN2jZvRnDMHC/W1uPH30dHV7M5PkeLR89uVhyGXUyejRVubSunMIUU3lYujbcxf6I2ItX+WpQSXwB4cnC8loDw7RCQcwmuLqrnQtAkHbhMM0yl5S6RKnmFkQZsLGkQJeahydBsqKolWC4hwEQs1QLMaE9Ojc05qAnVUEQzqYtGjc1DoAnqPBc+UWKoYWgmiHknBqDhGoK/gNbBPlYsgBxHD0nIOgfoCvU3zh1IKd+5R8w/tG6+e/rlxeJ4nsQFFu46Wdm7YxlmnHpWmBxnDbYMvLC4WJaQcsHCnYDUu5f99HIiatBLErApbwNV6AVewQvfVqNn0DvZUf/3YilB5KkMPRZdgHxCdvnPFyUBL4cfAOu4vzDcg79S8Bj4AUf32aZ76EK0now3yd20oh4ZKn6+dUmtnOigDoygQF/1EjFbtpL4fkXpr+HLeefUmVuW6x3PxCumFboIH3CrXiZIM0R6fhYgns3CZQZai2+AWqt+kgsx1RN8kCi3PC3+V5lx2pXXRQxvnQWjEkGIYUU9i/IK5eKm9GNaA+DMdYG/EgezH3c6QcW4J6Q8z+nS4nkBPr6N6100y6BZ3lP7mQ2FsK+XllAM9Pob3F26rCuR31sv0JmOrSfuKBk1YdZRGjusC+SpvI5b/Fanct3598oWifc8L1IATY9TQlclbbM9f3e9cVhw1pMn38UaZJ7mgzk23Yjgsaew=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

try_release_thread_stack_to_cache() caches a freed stack only if all of
its pages are on the local node, unless the local node has no memory.

A CPU on a node outside N_MEMORY_COMMON gets its stacks from other
nodes, as a CPU on a memoryless node does, so the locality check would
keep it from ever caching a stack.

Skip the check when the local node has no common memory.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/fork.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f2611..9334fcb4a269 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -254,7 +254,7 @@ static bool try_release_thread_stack_to_cache(struct vm_struct *vm_area)
 	 */
 	scoped_guard(preempt) {
 		nid = numa_node_id();
-		if (node_state(nid, N_MEMORY)) {
+		if (node_state(nid, N_MEMORY_COMMON)) {
 			for (i = 0; i < vm_area->nr_pages; i++) {
 				struct page *page = vm_area->pages[i];
 				if (page_to_nid(page) != nid)

-- 
2.56.1



