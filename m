Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 084B7606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gHl/qilm
Received: by kanga.kvack.org (Postfix)
	id 12C986B05BB; Tue,  8 Dec 2026 23:47:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 103E66B05BC; Tue,  8 Dec 2026 23:47:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE6E86B05BD; Tue,  8 Dec 2026 23:47:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BA4176B05BB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:47:42 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4FA661401DB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:47:42 +0000 (UTC)
X-FDA: 85523211564.24.EDF3570
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by imf22.hostedemail.com (Postfix) with ESMTP id 78867C000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:47:40 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="gHl/qilm";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3at0YawgKCOcbcNeNWbMPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--stevensd.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3at0YawgKCOcbcNeNWbMPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--stevensd.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796791660;
	b=zyZAwFeLhqcRQWZr6JG+Z0htl0bOps/mfE0UdsywmuMFDOtEbpP61nnUda6WxzfrpPApsO
	KwuRwyYTmgXD8AylOPfBb6qZaY0V4PwfjbWrT8XUTbSHhlFyF5zIRhBD6AOQC5eN38DN/R
	PkrF7ZyrYbT33dHTqgpT8RmWorSlTJE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796791660;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J98dSCa7ZKY+lyT6V1Ys9DwA8jbu4Rqt7WP59uVvOD0=;
	b=zeKh/M/uFl6tD27AahA5umOg2GtB5JEKUYMuDyhyosQLZrqGE9Bnl/glTG4FTYiGFuMPMf
	zcEvZvGKPNPzgTqtPep30WrSmlJFFm6eVFkeESUQ65aYfXlkYK5cYeQpWZqoFhg6qN69yM
	vTwdV/n+Di7MOXZ3rTYoA69odfRdz5U=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="gHl/qilm";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3at0YawgKCOcbcNeNWbMPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--stevensd.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3at0YawgKCOcbcNeNWbMPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--stevensd.bounces.google.com
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so1200454c88.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791659; x=1797396459; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J98dSCa7ZKY+lyT6V1Ys9DwA8jbu4Rqt7WP59uVvOD0=;
        b=gHl/qilmjGa8HYmN9bx7qGD4M5iffjdt1gJ9TguzAvurpW1O3+fpkQdJTwZJVkBIdw
         f8UnJY1eF/H8tymqIJ6epBAsT0KG8x6qDmSa63WeckAvh7cfoUjA2TpF1mKsnaGmpWrK
         gsBhCvitrJV3jxfkKI3RLtR/pcGj9VcaQMNsOHTQ8EaDGgJebRHtL/S3eL04X3R22cI+
         Sqsb2tZxdAuqPctIIbY0sHfATILjnIeK89tJqvBQ9k9Z8TioH9n+JSNI4PG15TlrZU4I
         DO3lzQr9UL+cOz9m02dJElGpf+S4cBEFCDZq0naYHX6Z8NgkRQXtasIqSY5HQ7W03eJC
         1XyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791659; x=1797396459;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J98dSCa7ZKY+lyT6V1Ys9DwA8jbu4Rqt7WP59uVvOD0=;
        b=WOpYsKgJ3vpw4ufcodGpP5z05PVPq+KJfW3Ph+V00aCqMCbrL/l2Rkxnz+1WmKRuRt
         x3CVkLfVcdu3WAKiGDAI+2WROmPkw1XQb2wkwC00dIw+5Y3ZNFvwdW+6v1hjGGOjMiP+
         7Ob0bzQ+r6EkVNSKzpvJiV0CAlcbgdepk7G2U9xfqgqWWU29gzIh6nNiZvNzlIglXNs6
         oa3kcECsbsIF6KMdGpHgtsspc9kxCpc8UFrZVyQsKAfmh3BTztdyEchQlkGbGC+bezVx
         7BkZFJGvUheQdb3ejNrpl5dP+mLkuIRqUIZs/eeHz4Wv+sQCNwKivN4T1+W98oIuKyiN
         4DwA==
X-Forwarded-Encrypted: i=1; AL+hErHJjI3/tPaL+A3cgGwdaH1zPmXpB5JE4Dz57rDKU+lkidw8DvesQw/+PMP9QjIGrJTN6JA5pqWwog==@kvack.org
X-Gm-Message-State: APuU4Z/lLvZRhvUGoWJR6smpMVPkpQaXXX2b+ZXseZz1QAb+0cQnkIIv
	7gQtX9SEp5P8P19UzYopOKtfhGZq51p8MF7IsI2wSTK2VgLUXEjYhizJMNA5fpAwUVwD8hTwwAo
	cThvN8ax8EphUbg==
X-Received: from dlbps10.prod.google.com ([2002:a05:7023:88a:b0:1a4:c892:b166])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc90:10b0:196:e254:db24 with SMTP id a92af1059eb24-1b5fe85bdfcmr1174545c88.21.1796791658920;
 Tue, 08 Dec 2026 20:47:38 -0800 (PST)
Date: Tue, 08 Dec 2026 20:47:12 -0800
In-Reply-To: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791644; l=2836;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=8OQE5HyKJIuZr92A3InrpfAv1cU474zGalNBE3/7gOo=; b=V1d9ZZORi0KSknHUTmKhr8o8viy+xH1lk8/PBkKGCQIDhfahgYVjjFFD43Rv4NeRR2o+eRJGL
 iKEgcuWFKPiAZ22mYyiUj/WnpXz2tptwaHHITCPNWch/KA6+J4frMQV
X-Mailer: b4 0.14.3
Message-ID: <20261208-mglru-aging-fixes-v1-3-7005cc8d3f9f@google.com>
Subject: [PATCH 3/3] mm/mglru: apply protection in lruvec_is_sizable()
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org
Cc: Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, "T.J. Mercier" <tjmercier@google.com>, 
	David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: iq8i4c63irj37qt6i5deyb4i98gbgrut
X-Rspamd-Queue-Id: 78867C000E
X-HE-Tag: 1796791660-506170
X-HE-Meta: U2FsdGVkX1/1g6g8jUW5oujYmFWHUvPw8Au0CIpJok7mMGoJ4yyg7vijHgUR7OOncZ84KYiswCt/8z7NMW6QdVkKhIwWzD+FrFhPxuTZASASV+J5P3SMUZuu64lmmlmfJvfZbq6fdFas2LGF7YIYtwY7m8HtQjdmF3YBQh5ALVjQ4YFZTeMe8zk+QHfWU1U+TPeDKxHaJ4Kv/YXQs2ESuBmz11UJ836JJj75IwGqC+xAps4wb8oqkQGdgK4+UW0UnVN57kKSSpWciv5sqY5dVGtxOqBbxqq/6PK0liG/171T3YMwwBqBAWVVNxrHhol1RdqdiJ44yqMAF855lXxPXuSlcb691XbbKr8/8LLgrrKB1aobnnLdy8ixBjnMC3ygZeR6/8JCdBRioywypmWjoKZbWs2ITk+P0rL4vpKnD8naEox3Qmym7H01X4z7z0RP8iCSmuVh6t3c1ERAp6nZko/iPNlejURXVd1StqJrKMw+VCfjWCnk360Cw8oQrQKVfoNKRUg7kKSc9s0Mjmk2Sz1+O7Kg0ECfVJa20HRVreRycBHUkSMkD1vK8zXp9Bosrd92Z+JO4J6yFiz8iV1XR+olXbaph87EKF7EprJIMpSt6Vtu8N1ffToc0j/US2TScZKBgcHhSrLP1G7dnk4HhiJlqM93HUhWkGHn1C6xk77sqx3vqQar7M9XHHjHN0RpVGakADTKR83RmtBh1di1G+oHRXCVgIH2rCbU0MyRLzcy2qJ6wzUIMhvNKjyBSw4wtGsw+37BO+NA9Zu851DZtdk9D/ZsK6LZ21zYqHdndOCwSSjIC+g52A6H2WjP0SUZBcLTWMpUF6DCh3o6uA46vER9zz//J4Lra+R5it0lO9I0XoClvxfUBM5IGgMfZ3QmcXBqpruomfMZpQbR8HxvsrJITeiVoegO/U8Wcl7bQCUpU5MgVINMwzG5TEQwQWupS33X9R6OCAt6zsUo8Ji
 J8oDH2Oc
 GXIthXDbl46DanaMkZVTWRVAe5MmgoKzjzJKvSQ2y0kYT1+rFhQImdGVtofFNlXm+lSrjZUjAQLtIHfptGgOFIVHDX3f7gDdEjRoWOXJfncTb+Ki1K/1cgdwzam8UuXaQUO3qo9B8g6n0ikIYoafNPzkvgWTkOX1rgUQjUH/fUp3EWc3J/4yTlpZWSqvMqYHoKGyvkn61GZQx62CFHdxH4T97rcTvDERD9qXql/STzedV4Utjii70NhwD80eqAWcQdAD/6u5HGPf3bQIYWoo3yzD7X8L5s1ZIUx10n+U7eZLo1bG/SCT5pyMnprBlr2YN3lA4rCEbD76gehMOE7sM+ea45rcWPkk+/+DV6Fc/tXSdxngmNuoruPwwZZBHUq8sDzua/Q37iQ7LCxVJ2E4TM4Gg5QP41Hu04jRQFTfgSNrcFdaF0Ovsc3/tt9J3XX1sbDSv3jF4uyoFpd3nJglh0SH8qyaftzq3K8MQufqLx5lc1kG9A3RHltjnT48cPC6dU7WJ5PaxpLg8DIn4nV0Zr4m+ZpPV4AuJ2ffHoQKLZQ1IvEYm3X+Gi/sITurEPhAUf+PT/oFKfxwinoC4Z+fR7zS1BXopKhyFkain6TJ90SjokkRXf2GG+mSryGWM+Rl3AfturcC90KNj/5mpOTfWxr0GqOcblkeNSS67hTvFWxlTtlxVtz4uEsMdv5BVYw64x/tOju0rNyUq+pj3BbiT5lYQIKBxmt5hzp57ZyXnbcCjN5m6W7ZQGZA/khdSXIPaweHDKFV8bdq2K2KFb/CznsJK9JZdFLeuSzzrM9XazMJ+EixxZeSCPYWg4RNk2w9Bzt8sJoiDrOFyXik=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make lruvec_is_sizable() in shrink_one() apply proportional protection.
Memcgs made !sizable by protection will rotate to tail after the first
scan and young after the second scan. This is skipped inside of
lruvec_is_reclaimable() to avoid premature min_ttl OOMs.

Without this, supposedly sizable memcgs can end up with 0 pages to scan
in lru_gen_prepare_scan(), leaving them stalled at the end of a memcg
LRU generation until shrink_node() fails enough times for priority to
rise enough to overcome the protection. Even at high priorities, if the
memcg only slightly exceeds memory.min, then the number of pages scanned
per iteration can still be very small, resulting in shrink_many() still
being unable to reclaim enough pages. This stall state would continue
until either the memcgs get drained down to memory.min or until aging
gets triggered.

This brings the behavior of memory.min closer to the traditional LRU,
where protection from scanning is not purely a binary line.
Additionally, it avoids hammering memcg aware shrinkers of protected
memcgs while they are stalled at the end of a memcg LRU generation.

Signed-off-by: David Stevens <stevensd@google.com>
---
 mm/vmscan.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index e0fd66818804..8848d47c17bc 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4512,14 +4512,18 @@ static void lruvec_evictable_size(struct lruvec *lruvec, struct scan_control *sc
 }
 
 static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
-		int max_zone)
+		int max_zone, bool apply_protection)
 {
 	unsigned long total, sizes[ANON_AND_FILE];
 	int swappiness = get_swappiness(lruvec, sc);
+	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
 
 	lruvec_evictable_size(lruvec, sc, swappiness, sizes, max_zone);
 	total = sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
 
+	if (apply_protection)
+		total = apply_proportional_protection(memcg, sc, total);
+
 	/* whether the size is big enough to be helpful */
 	return total >> sc->priority;
 }
@@ -4537,7 +4541,7 @@ static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc
 		return false;
 
 	/* counting all zones to avoid premature OOM */
-	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES))
+	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES, false))
 		return false;
 
 	gen = lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
@@ -5669,7 +5673,7 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
 	if (need_rotate)
 		return MEMCG_LRU_YOUNG;
 
-	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1))
+	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1, true))
 		return 0;
 
 	/* one retry if too small */

-- 
2.56.1.987.g2ec0ab4260-goog


