Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 456AD606A6AA
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqojdroy
Received: by kanga.kvack.org (Postfix)
	id 076DB6B0617; Fri, 11 Dec 2026 02:06:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F42106B061C; Fri, 11 Dec 2026 02:06:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE7F96B0617; Fri, 11 Dec 2026 02:06:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5F2C16B0617
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:09 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 387A440970
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:08 +0000 (UTC)
X-FDA: 85530818016.29.44B6A88
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1C372100012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:05 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kqojdroy;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972766;
	b=mwawnYKLtmwNbHRQ7cm6K3P1BABTcJ7D6Mjkorqec3xaoZMYPCpHcBaJ6ObmgOIUESdBaP
	S/29esSkRw524bVer4Xw87OTd8bg4jZqDoJV/UPWIkNeOWU/LhL6uwez5LJrUkq+dlzXcK
	b6qy54u3G+wsWb0W9qNEnUKNC4RSXBs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972766;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qeQ1BTcbIlMD0qwVy+9OKCZV+S31qQARWy9jnMJkdBc=;
	b=z5hsg8bfbzdH5JerelMeXV89Of8lP9tnEcfsH03JZ7nLJ4xtsE8Q46U7JpydfWGk0m/uFy
	m6oKrwM58peOi31r6FzmlTWX8BRuSvXGGuNoheM1YvCJhnxp/mMPEofo8obrAfbouRAOrW
	YBWS0kteSDSAoFX3GkftmX2n9gqI1+k=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kqojdroy;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D84F745F60;
	Fri, 11 Dec 2026 07:05:58 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972758;
	b=Cs87k6q+N0aTRW6r8X3I5yGc5Z6jPtO6j/PUwAZZ0K81V1F/RxKMJCzyqEv7rD05kEwe
	 nd1GDxGwNe2Khy+dix3cDEJciCOaYBwyZIkeUfct0NwBfTz2P6eipD8Z0EaLHytp67ccR
	 35439M4vCjbfL2cc1sfesLF+35AGrJYQY0af7KyUYtnMlqRGdiSgdjWT3oyOD5mUFJztB
	 8cP31C6E/q3waI7MoazsG5HNH70fGkuAcrTWFLes+y0YPwnv3CrRDUaEHmERqu6XJJcjr
	 UO7TZ80m8Bq36+0BH7ItDrbQXjS3VDMIGjoChQ6IEvm4yCKbvMnbgAflUfD+Q2cKVtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972758;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qeQ1BTcbIlMD0qwVy+9OKCZV+S31qQARWy9jnMJkdBc=;
	b=19ijA2ztfTGshN+eVqz7ZuRG3lRvstk9ye4KDY6mTLBwJhMfcEEvf1S/3+apbNkUD0Ez
	 /MUAovtCAZ/Ec5IvIyjRu/vfBTP8HzfHabAfflSBsmEm+qHyn6GGysDJipZWIsDeNnyJk
	 gh7YG/ahO3p2r+GtWWevPrx30ixYSM4z2NklzTKUAt/CfGkum6yrPggWqpmI3YnSnuVBQ
	 Itb7V/g7twCZi+UX250bLM9VZ40I+aDMEJtetYTE+oJRftlXfR3hx8+fIOEWUGfrRoPQO
	 MaLL8LM3xDwv0HJKPpqkv+dxS2bbbFLOSg4rmmYLJs/1eP8RFrGSr3C3n5ECF8005xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 764141F031CB;
	Fri, 11 Dec 2026 07:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972758;
	bh=qeQ1BTcbIlMD0qwVy+9OKCZV+S31qQARWy9jnMJkdBc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Kqojdroy9mhB4aLKTHDRQazD05bWUcjtp0GpGubspM+U5FPDC+l7f2jA/iv3meL+G
	 hVp7t4uUH6d8Tm5H+TVirLen3gUGgT7sWGyenYDxe60BtoLVdMoo12ow8rbgRPu7fY
	 Ox7hUqkQepvtv3K18fmapLOib1h33EvVS0r2ohd1y/Bt9xe9Gv3olUU8Qkm7er/rpE
	 DlOVtRJ2vARQ6bn8xAvrCYt46QP26t5FXVDv39HigFuELDJS2gFYR1BgfQGYVi9LX+
	 k85nxU3UEvfUIPBVvD5hn9/6HBLVip3ogeyfSt5OoRHqnCrw6cuDK9ZLoxxhg5kZXc
	 yQRzHFFWGHDAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B95D052640;
	Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:13 -0500
Subject: [PATCH v7 27/65] mm/page_reporting: report only free common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-27-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1075;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=I9bQBTT4HQte9hji3pg+hvDZq9A6/R2wFhZfeUGvn4E=;
 b=fQbcjDc1hPiOzG1IWZzwSnx2KOLbNttQWUo8XtzvXj5v7JV8VyFcw00j7Gqa86b/JXu1kVZCd
 HltbmAMoZ/0Buq0JEPAWgk5/mKzXY2EPouE+60EeFRCRCpu3GN+Kr1d
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 1C372100012
X-Rspamd-Server: rspam03
X-Stat-Signature: q5uw96raugfud673z1z9s4zy61wrpjq8
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972765-337160
X-HE-Meta: U2FsdGVkX1/ZBTB7PjWG/uuURAucBlPikX9ObJSE3DYqiJhCr7UMphqmII3XdPNoauE/dGuNeKnF1AokwGDSBMeBu27Sz8QBer9Ss7YaSocaAuqp4vyHfCK/21bd9nN0xNDs+OeEMQytrwLhdi4Q5h7cUHnHtGxDMxYOdzGcJagqWNEpb4peLxxd3PG+O9HXOtEeY8fsKc57ymA1lz0BnBCfEVJBlDH4kX3FPJ7yo/0Fdnxum8zuKs34Zyu5Hc55VcZGDAwMSOiaIwZMzlOAyHifaJ95F/er8WFz3vGnFIUBG5JzGQJGpAB2osHjLe1Bqn5PzCgUONYj0i0H3IVTSFTRYQuXWCflcopMfd3Kqszm+/QD64Na2LuCHAj3VdiWIrIo3NsaCAuhEKcLzzjMe8/dMGfydWVXBz3iHhuhoLJ2gyD7sNaOJnnJfjRzt3NMnuyYF1/+E70QHV6eDFwuri6wkG2/9DFhdNJ+WQgjWOBpnKH0hLRPFW2YuF89LaDYPaVxUW2mY8ItJI/cgB0SkReQJIutGaJMZfyKyn6bxKvTVGQvDw3ISUfcsAA85OT8sQSj6OPiAlG5VIbJhdR07GinKOS9y1w5eB52HNXdDdBSjrfjv/lEf9G58q3afeBw9kvldf8A7jOxYoPK5joQ7IPmGnViavNEIQLulhDdYfkJDi60mB1tHZvSwypmX4OHIEpNxSRpJxAZxikFmvuDbx2OavLJvgK/sOJVxooSSUr4QhYi42Hm9XNvfYsZ5RshXNANdMEQtsBPvCbBWGkQJ4Znrp3MvFXF0f/pzp92CuY3uQ41xgbXr8wRYeMLKPQhw0g6Y8Ut4aqoIV87yO40+4AcqMsjJiCEYn9ejvKDVpcT1+OXF9diVWUMIlwEKFTXvM+qra8GJgL79Kf2Pu2mlZ8W/8sBA7eLud0+36am+BRLhVPPS7SK2+WgpH86H+fL7PtEwDnpx3kix2XWWK3
 XwN01/9R
 2VQd7NqXJEO4kwhzm3izrg1k5pfZQzShOxbSF0RjFfqG5vIm7mixnTEYQXTgITc3DPO505SEibDSbChJseEVxsn+p7pgXksEmGyDqIlV0cEUsz8l07RTbuo4IKZGLMNToBdxluy/s8lSSvWvZ42eny2QQkHlxwNJMUwrARH74yq/VDzfDCRD5pa+1CO3YTBlBgo0SsYiKSKD1XVHs3JP3JLmjt4LuAzR/IguzDRSr3ZWnXvwyyganAeUfE4KXLEH57cxRz/mzevGiMNNVd3KqOCsY9zF2cjzCWYorVagiNrQcW4gflPcN1Eil78tMOehxVpEqwLpXCKHB2EJTcGAgBX39n0NR+SiS0seSPsagcHJmSD5ob5j+M/l5TIPL6HmHCeBL/3ZzSCHtgVtQLbkO2QxQ1gPxm+oh3lRfssuwYhIkJB56KhHgkODBqI7xm0vGGIdxmZje5t+5uiKGO7giWJl8TX7lnTydYNWAEaY6v8gcqSJxAm2nITbZjVqPD1MX/uR6vfCJs3lc2g+q8GoM0PIOFyYoHEjLGL7/72IqPR2NPMWjSMei+6q2bhKe0PPDNrOBRNvjbKYtyCKAp1R2J1IRasQmGd2TR4qktVmUUFwoOdqUE9HU+POpD20RXol3ncDE3RXAqDAJJ3JQdIj/Te2OIB3KbSZlgiy562P71XV3UiBps+EslwevM9C8PYbdaTz+616samQroYQ0hgvR7HaD+wz4k7uklNPIMaljF/m9Y49kPqc6JWlGW4FmIIwK8rxwNlAznMxVKLedktZ9UlC5WDbk0qmkoItPY+q7VAKQrIe8DPfcs9FjccX2F+xcWQfQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Free page reporting walks every zone and hands free pages of sufficient
order to the reporting device (virtio-balloon), which may discard their
backing. It holds a batch of up to PAGE_REPORTING_CAPACITY ranges of
order page_reporting_order off the free lists while the report is
in flight.

Skip zones in nodes outside N_MEMORY_COMMON.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_reporting.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/page_reporting.c b/mm/page_reporting.c
index de587be17801..1f4d46294647 100644
--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -272,6 +272,10 @@ page_reporting_process_zone(struct page_reporting_dev_info *prdev,
 	unsigned long watermark;
 	int err = 0;
 
+	/* Free memory outside common memory is left to its owner. */
+	if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
+		return err;
+
 	/* Generate minimum watermark to be able to guarantee progress */
 	watermark = low_wmark_pages(zone) +
 		    (prdev->capacity << page_reporting_order);

-- 
2.56.1



