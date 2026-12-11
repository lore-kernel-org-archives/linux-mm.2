Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22279606A6BD
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7vhQtLt
Received: by kanga.kvack.org (Postfix)
	id F1C696B060F; Fri, 11 Dec 2026 02:06:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA6D76B0611; Fri, 11 Dec 2026 02:06:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D20306B0612; Fri, 11 Dec 2026 02:06:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5910C6B060F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:05 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AB83680791
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:04 +0000 (UTC)
X-FDA: 85530817848.28.A2147FC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8F864100010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:02 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m7vhQtLt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972762;
	b=X/OIWO6NP4giBzp5KV0DvRBXwryrkb0WKQSORzIxTbxSLacf9M4cTjDCa1kOyls5WmGGIT
	atvbAQzzHfL2vJUdaJMLxz6uitoQmbh/AMSlAqvKFkfUWElBPqePoEnvne1DXkdMMkrvfa
	3dNcDchh/OZQBHR4ghqYonyrj17cJWs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972762;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5Q4/FwTv9NbZ8bbFc2509tJm1Vt0L5UX6yZ3MxqxGgw=;
	b=vCfF2z9UDcxaRkzk8hNJLTTeuNcnq4Y6Z5+6wc97Fqd3QQsUhHV/n9uK6MOQ1AoJV9spIb
	9FhYDIagbZWfAWmEJtuKoNqg8w0Vyj9B49TTybo2eBLgZplbESBAhrRM0msbQorfu9z8gb
	fh04RKVy5hBqnI6rw1t0O8h7rI9UiRg=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m7vhQtLt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A7D5145E87;
	Fri, 11 Dec 2026 07:05:56 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972756;
	b=jAVBncAjhpo1pcvzeCF6GIGtZdaNx06BvGDF+NPPhaUZeQJF6qXTVrnie+iUYT9oWc3m
	 uAUD4aZojFH9vVjtVveSs7Z9otPgvQoPDAcVNg+Gka/6p/uog12cpUrt7m9um+ngIHUgQ
	 6Ew6mMgohCTQ1kDmF1KxpZZo6+ITt9IrtN3UvVQu3XZHyTNULWZ+BXsUEssZM3mrOJDZV
	 ESt30x/2fw/ZfMCyrvJPth/eiyncXAr6N8UnAnSM5msZy/SITzMLSbwy6qE+wZFZ3SSJP
	 E6+Zqhgo6F3iV7WbK1M6OCcuAL2Gl6FEXN+z6zGy7o3V/xl5XykI1/Go1j3gWUdq5Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972756;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5Q4/FwTv9NbZ8bbFc2509tJm1Vt0L5UX6yZ3MxqxGgw=;
	b=Kc6HKwsBSM4TChS1YsKCqZkw4Galg5LXgGi3uoD4ihyfBKvVfdSD0t6JYQFJjKouHzOU
	 n5STK8WZNtQ9uQlUmwA2VPgNfNI1JpLZiX7Q1av2cCVrn/qiLxUi18j2SMM/n1tURcwLc
	 9BYLHGBlClLPMDfqcWmpO3du1If0ozL47Yl/Ep+XKo1jF2YZHhmwL/ogmmBq7kaiNWUAo
	 H1U4Ogmh3pfMpWtQBM0RIDYmr3ewYnMgwElSVI+QQLxDBvrcvc5yORafhhY1sraEoqB+W
	 FZo7K8AHMzH1rE0KXlSBNhg/7/z1gFPOoeS1bBMrl7pG5d0IVWw9dOK6SY57WWdtUOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD8EA1F02EF8;
	Fri, 11 Dec 2026 07:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972756;
	bh=5Q4/FwTv9NbZ8bbFc2509tJm1Vt0L5UX6yZ3MxqxGgw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m7vhQtLtSCCezNeajZQiFxEgOyl3cLAU0njrjyQnkQfpprxTpgXJWWTHR8WsWfcj3
	 10WIdC2oNwZbEGU+eGRs0hGtlIAVT4s65epoc4+0gTSGalYeR24Ka751RRJ2BqFLZU
	 htQsCdLMCDDdiTMjcXkUV0YQ2L3x5JW2rEHEw9kENsh3FSQF64159G0Cg7GQRvTNSb
	 65CDkLqWuX0nEAD8i9VXWCzX9ZdN1J84yWWMh7HUnrkwKixhCyA6TrYVYb35GXG8gN
	 CLeYhkI4HwgGTSYqjOiCNzEjm3UxsQMgZlkbrtVtkS7Jhg4QzH5PbsMKzqzpnHTUX8
	 NgsjlavnqKzTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38E1C5265B;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:20 -0500
Subject: [PATCH v7 34/65] cgroup/cpuset: ignore private nodes when matching
 OOM victims
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-34-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1788;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=WvbPhPpxh/knco+GCKJ/ZD7w+ZouUOw803/b0znDQ40=;
 b=kRZ36Q8fZckqkDID6Yu0Ux5EgdIhtWwGJGNACLkklleZjHh6T2XZCSKVDh+caDo/2G4ytUYa4
 c3aWcPA1qsgAPGtui7MMuR7CO2AupMJy3UZvYoHU8+yp4eUZVSzKatK
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8F864100010
X-Stat-Signature: 7s6g6i6nfgmndusffd58nb6twhkwq88n
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972762-347796
X-HE-Meta: U2FsdGVkX1+mQnaCPgYMK3zkzi9FJXhiInavL3GOKOfX3Vu9WUZMDt75YjJEsT77eUScHSktI+gp5CpgXvKRfZpcqGNCSCzgtgiboxdZhoVgoB1+dS6sIkunqexWZM2j+0LY85TZj6x62GcbLn5VzMljTBfZ3jfK2TR5nWpoUsWVcsFMCxc3+hgtvuWvkRgff4JirzhRfA7vRFzoo14B0veflMQp90+7AS4i9yIJzoQkkMLGGg/MV+tnrHpgMLqaZ9QJntu8oRKsVEvTw3k/h/vcPgE5tosAjVea5vwjUTqqSnU61J0Ma4KiggRpj1JtTQYNfC7gaShk11gzGgx4zFb87RvgQEIQR+ErQSAScJLSUcMx5mCdQEazQgBl18HzT2HeQ58HBozEYmWUa9CwEuD4FTQR6cDhihbwH7Gs7y60ZUe3VMVezQ70n6OCmT0QQYVktDbZcyMOsSIn6xYvUfIJVZ/UmxFI25k19O7TRkAu/AVTLYTI59VvTBNyIRA5dcHtq5KY54QP5+xoNpT9JVGn1Ukku6lUxKAj4w0CLeRijyMOcZj6rmtseolMv6fHcjSamUxl1F+z1KCw2SiiK/gj+yawV+EM6mQAZmTv7IWMEpwwAlu4oKY33ywbed00LfL83nl2p2ny3k9S/whxCN1U2hN2AlPH6jYdu+gAS0oazRFJ0eZBtxjucNFJNl3lHBSBddMGCPNvZb9Mb1HNTNYHQRkjjT//zSLM6w6lnaTXdfal3tsd0b6CXMs2HJnZRW+cvaEZSezVqdaKkAkzaeU8p9UuJGvDdWoySNaX/C9MZ/ml3+X8BrUkXiDWoAuBujxoXWVUigEhZSINoNHk7xn8vtcWqZnGd8r8s/+nkLPXM3X4qtMOzFXdKWOLOUhZbh+wfRvFDEBlPv55M/bhF1ZcMVmvuaSJaCyMjk0t/p75ODWskhoXC8hvgzYoEN0EXnR3t1vq8RaBJoykwAQ
 /imWQyAD
 TOvUoJD6bHEq/HaB00jyTrgzOfWgQBFuj4LLD9ZI9ePQXDELL6rYwXcGMxAdFr2AisutN1S3cDP3jeSmLiORYQ4XNveLJPIeSqvw7w0VsvLMsEn3q+EMRfKu1XQ5nBlSVXeTH7Dk9J/sSRpC6mBtIQiVzmoR0v9wLszpbP64tlhSpVHiWKcgBwu4X47PFLZlWV/MTuzpV+xuaIRjk9dwBViN3kyzcBPzM2by2Jove4/yUt9HqOJo0E6O9bs4c28nNJJhtT5TMz+FePdqvQrf3e7Fp6YWyO5Ci74JBf9q+BEMlDX/j+fLPKL2R7uDZEx9nVb9wyJd/WfTqR9T4ry6k5aaCpfJ0SYbyc5LUhxotfiRPoowsYsjgjyhbO531LZXrAn8LLg5QRXgEJUdHHNb6cy7AS7yo7kSnvbk6DV5kunPQldDzaFKI6KMh1iX/ZLzphwxSJxmM1BnVJfJ6eCoBSe5R+gtO3KIwlhac86GIzTgZtxfvWP3rCgGGp4b1F+Io3yc3ENXsDn/fzEdJgQLvWxWtJGSHNxzlA9sFhmIJx8UwxfkKDVNQ1QKENdSMFopmvwRnYB7dBqvIj3CbZd6T8OUnJARObQq9gFqJudiA8d++bHcCZGsS6ajABXabxW2d0Lg+tHHyKeWpmJUSThcVA4YIPNgL/4P75Flj+qJjc5EagEVAdRpRWO0BFhTYqkiVwX3zX0PoItpane0QgEleHdPUbDVWPMEQeK+tt/tDz0bG2OtvdIoX1YuPrEYLLHWWZ1ciNbyNOfjIY8A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

When the OOM killer matches tasks by cpuset, it looks for a victim
whose mems_allowed intersects the allocating task's mems_allowed. This
assumes a shared node means shared ordinary memory.

Private nodes break that assumption. If two cpusets partition common
memory but both allow a private node, an OOM in one could kill tasks in
the other and free nothing the allocating task can use.

Initially, private memory allocations will never invoke the OOM killer,
so only common memory pressure reaches this check.

Leave private nodes out of the intersection.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/cgroup/cpuset.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 8be1a555d16b..8811ded41f49 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -4647,15 +4647,18 @@ int cpuset_mem_spread_node(void)
  * @tsk2: pointer to task_struct of some other task.
  *
  * Description: Return true if @tsk1's mems_allowed intersects the
- * mems_allowed of @tsk2.  Used by the OOM killer to determine if
- * one of the task's memory usage might impact the memory available
- * to the other.
+ * mems_allowed of @tsk2 on common memory nodes.  Used by the OOM
+ * killer to determine if one of the task's memory usage might impact the
+ * memory available to the other.
  **/
 
 int cpuset_mems_allowed_intersects(const struct task_struct *tsk1,
 				   const struct task_struct *tsk2)
 {
-	return nodes_intersects(tsk1->mems_allowed, tsk2->mems_allowed);
+	nodemask_t shared;
+
+	nodes_and(shared, tsk1->mems_allowed, tsk2->mems_allowed);
+	return nodes_intersects(shared, node_states[N_MEMORY_COMMON]);
 }
 
 /**

-- 
2.56.1



