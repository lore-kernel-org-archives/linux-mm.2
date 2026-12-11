Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B61A606A339
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y588thge
Received: by kanga.kvack.org (Postfix)
	id 755026B0631; Fri, 11 Dec 2026 02:06:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DC3B6B0633; Fri, 11 Dec 2026 02:06:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 558236B0634; Fri, 11 Dec 2026 02:06:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 20ECA6B0631
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:24 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A84DE4094A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:23 +0000 (UTC)
X-FDA: 85530818646.21.8C4DECD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8279540011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:21 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y588thge;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf27.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972781;
	b=miKoq9K2RI7BgP2SbwVpQ46BsptL2/jMlXwLqYcNUfOW6qQy2jD4HxMVeZUmGKr9eE3sWE
	RaQXyR5n53KeReJgiwMpTmOLBIWMXUFa8EqrQdcMM7rf42nk+51q/2IVazVt6J6xDxZcOE
	yH5QWFoVJ6sRZIr+yvlBd8UY++WPPT8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972781;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VL6VqpeV/zy3vyMZPuHwml8MUqkYBzM05BCrVUylBDw=;
	b=yxtJb+yVYILsvpMwiBqG6qzprvFvxIsStRrspLGXNIi1AOMUKLc9ZWuZmI0H/U21Dci1y8
	8cOVPdk8NWTgTkgJaCWzj5g5pncDRpHmG8pmlG7ReRcxhg80hJN7VeZfLu+HhVpLCBuP/x
	Y6k7aAuuN9GD5le+uMr8H8GE/zSt7ks=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y588thge;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf27.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2F27F45E4B;
	Fri, 11 Dec 2026 07:06:13 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972773;
	b=nk+heTXwVrhJA23qT0LfwlJu5o24BEeYxCwha+GGXNF/0SUdwgLR3tVv3l0mgXsfLN/U
	 ucJVqtjifQXYCzRcCKpCJw6Bju92P++Li9Q3zR0r2kITrHtsEXiMLV/xDnLsenipbXWFc
	 Gn9b6r5KPSCrDvRJsBQbL4P3rxL1SLxusWYoDz5xxoCkONA0F/4nO7RJEXyfgcEi66Tdx
	 NQxgmsGzi1QkMk4WDlfe9lZsvsd0wqH1CaeC+X/7I9wPxtmaW9DpMS6B8RaYekHkWv6Zf
	 WW4CSYsvqVuVYj/7Fq1qJrT+yuTU8Lnb87CzJk0DE6Ga/yYKCBh/gMVvbChfByFFtLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972773;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VL6VqpeV/zy3vyMZPuHwml8MUqkYBzM05BCrVUylBDw=;
	b=QxQ30ZZN1cmHZfmOCluQLJsJdriOF+RMcGrHGN/KfwCwodgkL1P39qdRooZ45Viy8/5o
	 NYKa0d+6SMNrTan5VmyASjsqckdj0An91BXsbCfkFtcqGdquXgaSI8l/ehvRTi744K73s
	 p9rZfoITKX88sXzX6xB9B/qg0xQTQXHVDSB3jRZZaBeKFyGolCOMEVg4dRsKzC+3iMRac
	 LY//1aicrmuYfJR3ZU35t52r2OuEOy8hxJc6AzXQysm6R53aTRLt8+ULN/LPX0m6P7xRB
	 VI0GIQDSrEtISnYd3A/FFbUyvr3gPlJ76YQ06uVObB2r5cgoBQvk4KUCOvWOFgusaJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B35191F01578;
	Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972773;
	bh=VL6VqpeV/zy3vyMZPuHwml8MUqkYBzM05BCrVUylBDw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y588thgeH+zUwcCdv8dYnld3X1NO/A1M5aTQFR1D2p0R+roKkXZq4VCQ6gXen1sON
	 VDc5YwGRPPL6DFZ1MpeW7sTDFVpT7ppCSFPoHGleiXApkfx57pyFJOFpweYZyszSdr
	 fSGXmWEQxTdzj0iL2JG360y8n6j53FHJ7ogkO0FX8Rvft2xXW4hxph3a7ogOk71ndR
	 otCOemRKibuhJqwN/W9oipL7Vd7U79rsw8FknNS/wvTvAiVFxxA1Bss918SaSX/Qd9
	 ARw25YWDwybhMDTv3X8rbu8FQV0GSHF1lIXSaSYm2JhRRboBKn9padZ/C0nHNlEVvD
	 00gGz2o2pCf/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68B4B52693;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:35 -0500
Subject: [PATCH v7 49/65] mm/vmscan: keep kswapd's MGLRU OOM kill on common
 nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-49-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1491;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=9b8o+dUo8zVRQemvojlJpCebCkfD6z5CJ/jvi0SUf7k=;
 b=I1pbT0voxKEXCOsxCnha3bs+XZYBa46vlRDl/cLWWr3NFHywadcoLHunWErREedE2zvyxpGh8
 Pc7m9OR1+NmA8aPDv6SE4Q+aN3/umFARwO4A9/TaNPBcV/d6fUQ8HEw
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 8279540011
X-Rspamd-Server: rspam03
X-Stat-Signature: 6e7w8ydcuaofixo6wkoaikozmkbiimzr
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972781-965656
X-HE-Meta: U2FsdGVkX19emM3d0Cc/W+vYGGEKiA5p5D57OCOMG6Tfhj+PKPZzqgWJ+DW3jIitb7YvXS4Xb+dylcr8F2enFgkKCz6pMG11AW/JdYrOhgtyw+mg3s5Z43MroMXKSkm7i3Ccaed7kK4tBLovxCpVF8Bru5lVjW/uOfNIxyuWXSnPvn8N5MlfKY4iuNL518yPqy3gnNsiXyXOM+btyKhgH7s1mSDmsMss9rUJq6ovKqtbVWnrbEB5/pY+oRAzFBxN4Spy9wMu1AEHA5PlRezZXm7kzYhmWa8cEAQ9gxDvyiP++wLyzJst/G1I40OXZ43xLkb0x+QydjVpVRDU/I65+LzLEOC+qdOtF/rfNCN/ha0fjkOif5JEAx2V8JIOtcZkL9u+iKfk9aHNMGrz40+0X5To6fg8beDb0O8lCFTXJA0M4PlwfoOQfQm5tUi6bfRNjbjikIcbyJMlIstca2SHgp5V6XMB4EfnazJWltHblBBwDeGKmqlPxo9XhucfjGJ5QFrsr3lKq9TS/Y1M8fBsxADxN4gqRJ6NbbLkFxYyc5K/yWZ5EqjFY4SO/33hP1cazLsh4Gw5M4aiPqqH4VyNQlCptPn2PiQaTnnN9U+vXav0GB/trdSGoV+Cp6YrJTi3JxH8a/pyDkdn9oS0JS7kg39O/46qbLx2p+34UDie74ETu7nIRPx6+AFv184+QRUp2Bef0uwYTCA2NUFfE9I5asoHm7DO6CssFenLj2Ipk7nQ+wp8sYWfnspV2sUP8suQVEf6VQdBH3UuTjY17P1hwGat0ksKVhtNfdUPTimO0TxQbEtoFrbastuPiNEUq3TDo1YhtCUEou7uaD5gQqkSBksoBkW6PgdGs312c9Q+QKVnoufwd0Crio3aovImTv2S5kNdQmvN9qZhWh+yP2Nz20tDm5rQWpa88qa/19gnLp9zKzlWI1IqqoZIqPwAiuVmn3LzqqNHZjc//z7JOs8
 3L68BzAS
 miTxIDMUuE66bT8i6lZM4LU0gwXYB9K89jXXmtFvCZU9yhrahHT6GmUcIuj7JmHCL+307dJo79QxY1SN95dc1d1POzXPXoHqgHQGDDChB3uf7ButX+S02k3x1Kx7uLbIi81QofenNi2fpbKS3MbRU3YWG7pQRxLkZpeaJYDMrELqXoOOBHrKV/+cGwDKjx8mnY/bS3E7g3sonVrFV2wq5oa+gJByuDkQCBqU3Q+ayBDFCMhpCVa5skytg9iCVuLK1SvexlUibknL8RHSUFMjxi52bHtQBx+L73sJ+dJtdweCjUSEkXh+F/jeVr86hbiUbmSHxkAo62d8wYAHQ7WoUiCuR1ONu7zF9IdBfbwgJRgA9e9wyQg30IWeXiTqC/Dvv6KHcLKzsxbRiE0uPPupg2TueTl2zhrN3dWYGm1dpAkCzcfAROlrApnxHFjNBtTtQI4F3Nn+oLP6p3WCxXB4ChCKidAGKM6ZWjm74PgOdF43MnR/7gqx+zsHD8Eoh0Xw6fv+0cQumkNsRFxh0oYPqd/5UL/9+mb/oS6ReHQ6F3pAXRpsFsztYGyBY16iiSG3m99EqH1CdLbLB9vAHRVPHPfXSTGt+OjdB3Gv4RqUvIBqvALYtuA5LFE9F6Cq2gONyB53tjmkN1b3NyIO4eYHnKah6QPxlHNZAyZRIcXMCXo/Hm+UZAbbrt1q9JNKTBdIL58YH0kTa+EQzB4AEMANH9hqUaepViV0Zgem9xuY2USdVBp5A/aHL0aVDxUuiG2AmKxl2TYe9KBds8So=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Private nodes that permit reclaim are about to run kswapd.

With MGLRU and min_ttl_ms set, kswapd invokes the OOM killer when every
generation on its node is younger than the TTL. Its oom_control names
no zonelist, nodemask or memcg, so the kill is global and the victim
need not hold any memory on the node.

Exhaustion of a private pool fails its own allocations instead. Gate
the OOM call on N_MEMORY_COMMON without changing aging, reclaim or
memcg OOM handling.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/vmscan.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 16e09b04e34f..86c9589fa08f 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4578,8 +4578,13 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 	 * The main goal is to OOM kill if every generation from all memcgs is
 	 * younger than min_ttl. However, another possibility is all memcgs are
 	 * either too small or below min.
+	 *
+	 * The kill is global: the victim need not have any memory on this node.
+	 * A private node is a fixed pool whose exhaustion fails its own
+	 * allocations instead, so only a common node may OOM kill here.
 	 */
-	if (!reclaimable && mutex_trylock(&oom_lock)) {
+	if (!reclaimable && node_state(pgdat->node_id, N_MEMORY_COMMON) &&
+	    mutex_trylock(&oom_lock)) {
 		struct oom_control oc = {
 			.gfp_mask = sc->gfp_mask,
 		};

-- 
2.56.1



