Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7C78606A69E
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jc3LQI+Q
Received: by kanga.kvack.org (Postfix)
	id E3F9D6B05D9; Fri,  4 Dec 2026 07:57:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E17506B05DA; Fri,  4 Dec 2026 07:57:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2DCA6B05DB; Fri,  4 Dec 2026 07:57:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A6DE16B05D9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:57:48 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 47F5AC03BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:57:48 +0000 (UTC)
X-FDA: 85506302616.27.A16583F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 6AAEE1C0004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:57:46 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jc3LQI+Q;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389066;
	b=EPORFD/wlnmF/nxZ9RkXLg3MbpwM4GxfMc39OfB5nvyzHCmpo9hJyowLxgw7fyYIRXxenT
	XKBGX+DKpwnK12iaPYlbWvV75wnmQxcvM8klOFsbMvp9TiRggFIsnhXkrW99vKVv+26qi+
	XChWb+0so16m0VIR19ZaYJ/lduE96Tw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389066;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ua6py7r+WntFV+95D2TxPpycCFnTgrzCdQC8hosuKy8=;
	b=smJ+zzJzYj7xT4HhJfH72xagzmtbLuvBFV6qZ9JL5xvVYkBFoDjXz+bSiEdTa+baC57AUM
	4lqFmN6o07upIgTFRtuQFirtDpT6RugX2kRKm1tJkB27/Gc5Oe94/g+Ircln+/tObpviLF
	PjF/HkjhLbjr7XElsbNi9sTsoeCWjvo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jc3LQI+Q;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B068544D9C;
	Fri,  4 Dec 2026 12:57:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F3F1F00935;
	Fri,  4 Dec 2026 12:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389065;
	bh=ua6py7r+WntFV+95D2TxPpycCFnTgrzCdQC8hosuKy8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jc3LQI+QfuTq3GKoj1HVrRS9QSQ6MB0I2wOlcwxamDLmeK8QB7MQOxz0j9gc2pN90
	 Kvm4kL+7RzSBMJ4W4hVrOtKAqtsETeHdediz9XthqIRjcOoaKSG/evQyTLO1oNHB4A
	 Y5sLi/0UnLAl4li+ZJG8fbRmxIzUxtsZR5znGSuezCVu5FA2vHxGctl7+U+2P4OM5f
	 91vEvwLaWjxwnOQCsjFTpAQa2tx2iBFWDpW3vdeVc8xFzEQ4+OWCPgCtdyCJ3okM+/
	 nc5VlWorcOwg89EKG2gK4KGwju5Ks/qO0NA9aj5lgyKpt4fOyp5Z/zXOfsZ2Y9TffS
	 d5qFks8GNcGyA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:15 +0100
Subject: [PATCH v2 24/31] mm/mempolicy: reject an empty set of allowed
 nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-24-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3011; i=david@kernel.org;
 h=from:subject:message-id; bh=Z8BjuGsv6HJrrbYyIAPgFNJkDTt0wuEXmJSyl4XgVXM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjMcLpp6QoIhM0X+Tc83lWNGFs8Yp0VvuBRqfLZw3
 8M7qldudJSwMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjARBnuGfyrZsX0HIjd/YOMw
 bM7J/5oVfIzJKC5k/8vr/H+dUx+drmb4ZmJw70FJkPwR/d3hik6zBPfZPFtYy1TYGWC5aluawwR
 eAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: 6AAEE1C0004
X-Rspamd-Server: rspam03
X-Stat-Signature: op3ecx1dwbo1q95egkd4xqcw8i76sebb
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796389066-899363
X-HE-Meta: U2FsdGVkX1+kaAtdfBGBYfl4qnGSGBoQitYFYQ1K0o3+1r0FB71uICgnVnDI6feewARUh+zCC7H0goINeJRhFp21qmkQM93eO+BazjlMfetSv5+vT3PwvhujfabhPJ9kLjBijWUbK3QxAF0YewbbrTkpBHlo3DEhJWeeK/ScxJduZxXn9xVxH3TJEk+b1x7jJhBBdWEQ+py23YIs7d4pzzvLHBaGjBkeLB7KqJIS9eNMQIfXyzkerbCUwS6IF/jX3i6jXb9ZSkfWM7RWR6I+lt0M3dXre/iJ8nfmpuUcYVSwB78VKjctuTU+bMNHFWH43v+wPwHWYmHsVzN9V6E8YPnfIGxcl4HYjCZb4RF5pDQeSSWHua+VAoMjovvuX09EIqXNQr6Hw82zqd01eNzp8F4jpyszcv7yxGpQ5gj2a2aUPo6+NMwmwXRGD3k+YqCQlKDJxRZauqLFo6m+RNEeEjAK8cXetkfdN5ZVuXso8CG/8zoL6g0UFL0YS2BaVroFwOD94Tp9qrgVbGlrIXhS9APWdeuDGa4yrp58tX4DTn9hQXBgjlPJvx8xXbDWS5XoDmOph21QBeSfU8hibDzDHk98/VB9+2HtGlMgXLuCIWJnrhCmwh0dQ3ljynef4wTFVg5gHKlaelGU1ia4NkuYAOOceb+snsL+Ev+xFdJrp17jesSJNZFojqrxOiwv3WBG7U6cU0SGcm2x9GchYiVf3wOA9cVIoMSRfx8nuFiyVVa/vZUgkTLguuvwfoT4YtBg5KOZWJqzmDEQ1LqKmXIlR8XnGOIYVNRVjr/lIHF9gCSlnpOWs63ugnBUGd/QKBYLAxdHkt92QR1Ux8CXkfO2vRmXvcqrXjnnE2S5MSHNYjpD8Mj2O69M8EQqOuw3P45AMSYXgibbM6s7mssZenwYTapjCuAQ5fWgJ/88o+w6JpUeGuNy7TBm9yqNhSEwbK87pgRWh2JG/UQEpUi8zLm
 PnuUCiSR
 Mym7D/gfZ02pG55MQ2/Kb5LEmZzqSGLoF3mXZClitezDDjs0q4ZQK5YMOCOAALmYOnSCbigysTpeiD9GjZtnmDHKlWHdQ0x3XsN92nWVpxMd2nmyppei3n5JoW1A9oZHi0hhew9kAS2JW4d0SxZXYLZwRAN/h7rd48TE74TmXBK2VEEUhrPh0GUCnW+pBvEXswl0dSh9kWvkYJ+YCA5k0iWnWTqqgbV9vS5DoLSckXNhZ3EcfOEi/k4V8yVpWTmvAo3S9ixrZE91uljFmLhFxxawrFptk5Uka6Fz8Rn64IVOOxazqStbVFLxGEzme+x1+055rQLJ3DsT6MBmP/m/NOswBhQfGAHwlijRLoWxG5KB64ydxkWGVXwrF5wUDSF/Ktvw7JiABUFFoglJrmKNDZ31XzuTbxI/dC+bJRuttcI9iqUwITVlA6B9DbmtD/hJtR1RNzc3gBWT/NOqK844wovUpBcuDrj8nq/LW99wZlQrp5k7HFSpjsNw5IqFkYed63TdfnfoxhaaL/EQMKMwqBrY4gdLn+fsNaVCQXM02FSjFS+a9yRizplo4EbFqnSYcTWSGMIhMY/i2gBLvP+XsXnhvLsQnzOe4WBp0gqv4J2IIXoOJqDOyy8la2rxprEzm+/4JxBI18fL8RispXIcCGjwNJQ==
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
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Acked-by: Gregory Price (Meta) <gourry@gourry.net>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/mempolicy.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 8c1fe94a08971..7ca8d9f4375f1 100644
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


