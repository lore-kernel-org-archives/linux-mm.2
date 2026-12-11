Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2007A606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYDTDv22
Received: by kanga.kvack.org (Postfix)
	id B99C96B05E4; Fri, 11 Dec 2026 02:05:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B229B6B05E5; Fri, 11 Dec 2026 02:05:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 928036B05E6; Fri, 11 Dec 2026 02:05:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 595BA6B05E4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CE6BF804DC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:54 +0000 (UTC)
X-FDA: 85530817428.01.AF33F97
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id A2D03C0007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:52 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SYDTDv22;
	spf=pass (imf22.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972752;
	b=PsoW8Bo6CPk1x2surkyBjQxR0x/5nOMaYbTmDJxHgQWvk+VO7zOQNQUUv3INODiSi1skj1
	GZ3weu+HqMEKRtGRUbRflInLX5KoHGiYZpDYHX1w5aP1k/JmWIzH2Z/nOxCMwcfwQt4mbe
	0EN3y06Ww5Rp5ZzS6ct/cb0SbtQMf9s=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972752;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e9qapYsp9JIVQ077YgyqDRzvztMaeuEpuL3TZCH1rq4=;
	b=eDhyUUdHS2BRMyDuAr3lgnLaQ0v6PjWIwQdehWHtsyoaj3msxnfe+IjcgX7VibE4MuXqH0
	pgAiwUveZj6ZzyYavTxo8NzsdnHx26dAwHZK4NRu8PDgCOPTwEQWpfwsQF7QK+DPAInTnV
	/z6cLUBc9yOyp10KXgyZ9BaDq824Nic=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SYDTDv22;
	spf=pass (imf22.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2B0A645D3A;
	Fri, 11 Dec 2026 07:05:49 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972749;
	b=wTB8kam29Yo/gzV8FL/6weH0cSIZ4nml5ELdADv4YQkOmGO6iBQhPg6mo/Kjl88SVkLe
	 p9KYSLYX2uBf0+tgXrRq2Z/H+JXtG5dykAtsWr+Empy4oSI70T3kl5XFR2x64wcgPdym4
	 ZeMY/9N1Ss0c0KDNnILqn4IH1owxuwnOCNnv92U0qikK2tSlu0b5JOGpgjZuyWVo1qQFe
	 AjMHAirdO1nfWmKuSVrMVjgjY8tWVupCz7e9WeNtwfoezhVIaUzyVg4XtIfHYdBcdZCe3
	 T8RgaUWuUwJlLuKL/TaT/dPMEsie39/hKc/D9EY/42XO1nEc8/qL7C2fAHBxQXOMLSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972749;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e9qapYsp9JIVQ077YgyqDRzvztMaeuEpuL3TZCH1rq4=;
	b=U43atznwmBGiT2y/j5cOBMSMw/ob1Q6OboaPfc8rk+5IgWk9lkaCePYTyQYwk/PuMxaH
	 +aUuz6rd2s47of0YCNo6LwNtwY1jCJ1gR0weZ/CPdx2rvBpiZNGrLr3dNkZsgnVDkTwE5
	 biVGUNKNfMpAicr1Cj2N2dFzbY2ObvxhrCtvxStQv+JSTz+1xkdBW+3bb5jRvR3zazbMW
	 4WAySjyP1ZP54p2sjUFjL8yDu7m0FL0mWC4z2U5qKlEFV5S1h89eewphdNzf1Rvn6RKDF
	 07mLn77TErEaezLNoVMvGV6fV4WP7FPA+J3gctpYEbBT0uuk6J1WzoHB/qtCPrkgbjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C0C11F01D74;
	Fri, 11 Dec 2026 07:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972749;
	bh=e9qapYsp9JIVQ077YgyqDRzvztMaeuEpuL3TZCH1rq4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SYDTDv226/HY384q3Ho1PFYnlOLmX7944jX/3rk8PitQV/JJ8/04qJ8+xNkvUXi/w
	 r7Vqm5sZ4gjX7hGSpE+x5ZbKMSVcHYTYsqXeASOT2zAaugLXED/RDKJ47AqMh66UlF
	 qez5f0+7GHq40idmIUJ/SOjw4nYyE1HXe8RbZmkXUZOG6M4u0Zsx97nB6MZw8kwkf6
	 FIlebCGsbKt8y4VYvDtSJt5WXhnpxA9zO8fZnczKqI5Ku8/v8rdq/9Ft/7o0o0V2dD
	 p7Z0jWuajbmdpctrNB8f3HvgQt/I5RkbYrkpHb2li4Kmq2ZkAYC2gV8k3mPU1i5ztD
	 2W2gdB2hJawKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA2605262D;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:08 -0500
Subject: [PATCH v7 22/65] mm/mempolicy: don't NUMA-hint folios outside
 common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-22-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1010;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=AKYkSOI0VqDETJ3OI1y7rFOf92/dprmBgBCCwXYtnko=;
 b=5CDJ8YDUgh/DZN1KHPJQPvQXgq6JQ6K3efCfzTgDjAopvUFC343zv85m+S4V0zLQLjwN/90MT
 f1BeWj3IuqbBXahux7KDVvsvnNixa2HN7FxBB3oPcWysyfRDiFywMRG
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ajateoyas411pmpzxqcjcm9rwujk1s7j
X-Rspam-User:
X-Rspamd-Queue-Id: A2D03C0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972752-977011
X-HE-Meta: U2FsdGVkX187PUDuk8SLSPV9yCLpreViHMhpEXeb931xdA/Kd3rdqYqzXHqQkr9igAfMNx04UMmiGYG0R8j+BZLsvzSgrH5edptWqpehWdCLTvaagGCHQe3fQHi8BDP5i2/a+e8jRw0doeK3SUW9GGLGJ313NCHAflxGCzEX14/+KHw3nTIqcR+ngtyKoE7H7oqpjvysou8eFHF0P3kqlyDgP68KdEYEo+aCEWCnqFroUuAj5ioA1jUBHZvsomTodjnSd2BTADtLu7KWEIfCeYxtFN1oUXI+7jQLaiCYh6gvnDmmdqeGLt5jxGtse50wgG5LMlPkiatDuJqI8P4rpRg3MHf/S8NdgDHLYivahQm1udAo2qWq2VRaVDpiK6z81jv5DZQ8bI7ITBK1RPYALU/Jbl4Jj4IQwkvvjvkEYG1PzI0BxA7saUnpXM/ZX0v9PGQ4Yp5ZyM1wRq//UWwTL9+oxnatGK3wjyZw0iVSWtRoOwAcbpC9Wfxfc3eamNvqykZgK7ZxdH3wuxrBsy9KRj4w3vHFUbbtUwQdJ67+HczqrUgPnlCGRAkJFdltcvEMo0tNW8gFlc4IMMp8ghfhstpDHEyDpW/oo50377bZ8pQeFrbZQznBxPo26WDS80J3UVvg3JKQD5XYUjj4cD8jq34zU+GvIG5nnF3nLL/q8EORrRPf+nXzhUKjlyNfZ2VIpNTryG2PDFuRRDxEupgW1/VXN6nObQTfNaRer/B4e5jjxWWuelu0cCJRHFLJrdjmrLwE7XliB37mdAH3mc0ctNFCZJ9OcM0xredSeflvS7O7MgADTaYsiqxsb/jtlIhHCZtXY3vi/iFBWbS80MVgoxJXE1EYE7AvmTX1OZUPMhTdTrPSaxmlWx1rnqtKGOifq1RQifmJGOnfCQQPQ3u4J79MfP7C7oNFlM7nDU4w/SyxqA7A1LRMWzK6STasYKNUbCMbIMH7NGk11ILLciG
 UT7d0GBf
 DY5ShCv8gEUxi2HsboiBopQcxNuldIq8xjYS8mkbLbKbZcBWaS3fg57+JBk2vVxotMNCZg+bYK/A7z99Iok/7gfSUpan6FZ7oLg/r/rAzWps6iEJev1Z16J32Qc9GCgYmlvlI5LYFNx/SWbmvndZO7Ay2El9BQ0KSTMqQZ3dCUEGvAPQmpFbnnaCTmMkMHXW7KjIi3iqZA8fkiFDpVBlSNs5nYI2jfA65IynS1ihba4W2jNRHZ0xnddmP+4h5ruzkPDWjNsRPBmxB4GzyqCfjevZ82M6/ZQa6jfLOQ8KRC3tq9yTjjcMLhzW8AxWQItLl/T6LBg6kt7sIzua7v+VL4JLfonYbGNa1g/bpkbmhviYQKXMHcu1t7wc6H9ltGugZATEsL8WTCd2mgjIE6PfMf13Hl3RCnTa9TYSTzhklMxix1cWYnnMIUMK5OLejx/xxi0/fO+fGfoocchE6mwmBAiWMen+/0Q7hX6di2OihbCL3FGrfivgqdjajjN0UUwbhRGLX/YoUGyihCzmt9YF4uXGiVkOcDG7oc3b0eKLYATSsrLO1pmV1szDtP3QBNPgqlLgOen4izaTj3/tKo6q9RR351fHJg9pv1HBBsykxB6BYRIHZE50DZUQVAcAzTkUXAmm3RJkdBReDBih3igPV1OKua0tEvu7TheyUgCCO4fqaRH/T0wkkI4wgCTesqfAyLMcuZjZWlvh5z9Kn4s0ECCIzPYS1iyjgamXy1exU/LPtqOnqZOzJX8GbSxV2fh6qAxBlXHYCCnSaOqI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

The NUMA balancing scanner installs PROT_NONE only on folios that
balancing may migrate.

folio_can_map_prot_numa() already skips ZONE_DEVICE folios. Skip folios
outside the common memory pool (N_MEMORY_COMMON) as well. Do not inject
hint faults on those folios or migrate them.

Convert the zone_device check to a common memory check (which includes
the zone device check explicitly).

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 0bd4a02f4393..a0bba9f835a6 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -869,7 +869,7 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
 {
 	int nid;
 
-	if (!folio || folio_is_zone_device(folio) || folio_test_ksm(folio))
+	if (!folio || !folio_is_common_memory(folio) || folio_test_ksm(folio))
 		return false;
 
 	/* Also skip shared copy-on-write folios */

-- 
2.56.1



