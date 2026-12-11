Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34312606A331
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFLWw0e8
Received: by kanga.kvack.org (Postfix)
	id 2C0026B05DC; Fri, 11 Dec 2026 02:05:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26FE96B05DE; Fri, 11 Dec 2026 02:05:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 110B66B05DF; Fri, 11 Dec 2026 02:05:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CCFC36B05DC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0400A1A08F0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:42 +0000 (UTC)
X-FDA: 85530816966.27.705970E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id E6F3840002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oFLWw0e8;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972741;
	b=H4SaO7AebWpaKaPmL3J7ujv6+EbJwoEeZKWpzHIgxbpWiUOcC86CBlQf225T6afzEtpK1w
	pUp4AmH8p7Gh/W22qVwUqLtbkCp48rgs/OdyMtkqe02oLTwFjqafEGzqeHH0up6KoIXzGM
	Cl4zF4mLoQoy3N34h1xrbQg+DvYXSYk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972741;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EduEehlvgYCl3otyLDSpnZ3cU+3j5t4Mw03MYL9xhj4=;
	b=vchulcCGJz8rsIKbIrWNS2tfqKdeI7LS/gPuytUDlAFuf4p3D7eZmbOEr1TwF9tfliVHxG
	j+I0d9qjLGa9BgyoaaHQ1NS7fzeNbmMUgQEJBkPG0svOT83Qwl0hCA51LklTX+IGv1gJJn
	DwPc/qmwTI5jsJnBCevyvzxKT2NsT2w=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oFLWw0e8;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F821621F9;
	Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972740;
	b=vG2uGnPImKvd4JPeXKW2iyO12Be3i7x4NvvkmESz8+2QMi5HpOZ/mFKh1zXHxog5CxG2
	 ikfOAqu8GAHbGx8YtTZ286fVr1w1Hfoy89C2mQ7Vw28BFxs+r6QarWbv06ZGLhGWt6cuE
	 eH1NAWYYLbksn93qa+oJpU5IvVSIo3HqntyiSDugSCISZ5/fY4r3lGM0fQVY1J4veX3pO
	 I/bMkbd/LmrehAEN5UXvVAhPavNqh58JD2DeBLmNcf9me27Tgj/po59+tO68wsQM8aOrj
	 tofavhXu4iXLhOLwMdqiPGc7d9ub+I24+InaOWU2t555n5NvYt0oO5RuTywRnOKKg4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EduEehlvgYCl3otyLDSpnZ3cU+3j5t4Mw03MYL9xhj4=;
	b=FDDb/4oxJgeTFWDXy22tr3rtP6sldrZBU0NIAfBMe5FfkBkhkJQmcBw2O/yhQQxUmJau
	 nUlaZXY/pBTJAPGP+N6jNkqgACeHtNQIVmlAP4KHkKXj3wyBeRq3DKMefAtrXbnVf6vMS
	 wM1+RW9tDQo6FUGB/M7Pf+tKCCxO3GMHnZmmf9Up2s+Q4f7GkDQlNeJbYwbAFflpCvvDl
	 JCm7Lx0fiUbOHh5gmaAWTUNpekci/GMpH7xamqpsQVMt7JtiiGotKFOjxinewCCqbv5zD
	 vJuz/aYiaO2Ouu2yGJrXBIybu4AfI7mJgJwzB3cJtKTHMG8BQvFi64Mk0oTrpe159Wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 728651F00ACB;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972740;
	bh=EduEehlvgYCl3otyLDSpnZ3cU+3j5t4Mw03MYL9xhj4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oFLWw0e8Y3Hd54C9Gmiw2PtUMppX3KUEuKg+NM+TGr0rx9kayvf+KwI35UIQR68cB
	 W6gMj1VvrvWmtBJ8tFwWpzbMkHereXMVNbRqiqxxzATYAwY/GhtnyxkKdn2FDntk1T
	 C6UdFWig1vqWxfJarTDS1heLEPmLLGhWCSVfYRqsvjKMetiQLtC8u31+KWEpLayg99
	 15C/GQ49B3GFutsTylBmi1NgSg6E5tigBTiSGSjODzfbSaSx/P8LqBTBEqoMNfS4PW
	 ORcnL63CmXz31L20P+FThmbt8juQZ6xvG61EsaXQfZQvMSnbtQhSSPHYEP8Vaxn1f2
	 Taax8O0+yROWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F61252607;
	Fri, 11 Dec 2026 07:05:23 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:58 -0500
Subject: [PATCH v7 12/65] mm/vmscan: restrict reclaim to common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-12-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=2825;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=u4Hz6BgokTqZoJ6lb8Ok8AzPWklpxZlr8s2zisPvVks=;
 b=o36j5YNjSSgw5tX91JDvag5CsmizaAnBX/kiAcnp3FjZb2WhQpuqDxMmjoXT0RyMwdUjr/pI2
 eyXIHoS0S/cDBK8d57ggavRoH+KZ3RKUyVRoVdRK/6MlkcXwq8DlQ19
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6fe3x14d49dwz1kkdfpnmf11o1t1hg63
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E6F3840002
X-Rspamd-Server: rspam07
X-HE-Tag: 1796972740-762477
X-HE-Meta: U2FsdGVkX1+nPYV0rvLipmCDg/MpRt3uUMrDVvppQcXPeYRTqVIa9/uWK6Lhp5ow0Yrg0o8+SgHohgMZ9yWZv/8wZti0EqsaA/pbuym8RJS4cxre6y7D5VY0FKUQ6kAX4KDJNLLMKUpY6rZAaH+EXOLNAGMyzbv4RncBpJDK6iJRhgn7sRDnv65bndgV8YMHn29tQudfiK2ZFDcGRR35/NFH/YAQmJcI7IF5TPeNOGijN20arY5Mt1uh9Jru/ovmNz3/xiWuqFQg+huDqVHtYuUQCRFVV4tI1ZoS8aDYDTUA99e476OKrla3/giMgIIIxOb8kOGHRzookL1h43rJMSgHsU+1EUzEUM2oBDTfmk9krA73WW2Cylb/D7YXuIxfIDFtocKkNA1VRfH0GzdCtvj+VOIzBLXFN0YgsLDtEKx0641VWxN3FSD1/IUvKMyEfUBCgPh+77wJZWnO9X5epmdEtSVlTLV2FjrSC1JMtXHBjg+LdNYZsT1oFBjLZbE/kh6ozcEVQtTB8BJoZJSoAgbn2P6RXIu4+6G47bi0eZpX+/WxRXSBdvxImnUcCCzUuy6+Qh9XjpjTKHahFqtJJRu1TyiINjXFuL+oZrw3hF7TcSFdBQWP3sD+3veILkWK/HXlDi+6rHkQ2u2fVBBAN744rxU4HaG5q+GWAU31t2Khe8cXbVAgSZUhswn7Eh4DVSn1zvwAmzAOrD4HLkF9DoEJ/CY7l5uEvK4bp5m0FRMp87znnMUGp+RUdIGkKfvjleYzJyawpvbFGJ4kXAnd7Iu0ypFDDsV136dUlgKpQo/qjcGM53fWSxMRD062Ui2nwkK/TUAnLfo4kojz37wDZgUOLdgXf7F85y9a5SgT4poFXoWaIvapugUM7+MkK6cP16DEI6cMgKini7lOx2vF1MTKeBi+rU49rJtMXZbEeExk43qLe5t5u8OpLH/JeA568XSmaJsWULmQMKMI76Q
 2u4R8Ks/
 Ldo7/V4ce8vHuD6d6yzA4Q/7szlD1W7ygM18orM7IRYHQfh6Nl/Fw0/gbb0ZoAn3RseZzg0Ikn9J6WBAni/NGRMdtXTgHwuJzlr41hw7EGnNQedtHHM378huZC3rXaJ8nrvXgCzuDtrhRk5jwcdFqtcSHqIOojNvSyA19lcpvzzim6s61PlbRLj9HKn+4xef95JUoTJ30VIczid9cm9Z5L5O/lqviHEekXwUYJKrVwrH9rnYjrWixijzimgznxz4bStfOeoPz5mGkfQMDe8Ym4zmcKjb65HCPsO0ondMrqQF9KNqufxmAVTKYKNlKToqD+IG47C1XT2LVnnqjysdMRVqlBkZ+W0To4ZcFSn9VMHvLXwM6qKuU4VxmbiLUzDnGSZaCJnMGXj9p2NRsgTFJANNslUb7xTmuov+8UkqHJpK8fLFDy9rtAgrPyNVQbS4gI29wakkZjFtpIN/jbrNADtZiNQmqCak8sOC7iJ+vqpR4asUJtGKXNcqXfwK3ZL5qWIGD5jQMy/zEdqvd+i1Zgwm48jwpjNXbNcVhWefhNOPMdHXZucAD0f1gA9FYQHOh/J32m5GsyZpjrpSKSfnD22JfHfSIXZNtN+/AjJKTEx7I9jGLFhENJx2IO7RA+WpFDkOHCtQ6LL6gTYktL7lzkGOE12GMUawIfDJF+Q16UKy5KvVn2Xekl3y4bYkdNl6vqYPqKGalxdiH+UVb5Rl8Z6BPogbrdPcSmhYPwrvXjOxbpbuWbnn2lCD0H3jFfce3IshNCU7Duv/6ZJI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Reclaim serves the ordinary allocation domain.

Restrict it to N_MEMORY_COMMON:
  - start kswapd only on common nodes, at boot or hotplug.
  - walk common nodes when MGLRU's debugfs interface iterates or
    validates nodes, using first_node_state() and next_node_state() in
    place of first_memory_node and next_memory_node.

Direct reclaim serves an allocation from its own zonelist, so it is left
alone.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory_hotplug.c |  3 ++-
 mm/vmscan.c         | 12 ++++++------
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index 1d3d1792074c..a599fcad65d3 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1222,7 +1222,8 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 	/* reinitialise watermarks and update pcp limits */
 	init_per_zone_wmark_min();
 
-	kswapd_run(nid);
+	if (node_state(nid, N_MEMORY_COMMON))
+		kswapd_run(nid);
 	kcompactd_run(nid);
 
 	if (node_arg.nid >= 0)
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5f95176f7969..f39a465b4cca 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -6096,7 +6096,7 @@ static void *lru_gen_seq_start(struct seq_file *m, loff_t *pos)
 	do {
 		int nid;
 
-		for_each_node_state(nid, N_MEMORY) {
+		for_each_node_state(nid, N_MEMORY_COMMON) {
 			if (!nr_to_skip--)
 				return mem_cgroup_lruvec(memcg, NODE_DATA(nid));
 		}
@@ -6121,13 +6121,13 @@ static void *lru_gen_seq_next(struct seq_file *m, void *v, loff_t *pos)
 
 	++*pos;
 
-	nid = next_memory_node(nid);
+	nid = next_node_state(nid, N_MEMORY_COMMON);
 	if (nid == MAX_NUMNODES) {
 		memcg = mem_cgroup_iter(NULL, memcg, NULL);
 		if (!memcg)
 			return NULL;
 
-		nid = first_memory_node;
+		nid = first_node_state(N_MEMORY_COMMON);
 	}
 
 	return mem_cgroup_lruvec(memcg, NODE_DATA(nid));
@@ -6199,7 +6199,7 @@ static int lru_gen_seq_show(struct seq_file *m, void *v)
 	DEFINE_MAX_SEQ(lruvec);
 	DEFINE_MIN_SEQ(lruvec);
 
-	if (nid == first_memory_node) {
+	if (nid == first_node_state(N_MEMORY_COMMON)) {
 		const char *path = memcg ? m->private : "";
 
 #ifdef CONFIG_MEMCG
@@ -6302,7 +6302,7 @@ static int run_cmd(char cmd, u64 memcg_id, int nid, unsigned long seq,
 	int err = -EINVAL;
 	struct mem_cgroup *memcg = NULL;
 
-	if (nid < 0 || nid >= MAX_NUMNODES || !node_state(nid, N_MEMORY))
+	if (nid < 0 || nid >= MAX_NUMNODES || !node_state(nid, N_MEMORY_COMMON))
 		return -EINVAL;
 
 	if (!mem_cgroup_disabled()) {
@@ -8277,7 +8277,7 @@ static int __init kswapd_init(void)
 {
 	int nid;
 
-	for_each_node_state(nid, N_MEMORY)
+	for_each_node_state(nid, N_MEMORY_COMMON)
  		kswapd_run(nid);
 	register_sysctl_init("vm", vmscan_sysctl_table);
 	return 0;

-- 
2.56.1



