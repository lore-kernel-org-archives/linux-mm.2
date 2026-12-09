Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15303606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GKFHK3+h
Received: by kanga.kvack.org (Postfix)
	id 2AFBF6B05B2; Tue,  8 Dec 2026 23:46:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25FB56B05B3; Tue,  8 Dec 2026 23:46:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 128306B05B4; Tue,  8 Dec 2026 23:46:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7C3A56B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:46:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 006D81C18FE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:46:09 +0000 (UTC)
X-FDA: 85523207658.25.C1E4A11
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf09.hostedemail.com (Postfix) with ESMTP id 2C7C6140005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:46:08 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GKFHK3+h;
	spf=pass (imf09.hostedemail.com: domain of 3Dt0YawgKCIs78tAt27sv33v0t.r310x29C-11zAprz.36v@flex--stevensd.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3Dt0YawgKCIs78tAt27sv33v0t.r310x29C-11zAprz.36v@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796791568;
	b=FKs6hLOEjebSmktJkluy623Ww0DUCB9E245WY1L+GUIWBLpf1pqzNIt7WFysmP7N8BtooB
	1yaxhBegrUqpxk6jRqxPbeIFWUcSWQWhP/36awuOztcFutmEKivBgdkQ4GQ5AUAWeHXPuy
	0puQk7iEKae53It2v94OKQ3V/JYofFo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796791568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MT/XY/C/i9aHRU2zt6mzXKyyEwmpoCy4/E7cuzmRrdc=;
	b=0tP6Md1TziNvs3yCu/QhPsRPa9j0+UxlRbmX6QrVxofVCFSdJAIMFGBqGYos+DL7oq7wyP
	EQt3j8r20di3duXIw9Td8S6w5WGX2nOhsuSdf3dgA7do2kJD+s5deF8MSoT3CdSNlYgL80
	wvmgc3EBIoIDu67YYA+6WbBO9HsjXGI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GKFHK3+h;
	spf=pass (imf09.hostedemail.com: domain of 3Dt0YawgKCIs78tAt27sv33v0t.r310x29C-11zAprz.36v@flex--stevensd.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3Dt0YawgKCIs78tAt27sv33v0t.r310x29C-11zAprz.36v@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8632a144987so369351a34.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791567; x=1797396367; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MT/XY/C/i9aHRU2zt6mzXKyyEwmpoCy4/E7cuzmRrdc=;
        b=GKFHK3+h+cSam0wJY/f+y9JUTjP+Q8wUKAap+wuQDxA3xUcpPZ63LHzdnj+nOtqtsL
         Oh/0bRfENT005nqiLlk8nmB3czPXZk9jaGUB7Uhnu2/7MG8cufCq0Ty8Fc9nh3JTAwQT
         fp9Vja9wQ3lcc6wIlgWrtOc8KljDTQf6Qie1xVt8UB1Frt5F8SgTTsO3xsHdXLiNzcm5
         hspSfdW5uEmSKRjyg9nKNCVQeRNcf/Rxt5ODbVWzhxX5au6Cj52eyRqjwzlMO4SOCO3c
         QL3lNv6tz7rak6wv2cx67PaJXYZcp4QJHRdAFcJfKb858PeY+f6ZmMbXOgYFWD4l/X4a
         eFOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791567; x=1797396367;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MT/XY/C/i9aHRU2zt6mzXKyyEwmpoCy4/E7cuzmRrdc=;
        b=aW2SarY/BxlctfeGD7W+VvrU7IluxWGuOotccqWoUY/RZ6yBnqE+7tTfKetj+rDb21
         h1d/SgaWaOaz4iZWujNjvJRlQqrxkIYT79QXylM7fruQNVUNLeqTB8GwQuieec6avA4h
         l6BSTDmDuFS/kbSdNpeNvUF50FiMxC96o0u2N13jBp+1T5j8vZFFfTevif3IS5+uD5ZS
         CUy5Pb38TywAsSIvj/ogEeBnMZC9oikLmTpHEO8CfLmCNBDfWBPVLfNXXPq4xlQ1XbfU
         lKxNTUQV9VwNfDSOLgClNCh+O6hyPxpikHsVjJh7HRnmHdmTvTUtQX2lWlN6CMZWvNEX
         vngg==
X-Forwarded-Encrypted: i=1; AL+hErFPgfgFWAalv75hU1vzryRDTuKB+fkEq7+UDa1m/kRtvFS9yamm8gmdMMsbhyEJcj/hyZzLcisyDQ==@kvack.org
X-Gm-Message-State: AB4q+uHvANrSYInIknJP5qzDnxJ1l75KScigAeTxROoX8AVCJrowo6CZ
	Xbmtxu2/MYsd1b4onpmqgUSq6/v2+NcgfVC5KT+G2Crr3sKfuhv2eB35oQpOONDOC2QpVOwduI4
	pkkUs2BO/r/j7Rw==
X-Received: from jalt11.prod.google.com ([2002:a05:6638:348b:b0:624:4bba:8ade])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1924:b0:571:4730:b379 with SMTP id 5614622812f47-57f93eff10bmr1375465b6e.44.1796791566828;
 Tue, 08 Dec 2026 20:46:06 -0800 (PST)
Date: Tue, 08 Dec 2026 20:45:41 -0800
In-Reply-To: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791557; l=4022;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=KwTFqVFVsKlYOCktFF2rpxy4RuwGHgFIwLZHJCJkau8=; b=rzksM9rDXDFek9ZxhFR1BQeCx5OtAuBb7q6zimNL8C9W/d5DHdFT8sNrcm5PG1EmSOt4gFl1+
 KGOIqzIzKmaBJqrvSS9CSt+ZwnhK52z+QKtVT41DPUpXeJqGsK+oxPo
X-Mailer: b4 0.14.3
Message-ID: <20261208-fix-kswapd-v1-2-21028518d649@google.com>
Subject: [PATCH 2/3] mm/vmscan: reset kswapd hopeless in root reclaim
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Stat-Signature: fxdkr4wfygpwnieew1rztrz5hjduo6bk
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2C7C6140005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796791568-872845
X-HE-Meta: U2FsdGVkX18EdBy5+Q7KYHDtzcaMcqNfeUp3vhnd57SiRQCA1H6p2aIoSOTVjvqi51w+Uy/avMrC9RUgxlBfh3zq8ga7MVvISXA5vcGzslVHXW3gG4j/edwuk6BiFKblbFXwkdF4nbSyYufpHXp4/zK/k4VkQ7jnm2gcxWg+Lug2NyKfTssS2M0AEdwBvXzhE0DYtOg4VJFxT3fNTEJHHQu/7DkJS4mmtOmdALRzwRzavAarBGCCRdwMu3PvjsTrVSOcF2p4e+MvcVAPJEPK8c6NwKU9Y8RJZ5+ET/h9PGhLW2md1Owm1Bx1s8Q4RvAqIPoBro1y80K/tyvQG1cLPMldm4T8FMGEddOK5WRrcreUPa0pp9zbGkiBgVq76soXUc8JNCtWqVo05NfY/IlYP0Z01MG2NmcqrDZRy8cQyQE+Rr1EIwCzdo16LH0vamHFHM89X9wpUEpF2U846OtLNF9JkeSJyTX7DH+YI5AnyS8fxWXchFyq3/zojC7X9/ER4Lp8Ex8M/X+pCCYViOALJGJ8Dk4SwKhQAftsbBE7Wl+cTgo+PNsJYzEAC/+IkPohb9hNqmSnxNNA2RQFMB34hh9zfwn64rGMGUbo21Y0K3gqvNPDgdfhBElmmzZuWMQkzkW0pYp3jSWXdmMyb8lsXu+ohc57hrac9XwqrAWOXYsRG338Bf1Kr3T84+v/XHUV0RL6ln4s1218sSVNQrU/6CA0KafHSZtk0A6DUbnOtQy/YAEahbB76SveDjeCiF8EQ8FYd5/BdWuzYZu5bdFp9YnAOXPu5Ov4mIqJCGI7nnvPnxf6gZvAGmQb6kFn5L5F6mo0UVBQvr45+qDvkHTDSIE6EvnifMZ+AQ2a6qCBEHThTkKXg3PR7flALoIAxs2e4CZi949rV80OGfPejsecGlQ4mQqo5hIonxzJLkc/Z8VIzmjwYmuyA7o/1SrYctWRiREbyqajmoB7lC47UWA
 t1X8qYdJ
 zU5DumRGgHL7MH3BDPc93/fG/iJM/f5uUi7cKUxnwuxKuwL4ZYtpt1FVaZSuU71CgGMhoqubfnai3rZQkioiLoKt0xWkktPDCJlsYdejc60okPD6O06OiHZ+6O+8E9KPWkNOL8z8BpFIVClorb/WEOiPAjxfnxGvkz0hO82iEE71U3/Db9NA7jKjgo0iGJe/PPDuv/qYkdtbBz/3sQjzuKta7ZZaifC+FJu87iN3qFjbGscFayN0488UW5FZ85HX2zPEXxsUg1Wy7XtplVPvxs0tAGGWFZj6Rx4bqeSZJnwVfMxA/Iui56mUJ5zWzsh1lkQWG4ooessg0eK8fMr9MnLSfsOwRonuQDozAPEJQtM2zVCrGDyfmFg373fGg3dxBIPtHzjKeJEi+kTqgfAr1r6Kzj88um+R9I55VtAsobM0+gIdLM2iH27Wf6tonbJ24hLz+BBylHiPETNu7vnXopfr+8I70/T44/7peNH4AxCaECJlMv/JwqFnyPLnmYmbr+fXqBY7+l3+D1GUp6i9YIwC8Y+YkRXVqxzXarsJt3woOhd/TB91DJc8ZTJ3G0Wz/L3pmBjUcVZhEi2jhB8hp6/sUTOWbpxOpFyLRqmCTvc28HKxD1HWHTUG6qZsBIeT6lEAgU5g5xJzrA5aMaq5mJAXEMkyTIjq8cdYrYkw8bF7UmKWKItGP83zAoy/I8p3WHI9Px5XJPXOCFMBVVG4nWqS2Ws5VchVFO9h6Yie7v9Bk/9rjMvdy9I38opYU9DvHM1uK+dTuzKhJi+kTv9NL+Z/a44Xx4ev3P1YbOArkXYlJXLdShrRUPxuKeg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures reset
from direct reclaim") made it so that reclaim does not reset kswapd
failures unless the node is balanced. For a workload where the working
set exceeds available memory, this may not happen while the workload is
active. Sporadic reclaim failures can accumulate over time until kswapd
stops, after which system performance will suffer due to needing to fall
back to higher overhead direct reclaim.

Reset the kswapd failure count on successful reclaim in the root
context. This preserves the fix of preventing memcg driven direct
reclaim from waking up kswapd.

Fixes: dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures reset from direct reclaim")
Cc: <stable@vger.kernel.org>
Signed-off-by: David Stevens <stevensd@google.com>
---
 include/linux/mmzone.h |  2 --
 mm/vmscan.c            | 21 ++++++++++++---------
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index d65c75f46562..c53a0102d20e 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1702,8 +1702,6 @@ enum kswapd_clear_hopeless_reason {
 
 void wakeup_kswapd(struct zone *zone, gfp_t gfp_mask, int order,
 		   enum zone_type highest_zoneidx);
-void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
-			       unsigned int order, int highest_zoneidx);
 void kswapd_clear_hopeless(pg_data_t *pgdat, enum kswapd_clear_hopeless_reason reason);
 bool kswapd_test_hopeless(pg_data_t *pgdat);
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index bdd34e96cf6e..d71b673c00e8 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -394,6 +394,9 @@ void drop_slab(void)
 	} while ((freed >> shift++) > 1);
 }
 
+static void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
+				      struct scan_control *sc);
+
 #define CHECK_RECLAIMER_OFFSET(type)					\
 	do {								\
 		BUILD_BUG_ON(PGSTEAL_##type - PGSTEAL_KSWAPD !=		\
@@ -5824,7 +5827,7 @@ static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *
 			   sc->nr_scanned - scanned, sc->nr_reclaimed - reclaimed);
 done:
 	if (sc->nr_reclaimed > reclaimed)
-		kswapd_try_clear_hopeless(pgdat, sc->order, sc->reclaim_idx);
+		kswapd_try_clear_hopeless(pgdat, sc);
 }
 
 /******************************************************************************
@@ -6924,7 +6927,7 @@ static void shrink_node(pg_data_t *pgdat, struct scan_control *sc)
 	 * successful direct reclaim run will revive a dormant kswapd.
 	 */
 	if (reclaimable)
-		kswapd_try_clear_hopeless(pgdat, sc->order, sc->reclaim_idx);
+		kswapd_try_clear_hopeless(pgdat, sc);
 	else if (sc->cache_trim_mode)
 		sc->cache_trim_mode_failed = 1;
 }
@@ -8141,18 +8144,18 @@ void kswapd_clear_hopeless(pg_data_t *pgdat, enum kswapd_clear_hopeless_reason r
 }
 
 /*
- * Reset kswapd_failures only when the node is balanced. Without this
- * check, successful direct reclaim (e.g., from cgroup memory.high
- * throttling) can keep resetting kswapd_failures even when the node
- * cannot be balanced, causing kswapd to run endlessly.
+ * Reset kswapd_failures only for root reclaim or if the node is balanced.
+ * Without this check, successful direct reclaim driven by cgroup
+ * memory.high throttling can keep resetting kswapd_failures even when the
+ * node cannot be balanced, causing kswapd to run endlessly.
  */
-void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
-			       unsigned int order, int highest_zoneidx)
+static void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
+				      struct scan_control *sc)
 {
 	if (likely(!atomic_read(&pgdat->kswapd_failures)))
 		return;
 
-	if (pgdat_balanced(pgdat, order, highest_zoneidx))
+	if (root_reclaim(sc) || pgdat_balanced(pgdat, sc->order, sc->reclaim_idx))
 		kswapd_clear_hopeless(pgdat, current_is_kswapd() ?
 			KSWAPD_CLEAR_HOPELESS_KSWAPD : KSWAPD_CLEAR_HOPELESS_DIRECT);
 }

-- 
2.56.1.987.g2ec0ab4260-goog


