Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DC3C606A33A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Zin5AV+L
Received: by kanga.kvack.org (Postfix)
	id 8A8E16B0673; Fri, 11 Dec 2026 02:36:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 833096B0675; Fri, 11 Dec 2026 02:36:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 748D66B0676; Fri, 11 Dec 2026 02:36:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 560206B0673
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:36:28 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 752E3A84D1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:36:27 +0000 (UTC)
X-FDA: 85530894414.05.D5B6C84
Received: from mta0.migadu.com (out-103.mta0.migadu.com [91.218.175.103])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5E41A16000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:36:25 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Zin5AV+L;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.103 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796974585;
	b=PZ0ivScDk3tKNuRmqQqHCVfffmRCiWwPWfYCiUm8yW9Yk4gqwe+mTBMz2/xFwESqs9e9wk
	nPVXpjS3sauCm5OvxHDjTXsNYr2eq9om2kNNMftjSRP2bX42g0J10gAZg6BTkSFbHdjYzL
	1LgaVf32mlozIlrqaeM516lVjWswUX4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796974585;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=SLvC+7dVgy0G6liDQoeGSnv2LzWnHFohud7Yu0JWKeY=;
	b=EpqQHkDHvUQiHfoHHOo+Wn9sn/64W6rgPl2Ou2qxGgQFlZaX3Mi/pia/nT+LA0yFfzC2Lg
	Q1K5oKhRUOP/MhF9V/QykDXTxjGbQBUXXfYP6zAqrUucbs8278U9ovEIcqxJGXnFnU2QgA
	BUzkomJr7QmxTApR2FWTtPM3DRRt9KM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Zin5AV+L;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.103 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=aBlOVJgnB1UTGPD6JKcgzkeo7EQwBeWc6oXVruEylUI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796974583; v=1; x=1797579383;
 b=Zin5AV+LKtS5+sIJkBb41oDTbePKIZKGnXrzLGILKYxB1BGmC7QGTTh4dlwrVM1in+SKnZp2
 aW6L1rwNyXlITDZxh0YdjbPAYaw5PldxOgQIXmhVJb3nyX9Ezulv9T/okV74ys11B9+S8Wq5WLC
 u0i+ffLj9KUBaQLO9LO3PqnY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3485dcaae46a4cc1;
	Fri, 11 Dec 2026 07:36:23 +0000
X-Mizu-Trace-ID: 3485dcaae46a4cc1
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Charan Teja Kalla <quic_charante@quicinc.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH] mm/mglru: account refaults regardless of the evicting memcg
Date: Fri, 11 Dec 2026 15:36:11 +0800
Message-Id: <20261211073611.3162162-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: okykg84dbrj58nji84tfpd33rfp4amoh
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5E41A16000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796974585-878846
X-HE-Meta: U2FsdGVkX1+IWS0xNhAS2ZA7PTwYhW/06exJxMV76ihVMNl2mIhsIOiiH4FbxwU9GfGZuDfgxHGu+Rt9T4ZbwWHyM4o4JK/e8d3ps8QPHE51dlSUHCVuEz/FaPTg3mpiyMztiqWiygfUlpgwExqvGrOI9KNhYqXSBijGkuv+HcCIXq+0NvwwvWoB8d+ycCcI+lmv8YCL6Spkni+h11kVrFMSHBOol7w/fcJmRd8DPs9S2mSXNHTgTyWcx2MWa+uafBmWtrFb77K61BZt+OUf3s5WH8S1gMJ+XlUaTlPiM6UmJByvnqikh332XaEEpy0AOD98bNQEJaMKMYW8fMlyIihbv1JZqL1aajKj6teTAx0dvJI6x/ikQuakOrswyUvtbip4WeCrRGH8M2bot4QetDlYdebRCQCQO2/4o2lGYyfOiDcPhfyvrnvZaigrbNFuNy0G322Es3+/DF8CkhWrQH65V7zAWFdpLcR6NljvKq8tscvJeT2R5YtJ0+T+XnzuY95XhEGvDSRgICmchwvG8YMRDbSPavNWJMY07swbEHxr4thaMPKMjYPEtZ4PK4VkW53bCqJPlAMO6xmMvaM/VsFpgzKbAETqGuOaaVYpTHClsc/No/IFHQ10LjIsiCqsFZ9w9HnMLzr/y8A/ZBqpztlLAjJnoQFo5o3DQPvGyRgNeuGOiLJKx7n54AWl6DKkhsdNu+9y7nxTdYUllOVx5nL2DGxkI5QcmVcVHapNUnEeqYtspWrVzxgmwI6TAGWDNjwYMjWxM5IjE0VUNAwfwovyOf91RE0wIDzt1CzdkhyZ6ihnkp0iBwOHZCDqdYJbaM6p0lgSxPsolbDZ0rkiXc1FUUXUg/JW+KYTGgJHp/Ch+uoDnc591RcsHiLVtj9wFLIA55pYGOvTEiNlGPftAaHg3HthxzNQR4+ykeCAjecOVuEyTGjkl+P2+6xJwk37AonztCpMDNPQ/iqTiqZ
 lDA3shdC
 vJTlP3KTMnadaPlk9xTBLsJX5rhMiD0L/K+WdlqDo3X69raTaCyQTvHp8VWGZPA1edm2wmbwjYmi3WNi6OSbnwtmoUuXoBYnA5Le5eEgtUxVH6v2fvwGcBYcA1/eHv3ClbDnKtw2i+waSJ+k/cu/VYR9wgbajGUftUbRD1+ju//ExJjbdoUpMDX8Q5gKh9ze/uc/zCNkp5Go4DtmggSYWM5oOSTevY/Hed3QGH1P3geFaReH9lcblhT2tAVWtIEDzaDRnEkkZCijz5euyeTjvdRBjemfHk0976uYvys7b6owy0toaB5j6oxf7C76bXx5v/PXrLY1Z3d2HBG1pEU5RtaJ7UHCjylOMXSfObJgsYnzBED4zkJGaxsauX9TBdle4WDoJuPHOIWvZ7Io3Vgw/2PcJG1n+113p6JAh4Zu7qeszTcoTiGnNua4ra1HcvCzx9iqorLjDhRsfugHVQHdktpv4Cg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ridong Chen <chenridong@xiaomi.com>

lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
decoded from the shadow entry matches the lruvec of the refaulting
folio.  When a folio is evicted from one memcg and faulted back in from
another, the refault is dropped from the statistics entirely.  This
happens whenever file pages are shared between memcgs, and also when
the evicting memcg has been removed in the meantime: its private ID is
gone, so the shadow resolves to the root lruvec.

The classic LRU accounts the refault to the memcg that owns the folio
now and only uses the shadow's memcg for the activation decision.
Reading a 200M file in memcg A, reclaiming it, then reading it again
from a sibling memcg B gives:

                              workingset_refault_file
                           classic   MGLRU   MGLRU, patched
  A kept                    +48648      +0          +48643
  A removed                 +48648      +0          +48643
  read back in A            +48648  +48643          +48643

Userspace that watches refaults to detect thrashing, such as Android's
LMKD, does not see these refaults.

Account the refault to the folio's lruvec before looking at the shadow,
like workingset_refault() does.  The per-tier refault stats and the
workingset handling still require the lruvec the folio was evicted
from, since they feed that lruvec's PID controller together with its
eviction stats.

Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 mm/workingset.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/workingset.c b/mm/workingset.c
index 1504f91cdca5..475b390977f2 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -302,12 +302,12 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
 
 	rcu_read_lock();
 
+	mod_lruvec_state(folio_lruvec(folio), WORKINGSET_REFAULT_BASE + type, delta);
+
 	recent = lru_gen_test_recent(shadow, &lruvec, &token, &workingset, type);
 	if (lruvec != folio_lruvec(folio))
 		goto unlock;
 
-	mod_lruvec_state(lruvec, WORKINGSET_REFAULT_BASE + type, delta);
-
 	if (!recent)
 		goto unlock;
 
-- 
2.34.1


