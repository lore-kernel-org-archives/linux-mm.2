Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B21F606B582
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5JPWybK
Received: by kanga.kvack.org (Postfix)
	id B73816B060D; Fri, 11 Dec 2026 02:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B232A6B060F; Fri, 11 Dec 2026 02:06:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94F276B0610; Fri, 11 Dec 2026 02:06:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 62F406B060D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:04 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D97C2C0939
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:03 +0000 (UTC)
X-FDA: 85530817806.09.60F1156
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id AB4E418000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:01 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I5JPWybK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972761;
	b=6MYvidJ/hyOVpMbCp8GLZCYhRGFpWpqXnIgCZTvq/lBy+pX7kcvePkPZCbyrXl0vJrmHoV
	lUNTqnlKO0Nvwfg9SZOILlJOCuTa4YzjPGcZeuINs1eh3p70wJDgzjbaEv/deI459OFUoP
	szMyM0+aqeEi2wLmcUZv00mbv/ytoUc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972761;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ssb5grge6WVAxLX8lPlOOc2cG1sIpuPWqMhZH0M1Ud0=;
	b=3i4MHnG3R6eCv/1arH8Y7/OSCLs4d7g4+Rr+rjl1gyNhtv+nWNtdWyvsWyh7lRKLhysdB3
	2hWse4DL8xwIa+yG8NStFsrl4W+XSoaKm/IHx+M2bgJkY820WEkQNEmIcvTodixUN8ugGE
	OphlnQn/efoxwQlr7I11KHkai0YK0XE=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I5JPWybK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 84B8B4596A;
	Fri, 11 Dec 2026 07:05:56 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972756;
	b=PbUp7ksFGcgiKgDR1CHqqH1Z6APoQ1R7RYM7qWhWh/O37572Dv0mMVE+Lx/ZQPg4hcck
	 eYG0h5LVRNu2umiNf0OzR6xHwtkDXgNopK+kJMPDuH1oNesvCYeSu4ilabGX94AVjkVti
	 ixdyFspQGLLgmO54rB0iy6Y2OqeYBmSUqsnEgi2LkUsPV4lAROHcg3Lmys6zWxbSUx609
	 uveBsBMu53UyPSn8hd/khSYxxM7ddT+LjaHLhJBEpAWbQTV6Z2S6N4pMnDy9SrZ9hayDK
	 o1xiTVJgQkhqTHXZUYyu1ZslX4GenZQJeNt4zIoTzDihWDdcj7Fvf0ZYNWJpFLr5Pnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972756;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ssb5grge6WVAxLX8lPlOOc2cG1sIpuPWqMhZH0M1Ud0=;
	b=gJpuFWBniHzB2aT38zI821t94XLjwLLX6x3pSmGx9V2N9AsPGDRzgMvbu2k15YlzQ9TA
	 QTYJ6D/uMfqBdd8EQY025Ji1ZFpDfN9XBSndl6RrOAP8WD3fxbiiIwKBG7FCAEg1RAC9J
	 F/YBmWcpVXozsPou5s21S9LhdqjqOeFCPRBv8sps2wDaLVUu8qa3hQtxEdgAbzFIlnib2
	 9sBsYgr+u06Yd7n63M27f0cM8BEaLP30jCs3o4oFj3EygzKg0dXaide/jg0JthkF8JAd1
	 fLJ6uyr8G/wtexhQL1B48LLAFWl1PK/40pAGccPikz7gc9D3LE86tNHcJ264niFuBWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2708F1F02814;
	Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972756;
	bh=ssb5grge6WVAxLX8lPlOOc2cG1sIpuPWqMhZH0M1Ud0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I5JPWybKAJVZDDuhdpmXC9TXdZauH7hQKkqLKvII+Vc30UzcypGaZdJ7iKYkpqEB/
	 nleSc1pJTtqHSjogYYkQk+vGgdlYme4U67+bMJkDLQx/h4nmvhyL2rqHi1UeM0Yag4
	 JWCu/3Vc8+JsgyG+Yeze3Aq1DVgaOT/pWYeuWG8YmD6s8pkoeFKUEJ5ApE7eCecQqU
	 92qaVoktTh8JzqibO+w6kH1qsZctAg5RhKqSqXDqfyIi/TSRPcyUZyFfHM75Za+zhw
	 4qzxPQasMrIbJ3Jqg2n0WzankBxJUqVxp4/8co5RtXnaHQPD9ZQIxbZfyWinaYyP6n
	 +Dx8kP2LBlo7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5418752638;
	Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:11 -0500
Subject: [PATCH v7 25/65] mm/mempolicy: queue only common memory for
 mbind() and migrate_pages()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-25-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1280;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=8izxy41rMTa/Awrpn0Hbp534/fpqYJrWBCAvsrwyVFw=;
 b=nmMORKC/JhFXKEsevF8vVZ6tdP6APJIA4unhzI0ljroq82P6JezfsCMg5olsverpqX/WSbb6b
 qmA7w3pT1lsAdAl8bh/QS9AoTlDYe3/sf5gBl28nfxDocOLu7pzw5DG
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: q1orie34c9xfws9hrayewownh9s9hcnk
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AB4E418000F
X-HE-Tag: 1796972761-665623
X-HE-Meta: U2FsdGVkX18MOdIeh66HU3sGOD++NazLWzVBIGUoO8QfRtOmXbIwhV/10T3amyVvd7KDfzffY5D9yMgYhFDTmmI2yax2GiEZPLzrCxr4ckIAB0Yc6FfgoWSYjp3KZwuRsl/BTT7YKhOV/HkFYf57zUi6ARWm2rxFQSJbR5pJS5NvwR42XF3nXDDYQg808XgKvIq9v0SRiAm6yB1DsYUK1WACOQHx3wBfZgmEK8S5C25HvLHNyl16KANjhqhVATvrx1wHkqdZf8lUX5KePUDr94YPaJzB8UIucOCAgdKB9p7yO/b/URZuc+Oyu+kDAAElW071YFLgUsEmbl0Zc+tS+eKf+BXKMWYvUoRl2iVY5E01TCOKxioJWVt51RGt+fGT37EsLJFvRUfJ5Vuvd0vePYdHGEk+wAsTl6eWZsBijssnpNnu/Ogy0EtBpj9upGxFDc5ao4oDrOUXFXEmZiRFn7dsosfJbi7UfiJl7w/PB2HRLCsmc2LtdApeIph6OVHph2EHLyxLode2VJqVJr4B7tocqiSTzavueHGJHwyE19zUatKjB7MPz8zzee49TrsGav5jzyK/pguqGm9wzbubpuwNHlObENcnVF1pSKr6thXrWYupYdAMcXvVbGlv7VETh+gTwYD8L9Ni//37Lyj/WJGVo6Btm724XQ9JJFQhEpxdO37O1iTljdMiwAhYjCoOeKfyujB6zcrgSBJE17zgyHVHR8CmlfG+9+npqoW7b21LWZxsJrEc0kxmgYXQLCRbnAqYRmrwZdpp38Lne8S68mqbkTLbBirVqZiV9D9oWhN3QZzUsXvuEZDVfz9fhVCzk7uX8kpxvJf9AryZvaznJGjYy+BU8sm3UAtkCqZEV4D0xm5A+STRrmTLX/D5I489w+o5QpHTUH9opYnXEOCEnAZD/7lNBrcDcXJ6F4kKrm9F3jX8H41QPfq/J/RXcjDDLQab+HzrSXqMe1kSeNX
 7nAmup3I
 fKoNvY2eryyuOGqR7Fbak1JRvWeUUCgVas/xNTeABHCJu8FxnZ29PgNONRF++gZn7oi78jbwZ4qOQA29vPzznJqOdGk3NH155UzXmKXxCw9j8t9G12p1M1oNh4ZmsOW1pYkMzD2c2p+rJ8uDXHmf2lnjDkcljF5esjIRAleyn/kMsWZAAsJ1qM8x+o6YTr0UQu52LP6vxUxbGzsHbFfGR8iwDy+pteyyP5Lig8ivR4hbz/Oy5JRrdWGdK/c2WQRmZe3w+Ld0ECOWnl9bqcySsOGQjETTXn3N2aVprrKMXlLOAvLF+dmpn9k/j+hTrTaaB4YnUDOrJQAzoDMpKaPIPQM3KD5ySmj7vgZh6b07WIb8m7A5rRVEw6EGjAGTFILL25707LnUu1QMTRBcq7CtRAMR8xZWRGQlvf8cztlU0ayiipaaYM7ZNd3VS8CkjdS2qzmVo035QHxR5q/8ybgF+zPUwb+RVTETXlrhE9ynONuzOK5t4+fIWBoCIYdrRkGAtxlTC14p+E9h+MWcq/NK6Y6cQ5reQSsns4umcqmFum5FX3mHOBByHcGzg3Gj7JGkZyf9KLFpdZJUc6oR64SQAxdKy/lBD4SmMmwRA5kbMyjtwoSh3eLp3xxcXKLd+jE0FKrClx75KcGyzr3iNvowmF2dCPmPnPRvxWxugiC12XGP2Hy5OrBx0JMmfz+XMdet6eDr6S+3Iiy0EGYxrkTboaW1zbM4ym5s3GM9+QWYdZL5810iuIOaw16v+9dYV/pAv+lJMPCjoOKgYBFPjmcoxU+OKmv5F+ehDR/+1W9Wj+ztZxCs2EOVi7s6gJwyLvKue2FT2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

mbind(MPOL_MF_MOVE) and migrate_pages() queue folios from a task's
mappings for migration.

Queue only folios on common memory: convert the ZONE_DEVICE checks to
folio_is_common_memory(). As with ZONE_DEVICE folios, the skipped folios
do not count as failures, so MPOL_MF_STRICT does not report them.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a0bba9f835a6..0e06273efd80 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -693,7 +693,7 @@ static void queue_folios_pmd(pmd_t *pmd, unsigned long addr,
 		return;
 	}
 	folio = vm_normal_folio_pmd(walk->vma, addr, pmdval);
-	if (!folio || folio_is_zone_device(folio))
+	if (!folio || !folio_is_common_memory(folio))
 		return;
 	if (!queue_folio_required(folio, qp))
 		return;
@@ -751,7 +751,7 @@ static int queue_folios_pte_range(pmd_t *pmd, unsigned long addr,
 			continue;
 		}
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || folio_is_zone_device(folio))
+		if (!folio || !folio_is_common_memory(folio))
 			continue;
 		if (folio_test_large(folio) && max_nr != 1)
 			nr = folio_pte_batch(folio, pte, ptent, max_nr);

-- 
2.56.1



