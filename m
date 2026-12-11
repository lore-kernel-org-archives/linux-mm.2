Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08694606A695
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDx2e9bi
Received: by kanga.kvack.org (Postfix)
	id D48846B0633; Fri, 11 Dec 2026 02:06:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD2D66B0635; Fri, 11 Dec 2026 02:06:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B726F6B0636; Fri, 11 Dec 2026 02:06:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 823576B0633
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:25 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EDE94C077C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:24 +0000 (UTC)
X-FDA: 85530818688.29.CD2506D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id AFD9B100016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:22 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jDx2e9bi;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972782;
	b=Fo/6NwDXLQQbAVAeC8Xa50lRDlUjYMG7OiywCuH+HVUlUlnYk59C/vMjmpDr0mCHDwJev2
	4VFFd8dn/mGE5RvSkuwfKGtFz3fjekSLWPmFY+6UZ5ZgtPqybscF2cZEm14AqMNR3Ndhkr
	yVhDtShtw/TiDS+t5ZB9YDeLepfXLJo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972782;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7TG1DNKal8lXynZEyQT6bRqy3ZjNk25F8nZd8AycLlk=;
	b=PJ9yf+D8FfCNXk51pMCbSYU7M7pp8W7QlHf68kJn+WCECd11ThXqEKGgv/eotrbwWL3UVO
	92tOLXOYQa+SlbqBUuYwEZ/daptpJCKOYdcafht6QIbpRZIAXWNT/fM9j5EjUqgv5KKWnI
	rU1+qFYVwOGz2WUA0xmrWX/WQWajxPA=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jDx2e9bi;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 432CE45CE7;
	Fri, 11 Dec 2026 07:06:14 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972774;
	b=RcqmskY117MPrpg+pHEH2mm+waN3d5RCYkj+uYWZhDjYt9UOSrgXzom/zxoarE7TMeJ7
	 9VSqGW8W4tX9jMLrJH4MtHa/tIYF8Wk5AiqKKHGaXePu/oFQJxbVLjVswCAQ0JqO19Aws
	 mkw2AcJ1NDWL8O6CtY7eStqiftS8ZcNzDN0P3FVkkm9pihdF5zEq8vhugW5GQ0Ko/KgrM
	 29Uy3MKBacxLY5sztelIHWsBy9uixSV0PE9uQDTuoBqMH524otnuZY1cVcS38u+/pg6zO
	 UiI+VS101+J0Wczm5vVz7WdX1FakNyGRefRbKwPIga5Ti58hCH5P4yMnNvFbWAFNC7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7TG1DNKal8lXynZEyQT6bRqy3ZjNk25F8nZd8AycLlk=;
	b=dAG8d115arlzj1BU5MhxD7npILjwSLKEceLwWXuvr9Jji6gOgKcW95Fk36ibQqswVOMb
	 qP/cbT6rGRn2jwaRzTvpCnRim1MmAyvdpJK05benbNbAJ2KJP4yfcYIxM0xvZ9YVY/uZ6
	 u3GbFAtrNYjOXOQWRKT2IsNX9aBj98Ct5Ak3bhFt1pIkeSiO81Z9aJUJhPqLE4tEBTRRY
	 Ex7kfcKw/imzCpUR0Ahq3cea2eZPENsouOKAfeC2qbPnTO6qIc/6wbbM7dxmxKkEAquUA
	 zO8LF4nkClnBqE5TfPqtP4BMZovT8dd6+xGGeNl+YPIxkow4t08vvr2yFBy/iTSNGcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDFDC1F00A04;
	Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972774;
	bh=7TG1DNKal8lXynZEyQT6bRqy3ZjNk25F8nZd8AycLlk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jDx2e9biwEreck+PK3YV5v3J2Rl8hU1VsM64vhh5xp3CGKkjhX/DKJ0zWxxgg1oPO
	 JwXJ8BdtGes6IyV/vFazMqYu0R+xtrqUA0LQNLMmeyxQd7CoM0Oub1yCiqeGwSWD+s
	 rFIuz/1jP7DczBm8VxA91Hcil4AmDDQsnn7I7Q7qaPEM/y9g+kE3Q0fihk1N54UwNK
	 NlK9j1e83jc1mCHx5uc4xFj1m5uTy5a5PG1zMzsDG+3IiyS0riJAoS635wsdvCIq/v
	 la1wUqHo6diwUzCNzP2T7VfiESy/VewqfVnNd+y6gUzvDHrVZpfnwTxeJWK20sNB0c
	 sIlTr9SiVM3lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F347526A3;
	Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:39 -0500
Subject: [PATCH v7 53/65] mm/vmscan: allow explicit reclaim of
 N_MEMORY_RECLAIM nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-53-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2444;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=q68yLL0ngi6K6IrrTtzIupVHLFeHj8J7ldPVaIN521g=;
 b=hy+q07DC4w9r8WXkTzOUMhaFzNJk9Q4B02zsGc0u3fDqbjFKdkBqJ36JekLkoTkW7JGEwSeCi
 6QGz5QECsNLB28xYXso2DbBY0gGFTtJ8aOyOEbai25FtZCM7QWWcDYU
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AFD9B100016
X-Rspam-User:
X-Stat-Signature: tfecywfr3fhmq1356quc3dhs8s73f7kn
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972782-379455
X-HE-Meta: U2FsdGVkX1/WskiSHynhdaIzhK53Lwv9tyin4cJZ/v/zEBbqViueNfk6Jq6A8svik7AN/airVKeVEPNjo3ZGM4ToDwP3VD2dPgfwP80Fdyp3JuCopyqcghkiFKfJ3s4YyYPul2flJbMZkFCIvueHS2XL3YEpNae1o0QrtMAHOoxoVqZxmtvZS6UBe+0L6scGdv1mKEriMwkIrzqNV6nQwy3aQFeCYuG2w300GI9ShnQcgoy2fM5okhmCKTtXeGEGd5dj+M3mNkiA2HUjaCSqet5vVj28B8AeBpghhKcwVnPbZo2YaXfLz6uswoeHclIL20Vw/O26izgE5Y7I8cLuGLd1/7wR8Zyw8mynZanSDDenGisfkgyslTeNzedW2ZpUoIoxpKagc5t/XwPnA2bP15CctMVHenh3LKs9/JrZ/5c9zmjRSPzHVXVfVkGDIBbSBXA1KG51xccDGumPWOaTn/8SLtOtrziiGLS6LQe2MEHIDdjSWvmhs4XmghAj8vgLRX9aXL8WJK5ShYvcdUkST3l1Ab09v3/LWEid8o1s+row+lvI6cGRUhMmG8CiDm95XL9fAZuVILHrQHpof+1gmdnzANVrHIYbJaoQfgCH1TyUZkzzl793FLltrzwiEAM9z5JlRiHNQitcuH0XJApxEb3cnByYRQIi3k/VvyQrWwEuMQRU63Zjx5XaldBtFOiGIbmVAYpAa2QEGzPJg/+WIa7y3zKVXMiTauG6SVOlqf8u2V2MVbni4Hw0hULdVlwZNJmpVW35Ikd42Wej0i4clHjka6Qqo8vDd04KS83RVasrSB+Lmq4sjTgR7tgjQd4QgnMulu3XX1T7lKHZeIFAUPogkxESOJriTGyz2cr/n57CwjishhyUNzvXgNb8XR/Z0u84K9Z19PTWX3+2rFT+ux9fnHJFlXmeuIqm/NbrmEmJP/w+cwDTHPIUP6p4ya7tJf2jpLVIQ6N+YFM4Z88
 snbQkEP6
 OwF+q1bbG+6tG8s/U5ITCVs/cME2E4ddoXzvhD+6sOIieYbwOsnWV5fN0E4tM3PJqD+AXL4MzJoV14H+PlrwIr3vGBbFHBwG/ZTUlUiGAsDfC/cgR/v3Kg+kiLgBdxqy1MC2VmpxQjbqM5yutFi+Rl9+eg7l5Ao6qj6CKuBgJBKpHD0cTLNA3XaH2cENZW4Iabdb70k/pQl29QKlIc6/z5QodLcjQ0f65sXWQbQEII5o9yVg9fo4Z1rPWx5CQVmFcST7To1tRXd6+HG1/JckKG+UcyVdgCa/M/nStmXGy+RTKbKXJkiB/mN/+n8jR8L/LfGXk7hz7gMpxkg1fZjX0YKtJLhjeFjgEyry01sFnFs0LtDZT1KR7cYAUIGcHq0bI9uCvKv/YMw8exr4FW00CnyRGlfOpRGEa1Y4Ik1VElZGbtcl3UIe3OZJpd2sy9xpGHENiNbsDnU0PnYlUOf4kXEn8bexZNG1mwj1+w6W+eDPmpwFuWIl/wguXw4NL9Im5sD3DALxYS753JCI5Puxsh2NFj+6NEqoLBmQF5U7lVWdbGt5MX1eCujOZ5+W4HfPlBPtLa/GlPwSjyUxnTISyMkvFv2/lEgeL2bWJw0/Rx84Y7ExhfRK0mMHqEOXpQ0mZiidPMZozlcKeeWSBbhJ6l2vT5h3ciQ8N9krpevcYIp0V+He67LdRswPZ1eoYqZpVcB9GU54b3QY0r3+7sMUnCoao6njcWnsQvmnTyhqtg9M+II0igYqgKWL1Uw2pbctLiG5udidZFWJkeacug8PQpX/Q2f89nv3VnxPTyCDpJ2hyMHpqrNmGtYqZB8G2VxxFVdoB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

nodeN/reclaim refuses private nodes, and MGLRU's debugfs interface
walks and accepts only common nodes. A private node that opts into
reclaim should be reachable through both.

Use N_MEMORY_RECLAIM instead:
 - walk N_MEMORY_RECLAIM nodes in MGLRU's debugfs interface.
 - reject nodeN/reclaim for nodes with memory but without
   N_MEMORY_RECLAIM. Memoryless nodes keep accepting the request.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/vmscan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 857d6a66a5d1..d244e51e4fdd 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -6101,7 +6101,7 @@ static void *lru_gen_seq_start(struct seq_file *m, loff_t *pos)
 	do {
 		int nid;
 
-		for_each_node_state(nid, N_MEMORY_COMMON) {
+		for_each_node_state(nid, N_MEMORY_RECLAIM) {
 			if (!nr_to_skip--)
 				return mem_cgroup_lruvec(memcg, NODE_DATA(nid));
 		}
@@ -6126,13 +6126,13 @@ static void *lru_gen_seq_next(struct seq_file *m, void *v, loff_t *pos)
 
 	++*pos;
 
-	nid = next_node_state(nid, N_MEMORY_COMMON);
+	nid = next_node_state(nid, N_MEMORY_RECLAIM);
 	if (nid == MAX_NUMNODES) {
 		memcg = mem_cgroup_iter(NULL, memcg, NULL);
 		if (!memcg)
 			return NULL;
 
-		nid = first_node_state(N_MEMORY_COMMON);
+		nid = first_node_state(N_MEMORY_RECLAIM);
 	}
 
 	return mem_cgroup_lruvec(memcg, NODE_DATA(nid));
@@ -6204,7 +6204,7 @@ static int lru_gen_seq_show(struct seq_file *m, void *v)
 	DEFINE_MAX_SEQ(lruvec);
 	DEFINE_MIN_SEQ(lruvec);
 
-	if (nid == first_node_state(N_MEMORY_COMMON)) {
+	if (nid == first_node_state(N_MEMORY_RECLAIM)) {
 		const char *path = memcg ? m->private : "";
 
 #ifdef CONFIG_MEMCG
@@ -6307,7 +6307,7 @@ static int run_cmd(char cmd, u64 memcg_id, int nid, unsigned long seq,
 	int err = -EINVAL;
 	struct mem_cgroup *memcg = NULL;
 
-	if (nid < 0 || nid >= MAX_NUMNODES || !node_state(nid, N_MEMORY_COMMON))
+	if (nid < 0 || nid >= MAX_NUMNODES || !node_state(nid, N_MEMORY_RECLAIM))
 		return -EINVAL;
 
 	if (!mem_cgroup_disabled()) {
@@ -8643,7 +8643,7 @@ static ssize_t reclaim_store(struct device *dev,
 {
 	int ret, nid = dev->id;
 
-	if (node_state(nid, N_MEMORY_PRIVATE))
+	if (node_state(nid, N_MEMORY) && !node_state(nid, N_MEMORY_RECLAIM))
 		return -EOPNOTSUPP;
 
 	ret = user_proactive_reclaim((char *)buf, NULL, NODE_DATA(nid));

-- 
2.56.1



