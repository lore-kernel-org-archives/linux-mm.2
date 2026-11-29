Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0F2B606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/uhLPYd
Received: by kanga.kvack.org (Postfix)
	id DAC7D6B05D4; Sun, 29 Nov 2026 05:14:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D55E76B05D5; Sun, 29 Nov 2026 05:14:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C449E6B05D6; Sun, 29 Nov 2026 05:14:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 98BBE6B05D4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:14:33 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2248F1205CD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:14:33 +0000 (UTC)
X-FDA: 85487747226.11.AF6B0B4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 510ECC000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:14:31 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="P/uhLPYd";
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947271;
	b=EQmjUgK9ytX2WSizSIGVsVqWYK4SqE57AlCAHhcYzazg3obuV0L5aAYni1ePH/6ENXzo5i
	Hvt/tPNA4O4tXzxWjp7K12NwdkPwhtKpUhu9an6k77IGj30F+pvtTS9gPM1M5OSljeJhKp
	CJBYvTvHViRt0TA++WPOKPoOJKRzqO0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t0uki+pj+GtYc1TGW8FgFtjZzhjBfl96ESE1J9zMFV8=;
	b=QA2XJeJcX7kITvXSHj5R8jx4lAMigqlh1O44SaUAwAkH1P1KazobwgqaV2CD/sF6X7H70P
	KXRzdF2B2S/vLD0A6/KTXx4BJSJ1izUUPK5qXZGdLtLeV8UMD650frIp/5duA7A/ziHysS
	zIkJnEuF2KV+K8x7EpN1u6+rhTDXfDI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="P/uhLPYd";
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9749D43A23;
	Sun, 29 Nov 2026 10:14:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABA51F000C1;
	Sun, 29 Nov 2026 10:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947270;
	bh=t0uki+pj+GtYc1TGW8FgFtjZzhjBfl96ESE1J9zMFV8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P/uhLPYdArtmfIQ/EDCidv+rqI2sN3WJAWbJZWB+GiiahZJuaEIVM3SSYaSN9LtUz
	 hbgs5veHKjCC+JTwuha89uawNhPfRd0T5OUZmicwiHVI+wtVWUkwIYa4Rjew8nXMhu
	 ZRzHPV2OCxqMRKbmwhLAz3yju/eMepR8F2KSRBzdBlEm65I4U6maT/tCDAUyXvEqRQ
	 TC27qkGY4KCJg0GEQPbz2AqZ28I8o1PvjxXOUWfEU+Bh8X/QcaTi6HkzrobXf+F47y
	 UpHeLE0Ezx43w8yBsYrRhgn3Yzo8BwPzb/vM0egpfHQC7lJ52b1bLrPyfXCUgJOL0y
	 SPxzBsNT8CbEQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:55 +0100
Subject: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2854; i=david@kernel.org;
 h=from:subject:message-id; bh=4bnDqxAHNwg1glIouRze3Aer2wfME55p8a04BHM5+iE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+r+P6Fgc1OgY/Ks0PJdhYsq7F4+L1LLlFr0c9FEe
 /5lMkxeHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAExEuZThn431tW87PFNZ5+le
 WrzigcDrfeZXNap9NO7lCIjuO6D1zp/hf0jBrllsxw/E+F6SXZCdwH1S4rFozm9ZLjetR6zSfRY
 m3AA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 510ECC000C
X-Rspam-User:
X-Stat-Signature: c8g3dqgdt5bhybmrqwnateydxbzo5u8p
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947271-68665
X-HE-Meta: U2FsdGVkX19Y6Vs9PXOudj7X3pM2MWfZIhfLo0qbSkX6YHlEk28f+RNsfCuvaCkJf2v60Oqm4NnkahRc9VKGjBVv9hDAxXQ2WKJ3GOwhokuiOP3ROw1zlKHLzffV3Croyghpr1CUHrjCd8nrRr97hSx6Zp3KP7/p6Pd1LnttWyvQAKf+mwJzUFpxIW5/Sbs051CvSpLAf7+kJ5c51HFGZog3lstUgr7hP6l5FR3ECIFBLJwwpXl9WKS1+D4LehpdioNtNECQPLgsmS9pVOY8qOqhUSKnXn0ao7P6+RDduWMTPJJZWwZ2JVM4Q+TdeVnB1uiDkbXtg+GlFtj06Blm6Lwf0+h1hFVrONU+O67Bbzmzq6zjExLSpBRC3fa89EaoSeIJPpawO7jGW/t9yawkiYCkQvn97RjW4JUBYCb09Vqd++rt+DbCEoVhOhqqufe8orwZO8cenC6bWDg7OBjIYh+sAts2DNRrK4kuzKF8ivyfN+OG37F3HK2yhZ4+v29xEnsyNzmYX64dchuO0HiAe0fhFpMMhrTqCLXhVHoUuG58J2vFWwLvv6kLK4Obk5oatBRxWIEHeI3k1vhy3nXZ0IIo35B7aXUXsd/LLdkrH8UQsDOlcdVKv7+txjWIU0biGnMYYi+7FcOMLf/LDswtpUN9ewHuJbK0Ij9FSdRC34tpgkKA4Utc1XaseG0FafICUOfkwUZzkP4qD1mVK+TIdIDpV7woRwvGKCuAv3yjbgU5n8pZZwqf68Qt1oOJxl22k71ODldm2FtLP9eGovd6muyvoMq2JRMgPaxiqZWnT6tWhkWV8PC1MPt7pUJgC7hVDwdLTiqZply6nNMze6PphK5tfahP6qk+xP0QVkXZnjyIigG0X+ECvUqbcLMq5LRcqOm5jIQ6aq3Kl555/JU8hq70DJFynzYwLrVl3UzaFS8jl6quixZbYzQKldgpvINVIpqw4n/R3nZ9RAtwqXt
 CB45nZ05
 5fWIHGTh8iixOSchF1T+n2J9mnflu9jouE3sLGuehAcrU/l/RpVLGTCqGEYGOaWx0Szq4RXZ/5snyOb8nKZZeM4TlEBHsWSA4LKlL92M5x2PMGuhEk3uYyUqsITZAMcIDG8/XT+MLo6InaHt5t62G5Dw+H/Xo//ocWbBekSmOEp3LzwVI1PcE/26GqPR50ZQ2IcmgaI0dPh2ZNDF+GXn59nhUL3jMPQMeL6tUQpsLRxKRExlSLx87CFpSxlRJpnhI1K1OrTD4Zy0FNEjlNAc/lQZ64V7NQa24g8UpE1pmN3BMVQsqdzAsHtzL594TnzSGP6wPWfm344iqR/mXgpuRBDIW7C+iNjydzXksZT8BvyO2JMXIAag6PH4CQGfl4kcItSBn3fuQtySfV7Yv8xjSLGliQc/ULvFx6mNhK3OFQE3fPVWclYxXtnO4EV/h6I6o77aEGv4Bw8TTedxJQoVq3UXhGe33BmpoaxCa5/QoCSKuLX3J3eFN7XySM7uKQ6o20RYp77LJkNRsq3J11Ixu4mqClwrlIs2W/zzRuf+q5qsGAX1/hL4jy44dbNgFS01BBxe+d8jTWpQHEnmDkWNqzKMrug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
by zero when racing with memory offlining. I managed to reproduce this
in a small VM with excessive set_mempolicy() calls while offlining
memory:

  Oops: divide error: 0000 [#1] SMP
  RIP: 0010:bitmap_fold+0x43/0x60
  Call Trace:
   ? mpol_relative_nodemask+0x26/0x40
   ? mpol_set_nodemask+0x43/0x90
   ? do_set_mempolicy+0x5e/0xe0
   ? __x64_sys_set_mempolicy+0x6c/0x80

mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
mpol_relative_nodemask() folds the user's nodemask modulo the weight of
the result.

If memory offlining just cleared the task's only allowed node in N_MEMORY,
but cpuset did not update mems_allowed yet, the intersection is empty and
nodes_fold() divides by zero.

do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
well.

Let's fix it by failing with -EINVAL early if there is no allowed node
with memory, just like ->create() would later fail for an empty nodemask.

The same division by zero was originally reported by syzkaller for
mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
identified this path in mpol_set_nodemask() [3], but only the rebind
path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
to effective_mems, not mems_allowed").

This has low urgency, as it is extremely unlikely to hit in practice.

Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
Cc: stable@vger.kernel.org
Reported-by: David Hildenbrand (Arm) <david@kernel.org>
Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: update description and comment; add reproduction details ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/mempolicy.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 1f68a463b3bc7..746fd0a137515 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -491,9 +491,13 @@ static int mpol_set_nodemask(struct mempolicy *pol,
 	if (!pol || pol->mode == MPOL_LOCAL)
 		return 0;
 
-	/* Check N_MEMORY */
-	nodes_and(nsc->mask1,
-		  cpuset_current_mems_allowed, node_states[N_MEMORY]);
+	/*
+	 * If we just offlined the last memory on a node, it might be gone from
+	 * N_MEMORY before cpuset updates mems_allowed. Just fail in that case.
+	 */
+	if (!nodes_and(nsc->mask1,
+		       cpuset_current_mems_allowed, node_states[N_MEMORY]))
+		return -EINVAL;
 
 	VM_BUG_ON(!nodes);
 

-- 
2.56.1


