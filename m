Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 121BC606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7KWpDNG
Received: by kanga.kvack.org (Postfix)
	id 35E046B0642; Fri, 11 Dec 2026 02:06:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BFFC6B0645; Fri, 11 Dec 2026 02:06:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13A556B0646; Fri, 11 Dec 2026 02:06:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AD2706B0642
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:31 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EC6F380905
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:30 +0000 (UTC)
X-FDA: 85530818940.03.C5DA6C7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id E4C1840004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:28 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N7KWpDNG;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972789;
	b=Yxvwtz5RjzzahhhrpNaTjYuWdT58FSMLx3QSTEv0ey+2+b5nLsBtpFpiOlxDXQ5Lm4tmmm
	wNJLk17DblHsbYZ7oaOXkFU3PLITHlKBFHzfyHcVOEhK4/4CfvpJCf4uKkMV8iyXXuDKWO
	3XJRAoISSpoPCjspBCOHuKHXhXd5GZA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972789;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M32jH92GfG8HyTcBBGm5WpI8pGVxtk1QIma022m/Moc=;
	b=ooK4Jwtujp0wBb2bXZX7tOiNCJsal29P0DQeRYGJH+CtUlrx/8KaGvNQz6+QF2LjoKWfaN
	6gU2sO+ga+Mq2FTz50E4B9WBNc5cej/ucKZObvGdNkoic4znK0OHSnGSTvIxtJ1fsA7Z0z
	mbdy52Z0arwRUkXTLWiwPTaRJednMkc=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N7KWpDNG;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2709D4582E;
	Fri, 11 Dec 2026 07:06:19 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972778;
	b=XKoxh6UPEyXJ1VzIhkeAr3ZzD1lYcQrOMKCHgLr5uTAYkw93bZBobdknDXPULwUpPRsr
	 Ntyq19pDwuG05A4/Pa8UmL1OkQVaWnKAf4mm1Oa6xMHY50y6w6kpqb7MpAdbdN7FowWyO
	 LsJV4j92g60RwDbuZ2EsiasmNVR2XrONqwUwoT2cr8iADjKlMjLTOlXCQG7SgSthhnOrP
	 938VE7LzI9FT6/A6bzq6ADOPv+IhYFuYvTPjW6bMPbATVTLhSXTmCvHejLtKXKtruluJ9
	 0ozLKlVYrEBle3qW3NHLKuhDW2oqDxyIMBF+JbdouLl9RyHzTfuG7dVjUzYlsPw2oWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M32jH92GfG8HyTcBBGm5WpI8pGVxtk1QIma022m/Moc=;
	b=lypg8SYXOGpplT48ixo6wKXGaN1FZTWJQcYjn09fapn4ebiqGcz1Ld3x2mJ/JXCP7JpR
	 dOYna8ctBJLvaP6k9mTnJMo87v4XltWyWRhTWSc1PEIBxvl6GD25+qXeN9SOlBBTIA3ie
	 umOjiCQ/Uz4UtvNOXAsd1C6/MuvotkLwXT4SlFWxl86y1eQTjLkd/2LHHeBky2028MsjN
	 H+Ed/HxN5zaoYMBpStjXKUqc3Rh934J6uoLECx4t1z3JqaT25KJOk7SjxZxj0w+Q9zEIg
	 cXo6Aufb5WG5zqseg80BBm7QRWLfmjZnpaFM+AhlbLb2AjsfqxdnuRbhcD91NyNg56Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 21B111F00AC6;
	Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972778;
	bh=M32jH92GfG8HyTcBBGm5WpI8pGVxtk1QIma022m/Moc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N7KWpDNGA27vH/rophNTVArHWdjAHO5BrPJLkxIIhmlCxaVfuO6lU4GB9Xaj6gQpN
	 PSrhGDbWuGuicH4Dwc04IKYGJUB1duX12loGdJKdfnb1P3IUab6SZPGubwxcIDZejj
	 g8H2jZdD/JyefopFUwu/Wx/URgBgVU4h6rGfggqrX6B8N9PyElopsVhks2EdUzwjgC
	 pjXsq9jhSJ1bfuXbZvv7Ay8iW5/kC7tWcTkLVkxTlFQSLzFo/Z/VuQx3lfHWF9xt8K
	 FwIJRFiHn9J27JQtlYFSN0Vt1CZorMsOun7MZmRBKZAVxBPzvXtlyyHfoJbv/PLEzr
	 kw8qGd26p7Sdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 046985268C;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:33 -0500
Subject: [PATCH v7 47/65] mm/compaction: restrict compaction to
 N_MEMORY_COMPACTION
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-47-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2489;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=fbK2hpg/xu2LJ5quT010+4EMZEvDRqpk+vUO8CKBru4=;
 b=f/PLGtKOsvqao1xjNMKZry0fULTTUxCGrgrEb8wA3qwtOP8pikkcrkCpDf3h2Mw8UZ4xIF50X
 W6V3VZWy5tFByHkgSRpdxyD9d8Xi0acz/JQIKj9K8DG6uL+3oc17JLO
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: E4C1840004
X-Rspamd-Server: rspam03
X-Stat-Signature: dzdj5jhga3zzt4bx5h17t7gqajgsgdw5
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972788-893484
X-HE-Meta: U2FsdGVkX18m6gzW1xiRkuUT6lIPuzsXD6LxR/bTJC6R3+jP4bXepidKca7fbB4eAdKsRAQDVfIyiKo6Dzd2UNB+b9Maytj+Wd9qcjHbvOiNvFyC1BVvAPLv+vFm0IegUuhgYITVHCIMU/fYkHhj4MXSV6kdf1HbN8HYgmDzpDPsgG/J3rTP7rjPDw5Et54LDo8NlKG9AuwiOmQi1glQCVzQWhDdFMBdVY3LV5RlVZUpUn2XyjbwcxX3rsOfzOcYAF5aUXiynMlN/Oqkjrh5PyQ2xOpWi47cvAAurIyb5fvirmO+bVJUztg9cPLuvzF8LqzJ47ECU5WnX1/gpHEILAEBO/bTAcu/dsAj8KSewsEj+VOtBCFnM3bPU/Ab7MOIsnnVZYguw5QAgo9j8x9mTPH52TFmIOargUlFdWLMMmP9nasrM1fRJulzyCkVFFJtt14EFBpbPUNovEi+kEoJQQFmBob5k/lHYyI4sdVkkP9ijAtArXPSAfcSEuJ56USX6jNVYFdAaCtU8oNeX0P+A/SIBFG0ZWFEUFlkuevC331vpC6Khu3jMLIAadI3jDewmavvK/BxmyKsi/8/TtvucWlIlY+Ft4V+cpp1wMz3eOWhG0b+8srewaDmhjuoyrZGY2EdTpMEQ1uYIWPhc0zzBhHVovwQ8KWxGGDLqJBKq49FUDg7QbB5bBMEIyQF5vk4CY3NEc9JWUb/XD8vMhZR8YnjMHCH5SqAypC3mhllpsRUkCTb3B2UFlcz/3NYSCb6mA/8wj3ZAgwS91fP+oPbgtbX6iB04nU15TGcO3jcISMqvCunVQfWQ6gFwD3NK++eQStTpdPJxP4ITIEg50SEuAZK2gfeMCdEH5sGJlMRfaPw9YViGAxenX8G5sJCvVNqPQQdG3EqbdF+PvbLmd7cgPq6kt9Xv0yebRWrd+y61YrnoV9WShHpD/Zkaki4/cEzKVlCPkixsNJMESAJsVI
 jYz7IrJ7
 T0YEGKKXIWmJsO+CZlY1HpA6FIyt25dtPInf5inF8LVn6pjbFQMu++MfuSlmY9AYRnbkapxGHx7r2Smr1qXqy6D5ef2LuvxwxSQLw+hlnE6bBsqQ5RURgsVsigQcZr4p2dnq4vHWe5ztxV1lsoVqTIPbyvfYvc3Y0iHeTqeoQcR0BDIyHAkKHpWt7u6k9EZ8h7F8zgClS/zFz+mofRurrhahbviceBuSfiB7E1qDAuij3xmZzpWdtoz0Eb1vB2lZYvZmPKyltIA9MGmP+pr/oWDZr8HQKI06A+dQeKCbelY8oFAwpUssyInEeZUUVkuT9RZpJizxoJ6jVLxavVh8Z1qW5BMziqPvIoTPYNqJ5qjw3zZV0GiUU5lOOmaxWVbTcEC71u1vp5hVyVrhPQBi5RjyrYUc6HkcDfC8ODimmU0sXuKb8vaEqZ+HI3qSTjE7XcwiN++BBC6NPQHgLDceY+sT3My4k7BFyUdzS75aEydGiAwyBz7y2r0dtpmO/MIhOJ5/XCMyFn6GoJMGiRqLs1srvrriUDEU1P/JzgGIqK3ZUnRT7hiKU0uhQ1YF3NWhMPQuTzdT/ud1miVnHz95w+mf/W2QhfLmX6t0lPbnH1x7KkMbvXoEHHF5IffVk2MQJVuBBGuMoEF1CxCXxb4MNf01vUOKFeugIVoQg2IpAz2ffQHKZIzGuasixbgqXXcSOHVTv4hGb3gCC/PqSRlKt5n2eE4ID6+G0PP+oMe+/1CsuCCpgMhXILm223nTrUreUfgwODuAZ/Uw8TrdjmIfPuka1nMozn70pcg0hi6dfwrH7lPhudrXKsqdc5qVoTkG68Fvj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Restrict compaction to N_MEMORY_COMPACTION instead of common memory:
  - compact N_MEMORY_COMPACTION nodes for /proc/sys/vm/compact_memory.
  - start kcompactd and trigger proactive compaction on those nodes.

Direct compaction is unchanged: an allocation compacts the zones on its
zonelist, and a private node's zones are only on its private zonelist.

nodeN/compact fails with -EOPNOTSUPP for private nodes without the
state.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/compaction.c     | 9 +++++----
 mm/memory_hotplug.c | 2 +-
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index d59e9aa831ee..5bd2cc67555e 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2963,7 +2963,7 @@ static int compact_nodes(void)
 	/* Flush pending updates to the LRU lists */
 	lru_add_drain_all();
 
-	for_each_node_state(nid, N_MEMORY_COMMON) {
+	for_each_node_state(nid, N_MEMORY_COMPACTION) {
 		ret = compact_node(NODE_DATA(nid), false);
 		if (ret)
 			return ret;
@@ -2982,7 +2982,7 @@ static int compaction_proactiveness_sysctl_handler(const struct ctl_table *table
 		return rc;
 
 	if (write && sysctl_compaction_proactiveness) {
-		for_each_node_state(nid, N_MEMORY_COMMON) {
+		for_each_node_state(nid, N_MEMORY_COMPACTION) {
 			pg_data_t *pgdat = NODE_DATA(nid);
 
 			if (pgdat->proactive_compact_trigger)
@@ -3028,7 +3028,8 @@ static ssize_t compact_store(struct device *dev,
 	int nid = dev->id;
 
 	if (nid >= 0 && nid < nr_node_ids && node_online(nid)) {
-		if (node_state(nid, N_MEMORY_PRIVATE))
+		if (node_state(nid, N_MEMORY) &&
+		    !node_state(nid, N_MEMORY_COMPACTION))
 			return -EOPNOTSUPP;
 
 		/* Flush pending updates to the LRU lists */
@@ -3359,7 +3360,7 @@ static int __init kcompactd_init(void)
 {
 	int nid;
 
-	for_each_node_state(nid, N_MEMORY_COMMON)
+	for_each_node_state(nid, N_MEMORY_COMPACTION)
 		kcompactd_run(nid);
 	register_sysctl_init("vm", vm_compaction);
 	return 0;
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index 9c442ac0f457..b21b8aa9a3ec 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1237,7 +1237,7 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 
 	if (node_state(nid, N_MEMORY_COMMON))
 		kswapd_run(nid);
-	if (node_state(nid, N_MEMORY_COMMON))
+	if (node_state(nid, N_MEMORY_COMPACTION))
 		kcompactd_run(nid);
 
 	if (node_arg.nid >= 0)

-- 
2.56.1



