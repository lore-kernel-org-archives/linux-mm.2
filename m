Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 336B7606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 12:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=KxrAeN/w
Received: by kanga.kvack.org (Postfix)
	id 48B006B05C0; Wed, 30 Dec 2026 07:39:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 414566B05C1; Wed, 30 Dec 2026 07:39:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 303F26B05C2; Wed, 30 Dec 2026 07:39:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0B69A6B05C0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:39:31 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 85E611C45EF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:39:30 +0000 (UTC)
X-FDA: 85600605300.20.B0E3ADC
Received: from out28-226.mail.aliyun.com (out28-226.mail.aliyun.com [115.124.28.226])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7378914000A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:39:28 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b="KxrAeN/w";
	spf=pass (imf26.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.226 as permitted sender) smtp.mailfrom=ck@hitmux.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798634369;
	b=If/3t3lAR+ccK3i3uLJKwJk7iVPp5Ukgpp9kL6l29ejAvUG88fNXGYufKADyWsqUA/s0ZV
	EQ3Jfsr75VhUS3naQFiGUkc6+KeJWXP2Fm0Z18xBtjg22GXHKTQ0uoLZktZY0VCbI7T6vn
	AeXnZid05/x2p5/mudCjxvaj2zeVkIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798634369;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=cG/TtyhlHF50j9hMg5rrFinroNj2KmgJoJBoTA/91pw=;
	b=D8Am9XYjvFTl84pmLFhp9hiNt+CxuLeNeYU1DMMWTp0z1/m8ciZHJupY9npSVpo/9ACSC9
	VeeSsNkuFaU/uWwjKj8Ckhuznuy2LplCm2xQrlooWEX3WOj3sWdfjMWfLhiiRHBT/X2HNC
	fdtSos52zlgBVEnpMMFw87Zz/J7/kNE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b="KxrAeN/w";
	spf=pass (imf26.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.226 as permitted sender) smtp.mailfrom=ck@hitmux.com;
	dmarc=none
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798634363; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cG/TtyhlHF50j9hMg5rrFinroNj2KmgJoJBoTA/91pw=;
	b=KxrAeN/wJtjVfb667TyScid0FficOG+iC/3hmNVR+f2wrkcVgdGVbIfzyfZESZEYH2UcvzxgOG7kz6Os84m04iZNgDx0mO+K2LK9m4/TMIZWnXwUviSMPGtxWVdFyGqzTdayZUWIrR1R7Ood3vjJ9C7PysUKYo6T1doH2hhDHl3hnwhusW+N6gVFT9OVKbuTXYVPmOYmEyfMnNmcjxkelHcmyoNv3hQe97HnNVn80tAOb9WCjDGlTZhi3YRhdY1+QS2A/S7WsvQpIqD1g9TSdNdOAGvSEygL6AKlQZSdt32YTPN6Hw2nkrrh+jDMnsOGPGuqcMbwb5rNSMxPFE5BLw==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3255983|-1;BR=01201311R101S16rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0452415-0.0320059-0.922753;FP=11374322636024974819|1|1|1|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=ck@hitmux.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kZgDomQ_1798634358;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kZgDomQ_1798634358 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 20:39:22 +0800
From: Cao Kai <ck@hitmux.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH 0/2] mm/compaction: optimize fast search freelist handling
Date: Wed, 30 Dec 2026 20:38:23 +0800
Message-ID: <20261230123826.288731-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7yffknwedbimprhp6qc31xyqesbmt5is
X-Rspam-User:
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7378914000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1798634368-405214
X-HE-Meta: U2FsdGVkX1+8QmI7YNfisOcQ3v2l28NcnVwK+M+nzzLctTZM4cuF66qKPwASnt3OX28m2NHeAA7kp7Y+w5GzKF5sqTXtJA83BQ0v5KKXtp+DAOxkagD5wukHfnTlWakiqu02IQ/N9/HCpnAyCfLmxl5pST5KYLd+5ahAaLT0hd6MD+FjbgSo7W2156IH9wa+XltvAsiFMDiyYyQNt0uduBzy9LaAOWLZt+1R9bixMRybqOFBUPYQR+C83N49ZT2FqVSdpVf+VpV4ruc8aeRwTcDuZMybPEx7p3ibPNwsshvKDR8UIQh7X1UlNh3/2VRfTc2pl3V0EftZt+MuuySSJVtqiN2XMCH4TunHzTPIZp7XvMCP8/ND773VWVAQt7zNYdV/rasiCaE7Ou+8C3l7WH+3PK1IYjrSeft8z2vVmRswW7BfA2ym80rulfA0XPU3DvHfe2bWsFAwRr7x8w7NJXKFOYTz5AgolP355pPZxnXGmkdj8CARo7PQzciGj8+Drxcq/GDy22cklKfbBWZuKu5yAE9xlxFzM7PvV2p4YbrUbEpE9NVVFPAJfFXh9u9W+TY8hcDS9KzCkLVT1FBEX9ojGf8MwnVMLvRlUSOsb85dAvKuxIddz5uP2e9EiNcN0shr/kC3BKdBaESwJ3zr5UAnjAJqc8uztmv5TBYoLI4pSBA6xDW0Q9/prK2rPpMWZTz6NwtZEbFzDppc3gJR4DDm6JcgakJD1q4cYWBchCciwEUOEmfnSHLftXHwaXrWjNcFqGgXnhYuNsd0Yct7xqFSnm0ClZiURp1B0ZL8zObVZ1FZGo38BrfoXfmHJdT/4EnQtd1dy3YUG5JrNUDLbF4BFPM4IRWXz1XFgimmDCxxRYOrH4BQ6wtpA4TFQoaC+XqWamlH9Lt8B4ne+qLTRxkv5Dpah4R4Lmtb7bqTST8rA5H73pG3J4FnUV6KVVWTeJcdqL/gbnr2sh8wryI
 ogvJvOBC
 /cP3HxGi3yJEo2BrgdiPZJN1W/f3m9sIUezvqJ4isKgCIDWWO1h+O25EVvP8FVwYrnIftFQLg2RNV1zw/aEkKD329qRha5uxdnrLJA195OsPWyNDVxSa0yMJR5zi9OG1miUHIlGsG1MX10m2jU3+A8AOwfs44McVx8cqOK1TnclrYwl66xxDwP/Ijv2c5rjZyocOWZRb+0omW/wy6Q2c7HZY90Pht65sZncY9L6UkmO4Ezz4G0Rs7txBuluetJ64qm+6ktRhjJXFnyLzIWskDL+Ag4kzvJ9JLAiaBdjLrAgqenGPT1LM9Ug4fDHr4E6tmmujbpmFDf/p8/SCedhq7JipiL1gR/+oCqtRWvPfNmZDjk6t7SJJJKQxS93g1DYiifExUQGdp2n99b6dn2SIIZ6CAzA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series improves the list-reordering and lockless freelist
pre-check paths in fast_isolate_freepages() and fast_find_migrateblock():

  1. Guard move_freelist_head() in fast_isolate_freepages() against
     being called with the list head sentinel after a reverse scan
     exhausts a non-empty freelist without finding a candidate. This
     eliminates redundant list_cut_before() + list_splice_tail() writes
     under zone->lock and closes the transient false-empty window on
     the freelist head visible to lockless free_area_empty() readers.

  2. Replace the lockless !data_race(area->nr_free) pre-check in both
     fast_isolate_freepages() and fast_find_migrateblock() with
     data_race(free_area_empty(area, MIGRATE_MOVABLE)), preserving the
     KCSAN annotation while skipping orders whose MIGRATE_MOVABLE
     freelist is empty even when other migrate types hold free pages.

Verified on linux-next (next-20261221) with W=1 builds (including
CONFIG_KCSAN=y), pahole layout inspection, and 1 GB 4-vCPU KVM
fragmented order-9 THP direct compaction tests: 30-run interleaved
non-debug SMP regression checks (baseline vs patch 1 vs patch 1+2,
0 kernel splats in dmesg, no THP success-rate or latency regression),
plus custom instrumentation showing 28.0-56.7% lock avoidance in
fast_find_migrateblock(), 1.9-4.5% in fast_isolate_freepages(), and
redundant move_freelist_head() reorders eliminated on 1.8-7.6% of
locked order scans by patch 1.

Cao Kai (2):
  mm/compaction: skip no-op move_freelist_head() in fast_isolate_freepages()
  mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock

 mm/compaction.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.47.3

