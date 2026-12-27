Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CC19606A334
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 12:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf6QMJ67
Received: by kanga.kvack.org (Postfix)
	id 46BEC6B05DD; Sun, 27 Dec 2026 07:21:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41D116B05DF; Sun, 27 Dec 2026 07:21:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E4576B05E0; Sun, 27 Dec 2026 07:21:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0168F6B05DD
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 07:21:35 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 89FF480474
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:21:30 +0000 (UTC)
X-FDA: 85589673540.22.84E93CE
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf20.hostedemail.com (Postfix) with ESMTP id B387A1C0005
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:21:28 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Pf6QMJ67;
	spf=pass (imf20.hostedemail.com: domain of matthias.goergens@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798374088;
	b=8YztoOCVOBTl5UF97RCFDjd/Uea1gx47zyflslBycg3VcKYmVFqrT4u+oGjOANo1pDv76T
	vCMqJTi/ppLkjDaEtKGbYZqM3xAlMjGcx6tFCHXdcE0BRBWa73hQsuNw6idKhA5TrZB5cE
	LPyy7dh8O/qaRjV4MfmFMZ1Vzoe+GmM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798374088;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sayshn0avQDWnwUylXhMjEa1EcKEvfnmkO4lHzo0bds=;
	b=aoOZ21y+6XkmrB26k8Srd8Y+3iPpv4c/SvhSZha4zHUX2amLRALX6E3OxzEPU4dLdd6QRX
	AHM6up2DegPKDp2zDTxndsQBLvIGmJPJZAxocz90JwloH0eTM2JJcioczCVaupPWAcjFhc
	pewwzbz5d7WfEN9LURa3MMjNluns6yM=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Pf6QMJ67;
	spf=pass (imf20.hostedemail.com: domain of matthias.goergens@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso9926179eec.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 04:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374087; x=1798978887; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sayshn0avQDWnwUylXhMjEa1EcKEvfnmkO4lHzo0bds=;
        b=Pf6QMJ67VG4s9HRl47njOCKWdL/+M0uN2VQ+7VRCBdpikXkJd8SOcf7bb4SSFFtwF8
         XOvrg4U647awvF+ajJikmuaRi/TsGqc1Itl9zFG6UcBCVjVWkJ+XHtQ7iotvrqx9OcoP
         2rjxQ6gzDNWobHsj37l6Y73vK8/o1OCEwPf61Vt1RCTMzxWjpJfBXXGEz82LbCukcnMo
         Gxx0E2UKXB7m5/X39XJCJSHOqQmXvyH+SgUylIr2/L+B32dDUVzpP2d3c+m7rAJ2KElc
         Tijk3yHPHSgZpL0PuFIzCv6DiD3Tn+zFpb4yJQ8FisGtPUd3mTYT7hriQHkRnKxNloME
         xjKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374087; x=1798978887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sayshn0avQDWnwUylXhMjEa1EcKEvfnmkO4lHzo0bds=;
        b=y4Yy9e5nuLSGfeGQV3toX19VHdvVLS1VIsNvhNdITBZWCmvOq8mX97Ymj0WyY5aNCX
         ON+iqLnwx91gXHpafRQQePBI5iYmMWmNACP/EJLBF2XxOr9wTvtOVUWrP2LsYef+YOtZ
         IegPzLN4mjRYkBJuI2/IK+sZUU/GhbCAAmkcMqr66sOoiJmTy1zHsXPcI2lYWcF1pQ0/
         qU5hopzhCN0CAkeJaKT3CHlYf32pbh0JwAZYRpgvYVtHUaKaLleiP95Lnrrbxp07OzFS
         W1gGaE9r0oLKcdR2ORJVg4HKZ7RWgFoC4TJvztdx8T7sAvQ2E19GOrHDLn0z/f8hypCX
         I4jA==
X-Forwarded-Encrypted: i=1; AL+hErHVR2+gvAr7hLrF2YgZ4LG9Vc3Xf6F1RvA1Bb8IzK8EA78NP6BxIl/uJsi4Vs3h++CcWrr+/+0MOA==@kvack.org
X-Gm-Message-State: AB4q+uH4l4eP2PyNTIIGFMetZcJgC1QVUfkAVEycBYhDHtmwdFxYSE68
	+4t3Pzs4I56rU7o+iR11LEOBtsRa+6KcC7F34ZzWzSyyDF2xKLKCelnJ
X-Gm-Gg: AZFdTZe6EJk+WtVQqSTaHdjVvs1iVqSZLeKBooLAaLnTDqfMi2wBnE/zjtpzyAgFX1Z
	10HQOdIYLsX5ve+bSMK1QVngwfh20aeg3zE8bb60C5vzQXbiOTsGS1a3AwP2AVvqe1B/ue8ctNg
	9rQjiGZMF7QYKn7uIgRBf++INsNqcRSQxboxwJRLq48KcEX5Jq9qwkZALZo71jhEOcU/1q+DseW
	xsxhyqlUO5LQDc7srP0F55rQ5/vbpCMtY4JImwBRM3TCajqPTESQEeOBuWwtGLnFpx+JNgn+px2
	ylkv+vCGE4KKRebZbaTGgdsoGalfy1jRNeuRSvyhsBPC6JCoT07E4uR0ZQestl2JNz/JOGAhdtn
	P5fkkhE2L0XPd7BHm9z69vPKhPkApkds+qfvVCx4OLmzD97aJZbJGwJuQdKlxrcwBjKgEaSTSaG
	hC1sfMRnZcvAxwCA0QydPJnGcycF1UvNHa8gRuKXuEECB0Tl2a5uCZ9ecmizQP7TFveAkghR88y
	NnR8vfoJbIb7jcXwymWK66vPmWf3Pkh4A+HbDSBiTiYPTDnmv0O7EUYX6Z0C3Ldly8/Hg5WrUkY
	zI7Iy0UiamJQIL1et3u0jOgZiS7azGb5NzmGAjxhP8SnVJ6g2MiqOiJgQr7ThYhR+YqfNsqBUXP
	ldl0wYoclCwX5EHep7zmH8Y8UglCWpUDbVw17vZN9Tr8KlLCLdDrQ9S+87AW1ae0C5OzODv5Nh2
	UL5xKPYaWwieNMsqRBWgYA8OKj+AtoOB76gos=
X-Received: by 2002:a05:7300:6da2:b0:38d:d75:c300 with SMTP id 5a478bee46e88-38d0d75ce71mr19524399eec.32.1798374087318;
        Sun, 27 Dec 2026 04:21:27 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm13367224eec.17.2026.12.27.04.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:21:26 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Matthias Goergens <matthias.goergens@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: [PATCH 2/3] mm/mglru: don't let a page held by another CPU pin its generation
Date: Sun, 27 Dec 2026 20:21:06 +0800
Message-ID: <20261227122107.169580-3-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227122107.169580-1-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: oohjttb3we8xjk1nr8nwa1rrt1uzpjzs
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B387A1C0005
X-Rspamd-Server: rspam01
X-HE-Tag: 1798374088-742540
X-HE-Meta: U2FsdGVkX1+D5f+ZJskY450rYWnMikZlxcK+cnLv6iLJiZ0etU/vjAjfe8udnY05jsR0SHrmxvUVO+6lZ+6FPdbeCFRsZZAD51gq71MQsQ/kf6y1DUC1ruS2NWT5CcUaE+PkIHiA9ben5NO1J8noJQa1ZdkOPIVfapyaS+5R/hPl0WR56mbz1s+mOexRrsHZ8bkT+Sfnf6wlFWkTiH6MjMfeEZHKrCm/5p/wcAlL/szmTdUtlF+RVVWrD9enT3Po0+SKCS8ftIo6iBVdnnW3tKFnRhqOauUYVzp2hDgJbVVw9JDnHmYZBYcWZPEA4jvpaYPoa4YQ3o95X3iL50O788Wh1wyCcc/vWulLWHueGa3pcNbDbeyzwu9YvARA/gXcUKnsTXZ31QRz1SC76bHVYFrEl+pDdVWYBvsDhBm6hMhn0iW1PUCVpRNwEO1wCxq0qeiP31IC12bdxanRGr7dcVE+zPiZEZELsdz0xOpjQeTp2EaD1uQehLNf7USg0S8tl1UQ1BHTiBbB1gm8jbrAVyns4maWi4ztrWnHVBSA8hjT7odVF3DDy2X1oVV5zl/k+x1uNbr3SzAtOTOwrdhc4giRO+GujR0bYslq+R07krRZsTk+UzfmurNGuAlk8iUzO5XluqzkiWKMAu8b2yX6zoYdt3hYillGo5l4N+CKtxwfTFg+3zT53BLgnAwYfBuLxtaD5noR+EVbZ9p7CZcFq3yOsFZZR/PAmg/XOWY1KI9qZC0nh5+5876eqxexuC6toGlGgpMuSOOrScnIB+IXFFUf+XTibsVqDNSLb0t0yPoE1bHseDektl1mMRu6kNtOtri1Q9UstmB6xo/56ZfvbEbixbZ9O7zBEqLxBviSZkmkoxRC343LRkpXdHNGZ1c/MxnelYeCyLnxnYM//G/Ws5T2ai8H237Y0ZkLOAEo27HOFZ9PbjAhMRLngYR/1hPNu644YCgh46icEuO2bOy
 Lyhvv3h4
 Iq/CB07x9nYBFD+T3rrqXcHiCfpU8xKTCrGESg2nyogCL//j7ytrQuvNel8pp+QGT15jgAm54zQKapyaBGCZxjRCzvHX4o8+Bn45/ud5MBb/zgA2/EbekowTGU2od1xA+moVq/hCGg5tkVfFgBU6ZgHQ/rJbOynjuSWfA+QjfMUDOkEx5mZcOf0aqpjAV+E4CdE4j8mHYWsFy3Ljj4ko2Bw2yyFzOpIWeuTtQdkXxktYW9QClQ0fPEhpO2qqRIRq+xuCozSfbQRc1T+nTki1WzBoe4NPawt70E08fyM2+UX2ySgV2MehTjv1HtqYYpCmHV+ad628ARoj4TIJl6h7dHbp3Wn4ZB/TJbVaREbaeiL3KJC8+tRWmhwmFwdaArm/++SJLBoFwIMrgSZObHzL6GeFp3gH6ZDklRU9oU3wR4O0ntoyqIbRvRqYI8VT1GNyzyfDWuBxC2UKnkzhuYjr7OWMI271SM8uuGFg4OH98gWFs2wTCPE4OdiOEb3YcycjOxK1+8z0ahJlehn2FnCIH4koGI7WNIuMzht1zQUc/AZAg7otxVRpljiONgtQ3+ypIQkJOQTCrqadHfk0J4lSP6DAQGaYQPrBBlcKI0eM4VXVpSM0kyI3jIvhIxZNnzrBUoCNSPtQcbW0Ey/2h+bQdGWtSM+10RWg19t5Hn2x0pmb76P4hEm3s8eLWxs+vuei0ekdBDJCBd9oC568=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

scan_folios() evicts from the oldest generation that has folios on its
lists. If isolate_folio() fails because another CPU has cleared PG_lru or
dropped the last reference, the folio goes back on the same list. If it's
the only one left there, every further scan picks the same generation,
finds the same folio and isolates nothing, no matter how many folios the
younger generations hold.

This normally lasts only until the other CPU gets the lru_lock. But if that
CPU is a vCPU that got preempted by the host, it can take long enough to
OOM with most swap free.

The other CPU is typically in folio_end_writeback() ->
folio_rotate_reclaimable() -> folio_batch_move_lru(), which clears PG_lru
and then waits for the lru_lock.

On v6.18.71, KVM guests with 768 MB of RAM and a 2.5 GB swap file on ext4
hit this in 14 of 15 runs. With the same change none of 15 panicked, but
one was very slow and hadn't finished after 420 s. Mainline scans for
longer before giving up, so it's rare there, but the futile scans remain:
with a 200 ms delay between the two steps in every 20th batch, an emulated
guest made 2,027,216 of them in 253 delays, up to 101,745 in one. With this
change it made 17 in 262 delays.

Move such a folio to the next generation, like sort_folio() does with
folios that must not be evicted now. The other CPU still finds it, because
it looks up the generation under the lru_lock when it takes the folio off
the list.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
---
 mm/vmscan.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index d5f9732af11e..d1b1e71dee48 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5252,6 +5252,18 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 			else if (isolate_folio(lruvec, folio)) {
 				list_add(&folio->lru, list);
 				isolated += delta;
+			} else if (gen != max_gen) {
+				/*
+				 * Raced with another CPU, which needs the
+				 * lru_lock to take this folio off the list.
+				 * Until it gets the lock, don't let the folio
+				 * pin this generation and hide all the younger
+				 * ones from reclaim.
+				 */
+				int new_gen = folio_inc_gen(lruvec, folio, gen);
+
+				list_move(&folio->lru, &lrugen->folios[new_gen][type][zone_idx]);
+				skipped += delta;
 			} else {
 				list_move(&folio->lru, &moved);
 				skipped_zone += delta;
-- 
2.98.0


