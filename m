Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAFD5606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXKdNqLa
Received: by kanga.kvack.org (Postfix)
	id 8DB2F6B061D; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83D846B061C; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A58D6B061F; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 265CD6B061D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6DF4D40972
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:09 +0000 (UTC)
X-FDA: 85530818058.19.7CFD6D8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 46C2A4000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:07 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SXKdNqLa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972767;
	b=Tw1k6nQFGmsfX2qRfESuaBUBzKEslC1wyggsqTQqhtTM/7ViRt5996Um+CLcOKt4rmuNCe
	qK1r1CQuipxsc+K9ep+aGNXXbifPdnqsZOi20Qp+wBUwY7Q9SBTpXO0Exw631fIYRmY66B
	8J3LHCncnUW105sCrnrHoqGPNG3c3AY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972767;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bpiP+1vTKAbCAG0M/0gI2rHp/ez5mHT/aMqydZggwR8=;
	b=ZDS7/DhRDNpzeqYwI1XmE6JqcKP6KVMHHYvmPTnkvsTNvl0Ie3Weju0hNbx76gczY8hw/5
	YITpnic3iPo7br4DTmKM8aSlocOK0OfSygRwWjCj2tXdRlgJ0ih4T/BEVJz4zU7erWwt60
	8HZfohPfNjZrF9eBWuH6i2bdn/IXdDM=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SXKdNqLa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 676D745A79;
	Fri, 11 Dec 2026 07:06:01 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972761;
	b=ZU0n4k+/18FFG3fA8ytnmIYWBsYTapDt1u8+rYTsOCcxHBspq+jtdTYjyRz8aOMR0G/k
	 WzGRnOWBM9f5bfKxRgVVVp07Xtpq1UdBuYEmfSzc+ygiw8jG6LDLU05o05keIX1pFDeU7
	 WTRpYJDGSfX29WJAwpYU7b7XsIuIxHUCpZmUNKCPQJ4IJF9rGKfC6dE/sv0jTjihS6ISK
	 usC6zGya5I8hE9i6GfbSrL0plE4pUT5gR24Q5RnYLgGp5MtVjY10Fw3YhAOKUo1xQqgNO
	 nfqM920ASe7fmgf5UT8MZoTpa63/SLI3d7UMq9iJSbWdaB0dYH3jr3UMehkb3eYBHLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bpiP+1vTKAbCAG0M/0gI2rHp/ez5mHT/aMqydZggwR8=;
	b=fZ7TYh6d9vVldcnX5BheoMQfsh/h3qnKQbyr490Af/6NWat9nPZgn0cvTDWOLtvSqT8h
	 d0G6Y89TRwKHWoC1bZtFCv25seoRN18D6igjXJBBC9HF/jQvVx9/IewgG1iVnhrPt652U
	 zwMeCpxECbST4fbQok6qfNj12ukYqi++OrvNsTVVqeHuzGrvJF5ZF00G/N/hgb2aJ3uQ5
	 jwT0m20p5Q4KMtAt6Hs9uFKT6QqlSuIbQJeFW3fB9KwUos9oFgHwldom82O7tIZDssc0I
	 nIDw3U19T5qxmyBj8jgttR9iGRbeWFl2gxXXOA3NbsvUJgtlAVoseMcX7sDW+G/jEBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FF4E1F00A04;
	Fri, 11 Dec 2026 07:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972761;
	bh=bpiP+1vTKAbCAG0M/0gI2rHp/ez5mHT/aMqydZggwR8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SXKdNqLaGRPxsI/UUPbzYXowBa5qnYEN/RQgE0aLc2QogZ3rUGQMwgMZZje2ds0uy
	 iw1kMXP5Mg0BE+ROYnXej01p2D/5tD5t+4khK8fhXTCatKVLdzqVXB6nCyCbG/Vjcw
	 nzuPZHnw2o6R3/N+ZxEw/IfDB7dUg/WFFNQwgT2VCyrvKuIWyy6Wf55m4uLO/Pxl0d
	 Yd3aAxqxnBN1EetxV8ZL98ayVZ6y5+zbJ12pERW02tUW2QL0OqWAa5YWx5EWoQ8kkl
	 WZ0yju/ANobn02qUo7h+T59KOrU6lhj72EtIyqRBCQ4gXwLzhBQOJJjT67ePHTsYkb
	 XwUkUgFEhgiPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CDCA5265F;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:21 -0500
Subject: [PATCH v7 35/65] mm/mempolicy: don't rebind policies onto private
 nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-35-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=2633;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=RUlFePA/4OlIiIMYfuYUzSyD2Qamqhq9bdUwqYoK/Mg=;
 b=qkE/r8k0iFKQluH5t2sYwfSoORAANdfeaK1pJK5+Fq532FnLEyiRb8X8KSJ6xdr6cdxmL+fTt
 CZslPw86xwlAbYba77MqOditjoubfrI4K7jtIuN85Jil6MBuFPCWvvc
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: n8ciznwysgmkas51r8ftmttirmtwczuz
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 46C2A4000A
X-HE-Tag: 1796972767-722476
X-HE-Meta: U2FsdGVkX1/QG0rVyfGCMW4hMF3UC+1etbhXzBDZZeSqfM8lb70M1Zd8CmEaUpHJcw7yhsGumYWchsUdsmGtiQmV1ObGinga9KxRm3OGX9lt05L7YXoGxqfdVW3IPstgxHZWNBJLkrOzP32II2+vHE0FOl+tbKx1xilxDHUrJGB8LHcK0BCfujcov2tqmq3vXY1L+7KiMlLrw7evQg6IT/1NxQDw9/MPHdgw2dHbeJuno4XJsD59Pi+5NGZ+h/Bt+hP2xqyGnJYZpy95iyt72i64PT+3TxR7QCM1EC0ox5Hzg3VXMVeYrzzjTD/Od9zOyztH7eQSSnDae6JpcuOnTkRT5Y+DFv+D1Bc9mzGbdM9BCmbWLwUcqlocEW/PtPu5YQwVyWOCsA7sV17/LPlLa/aEhS2Sj2OyrPzOSKyqmvWZhBbwHkFJ9vkmyGAh3V/bhDZhqG2VD5+VWYjEirEIp1I2fXwJx5vwZw5yvp8PmdINholKaVcA/bJXiwSaKFtg1/D+8vCLf5NWayASD8g2YJzttnKIXaHGVla4Lb3D8DDQrJM0ldFjRti2DTpyB75d9yIyGFtvdj6unoo+/1Hh66OVrzkRrpqdEeldnWXVhtknqblkRd4nlrdc6PflP+s17i+w3FUkTXsFQFq/VSWJtRHCtjmLnwtbZcPQNuVIvPh/HhuaD/EoXH1MqNgqQ2nG8P0dsbrHzPhMPRvgRpbrvp9Wp/hQ+3HMhpgiucznCsCahZFgSxTLgw+ZYFCq3K2krh1qDcAzbDjpVsDMTaydP9jH5ohD1c1MgquZJ4I1rQigSiv4tOdQHbQrcE9WnI9eLz63xaiRZfKQ8Xo4kBMoa1d6UIEdJN+uqst+7YaW2yDZQkJtBuxsHR+Cd7inWOyLesG+9+DRujC+lwhmy3EIDQwu8fInUM9BZQw7B+qX/jI7jT5sQZQ08N1KnQk8Q3dfU6IgtE9TLlhtHfX5WTJ
 OhZhFqTj
 +saf0yoz0ov4Dw3/pscnYAQxFeyWR9buStF1OOosrUjKRiKWp6U/OMJRv7GBuI3O6w8Cd/lJwv9RTBQ3W97UpQ517udeSKIMvK//FtAi6PgPdSs9D5Fdl25CCqguXu4HDhHh2D0wZBKkvAzyyzv9jrzwnOtliAKsjAa4oSK5PrFZfzJYaO5cVJVxl7757L4WjSG6s45HNDdAUmzmaZXs3vsMWPO/0c3resE9Hxz+hrtj8n+qCeapV99DHxG5vLoiRFfu2UCBEwPatiIxptTX1eL4wLGkF2M+am/1tSMCexjSdaHRpqURDzBXq5iuaPpCF0NoqlOc3WMUUgi+NN410hB7Lx6OF7P6oFtitMXj0Rnf53F2tIcRA87TolU72ejyaYD7gC6DR9JZlvZNIC4UnZ9jxlbJ2zi5XV6oonL4GDFUg+jewNvKrJrEgOgWHNbyCNmYDo4nf7LOBRajIUulcRntbZT6lRHPgbF85E4YuIfcDzY07iVpopGdRoJc6xNbeRkc14mSWD7iK+n9Z4Cc/EM5rHKyCocPPCh6NkixYfngNqTGkqfGpTZGxO7LjDs9Xuk65HUX/j7ZrVPEMrFmI5cfYyJ78qzH7leMa4vHEa0UvMum+fHPbxfRlMX5R5gaJQURfyDiy6XIop5uq5ZdgujvLq1R4WTcwGF2zYTyyXvncAn78PZd3VPwquZ/d+T9p1wtCawQwbDK5CqpHCbcSSVQ55A2Wh61neNIwjHs1AX3Zx+Cjf5tZTM3GAfafYSuhNHFUgWY6YUjFi5Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

A cpuset can allow private nodes, and rebinding a policy to a new cpuset
mask can move its nodes onto them:
  - a static policy reapplies the raw user mask.
  - relative and remapped policies follow node positions in the cpuset
    mask.

Ordinary policies cannot use private nodes.

Rebind policies over the cpuset's nodes other than private ones, and
record the remap base the same way, so adding or removing a private node
moves no policy.

Cpusets keep common memory in every effective mask, so a mask with no
node left is a bug. Warn, and keep the whole mask rather than leave the
policy empty.

On systems without a private node, rebinding is unchanged.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 0e06273efd80..bc8c07bf540c 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -418,6 +418,18 @@ static int mpol_new_preferred(struct mempolicy *pol, const nodemask_t *nodes)
 	return 0;
 }
 
+/*
+ * Policies are rebound over the cpuset's nodes other than private ones. A node
+ * removed since the remap base was recorded keeps its position.
+ */
+static void mpol_rebindable_mems(nodemask_t *dst, const nodemask_t *nodes)
+{
+	nodes_andnot(*dst, *nodes, node_states[N_MEMORY_PRIVATE]);
+	/* Cpusets keep common memory in every effective mask. */
+	if (WARN_ON_ONCE(nodes_empty(*dst)))
+		*dst = *nodes;
+}
+
 /*
  * mpol_set_nodemask is called after mpol_new() to set up the nodemask, if
  * any, for the new policy.  mpol_new() has already validated the nodes
@@ -459,7 +471,8 @@ static int mpol_set_nodemask(struct mempolicy *pol,
 	if (mpol_store_user_nodemask(pol))
 		pol->w.user_nodemask = *nodes;
 	else
-		pol->w.cpuset_mems_allowed = cpuset_current_mems_allowed;
+		mpol_rebindable_mems(&pol->w.cpuset_mems_allowed,
+				     &cpuset_current_mems_allowed);
 
 	ret = mpol_ops[pol->mode].create(pol, &nsc->mask2);
 	return ret;
@@ -567,13 +580,16 @@ static void mpol_rebind_preferred(struct mempolicy *pol,
  */
 static void mpol_rebind_policy(struct mempolicy *pol, const nodemask_t *newmask)
 {
+	nodemask_t mems;
+
 	if (!pol || pol->mode == MPOL_LOCAL)
 		return;
+	mpol_rebindable_mems(&mems, newmask);
 	if (!mpol_store_user_nodemask(pol) &&
-	    nodes_equal(pol->w.cpuset_mems_allowed, *newmask))
+	    nodes_equal(pol->w.cpuset_mems_allowed, mems))
 		return;
 
-	mpol_ops[pol->mode].rebind(pol, newmask);
+	mpol_ops[pol->mode].rebind(pol, &mems);
 }
 
 /*

-- 
2.56.1



