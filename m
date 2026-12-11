Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F6EC606B40F
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2L8Gacn
Received: by kanga.kvack.org (Postfix)
	id 3D1056B05C5; Fri, 11 Dec 2026 02:05:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 381746B05C9; Fri, 11 Dec 2026 02:05:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1FBF96B05CC; Fri, 11 Dec 2026 02:05:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C9E636B05C5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:38 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3331CA865A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:38 +0000 (UTC)
X-FDA: 85530816756.19.D92E380
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 169B6180010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f2L8Gacn;
	spf=pass (imf24.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972736;
	b=kH2i4HyRTnFodc6BLENb2wiUwakBalJkMqknjkWviHvtPQnXk1o0v5YIUyWi2uqou5UOHd
	iCSZOkvEhu05NEqWJYGeVUohw6ghx0eyW/zB7NG4NRN359y24WJp8N7ofqTeiw0cGUkPIe
	A/sB5gM4CEbeHf4bekhEGvuQ3rcXLt0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972736;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gyhtQqWT8OHipB77ny7BjGp/UwSRJNtC/pHbNjF5pZk=;
	b=Ps5auyh9Q6uitwAYx8PHDvCLByn4+gDp7NIcY1KRxNceItHBiCLQN6FcSlqx5fvrPj/M10
	MEGeYhS5hLS3L1YXgNCTwq/c2d1Eycor57NjUFv1va62uxTBu/QqUkuIpFRDRRTlOXYZaf
	btn8XIKR49Vn1tKSQYXP01ohciGKQgc=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f2L8Gacn;
	spf=pass (imf24.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60BA1459FF;
	Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972735;
	b=XTZ+vuVw+Xgo+DGLKzJFlIW4KDB+6uFdLs4CggAFxg1UD2zlPnogKGl1WgDdnN6S2MQW
	 DtQ5MCTeKXXrS0+YneFLy+RvR1VaObRLrrgt5BxBVhI4zacn38rj/kUlnbwXF+dzL24c4
	 pabsbXImKsUnXxgtItzGTkDH0l/HhZyIhzRJUuqjcpgms3GAYssZ7Fz2DAZVyYq62X4sg
	 SYEZ/g+c9zFKA1lzUfqgM1o4+ihm8TegkEGmvy/71KVVWOLTQf3GROUfH9niN1XGy1cQu
	 LJmhrEM9MQhazuHFnv1Z8jepVxSwjfR95KJcAnHe/SUtFjLdBNxRzjbNurdaYTYy6lA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972735;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gyhtQqWT8OHipB77ny7BjGp/UwSRJNtC/pHbNjF5pZk=;
	b=OAutOhrxfp5fVmx+KqUOivIs4odq6d3rLispeUWUacpPHg4TbwKaM7ayhf2h3loljoP+
	 tcI8YLDXLUDMr6GnmpsKJopqc3LmXvnlpgpabXmn5Nvvux2ZuFYTkV6cliWlnoD53IpPV
	 HWcLFBc0TkEgMMsbHmSRM24HQByzfebpGL/GBZ4yp69F+LTzUSDqvivoIDeKCCXhdztgL
	 xMrnJ0Sxp0NlsE5RJ146HLG/f0ZobIVYLwDwoNDtkg9r8XqEokgBvWUlTsDy3wjjhwN5F
	 cVeWqgcxj1hmaRVxc0h5MMiZTiTVtWcwthRj6+ABdcWVu3F6FN3i5TAgFA8R4ABfDRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D7C3F1F00ADD;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972735;
	bh=gyhtQqWT8OHipB77ny7BjGp/UwSRJNtC/pHbNjF5pZk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f2L8GacnQujhuqJXBtxz3RkpXyuyy7YSKq14vkqNkPW05gs+JAfAdSC0kXdUfE3Un
	 FT1WC9OVLhxso43Irrd/+6ZoVCFDYQgVpoG7WZM1GKHSJMyuQu67EVY3vPRce8r6s1
	 mZub0CrZSVEDdCRNLcnIoY+BtkrsAFTrKRSyj2YpBimqdOYXnQ7v0F5wbe5ibFIuMS
	 e3SwlQ15Z2DUL3Xzqf4pVReYVPZtu1uZ9y0NE5H+TkVltWXkS2RWNQ1UoAaOSlBLm1
	 A64rB7/89Jw9uwE6LP9Bu+vcAXprupgKCzuE0VjASfaKxNp2OVeyT5qEYTKzv/vm6O
	 6JaesYUJZ1dFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1E5B5260B;
	Fri, 11 Dec 2026 07:05:23 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:59 -0500
Subject: [PATCH v7 13/65] mm/compaction: restrict compaction to common
 memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-13-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=2217;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=PY1+rJ/Ki+/CdifDuNPRSaWUeqv7r9QPmmzlW55Jscs=;
 b=t+y63RVxjXCrmaBLPlHNoSNJ+hLZ7MFg363uiu1F0Js7tmMMlPZDdsdtSWSJsYfD3qg05fQmw
 V//gky9qK5aAGcRCmykWii3Aue2eqP4KB5A3sTJOiauxSWuk3rSXLVt
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 169B6180010
X-Stat-Signature: 17xix4y969767rouqzm836j4pj86us1k
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972735-559526
X-HE-Meta: U2FsdGVkX1/fWrGedN7nlmwqr3AhNSoRy/qEUPXHLKEx87I8pR96lsIBBcSwDH6aACAcLKYaN1V/QgtM7/9XYQy78aTujhRZbYJ9IKUFtV0NZ9XO7xHt1cVztsIiSHDEFSTlNyX99lIT8qBPWno0DYdssWZBUWOUo25+Z6eR0N28gHAtpjBIn33sqpW1g1BGFgDhNzyc0vmh0L5WUgETu0A/jqXKu37QNVL1xhiX+h+E8C6X0YPY1AkG7kIbTujA8iPoOUD8X149WkCbTTiX2O8+aY+CtgqOybA1VglpJQDn6fGj5HluGTOS3sLNu+duixyeRR9iRgwTOK43IkJBJpY/VQUTSueQDvxjgk1AdbZ+QbUEYgdtrrzECGWJCgu4EvAaI66K9+Gsrb4I1dVGBaSVu3sbGDEo6wABMUlIkrlurWV3wHV+xBcSHxchSQg1rHMpAk9Zpl3gXLy0s+chR0UAdZbYIbunLrRs2eoLNkY/TJTCCZS0KAayS6CJr7mNE5m/N2mdfIV6DjLE5cFnXNpkSDUZqn9a7SjJjmlORIJJI2FbV3z2v4iea+D92oXI5yyCiP8tMWtmHFe3eHA+Lkqegmu1R5R6S6nyA1r9DzSPRzdWDL+KzgEq+weYxjR9XrRdLuO6HhM0X2b1KOpke09ZjdoCp1B9wzL7R/jmJD5osrTgXu3sJN9BFyVIxViYvRAuDGzCVDKE5/saMAf87xfkQCeSTXUxoGgNaz67Pf+wkHxtELIibNOKmOoRTEL/ukxv+WkQ+0e8/HgH99LAK2aTEPBUbOahxsrkxgqQEwPW3vuYNyENm5HrCEp+lW4DMOW5eOCvfTkN56rstIUYEzi1zGXMhU5n+p76f/vvQpqAlj2v6cyINfL4M/6BwIcX4La7zzbVkdle6G8WR/KMy902t+Vys0I1muPpPQhZ4C9jgTs5RJ28RwGBGTYhT51OcFJ3eIwQj9YVcMo8i95
 I2df7p1D
 Gx8gJtsFQq0XqP4BiLFU6Ec7LwCArnacfDpH7stG99OiNqsocowUl2JMrhodObMj1souopk2vKywMgP6XyV16/b5449NqsqHROuZ5S9L9JIcQHEaNjPPmid++9VcJbaloyquuPO3sysvGPORrsFLQqPLkRVMfarxhxuIgZFAZDU0/zKEkHqqzRDPqM9vMIhzwZ7x+v+dRQ7mrcPgBGn9O8xsPdBewDbqYoxpxGXZ3gDX0nMGkcQ/ico8uS8OeDYyRWxtVh2wQobAv1wNQhaTa4r18qYmEzTwUU32oLUKnhi7cZVAseiXmdTFEHoyws0Iu5hoUBikI8/6dAVgMgMabDxoXGnmqxYTnMT0biNpq9W6A+l1CWsKYkhm5jM/RNErghH1EtLQbbGM45ZDVD5RmM+towXhgVKPK812Urcw4nD9V+Gw20aBSj2x3guBz9Lru1EOtqtJDGXx8QLxeUcmPJPnJ05hopNzhvHs6/hytB46xyrwm3JadjCrJmvV8q6DvG55lyC4Q4tpNFit03MFtm/rVkcCKCumx6xGRm2yuSE7wrMSJsfFC930JJEq8lgXtzO/QpFj4b/1sYYDAIYQg//4R69CmGFKZphQjGzfdmwg+DGrRT0t0cpJFxce2NZGMJXn15irbqv5IQ3qEhIrXUNcM8mHOSyK3DK5W4agYz0iOtuyNbYbCNu9ON1neqR6Wz8MFOe2WWv27HEAEfBudbGhgmDy7pYNm6MLLbMvAoxk49Is4LfCO4DDUvQUPrjo+G02The+ZFPrbZ9A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Compaction serves the ordinary allocation domain.

Restrict it to N_MEMORY_COMMON:
  - start kcompactd only on common nodes, at boot and hotplug.
  - compact only common nodes for /proc/sys/vm/compact_memory,
    and trigger proactive compaction only on common nodes.

compact_memory and the proactiveness trigger walked every online node
before. Memoryless nodes have nothing to compact and no kcompactd, so
leaving them out changes nothing.

Direct compaction serves an allocation from its own zonelist, so it is
left alone.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/compaction.c     | 6 +++---
 mm/memory_hotplug.c | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index f1b2060eb201..99c58dc9e307 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2963,7 +2963,7 @@ static int compact_nodes(void)
 	/* Flush pending updates to the LRU lists */
 	lru_add_drain_all();
 
-	for_each_online_node(nid) {
+	for_each_node_state(nid, N_MEMORY_COMMON) {
 		ret = compact_node(NODE_DATA(nid), false);
 		if (ret)
 			return ret;
@@ -2982,7 +2982,7 @@ static int compaction_proactiveness_sysctl_handler(const struct ctl_table *table
 		return rc;
 
 	if (write && sysctl_compaction_proactiveness) {
-		for_each_online_node(nid) {
+		for_each_node_state(nid, N_MEMORY_COMMON) {
 			pg_data_t *pgdat = NODE_DATA(nid);
 
 			if (pgdat->proactive_compact_trigger)
@@ -3356,7 +3356,7 @@ static int __init kcompactd_init(void)
 {
 	int nid;
 
-	for_each_node_state(nid, N_MEMORY)
+	for_each_node_state(nid, N_MEMORY_COMMON)
 		kcompactd_run(nid);
 	register_sysctl_init("vm", vm_compaction);
 	return 0;
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index a599fcad65d3..6b6873cfbc5a 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1224,7 +1224,8 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 
 	if (node_state(nid, N_MEMORY_COMMON))
 		kswapd_run(nid);
-	kcompactd_run(nid);
+	if (node_state(nid, N_MEMORY_COMMON))
+		kcompactd_run(nid);
 
 	if (node_arg.nid >= 0)
 		/* First memory added successfully. Notify consumers. */

-- 
2.56.1



