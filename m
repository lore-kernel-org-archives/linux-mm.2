Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A11D0606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXNluMCs
Received: by kanga.kvack.org (Postfix)
	id A68556B061C; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C4356B061F; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A1856B0620; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2577E6B061C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AC0C8A739D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
X-FDA: 85530818100.29.8534651
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9B287100009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:08 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GXNluMCs;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972768;
	b=ZEBdFcc0t8EmQrnw7A/IFx4SXIR8sQEdQP89CohkyyYNlxD2g8nb1fxUo2FyXQkTUvO+nB
	ehq2L9leW1DqCGjWTP7ieqfWm/XILM+LP0MJ7QwWzGQubA3WJv7UAD/Tjwbh84vd2gSSvo
	ow1+56OgXK90AEx3uGysVMUWBwGiWkc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972768;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7aK6Ze0jmcWyct5wzC3X8/TIHjDjnQ0TgpxasEd9YF4=;
	b=s5PAzr4Gns4l4op7QTunqDVd1BJQuM1WSedsgb6p3ulpHe2KYLf3A/MUDjrxjYuVRaWTx9
	R6ycYUSQGAncY3emoBmecs75MNHRL5vfpW19VPJOilf4ap9r0xZbOZLqCzdurD1E1/xWSX
	fkihFQlFXBiFCpp7TW/ZGoUOtI+xC+Q=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GXNluMCs;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 17BDE45E22;
	Fri, 11 Dec 2026 07:06:02 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972762;
	b=a/Bt4PL0R6pF9zwqtsWeSHtm8riDYV040Ma6Fb5ub9RHDsUc9qbCx++T8GcbwjYXBSe4
	 W7tlQYhWe71r92QDZRphJ8ezHqg8XGAPoSHuPm8/j/pM8gHOOszLeRoCf7ZOkPfQKzkcW
	 MLWohyamAGJCq3zBy79ssEt2303sMkHzT4411VsaGMBqzB3O1ZhvJRL0fidz/g05XjE5L
	 Z++fZhwFnQuQmklFvHqz1X8zQUFOUDBvzKOqjyTCfmo5K1eVlhUY4atDY1gQ7qNBzi1/L
	 NQWceeTnEUW3rKNYA6BuDQiY1z51LyR2FV5VnjNnHQ4hjFMk/HHajfjEYSlUF61lHNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972762;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7aK6Ze0jmcWyct5wzC3X8/TIHjDjnQ0TgpxasEd9YF4=;
	b=aK5J7iBoMY+KJ/WoSi9n/OQubMUgJ69EavsT6UBjdgT1hjxw8FNLUaL8zzDCsESVBkeE
	 JTdnh9q4pct2Ka3YTlFC73Dk+s0W+UqUeda7rgXsimgXahF82RMBg+lgM6H+DvmzlYCO/
	 0CkXP492UmL2u3MbUwzioomlDW4kuAIFjz8RDITXl5j6vzn6fZNp3vn/frnSvpVVG/DSX
	 0KuWL/dPeHVNaHeHps9HSuKQCTbFPUMm2svD+zmMoMoJkKhOtOJf+E61W38qIW6q4dwTn
	 8JG1paqD2Dsr1DG1l350VewaSiBI0+f7II4APmT4deP5lnWg4u21nmTB2+ldjkgKrHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C00C61F0280F;
	Fri, 11 Dec 2026 07:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972761;
	bh=7aK6Ze0jmcWyct5wzC3X8/TIHjDjnQ0TgpxasEd9YF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GXNluMCslUEm6OlwfbnU11/oZvBDTxSSJ0cqM7o9nPylUgKje7njcIc3OuAVUkKDj
	 Yao1mGOpQPKWRYSdt8JSlGvjbe4nCZ4dp9C33Y5QaR2t916UoOcm8ODaRXkKDfrCmF
	 bp+nSuppABB7sB1Hx9AiQToIYxNDBeyGqf3bXv2M8opN5JC7gaDZ/dNNtOyz4kC+MM
	 EZiwYpX8GGoTPwS9wZo8mp/vBrto7Q1P9EzKoBHQUZ7Ho2f+8XQMtnnwrwciIod3if
	 +k7CpeSF4sNT1rnraE/wFYJB6G2ezvRP6xAKin3uOqh2Bvj80rbXIVECZU9gd+njpa
	 BDIXZNaV1lNFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 07A4D52657;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:19 -0500
Subject: [PATCH v7 33/65] cgroup/cpuset: keep spread page cache off private
 nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-33-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1904;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=tdeehcUVPRzmvqyn1dOThtK5NdHHsMWJEQ7Kg1wEPBo=;
 b=bT2FQC5qXliZ1xaBLquaSp4JVfvpU7ciedkuYQeBNFnnFov9wQ2BmFe7cJsI3WaOI0w5kWvaA
 +8CNDzT4PabB3sTIfqPz7YPHwA1aYB+rpf1qe2Ofz2nBpWSUBjILTA+
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9B287100009
X-Rspamd-Server: rspam03
X-Stat-Signature: eb4s1pwmerx3biuk7yfpuyoahcdoyxxj
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972768-482283
X-HE-Meta: U2FsdGVkX1/4vWLmXJJloqOOwEBvS3VuxBaVH01EOryqLewWdNeDBdWrqR/23Zp/ModjUd1a5PZaq2J8WfLTPPzGMYWVdWfSK1VYSNFI5vmo61C9m6TWeLl+hLf0nlmRKHPpWj/YownUr8Ac5bCJeh45R+29JtIrsKwFkEBfBRlP/SYXU4jpU9CB8f6SaPCoHF0o+/DCml56FShgQlLkRdB5DR345c5lZr1LjVlQkp/CU5VYHmTJoElDKqEN6zwmpTaTNNKecqYh5OELEA6aSJGZYOVHWZ7rMNKVZZNoMJ1eShi+BMh6C0fIrVtpG+55BqfeTagTJ3BFgQLKUngq03Wh1mdcL6RPMoOoKBHdNf7VLJghUB5WhHQOMEPAYfvXTxwx3w+7jjbQ1jPtsIjBOSwlwA4/etnT7+Ju/RlusL2LSVjF9algQ1FVsrqIl5qKaxszXv62ZTCm9aHhB6ARjEy/dV4dBDQPZ5DhS87iK9hdaLBaKzIBeMFLQGxTYTklFZ6STDRCoYMbemIiJu2uZHbaz7C5otcqPk6ZOU18kwNAma6F3cgPYtjhgPWSq3DFNyibBX686EDZS/KBe/72FcgROO9T92MRfe+T12DFcZi/gSU9b5g7UO5/2BqBayFswm4/Ralzu4WFP9mUOHUmo5OrBBip9VRvUk1OKHX2+ee4UvAt/KBzpCo/PW7zYj+jkVeVHopiD4U8m6/aEU7P0ssPIxKMDHbzZXV1JTkbOYVvzwoninr9xMp3WYF9phuSQtKpvu6Pt+1xhR6+p6aza20jWho8Jz3qpolJ3DcluLohcfAbdSM3ukqTpaUGpYDVr+ISaEUwaiE6H0qpc8fdlzwdQbJdnHuQjIXtRK6ZViRUzNIrqRIxsHworGecqZPfZXs+8KL3POu5v3WktDp9sL04Xfx442BrrvzB1EDnL4I7ySIRBfH9SBW9whoxwZ4TLf0y2uFA6S02r1GPfE0
 wfV960N7
 SQLXcbH9R2A1MNsAzSI3A4leNG09XkTo63nf7x34l/1zMpi1i92eXEoFQAncOuseywm1okaSZs4LwZznkesi33nCdSasKbGcf6awL+i0YBvdQ9F6SJW+X19vMUQKk+mFpkLYPgpC+adzXP/ey/+uT0hPH32PxYV4MDEtV4BZZopYA4+y1Cc/UkXc7uZh2Isz7rjRoSMCTj/qbjR7TwRHGMMlSmKt/TrzEcrEdIyL6I34JsmRGjDSy8ZrrFCOgCGwJdeXe/+48KdKqFyuGCZ8xO1+g37uYfGY1eVU9SddGmJRXYQJStrzImL7WDe1AJNs2ruQHkNFj94eYL4F7oR3PHEwUZRAsGv4DXUxEZrf1ZQPaTU3+YZ0/KjjU0eyDeh4E8VsZ0EtvdSsT9D+A8ISLqWQ94EyFDVW57HuniZ+WzS0BQwBboTGSmSa7DHDcshItoNWbSJO5oxciE/5Z7KZ3ZTRdhswnfUZcZhtE4JEKL0WRZg9AHA3wnJVy3FvtQa6WS1u5pskBiTpkJ8z8NO4Glki0yzsV5VVyrSbKQjo2o1JjhrYDIg/jqD7hnhSgIpxwxkZQ7wv5fyeU0cPcBKohd5lxa3k+Ngcu9PkQF4+7LPnfrBU90HbPcxQrATPiDOLx1IdBMEctWdgD5qm1+sYfKvc4fqDWviDS7XK4R9zZjO9RFXbiKs7m1SUTCvNo5O7KAbbtnAspYvAGZWGLxkezXALD6kopYKMDYkRvyqodaGNhWYQd3OOXCSas8hHg/EALzu6AYSqJY1rhWJk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

With memory_spread_page set, cpuset_mem_spread_node() rotates the
preferred node for page cache over the task's mems_allowed.

mems_allowed can include private nodes. A private preferred node will
fall back to the nearest common node, which takes an extra share.

Rotate over the intersection of mems_allowed and N_MEMORY_COMMON, and
seed the rotor at random from it. Taking the intersection once per call
avoids a race condition where a cpuset membership changes concurrently.

If no allowed node is common, return the local memory node and leave
the rotor alone. This is usually a temporary condition resulting from
hotunplug or cpuset membership updates.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/cgroup/cpuset.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index fd4ed5395359..8be1a555d16b 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -4620,7 +4620,17 @@ void cpuset_nodes_allowed(struct cgroup *cgroup, nodemask_t *mask)
  */
 static int cpuset_spread_node(int *rotor)
 {
-	return *rotor = next_node_in(*rotor, current->mems_allowed);
+	nodemask_t common;
+
+	/* Spread page cache only over memory that ordinary allocations use. */
+	if (!nodes_and(common, current->mems_allowed,
+		       node_states[N_MEMORY_COMMON]))
+		return numa_mem_id();
+
+	if (*rotor == NUMA_NO_NODE)
+		return *rotor = node_random(&common);
+
+	return *rotor = next_node_in(*rotor, common);
 }
 
 /**
@@ -4628,10 +4638,6 @@ static int cpuset_spread_node(int *rotor)
  */
 int cpuset_mem_spread_node(void)
 {
-	if (current->cpuset_mem_spread_rotor == NUMA_NO_NODE)
-		current->cpuset_mem_spread_rotor =
-			node_random(&current->mems_allowed);
-
 	return cpuset_spread_node(&current->cpuset_mem_spread_rotor);
 }
 

-- 
2.56.1



