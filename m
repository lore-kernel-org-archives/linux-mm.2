Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE60B606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CQA0FiCz
Received: by kanga.kvack.org (Postfix)
	id 803C86B05BE; Wed,  2 Dec 2026 01:20:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B3D36B05D0; Wed,  2 Dec 2026 01:20:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C9CB6B05E6; Wed,  2 Dec 2026 01:20:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 456476B05BE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:20:53 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BF2251601C0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:20:51 +0000 (UTC)
X-FDA: 85498044702.13.0D5F785
Received: from mta0.migadu.com (out-100.mta0.migadu.com [91.218.175.100])
	by imf19.hostedemail.com (Postfix) with ESMTP id C27711A000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:20:49 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CQA0FiCz;
	spf=pass (imf19.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.100 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796192450;
	b=m33x82hr2a9WU82BC3nfEV3xmuOYhxonLXE69Wy5jqgE+pZM0igg4QEub3JHfSC3sfkrVb
	yDbZI2oOkJm7VlS5U7KXtguFDqcy0vhtZuciDPvdH0GT4bGkUVcL6BKvJ6mouNr7jf28BS
	RSy/3bn7qRg6DPdJxEhX4O9EuEoWw5I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796192450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=trFPgAmmM/uIpucfJ1kOpOVO50o5QavEuxUcTPRqg9A=;
	b=ED/OPfc0udrHRin08zIhLNPDz8q2sK0hJQr7X8LIoj22Jcuomn9CQtbvWKvdBjxrUPvQNz
	gy2xBQ7WKPZ+/e8cmaf4dKNsSWHWEWL0CPh/vmvChfhp/4YwDZpmN84E/2YlbXE7hJJtx9
	DuGRFwt7g6JZkZXuDhkRQeU/hUzFN3s=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CQA0FiCz;
	spf=pass (imf19.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.100 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9ryqAS0SVXV/0WNm+QkSva4IRAbngcrsXjDxiGkK384=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796192448; v=1; x=1796797248;
 b=CQA0FiCzzlXskLzpEynNOgzWXBqcvO+bZ1KLKOOvHPokIY7kErKoWaPO2sv9B5wMKqotxZMz
 Z1SdHKXlWGfauEx6XSrm0Xlt8SJVBH2kl8dgbMclObh4gSAH4kON9BSiT3y1Z/wC0EH1fXZWhkq
 fv7KvEifuHXshyicPHCa0pOM=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 9ed8f2c8fab2ed20;
	Wed, 02 Dec 2026 06:20:48 +0000
X-Mizu-Trace-ID: 9ed8f2c8fab2ed20
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH 4/4] mm/mglru: stop counting isolation races as PGSCAN_SKIP in scan_folios()
Date: Wed,  2 Dec 2026 14:20:40 +0800
Message-ID: <20261202062040.284330-1-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261202061720.284064-1-baoquan.he@linux.dev>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: C27711A000C
X-Rspam-User:
X-Stat-Signature: wn9arumao8rg5sh6fb3x3u36urysaer3
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796192449-978166
X-HE-Meta: U2FsdGVkX1/VCuMF/uACoXKKQjkt3jhylBFEtTe6xuKky+vPpP1+hZ88AL4dxEQEvHXMu0e9pm1pCo5mRKDgaRazdFBTz+Msq1UfnVdTItmMTs5QqgEpjneRk7fM7+Jlc7yJKtP3E5WTJoO97/k0hP6FhSDfOY1QNY5CLI64vsQnJkKo8l3hgyVaE3y2xCkCsEQ5B0qsPJwR2cjB+ccFpHRUtCSLG+VK6dRYKurSnM7sUyRIJGUKnEeIqwBM4N+760wLuDTdOLdaKEepNVGPMxyd11dPIOmFcPuoqip2XmntDpIvAKQXEELqqZI4irRpqe9JFbGQGUz5KRIBFJ16PDWCCg0QEpo8h5TkWsOnlb1eb5llop3ikK3Eb6yPNPY2c6G8ChbxSQlDubDt8q5wOBbFRUwPHmeD+IbRrwlDr6RDnDsqpl12tepioxRNUJwEhQlwJlE3doPAUj/hZEVNi7tj7faw1AK60Uf5QgqlkvGZQ0T+Ugma60omdv5J6H/Gu50ukSzhCARjqVzHYT9eRJix1vM1mC1HKDXU4+xhFRJvc4TGdqDgOjuHLA3fiaGVMXj7iPPeV1O3Oq5/HtvYoWAUcDTwKIliGw6CTQaz5WNu8svijYQKJRVuTPQBzD1tsM0BMvyar6OtaIaO+dTGl5QGKpZ3SYV5NgH0q25A5OJZzCa4JdwiSDof5y/MpX0Ied2Dlg7MwMmHrxUjoSj/MuMfS0f3DvDvKddmW1e+kcCsfIHjEFaZegCvXkkeA0kYZrTalwcF6r107VgTO3tyv5T4DPjVnzwDRZS8EliA0iuVGCJoXZQ6QmEz11WyJfS2PsZkGE0wlYw4c8w8V1RnfvM7IVNSECJHahwWFbCju8IwBIuzU4oNGHE/nZUgfpoj5z4/ikYgrcZBVeMDkGU1V25yuYWcA3Cpu2wE1y8Mz4sVGhyBOZtRFQfMq/gBy8u/F4V2k3iQZiV9wnYaKFn
 xfoy6bE1
 pNuqg2TRD3MO2vvumSAv0exy7e180cDpXSqwdGpu1B5yE2YEkdAeib8IzLzLwHjmvuTkmnfW09J2orfvNqkdroELdNKAZZZbrpj5C7cm+T/bp5MDGkeG5KcY9FusJH/RNpoXqM3cNuJqTaHZZ4x6NGMt2UqhUH7A4btROPplzVmdJs9ZWAMFcfkKCUj3m/HDOwl9qeRM1HVhyDk6T2Hq5VWkrxgubNioqvQ8MOQ7WZjyj+EoTcYHBqpU5FYdxVkpWzJxuJ66qgWxWlYnVQNang9slADkVQKaflfOrvG3BXD7gCsnCG6o8NZhyz+4XKrRgcFvB0EXVo08od9gf+WcxA2U7KGEzv6wW4mZLjM2e5TrJaxIUp+7nfkOjqhi+VEtYw8XamG8Wzl3KH84On7G+nGwSMAtVro+LjAECxYx4kTzAyK2uGCTtq44eqErFgHC+QoK9t7lvNH0pyCQtFMyoh72UScW6vcruKGipWiYCUmagNP0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

scan_folios() counted pages it failed to isolate because of a race
(folio_try_get() or folio_test_clear_lru() failed) and reported them as
PGSCAN_SKIP and nr_skipped.

PGSCAN_SKIP is for pages skipped because they sit in zones above the
reclaim target.  MGLRU only iterates zones at or below that target, so it
never has ineligible-zone pages at all; the only thing that fed
PGSCAN_SKIP here was isolation races, which misrepresents the counter.

Rename skipped_zone to isolate_failed and drop the PGSCAN_SKIP
accounting.  nr_skipped is passed as 0: the field is kept so the event
still lines up with mm_vmscan_lru_isolate, and the races themselves are
transient, the folios go back to the generation list and are retried.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/vmscan.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 9211ffcdcea9..9894221cbb6d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4867,7 +4867,6 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 	int sorted = 0;
 	int scanned = 0;
 	int isolated = 0;
-	int skipped = 0;
 	int gen, max_gen;
 	unsigned long seq;
 	unsigned long remaining = nr_to_scan;
@@ -4901,7 +4900,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 	/* Scan eligible zones in descending order. */
 	for (zone_idx = sc->reclaim_idx; zone_idx >= 0; zone_idx--) {
 		LIST_HEAD(moved);
-		int skipped_zone = 0;
+		int isolate_failed = 0;
 		struct zone *zone = &pgdat->node_zones[zone_idx];
 		struct list_head *head = &lrugen->folios[gen][type][zone_idx];
 
@@ -4925,18 +4924,15 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 				isolated += delta;
 			} else {
 				list_move(&folio->lru, &moved);
-				skipped_zone += delta;
+				isolate_failed += delta;
 			}
 
-			if (!--remaining || max(isolated, skipped_zone) >= MIN_LRU_BATCH)
+			if (!--remaining || max(isolated, isolate_failed) >= MIN_LRU_BATCH)
 				break;
 		}
 
-		if (skipped_zone) {
+		if (isolate_failed)
 			list_splice(&moved, head);
-			__count_zid_vm_events(PGSCAN_SKIP, zone_idx, skipped_zone);
-			skipped += skipped_zone;
-		}
 
 		if (!remaining || isolated >= MIN_LRU_BATCH)
 			break;
@@ -4947,10 +4943,10 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 	mod_lruvec_state(lruvec, PGREFILL, sorted);
 	mod_lruvec_state(lruvec, PGSCAN_ANON + type, isolated);
 	trace_mm_vmscan_lru_isolate(sc, nr_to_scan,
-				    scanned, skipped, isolated,
+				    scanned, 0, isolated,
 				    type ? LRU_INACTIVE_FILE : LRU_INACTIVE_ANON);
 	trace_mm_mglru_scan_folios(lruvec, sc, nr_to_scan, scanned, sorted,
-				   skipped, isolated, type, tier);
+				   0, isolated, type, tier);
 
 	*isolatedp = isolated;
 	return scanned;
-- 
2.52.0


