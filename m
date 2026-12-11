Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 094EA606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6BpR3O7
Received: by kanga.kvack.org (Postfix)
	id 13A166B05E3; Fri, 11 Dec 2026 02:05:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EA396B05E5; Fri, 11 Dec 2026 02:05:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA6486B05E4; Fri, 11 Dec 2026 02:05:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B41826B05D1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:53 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D8D99140914
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:49 +0000 (UTC)
X-FDA: 85530817218.01.14FB8DF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id C54A71C0014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:47 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K6BpR3O7;
	spf=pass (imf21.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972748;
	b=63+tLSStfU3lPcT3RE5yLrheHl7fMYkxLV+SYJUIj0sARPaxW5WAig/KTNLcx7gIJ5TEzw
	LcwzTGE3Tf7CNyzkZomN4k6JZXXehp6R+T7FVLlcL6ToXdlvn1/qtrtjf0ZtPGMAjYnRs1
	7JWgJksJM6aH2uc1N5u6iLiraMclxns=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972748;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kqWD4qzRbNOTj2OxCrdyFjv/U57LhwkJ7FPI6HbNABI=;
	b=I3uQ34WPj8lSiumMg99n/V73Ick8fsY9g0UMqaB2u0EQKVZEWNJuLr0p9UuXi8XgxFlq49
	5+Wo8A/tvCNF/GV7/PmzsR7Oy9lYUByAaBJA258ld0z9NrYFbdIJ9aIVwpY62cGYUMYt2y
	Eh82uAODr9blUgljI+UkQyumsBNri/k=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K6BpR3O7;
	spf=pass (imf21.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 742184360C;
	Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972745;
	b=V1yQHPmoLVM+s6n0G0eNQ7ZmSM/iQ/g5f3iB+IhatkJWfGDgqUz2ZprxDJrhv2fb7yF4
	 GxZeKHv2s5XPiPl16KP8PH+yQHlSvEtswf88JWcHtIXToJKv2a44UlUcmKXi9t4MwkMSO
	 RpPBWeS7+YhBXTayZqMt++a+2CrGGsVw0Wdq38ZLYJNis6gW/XO9iQuTJxJ4et3pQi5RA
	 7BkuyBqmOhezR/c15g+I36Bap2urRMdGUMV+ayja1bWoBEUh65o3UwFjFwspz7nFHm8bG
	 gsVi8xAohXKgBY1aAyCrS5MxgzvVjupINgU19mAn6aoM19aWS1YrygbwRrSO/IkD02g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972745;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kqWD4qzRbNOTj2OxCrdyFjv/U57LhwkJ7FPI6HbNABI=;
	b=yMyt6Pxcv2Nrf5ebrw/jPS04/VTagdbp2HjrfeJ6HGxxrbH+cwjuUodeEHZEYZZIJsm0
	 mzOR6uTXYPozh3mSEgVfk5hL9Aqcp4yus9C8yJbSsCjxpzzH+IYPJeyLOqco3aPC+RjoB
	 3w85R+f6pR/BVL3bzK+bctFuwlTjFsNO99Wmbi9nYd1MnlKQrk1dynHj8FMB8eL3gHtAp
	 aZpfw33TuTcCidlSnEIw0HcEOZ7UChfliMH9sFiz/06qQY7LFZ8/+8BXGP6wIJV2lc2mU
	 Vt37aIL4Y9Enm1hcaRC9ducKrBiO0NCvClG6DSE5nPdBiQMzzlpwlof5CxEdf0XJNww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E42A51F02824;
	Fri, 11 Dec 2026 07:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972745;
	bh=kqWD4qzRbNOTj2OxCrdyFjv/U57LhwkJ7FPI6HbNABI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K6BpR3O7Sob3IO8+Dv8tctsleDCioThNOpkvYos26eMeRnX4w6HyMJDvBAuSm+3u3
	 YQBkwLV6JmGDl6rMQkrz18BVIbFTRD1A3pG4MGh0v/YvFCWx3228QLqFNx4vQQRhm5
	 6KkbN9Nj+kCzJGwmZbZzNkKL9eKFHiPQo0/47JkJBpCwk3lmzDrfh4M0WL0WvG8gx1
	 PaBGVo3i8D/X2R400fGPLvqjySLz9AkKCzA+R7B55cDfRsTKyoSuCTIEPkfIehdBUQ
	 BWi5jbarGpbSfLrehuBaB06NgHVUEuxb3po1lXR5ycGmmfpQrNCCVRWwfxgFjw7ZQ1
	 EjCbuduM1ZJsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DAF1A525DF;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:09 -0500
Subject: [PATCH v7 23/65] mm/damon: restrict DAMON-native folio operations
 to common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-23-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1598;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=QmXwcmDNfhrXTijtB5JA3Fgu6J8/KO0BfHGQ4pfP1bo=;
 b=A2TGVaXves1RswTkVWf6PJrIZ2e7aPYcG86GUMbnhexx5+PoOihsAxgJc5HiPQGvCEfBiDZj2
 l9GpdXiyp8pB8i8AS84uXlarNhQxBuj07xrGLkOSOTIrRBldhzHY26F
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C54A71C0014
X-Stat-Signature: 389np1s8qx17ayq6gw7fs11ibxfai7xu
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972747-738853
X-HE-Meta: U2FsdGVkX1+51n5HofdL3uTMFN9UUY1DtSV0Xak+zm0xcU7ABmRmEDvG0XwO07KtDwg0fEuA3CYxn3WpcTEjvTlJe3LGDRmLle8VCNc6xCLJsKTWlPExliYJUrT4JiGJgpxvTaD/mXfLtjxcOlp8jE9YFfBOGYE86/7g44t7wcZAuFIeqZf4P13dnN63uWu72MxCguhcFEkteigHt9LEKQS31A+O0WpJQGuJFuHOth/srn0lxlK11zxN3mJYh/4J3iMyW78FW3/8HvPkrHVZ+GOvyVqL35dlRynygNr40YvtGP/pH2Jhh5Zr02Uzy/SOpz04MR6PaYUNZZxmikeKsobVQbFh0RZqTQxt/SrwRqmkMF7nmAdPyJuYk2mDe7Zz6p4S1ooOzje7Xd74NyxIZduqbIUCTCPa/KuQ+yKGlsgZV4nip7ebMWUKOLADxBl+Re4P/b/brkIqNAgBtmzy6FMUtpeVZaXVBlibQPkn97jbGYX6Dad6/Rqrnh5/LI2lcVkEm96NeUf3ONvdOHxJq6sfM++CzhSUXsXPHfiZYsXrjeTSyOrlUcT0zUsUPyk3On4JZZirY/uxVktMfF9oLDHcncKq/hK1r/QawTbhZFC0jg0dkjkV82LJOH2lqkrYzBgqKnRBbl3nbu/zGbsxr/S1+S1NHOV/XHBY9tKlLJ9vdQy42we/ey/m6eW+YkEM5yFrTMpjX9zNuVqQLL+58jUc3WfH3VfddUNxoBZI1ksUNacytDYwFZg8UFJhM4T0MZqV0bVujAh244PQD6KOtASJgrj5n9xmIU9u6WMcWu2dnm4eFaU2aydcniDXk0QdzVSXbue14FfdhHuwZIhhpQxFWhrZWEbkY6iXvOxYUR13++QW+C2EdrC4DtOE+9JgCvUEpeSPakdsgoxUIaKLiibhiovRBDKSKXC+g0Z2r665m9MGfeJkCrfqFOLBPieLiS1uxfsBbuAR2TFlSQT
 gfONO+mk
 PGT2lYLM6/Vss0+2Pyk7zjekqirIXzEm6QUEoUp5aKdAhVYJBrGkY0b2D80ihDx/5wJPBAgpyCEZpLoomuPJl5UKsqmP8+MRWxnAqbBlFD1O54CgdDKQA+ph/kkPkZZD0P/WciC+HGj2IKzAoVuTH3mt2TXi2DM99WvIiDdLte+P6clWa8Z9MqrSA/NcNZtRJv1QfDVZLTwWZLEWRIKS2wt5ogoWeJ0/PcQwBf73Db9vMM/XWR4uNNTTepBx5mFGnPdgpvcLaWydApjulJ8cKItMIitDZDloLFWVDtyBLVwXlXUVA0STETAeHl5JAyykroJ4o29e9U43bm/ewGWP4xphiUiV03mn7Putuu00tI1wRSAizEKJ2bMu+OAtozdk2NFxkF7WThCFHoI+Gv1tfl7xLOxhMlrUp+3WlX3grcD0zVc5rz1PouRU++hzeKODSSOxXjBjNRm4Pv0V8584PxkzZggDACFc3nWdlq09ZOEN7+c5YVlKNHShBXM28CNUC2PFHKfn7KtK0H+HLQA4WxVkWo/hWCWF1Ok+iYFt0tNlhfp/cV1w22m589Ziw8Vv64+m0G6khvn+j73HWF9EwFvlAxo3fxjE3DfX0GKzE1pEgqEJWptS2PJbheGa4Bko5c6UqiC+TxIVWqPCSdGI/x7zUCWqcwXDCulbevtQEmNAyER+HWW7+Od9YA9JHOk6njEYPEHacSR+8MU/nY6Vvr0ZF56jx6AGIPdTYqwMg/l4LK4Xh2CH3xj4/6NMPkPncy4N3EnHuysz9WPo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

DAMON acquires folios to age them, check their accesses, and apply LRU
operations and migration. Treat these as general-purpose MM services
and restrict them to N_MEMORY_COMMON.

Memory outside N_MEMORY_COMMON can still hold ordinary LRU folios, so
it would pass the checks that keep ZONE_DEVICE memory out of these
operations.

Treat these folios like ZONE_DEVICE memory.

DAMON cannot acquire such a folio, so it never ages one and virtual
address monitoring reports it as accessed, and DAMOS cannot isolate
one for migration.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/damon/ops-common.c | 3 +++
 mm/damon/vaddr.c      | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index c20b69658a38..29bccc141535 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -17,6 +17,9 @@
 
 static bool damon_folio_acceptable(struct folio *folio, bool monitor)
 {
+	if (!folio_is_common_memory(folio))
+		return false;
+
 	return folio_test_lru(folio) ||
 		(monitor && folio_test_hugetlb(folio));
 }
diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index 170f77f74e84..905c7a1d1b4c 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -831,7 +831,7 @@ static void damos_va_migrate_dests_add(struct folio *folio,
 	if (folio_nid(folio) == nid)
 		return;
 
-	if (!folio_isolate_lru(folio))
+	if (!folio_is_common_memory(folio) || !folio_isolate_lru(folio))
 		return;
 	node_stat_add_folio(folio, NR_ISOLATED_ANON +
 			folio_is_file_lru(folio));

-- 
2.56.1



