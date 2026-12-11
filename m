Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E392606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGYoZosl
Received: by kanga.kvack.org (Postfix)
	id 690046B05DB; Fri, 11 Dec 2026 02:05:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 619C66B05DE; Fri, 11 Dec 2026 02:05:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E1146B05DF; Fri, 11 Dec 2026 02:05:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B07316B05DB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2E0ED14092F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:43 +0000 (UTC)
X-FDA: 85530816966.08.E4A94F2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id E311140006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FGYoZosl;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972741;
	b=UEljezuwI0HnajtrnyxlltoVjd5RzWtdMgufjFPYMFZDTlZBubWkHUS4/slmxzIW73Hox6
	/WLQJOk6CQvVSFn0+KCuvXQ7QSXjPfXMwCdjdGkIzfXQrnDsR0M2DEk7ZmR2sOdc8LdXDA
	IDmYGMRf6COTR2wtRFd5XpGlHBF810Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972741;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MF9hFjjF57VIaGk1y+IjKrJJAFvxym5PkoaGX9YooRg=;
	b=fQ5NS8T0ZU3cQfNAihPktDbLvevaJftWyXck4wqqr6wtrKsH9zqgl1VE/lntseV4sRLEaD
	TopUrtYKXSJ+KWVJdvtB/ois1GnOQIIwItTF8Nczl5joHf1r69toH6OPAnbob7gnR3LyZ8
	at7WQUVesr4qjnnykjwyenjoRqybYfc=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FGYoZosl;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 417FD43633;
	Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972740;
	b=VMHFPnqHcfTq/yPNo6gxnrP/LnqwT3Q9497FhREtqDnoNcU1iwLstBg3K4XKvGyZeLeU
	 KgM6IEphWbu1DkmFEpgig3mVOzUawp96xcJ5fd3kwroPvzOwkW/by7ZtJ24e2qXovCPf4
	 gqJ9Uupnxwcirshjr+SeQjkX+ZTuhDST0HwWvYb+Koh94Gmkhs6yeThTpowEHzluFr8Va
	 +2ySj9moUWPBVgTpHln4Dr1baC8z5pnUaW6exxfkQMvY0mv3QfrX9/tey5qvp46RlVCOq
	 9JeFN4cgYoicdZsVUhHPtZR7rI1brNm4z3fK0QdQqO9GAzLkKldcGZzIDbhdHwxDDbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MF9hFjjF57VIaGk1y+IjKrJJAFvxym5PkoaGX9YooRg=;
	b=OppzWSSRGG80WfYEPGcE5q2sf7YJe3399YwAhmWXJ8z/AhMa1vhQcVEnfjlK4NcvJnsI
	 WgtAjbUlBVxV33NeaDaC8tvYv0cCvujv1qlJvKNydATHHBwRs20fag90ErgHk5vOGSNTT
	 pe6ATzNezJRunUBhO66e44BAo2c1rkFlc1zmPrlLvpxCvqHF39iSwExhT+Qjh69PTPfzd
	 wfw+iord8HKnxNnMYf4fMe6n4oqWs6sVJS+CxeEMualIAVI/T7r3lhoZD1lGoNoh6XQuR
	 uuhAPLbP58UswZz0bJIg+UFtwPJQC5aRXIHVO9lDfL8CXk+TJxbT/WHvb+7GOhV1sRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 785B41F00AC3;
	Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972740;
	bh=MF9hFjjF57VIaGk1y+IjKrJJAFvxym5PkoaGX9YooRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FGYoZosljY/BAVK22xiAT2E6rbvJjy66Ad16ZFrI2xjM8vNoKuRxsKsbkp/2jxhF8
	 YJZnyNZCwwTKS1xDhwM7Uj+qHRT3q+J02jdrHNfxl0F3zR9z6EbJAKkjf1G2dIjNev
	 Y8TdbZa9HPE3EM2IWeWAgMQRo96GAmNef/udm33qfUmCHkpnZ+Wz/FkX7VEVUipKZz
	 3d1BFDZG+I5APxrr9S6lj3uTOP3WwBfaPBdJK7wCz03k7WASab5Mb2zVC0T1TOizej
	 CBJb6LrSjpefGS7sqDsXglRQ5vsNkTnA09i7ERTV3xodxRSHIdvfWWbDdSTUECwYR5
	 X0vwSt3APWdjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4005F52626;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:06 -0500
Subject: [PATCH v7 20/65] mm/ksm: restrict merging to common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-20-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1590;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=JjIGjcOD8O2nHzxK0EVfWf7telfnHN1Dgb9OFCfz1Mc=;
 b=ge83tx4MTaz4EMRFLtQm14eCl4aGec+8T8/mT3u4+ywTkH/V7Ygg7XxGw5gLyT/HylI971ORS
 HH7cHY99zZaA+feH4YNKUOIAqoBfbBdpcZOOodCJqYXS0Ted/pRquei
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: E311140006
X-Rspamd-Server: rspam03
X-Stat-Signature: oc5hi4fej3ruwoes4kmz6bqx6xw78emn
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972740-177581
X-HE-Meta: U2FsdGVkX1+GEWTU46ZsUAWds/n6MwL4tq0RGc4AAntCfMMld7yL2ocbENLZbgOKw0JExaC6m0Bu0Edgg2PoO56Efqd9y+upieFXVCN4e/VreUF62ZbeHPHMoKUxQOM7WMU4M6psXk0p5RJUd3tDkduhKaw8ZxNJOkWhzt2h3uCUReeBnaJnrNbdYqcjPojRwEprdaRyzXXaS1xwOXlilo3oBDSYe3pXrlJ7iB5C3gYNyjtzW8h7qnG9Fg/QawQCo/obDBO3g4uUCb3w2XxfJ6GX4bVq3Q43mNOoX1xohSKC9XsKapk2sr2WeQgg58O/e+mnV7UuClLzHibIyDuUDgjZR5La5YCoru4UBubUEEHMxVqAe24AH24rVss8rkGFM0NddOqbAj7Ab1oedxilXib/oehtE/N0C1naR1bxhNkU9OMOCrEryHTI7pH9RyMBR9Rs2O21Z6EKbQ1UlAh5jjK1AOyPzWaqWOY+4hnLcJ34XXPx5DCszrL8HMdw2yMetiCsydfIFRoZiI5OeHfDBGPOqrnCy73FEg92lllmhuq3hsl56KAyYpJ8n+7FYi/gmuFd6zAwiOacxU8wtABr6y5K9gd8w/PaXngvc/N9di9KUjeETwohwjB7U9ezlK28+12uIZcDbRbloANbr2/YFfZUmlyTLhNYPKypdUTySM5cE45ncjaJsaBVnKKyEU+OMQ2+4Yv2tCG+LY1m1JTTuwTAz8WkoiWJI3EAVJ6ZGoUX/daetIe3hmgPYw536a034f8p1popDTnz3I3ChXjUDyPGSKQmx1m3rnyPfuxf0Xe9OXKV16VdmqBXxaI29u2JpSvdE/S/Ki6VZeW1F6OmFC9MpWMnyyuh2k7gRjcWeyJVWa/t3D6qOJ2Zu8srrmK2/F/8fyYsdDvp9Y23uzItGT0DZY01lPv8wAvYTVgGEhYqhcVNV/rzzDIdy4ScH+lY60vUJXTXCOgaPO2xL7q
 VWY8Bx9V
 GmsbnE/nBvx39nUTVsjnGEiGvQG0Ao2u9TfRXJ8d98t0/xFMNrx4t0F0hkfqdj+zCxff5RrbWGfu5KmqqVoMPlr/C8eT6eKQxqoaCD9+GWE+buF/c2rLTSE5DKsuxiElfMjC5jbjeAdkT/kpW2StRQc3Vb6QtMYkQ2kKgAuvw96zuZO+dQZGmlt2NaRMRjt1spWyI/9vFUnHNrWDnF080IuM+V0JSlj/6ajiaDWKqzhhUC0m76CqVqhpFvm1KMjqRu18/1GtzkoLtGzfLq4ZMDqsGDpU55Drbpms+hgY7Z5H9GIv+ufh4Dwh8h3k10jGIjDx5xVoDaAU25IbzlODt/Pz7HY+867evP+mUqnSQKobG3gkvVgOR49QChkMFTzw+zIGRCASHN/KD4eFip30a+dSoVg0uTPgZVfzjm3K1K1jRUIjS7DlwNmFH1XZk8T5su3CbypKPBj9El6ltLaKLCht6FMt8ItSVWCj7nd5cHVdK+WgLAdXHCjrig45F0EUVX8iEJYWv3Aw2uFLEQmEuYMjAKI08hTxS1oPpnSmkM9VqM02QEDLgEwaJ8QvM0dBnXTde6lLkxBRcrXavkKoiDPSyssxmAZaTCCrIGai+ARhxLk1SJdJbvR2zAck1tAIhQImxBZp0yKh9NQBpKfjBo29i61WAc8auJ0T9Mk6CumbpN9V5d/tc0YTyzyUu8VxEDUDXfy6iz9GsrJOIXa2rore06n/nAt6QaENfznM00Trw0oXzni0j1o3UF1oPLPgzUQsx7uyJhXmPEqA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

KSM is an opportunistic MM service and should leave memory outside
the ordinary memory pool alone - as it already does for ZONE_DEVICE
folios where its scan picks up candidate pages.

Use folio_is_common_memory() at those same sites, which still rejects
ZONE_DEVICE folios.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/ksm.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index c4556f6a81de..63a8461a8985 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -831,7 +831,7 @@ static struct page *get_mergeable_page(struct ksm_rmap_item *rmap_item)
 
 	folio = folio_walk_start(&fw, vma, addr, 0);
 	if (folio) {
-		if (!folio_is_zone_device(folio) &&
+		if (folio_is_common_memory(folio) &&
 		    folio_test_anon(folio)) {
 			folio_get(folio);
 			page = fw.page;
@@ -2571,7 +2571,8 @@ static int ksm_next_page_pmd_entry(pmd_t *pmdp, unsigned long addr, unsigned lon
 				goto not_found_unlock;
 			folio = page_folio(page);
 
-			if (folio_is_zone_device(folio) || !folio_test_anon(folio))
+			if (!folio_is_common_memory(folio) ||
+			    !folio_test_anon(folio))
 				goto not_found_unlock;
 
 			page += ((addr & (PMD_SIZE - 1)) >> PAGE_SHIFT);
@@ -2595,7 +2596,8 @@ static int ksm_next_page_pmd_entry(pmd_t *pmdp, unsigned long addr, unsigned lon
 			continue;
 		folio = page_folio(page);
 
-		if (folio_is_zone_device(folio) || !folio_test_anon(folio))
+		if (!folio_is_common_memory(folio) ||
+		    !folio_test_anon(folio))
 			continue;
 		goto found_unlock;
 	}

-- 
2.56.1



