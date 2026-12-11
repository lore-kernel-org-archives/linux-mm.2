Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EED05606A686
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mijin4pi
Received: by kanga.kvack.org (Postfix)
	id 558B56B0613; Fri, 11 Dec 2026 02:06:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E1E96B0615; Fri, 11 Dec 2026 02:06:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30E286B0617; Fri, 11 Dec 2026 02:06:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EAB206B0613
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:07 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 71ADFC077C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:07 +0000 (UTC)
X-FDA: 85530817974.24.639E344
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4D170100007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:05 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mijin4pi;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972765;
	b=KKbykl4zNWVs4qVkPtRaDQ7d4xpkaOB1VGz8km7eV8YYgDf07GRRfYrG1MzKdiqhIILj0R
	PD9P/459OXvU8y4i/Nb78KzZy2PIm6I4xHsaZZnih6wRZ5tkXdHSaIurCl4wit+fS6ekSP
	dnmBiLutE21KqvMptk59VzLTEJr9QuY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972765;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eKX0RB14SrO8MSlvAvn7IMjS5/sMIKMxhgrFABjz11A=;
	b=8dkcUtfYAEL3TnhIq0LXz/TK+xmmee2fBEGZJKQJVvlA3HKbuWcCJOdJ3i1UJ1GTxWb0AF
	6RC5Ma1WdTtDq+mlyvoOPCn55KqclOfp/O9zIAQbnQ8/Fo25T0Kpml0E6tdj/WXNa3GyMk
	yIwU4YqtZyKkCmVmiYzRX5cyJNDLXog=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mijin4pi;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ADFE645F03;
	Fri, 11 Dec 2026 07:05:58 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972758;
	b=WAN8epjVZZnxv6gYIGlVO++drzKDDXypWeSR8+bn4ggN7BLIelehOusN8uIjFYl47EZE
	 pvU1ZlFXooTlyF0PnC9LcKhZQzmg/hCjQ7H3nxUSwFFcE9iqvMMQU4A84/PghkZ+pAyfc
	 MSPR3zs25CMGRFkBeTG4dkkoXIUtvPofKUWymGl6vT2cYPAhZOa+Jh5cAf3szRFX1iMJf
	 Gw3e+xMczbmlsR13rcFJUmBGpmG6H8OBHNzBfM0DPVY9nP8o2bP8lp6uZkLUMBvEyz6tc
	 L8qLT2H+AQT6U7ARcouLPkSoOd8lL1edigzwLxExQ7yLpjHqH8REqNunncJFfFBh5RQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972758;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eKX0RB14SrO8MSlvAvn7IMjS5/sMIKMxhgrFABjz11A=;
	b=GrL3mf9nIZIS9RQuPTPUZJ9fElUQoyyMUBk9EzCFnPYjPVeWpTrkSrGCl5AcATffGQBA
	 XQXdzzdXHEDnWg8eKEnVQFzvef30Znk8Gy+a8HaAKa5BV1wF4x1nAZ7+LtezDPurEDcWB
	 KTmMzEAjY8PCoF70OcemuzsNv6JuIYan9htof9McMAPs5wbHKIeRiyniesqbYUntHfYSz
	 /YokM9oQkHntoYFdXdgcejlhcHuhSmJremwLwpc+llibfcjf1fkG28rjTpgcE4L4D9VN1
	 hdSSOhJ1RR2ndLln5gAFUKUn/hPH+vKoaRf2ARQ7Iw1qKdbIPwyYYU4pwFmp5SGKyOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 209201F00ACC;
	Fri, 11 Dec 2026 07:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972758;
	bh=eKX0RB14SrO8MSlvAvn7IMjS5/sMIKMxhgrFABjz11A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Mijin4piyz1jwnaFe7naas16SdsdYuDxZ2jXGdW0SGRaXy7YTkCw+HoVlXKwaS2fF
	 AIVCtoKr+3UOdrdoI/EIPGd+r6Yr66TrdGdauNRRxz4wTRb1rnR/iskNRxAuvQceUh
	 k6GNBZ10sAnpEJLHsD91M3s7QWipRT2EN7lOnWN4OfYWTk7qwJ4RgwnhbG1r/SC4jm
	 zpKiaYZregPMW19InrQgrqsuUDtZ5UUYlJ9WHSRRHkQ9oIaZ4HD5FVzD0ehViEfJ5N
	 R9RdPR2jgt0b32trPIspXALWfUp9bmUFbi+JBqWoY8XDmR0rkO3ThnzGdjL+fSDN9X
	 +k2xwRntRe6/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A159052663;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:22 -0500
Subject: [PATCH v7 36/65] mm/mempolicy: keep private nodes out of
 migrate_pages() destinations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-36-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1091;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=NRtYak6drFDx+3GcnTACBG5bYeH2j2iCFAqDeg4POEM=;
 b=cobq0o89+ka6EPjahb3LcHVCa2yTR5joQTix4CMgJBEhTK/8F6tfoj31CyEhkOmLMF2PWgdZv
 5d13I/wr4QJBvukyzx9l7F2JX0HkhoqGE/Cu5tuxJxhXoe9Rf/19NfW
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 4D170100007
X-Rspamd-Server: rspam03
X-Stat-Signature: 4h7gh8nppaq6htuu16w1a6e5qkx83ys7
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972765-114768
X-HE-Meta: U2FsdGVkX1+o7axxORxHPxi/jc2kBR+3Wq/2id0rWXo7vOU4xXVqCuPQSK+A7OkM+GO4EtIVIXgT+f2TjmDpg7AbHp8EXAQ62PmWarKR+0NMluN+MWUGeVILp9mmNebmJCiDb7YpTxMOmrenIGSB5LD/Y72CU83ztaggKmYRjmYWs4iqAYBr6/ckKi5ewhH3BDgHFfb427SrNisi5dBnOZ3FYZ8yYZf60fsrjryhHUpcaNP0kdlipuKMwPdNaoF5NiCdnPPSdNp9UYtmAoC1d8x3MItgYc8R/ryNawLlQ6Cl3gqEK3AEpX3myJokNrvHL0KvaXn4o/aJ0dYx0qC5u2ekNizdKSdheb55uZsSPrmsjksvRWToWY1ph92u0wsKYdZks5SonWJJawtelowvPUZzf7h93HrmnADwAo9fyPr+KAHwmFe5t1ENVST3kg+sCsIC8+l7ZcgXQ4EuPyk9f6WHrstOXl2LjOtqH9NkVaazj+x92KKSwq4i8u/IXxYOh9JnubvePVYy9UuCbmd1VMpJ67Nef2kstfuMA4ukJNK/DHZIYRrD9UrELH3ck54EhdS1QqYFVLByVSEyAVtsw9TmeEl7XqjHRvYZHJshVwuUFCPk9yK9MTMhHJJ0oWGbGmOnxic0u3zV4HYpXYQII31r0+lKu0HhYnZnf1ET6hgu4NFA4cDWlZcix89N5vfkpW6dh1wkZJQV50g+Cm8RaY0Dibo7BKW5xhAA1YSLIVCmVDlxFp9RF6lEyKOVi8Wc4xQKEF1wbEklUr6A4pz/eTwmTHFvz2BKAKQC1YdqsBPs3BQ+4r/nlI9an6glbH+WkjLJwvjeK9MaPAPbIxuWQNT19INxj2ClOsi7h+EewvRonbQIE4UShw8EXHMLNh6pNbd1fJROkflCLI6JIaWfKe85LyGsHJY2xv+oCd8p+I/BjVTnpIiaNYt11F9iiqySgvTtWhcj25QzvPvHQpv
 A7Ad0b/O
 w0NR09R4uf0KyrcZx7py3rSTgfqD0MSPcmrDv2ht8ZPTJIksrsEMpf1bpreakGwPSNWHxNekIDsKTuwCHrp9nZeEcq8Sln3wsE6bb0hjzpanQshzKXWzLQJOblT0GTDK45G2asjts1HiY99U/yBScPfhWx2H3uoat5ijrMvBrqprZApFBgu08rNce0+lMxfjbIUNJheJ4HmHUiBy4Bos88cXyeb4eeSC/a9q+2VIp1f1k3lsz7mhwYfzv4C7MqP2n4WpgKMk2oEQJROjvS8uy/XePYuAd0HHWx8rhgoImH6yfAdolRwkM/QCNuaQ9JXpYN8TCTAExNOM6kXbSKER+RVYQZaLPl14cvQHJW0i5J02WKLMNIsWpAHsGqQ+spLn/Cps4nyvyxYs2iki+Kz+LIm+gjxZ4n9MWOebIUJdsWXPuceDNvS5DbUqp/RYYsz8EyeG9jBnOex/GQu8LNeUMbp7gfTMcAf5zKHyVyt1UARVzUwA1Ivld4IPsiGtU6SYBpKPEMz7FMF21iJ3sxC95GRCr/0iNJjCcCKFu5Q7ehvcUbL+bjlS50P4VJHoVWvpsurRKfVTYxgZb+ubJXyNtea0a7aKOZUlcq8akuxS3iUo5flzLve8MGUftmRDp7lmlaVcCR0mUHBjWw/DijVrCrOA7BtPFVFA7Vc3TTVEk9tT/SLsiG1JLHtm79+L/sq7fiMtVzV667D9oJiRZ27LIoJykvOqkcXB+/i/55DHTI016M0yloBTSxAo6K07gsXzAdXnvLvooWy16be9Yrci1AvQpIIcI/bUrsuENjQJ6z/cPCg/E5F8IPYuulwZTBlKS9oEv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

migrate_pages(2) intersects its destination nodes with the caller's
cpuset, which can include private nodes.

A private destination gets mapped to some source node, and every page
bound for it attempts a __GFP_THISNODE allocation. A private node is not
on its own __GFP_THISNODE zonelist, so the allocations cannot succeed.

Leave private nodes out of the destination mask, as move_pages(2)
already rejects them. Return -EINVAL if filtering leaves the
destination mask empty.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index bc8c07bf540c..1e3a39e2cced 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1962,6 +1962,8 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
 	}
 
 	task_nodes = cpuset_mems_allowed(current);
+	/* Private memory is not a migration destination. */
+	nodes_andnot(task_nodes, task_nodes, node_states[N_MEMORY_PRIVATE]);
 	if (!nodes_and(*new, *new, task_nodes))
 		goto out_put;
 

-- 
2.56.1



