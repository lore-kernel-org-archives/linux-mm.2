Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09558606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWd/Pjf9
Received: by kanga.kvack.org (Postfix)
	id B4D0F6B0637; Fri, 11 Dec 2026 02:06:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAED06B0638; Fri, 11 Dec 2026 02:06:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 928456B063A; Fri, 11 Dec 2026 02:06:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 67B3E6B0638
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:26 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BB8E01C436E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:25 +0000 (UTC)
X-FDA: 85530818730.03.5307C35
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id B9D0F14000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:23 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hWd/Pjf9";
	spf=pass (imf09.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972783;
	b=xZxl7Xt8b71UnzyFdBMO+F8WZOu9Mcf0bhD1PozziNnrfGUnPhk1r9V/tl7yzPHwKDwd1A
	KsITUIpPQvGvw2cp6xwrgM4lNq6i5hPk5Da6ArPKCw6kOnDLoGZDwWTMiMIco769gTtwpE
	U2mB8tb72u4PT4OEy5+k46LnPbYCJs0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972783;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qAXA1e2JKKR3+fiFX0wnF3NiakSBaWGUrUKYOlSsYUE=;
	b=kBD71JU4FRX63SyJ502f960F+L977L8RwnVcCxfB9eDJdP40B5anjWoORAD9cvLpKRmgRl
	bHenSMHWxwbeRHRjL+l1XETmbibDQfCekPxMWq0Elp8G6B2FJg4KLYAKxWE0nVOPmLtkCk
	Dtfss60E6t8O8OlR8Lum82zZwHGXHQw=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hWd/Pjf9";
	spf=pass (imf09.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 65E53612A6;
	Fri, 11 Dec 2026 07:06:23 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972783;
	b=R476E5Dbzrbu9p/k9oZFxlkma12FWaTwcG1aQmivUtPs6A0e72P3DODJqJI6SKlIo+da
	 mZMTW9AdJmv+Xi5B/kPvRdMDJynC96V1yPsQRnYDuzR7rGzplRIvzAHChjJN54fKoovs2
	 FkZIEJQX5JDQ8l8m3vyAxdWyBsLMpLlb8RcbAbrFZy8f4kqQa4/L1TrgAtlG+IJXU+0Ye
	 7WoO4t8LWWduoOf28rXeHWfERgH+m8J2VeN4+aKt9SHz3LKMR+uhdEHUU54AposMK0cAX
	 Hj6Pv5tTi+0l3TseS3wNSCE92UfKObzNIrcLxMNK+u+t0U9eISNDCmQWIm1BpLv/DzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972783;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qAXA1e2JKKR3+fiFX0wnF3NiakSBaWGUrUKYOlSsYUE=;
	b=Z2o4RhoDNwFEJrmWH1og8Tqj00B78x4zHdo0IhCyXZy7TxsuUAE1598gbY1GSECpOOk+
	 rlRliFRUrKcDt0wRYtzNqo77qcqU0f7SzmFmR3YzfJ6mrVtS8Erov9z5HEtaN+iNvUldk
	 HbXK83NuBzLZ3LOPnm01uR1HC4gv8EJ3JJtiUfXZoRWKSXTNw04/osUKNLlYdUwpsUnq6
	 XUZElRkHPC05B0Nn9rXq9aWEWoQMk9ZQQqIA73idoNkawfB3xcJbSy918LDN8XfHeczWc
	 I0uGMiKrvymyqjkcHzZTu7kHwarw+eIOS9UBVVO1ivZ2acMSTtqDq8LWiKyBv/Cjq5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A96B1F00A15;
	Fri, 11 Dec 2026 07:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972783;
	bh=qAXA1e2JKKR3+fiFX0wnF3NiakSBaWGUrUKYOlSsYUE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hWd/Pjf9p0yKcKFbkqXDcg8cz5ASdYUH2HHTcZEi/N/iZI7MgpmsxKTDJ7DSxHrWH
	 6Nwq7nMqixvGn90OQBvLyiHjOH3mfTC/NU4vUJz2fDbKX89jjJwqtQERr+bUevNvFV
	 pLwnFdZuaPrqNLa81Y/QoQH5CT0FgB8r8CH485yO7QaqPSmBD5supNk+6psuk4hGBo
	 fhPp7ity5UJ5/xBMj+Ct3dN2YTs6ZkRMo91RC+MJ1LR4uQ7YMJr0qEFtmFoh2hU3DZ
	 LOw8Jc8lUwENpVMXjtcB9ano3Y58Z07rLYj0FHdWvgkQ/C/fmlI/noGiZjEsJlta8S
	 ISLy4eC2CAqIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6459526AF;
	Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:42 -0500
Subject: [PATCH v7 56/65] mm: add N_MEMORY_MEMPOLICY node state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-56-1be29f58c80f@gourry.net>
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
 bh=OuDd0bCXNTsLX5MUURrWcVRc+uXa8LF6JhfUbRICvos=;
 b=fRBsd9ZIdlu/0VClORwRxytKWRFHbEyPWJVB/MlaFSQafL3iIO8dLsLvdKjxwnhkjy56Isxs5
 9l+7X4RBc5eD2Asw4gQ+XZKdM4h5P95dBhQ+epd33FGmGttG6nMUMMq
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B9D0F14000A
X-Stat-Signature: fn6i3yi786pwtu495zkdrfb85uctne1g
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972783-904304
X-HE-Meta: U2FsdGVkX19mKo/Jjpxvudjqm3ICcKoiLjJlpQ0VO6nYhdCaaHqhNfARaTdr65CPM29KEBMCkbHrvF0R3DmsTBFpfOvw6HmaPp+Vp5au+Pdb71nJDQM5XfsyNeclNuPalqhNDzrxmY2a9ercMF5c/KjY/GaYideu2TM2IdyrEcj12ErxNFV2tRCmWXLmD1XZDp978qDnFpdkM6EZuzWBXcZmOARtN5CVZ6ekG3EbwMU5XJa7OzLOrafmGw6O76JSn7of7DxLeZpVi41g2azO44Y/Cq5MXSxnO/raDEB0TQvrrymZtL1q4cUM2ad0XD4w0jEzp2+askGZgdrTsrkUehL2DPZ817pUCC4OE06CR8EyqFwnjzlnkDq83C3EilIIXmLgBhQxV2MtZgTlxqxKtJaLoGo0rK5wsbma2PwQonb+4WhMEDZIYqghWToz1goYqkMRd4gZbrfaJ7TQpjSzMujMFq5SBn3TqrH9X82kfrAZBT8eGrDDdDhs5YvHBqBy+YvgK/Dpzv0RwCI4/5mH6IaLuSwYHfSPFP/qFaBraxkEXlWW/8bNwHeYyC0rrj8ofhpSb+Nndo7Yg5oC1Yy4VJeeucf+aOgXXige0fNtmEj0n+Ecy3HDOc/ajusnPnnMuEk/6Ip6CGxZ2DTqzOPj8UKVUqvBz2Z8Vaz0KWfqF46jkvw/9f+PsRbCJxtFZtGK/Bj6uyxNShED8XvS1fsy/+/WMd3Ud2VPHxSGet1rbjWGPMjDTc49fUFai3Fbn3ZWqkugLsD4ly0XdKKiSmGP5Z8pHrE2Qp1+u04rhw38nBhf/kHviLdl0FsH4Xke+/3XRujfzv5HZGy0hSQ0fZdD1nO4+Nnez04gbKe6MXMILONXeqArlmbTRrUTpAfsvN7dm5HYVJ7PaIbu6xfbfPQaZH1Hqsh53M+kU6CMv764YYcU/raldMM2mUfjUSJT9GkesaTqgwLuQIUr6yJL7gV
 jzXsl55g
 SU7z6vWH5Wq/CAH8dxr+/qt8Vl89fFcHkJ2yoP0b0IHR5RvylZzpEExy8oppXvDlqrfIGWuyzwmAbbO9gcfX8g+kvEaVHmtc9h++485KJDegTo3gcIGY7XBnMvytYAXlo3x3elmrQz8BwD785HUm5VY1XQaSo/1QuLbz+u0x6+Vjns5A24qfqZP5E6J76ZmhKdgQPP2A/hqUWHWQrTVPb6iMIi5qBTtEXgl4ebMETBQclkRrBp+APRGzG62qIP0fOT7gPoCFFgSazs/wms/9Ty12qvAWODLHZWDfnuX0JJYLITo9CuTZMMCy4ZCfcDi7Bqbm1MLoBhsTXnZ5NjJ/x/YPaLQt+kb48GK7hXgOB7GOogAIXnTTU6DvEfBWGYmIG8MtEtxbip3XuG9lqJpUf+Onvk1jsAraq6Z6D943g4IJ5FRv805PXXMdTAeRBmYq7QoC9qHIPxE8tGejCqpQ2XbwMEibRe9ZEn+HJWr7F0Ak6pjPiDjlIcOlb13rUNqyizEZV3nSL7hCCAUMuIBkJaAi4eyb6T1zOyVVYmu3dj6K2UNL8fcAehGZby6lUanULGLa0jWz5BjaSt8a5AcVGw14TxGXz9Dvl34EoWRH/xduNyLERZ2LnfU+K81Yu5nJxM7rLyiAgIRgRjLqb9+hFhDRjPymbvKTy0c43bN4C/eSQtqpfSDnLttjK4b2DuFt8bf/wuoyKkk3S0eqfv/Q5t1j1qUIjwPRREcuWJlXwXyNhjSfP1Sn1pTGF91FMmZYtunCBr5XDVIsPFHQku3q3yxEKNqzv9tz6T5iM5fzuh8wgLbVwH0gmNPKDRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add N_MEMORY_MEMPOLICY as an internal state for the nodes that memory
policy interfaces and explicit migration may target, and
NODE_MEMORY_FEAT_MEMPOLICY for memory providers to select it.

Userspace placement lets ordinary processes use the node like any other
memory. That assumes the node is reclaimed and compacted, so the feature
requires both.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/mm/physical_memory.rst |  3 +++
 include/linux/nodemask.h             | 11 +++++++++--
 mm/page_alloc.c                      |  4 ++++
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/Documentation/mm/physical_memory.rst b/Documentation/mm/physical_memory.rst
index 1bafe8c085a3..75752c3a5694 100644
--- a/Documentation/mm/physical_memory.rst
+++ b/Documentation/mm/physical_memory.rst
@@ -190,6 +190,8 @@ The following states are internal and not exported through sysfs:
 ``N_MEMORY_RECLAIM``
   The kernel reclaims the node on its own initiative (kswapd, memcg and
   explicit reclaim).
+``N_MEMORY_MEMPOLICY``
+  Memory-policy interfaces and explicit migration may target the node.
 
 For each node that has a property described above, the bit corresponding to the
 node ID in the ``node_states[<property>]`` bitmask is set.
@@ -205,6 +207,7 @@ For example, for node 2 with normal memory and CPUs, bit 2 will be set in ::
   node_states[N_CPU]
   node_states[N_MEMORY_COMPACTION]
   node_states[N_MEMORY_RECLAIM]
+  node_states[N_MEMORY_MEMPOLICY]
 
 For various operations possible with nodemasks please refer to
 ``include/linux/nodemask.h``.
diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
index be5edbee2b22..c7a1800d9171 100644
--- a/include/linux/nodemask.h
+++ b/include/linux/nodemask.h
@@ -414,6 +414,7 @@ enum node_states {
 	/* Internal states, not exported through sysfs */
 	N_MEMORY_COMPACTION,	/* mm compaction may operate on the node */
 	N_MEMORY_RECLAIM,	/* mm reclaim may operate on the node */
+	N_MEMORY_MEMPOLICY,	/* memory policy may target the node */
 	NR_NODE_STATES
 };
 
@@ -552,14 +553,17 @@ static __always_inline int node_random(const nodemask_t *maskp)
 #define NODE_MEMORY_FEAT_COMMON		BIT(0) /* add to fallback zonelist */
 #define NODE_MEMORY_FEAT_COMPACTION	BIT(1) /* mm compaction */
 #define NODE_MEMORY_FEAT_RECLAIM	BIT(2) /* mm reclaim */
+#define NODE_MEMORY_FEAT_MEMPOLICY	BIT(3) /* userspace NUMA controls */
 #define NODE_MEMORY_FEAT_ALL		(NODE_MEMORY_FEAT_COMMON | \
 					 NODE_MEMORY_FEAT_COMPACTION | \
-					 NODE_MEMORY_FEAT_RECLAIM)
+					 NODE_MEMORY_FEAT_RECLAIM | \
+					 NODE_MEMORY_FEAT_MEMPOLICY)
 
 /*
  * Common memory carries every feature. Private memory needs NUMA: node 0
  * holds all memory without it. Reclaim leaves high-order requests to
- * compaction, so it requires compaction.
+ * compaction, so it requires compaction. Userspace placement assumes the
+ * node is reclaimed and compacted like any other memory.
  */
 static inline bool node_memory_features_valid(unsigned long features)
 {
@@ -570,6 +574,9 @@ static inline bool node_memory_features_valid(unsigned long features)
 	if ((features & NODE_MEMORY_FEAT_RECLAIM) &&
 	    !(features & NODE_MEMORY_FEAT_COMPACTION))
 		return false;
+	if ((features & NODE_MEMORY_FEAT_MEMPOLICY) &&
+	    !(features & NODE_MEMORY_FEAT_RECLAIM))
+		return false;
 	return IS_ENABLED(CONFIG_NUMA);
 }
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 1db222367a41..010c08ed9caf 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -206,6 +206,7 @@ nodemask_t node_states[NR_NODE_STATES] __read_mostly = {
 	[N_MEMORY_COMMON] = { { [0] = 1UL } },
 	[N_MEMORY_COMPACTION] = { { [0] = 1UL } },
 	[N_MEMORY_RECLAIM] = { { [0] = 1UL } },
+	[N_MEMORY_MEMPOLICY] = { { [0] = 1UL } },
 	[N_CPU] = { { [0] = 1UL } },
 #endif	/* NUMA */
 };
@@ -224,10 +225,13 @@ void __meminit node_set_memory_state(int nid, unsigned long features)
 		node_set_state(nid, N_MEMORY_COMPACTION);
 	if (features & NODE_MEMORY_FEAT_RECLAIM)
 		node_set_state(nid, N_MEMORY_RECLAIM);
+	if (features & NODE_MEMORY_FEAT_MEMPOLICY)
+		node_set_state(nid, N_MEMORY_MEMPOLICY);
 }
 
 void __meminit node_clear_memory_state(int nid)
 {
+	node_clear_state(nid, N_MEMORY_MEMPOLICY);
 	node_clear_state(nid, N_MEMORY_RECLAIM);
 	node_clear_state(nid, N_MEMORY_COMPACTION);
 	node_clear_state(nid, N_MEMORY_PRIVATE);

-- 
2.56.1



