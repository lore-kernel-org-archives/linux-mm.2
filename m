Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A21E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCgj76iE
Received: by kanga.kvack.org (Postfix)
	id 3BFC46B05B1; Wed, 30 Dec 2026 10:47:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 370276B05B3; Wed, 30 Dec 2026 10:47:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 260986B05B4; Wed, 30 Dec 2026 10:47:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A2AC06B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:47:20 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 20E2D1A0154
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:47:20 +0000 (UTC)
X-FDA: 85601078640.19.6439665
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5B86EC001A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:47:18 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HCgj76iE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798645638;
	b=ZrRcnX0L1gVdr/RMdeYnbXyDI5y/IX3/10eSG+XjYN65CQlXRsYRGl58RS6yffS/LL228k
	BwO/uHaduvPokBPhjfKOJa3C5OWAekqQmVsyIg7/3U68oSCQOwRItscv+MK/rhjkT/FCWK
	s21ivqpdbBR1YOmDHff0ZXMA0fR2Qsk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798645638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=N+f7/D7Kq214X7OC1sU2VlCOHMoxxSVFRXLMvLtQ9+U=;
	b=WgJ22V26xB8h9sXrAMzWrOPu8EGcTzjpYkm8TH3+qWWmdphQz6DlZWZAbCoutjlg6V2eqJ
	XcGqDeeZx1t1y0Wps/dlmUYnIDbkjL8FT99N4TpNAv8Fb4CEPQkKVDQ0XRiAkRr/dIvjzZ
	pFzBHmjjl892sMbDDTXqRSdukAg33v4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HCgj76iE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so2619667a91.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645637; x=1799250437; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N+f7/D7Kq214X7OC1sU2VlCOHMoxxSVFRXLMvLtQ9+U=;
        b=HCgj76iEv+n/afhYvlYN9ia1jkZIuAWMiTqcko9FFOQ4ar3jsl9o/deGumhbCK74Vo
         4Lq/5B7a254CEqlnb40OtHJ+mMB3yCCaDChfN6nC4g0SM3BaVip6HEQtmWvmJrAziH1v
         rTKWRY+Je7I7UrJ/DVttChWjGvSnjC8aG5hLEJ2hTM+dabqZu6ipo99Y3DyoP7EWJb85
         1mCc4Xxh6Ux04u+d8djNZAJpzsnD/VBezEJ3PVLeig0ZCBX8WWYhMlmaVEe9m+E3AmI/
         cC8x9mjadrWGTYL8DAjXRRLSTSK0KGCFDDKA/USMdEmKv6DKtIUfCnLPfqT3+c+aysqF
         FMlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645637; x=1799250437;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+f7/D7Kq214X7OC1sU2VlCOHMoxxSVFRXLMvLtQ9+U=;
        b=qhuKmYUhXTQicbjCcUamadi2u3jHb3Qi+V88Srf1YF29lH/dj0LNy9UFFTor1Et/3u
         0N6hzNHmCtqd6hD1SYjRoupJ+oBpVwhu/AtCDCH4ibiLZVoDuN7cJRhd3Hm8g1N0UFLR
         8ez4ru9iwPiQBVD5DK/1WDoLgydFowBSzHHl3lKex4GEGBoWjwH8Stc5cvMCUEXpfJcz
         5mIrufZZOn8T0NMURHMB3OE29zBH38ruT42C6yPMEcDAc6LQmmnvG86pyXgT9NV70o2a
         QOkGW4yi5JEJuNwZrbu4U41j7B79r8dG7ahUqFLoOGUOvH6uCUrLXUA95GCOopHT0nfh
         gn0A==
X-Gm-Message-State: AB4q+uFfncZjxk7YqbPMHS4OP7scb7jGGZCX6wFZn/+ScQMBxc7123ll
	9RWVsMFYk2dCXAfHPHqq55BG3S3w2Ufc4ayu1Fj5F/psVVBylid3pXoW
X-Gm-Gg: AZFdTZcYOwNDTVd52kVobq++HcGxVXK9+dNa+tgYYZkWmNMp4xIuuZK16XfU0416QoO
	4nioGmoguccpDCDjsuhCe/VuyZ86xwkXA2dADKgK34EMjOtd70np+sZPPRbQmTkhlbkI6mvb321
	1h450iHQHKnQS8tzribQzExHNt9XlnZLc1zu2HAHr/5pHCUVzMSOuxnEtLI0KQg7/sI/CcTJV7T
	4DC15O/mytsqas56rBvSRKy7P5xdzboDI9+I/ahfoE8GFGXFrfl9ZO6bHoWkI0vCmRsBy/rgZQP
	+mPADsQg213jGd5RPEdbJbcgGHwYpvexDhKsGCnK459+F/lDVK96Nuj9R36XmVnPuy0N5ckOlEc
	fzU6kixdyRw+QNUTBUSKyIzdJKmJgDgWMeMUOHbDpfmWaYgvssHqed/bveDbRAt5Gl0r+qkV1FT
	vURpaQCg7+181GEnTLCITkW7zD3/hxtmCTnkAPHsfPC6WajQRaByKOSuEzzxpLVjmvrltyCDFEJ
	Ppz8x7h/URleJ5jP7q2Ia8LQeLFw/eS/mCAtkqc3lSk0OvAN4ii18M2M57blpKDCM1+vuAyA83B
	SKHQF3RgWmKPALt6MuyTnd4pIzjhyRz8+mqBYEdVoi4xxlONo/m0svE95zHz/vGWb37MtdQrGZF
	JwGj84mVZShDRfE7PlH/irWniGi0/djLye9d0tW3VrX3gFkDC5frrpOnv9grh6NZUzbo=
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr22481877a91.61.1798645637128;
        Wed, 30 Dec 2026 07:47:17 -0800 (PST)
Received: from szth-acg-baixin10897724.szth.baidu.com ([120.72.52.17])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm54226395a91.1.2026.12.30.07.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:47:16 -0800 (PST)
From: Xavier Xia <xavier.qyxia@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: linux-mm@kvack.org,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Mel Gorman <mgorman@techsingularity.net>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Xavier Xia <xavier.qyxia@gmail.com>
Subject: [PATCH v2] mm: page_reporting: report pending pages when isolation fails
Date: Wed, 30 Dec 2026 23:44:05 +0800
Message-ID: <20261230154405.3950339-1-xavier.qyxia@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: t345n9jp4z547azocsftgcdpmx14tygh
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5B86EC001A
X-HE-Tag: 1798645638-569907
X-HE-Meta: U2FsdGVkX1/Nc6Y+H+HFeZrYWs+6+Zf4O+2tHAxTfaUqWiAKqqINM1nH+2ByAkm5chyHKqudO8NgjLrinp3QG5dksU0Zv2gGgrPiSxt7EI9PLRVgtrqqc4KGZm2LaX8Hfy8hR0SX9krTU/dHdW53/PUC4TjTUMB30IV1yClx73Oy+tUCBsD2wayJndo4CfCG8tayhbl0mVAwiSwme7B76jygH+vOC0N9J0CsMKa+sH+D0uesnh9+Ai7Yc3rVn0vDNgCCvDC67MmSCYhfn/8MyV4G9rMzWaiVH8JKwOdXaWdUGRxNVeJgtFzIWj+YkcBgLbkizsiVVy+EJUwi2tAfm9TR/ID8OSXmHS8waLrNiSoPJ6SEi0TOzM+vd0nHdJOkG489aEFVeYW0jQ9e712zBJKBWrK9FtJInhZiUC7IOZbRj6n5mWxBFvTI8KMsqqFUqkAWFQ1V4AcYjPg7pekbL7KXQ8P7cbx5N+bg/KFLOemXGeAuERAd9DwGKYHepvgbioDgi6/uYwsOAABmx4/3SyfmIkpyV8a8JYiRqXiNUhx1McCnG/Mcy9TscSkBXwjLHUmbVSEjQQ1aRs5Upfn0y9prvk3Cnl0C5urhOzJ9SYdUFNjoWwFRtc6kVNYBO8MkJq2ETXBT4GlRCrRD67WkID5b4HxA4aqWL7JjpBJm3Ajth0kZ3D5qSYiHpQwbBnyqaUYNOWL5yDd57I8JwNrLV4WO3Q1M1Az6cjv8Lm+TEdiNbpYb+aX0vvRWg2X4y0gBl0D60KQmSLEat+GJnWx0wWfOoZj+QImtD8DW9Qeopr0Lr7waNW9fZ4n22NVJgUUHPMCgYmSKRZDHPJjn7riutEiC6UA7GLymmhhSg6I1mS044RKuhi9TXNeswS9IQFjNSmxYk1HsuZoG1Nb2375eEsL/5NdDy108unouZUI+fLbOe3Eozt5rvXQlLADkN4NiBr+NANhg77toMBYiOLI
 TR9lL8Zp
 Q4iKfMFAaoQMvAhIIWq8OlOYYryqZRWIyBDFLoqXVusmZmG6WgKWiCXcX+QcaaRMNvYigKJfKqPE2ue0MKzLjFLQCA010BUFpr6LBFxWQ20VoWugphFvFNf1ivS6bRIGSnimCCEQ9M/M7rEt72Dx7sjzR7Dd26s4G6jWfP8L6fiaqD5ar7biKnIDRZ/1zwsXB0so+zpCQIIPxWEMIHy2KpNIONNjsrf27xCxObzbCz/o1drot+dWbdKUugnRVvZdql92N6Gf2m2RhVK99YB3qrs4eJuW/HeGVfzDzZ9X4L2HnGzSBfliaXcHwEKvDQVG4lirO6JOxTZ2SmE0UcI/2qNHNE6W+KaNFn4xQIoRprM1nK4RQ5X7+WS8q7A+x0eRkq+O40V6mjqTR933cZFaxhvqOvYalgoMtRF/7aqDAa1+t4oEvhDZ5/HhcWf6zZifs+kc6v1eUS1FX+LeTGRjrEVt0aNlxx/QN4uIOvQBTHcb/6tQQA1zdLkANcSRVWG91HxP/Unu85Zm5CzpBUnZN0508hlvCArq9gJ4KDLDRkB4LCUNfB+Nrsf1eMmx8QwznAV3deJ3AcNHGJcdhBo5iLeALTiCsjfUQBcQP/Ekj2Sn7DXxFD9efzDtPBoLnXI/+gjwMy8RYk46Oy6A2/hzKGFeVHubIKPFuFXFUpZRxCkmdMJTW8L1EfjLoYEMEmQCBVVADBOXtxOgvR/B54hSKtb9G7H3tbfOzIbAbH+be6B1dQ7LIGEhuCXPoayDaRualFZrBrO3hQUTQsDAxeONSD4HBvA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

page_reporting_cycle() collects free blocks in a scatterlist before
handing them to the device. Before taking a block, __isolate_free_page()
checks the zone watermarks against NR_FREE_PAGES, and the blocks
already taken in this pass have been subtracted from that counter.
Once most of a zone's free memory is waiting in the scatterlist,
taking the next large block fails that check, and the cycle stops on
that list without asking for another pass. The remaining blocks stay
unreported until an unrelated free happens to trigger one.

On arm64 with 64 KiB pages the largest free block is 512 MiB, and the
first pass after boot failed on one of them in every boot I observed.
Without the fix, a 2 GiB first-touch workload got all 8192 pages of
that block unreported in 4 of 6 boots.

When an isolation fails and pages are already waiting, report those
pages, which puts them back on the free lists, and resume from the
head of the list so that the block that failed goes through the
watermark check again. The partial batch takes the same path as a
full one and counts against the per-list budget. If nothing is
waiting, or free memory is still below the low watermark after
draining the partial batch, stop on that list rather than repeating
small partial reports under memory pressure.

This reports memory that used to stay unreported, at some cost. In
the test above a pass made three device calls instead of two, and
pages returned to the host have to be faulted back in when the guest
next uses them, so the first-touch workload ran slower with the fix
(3.9%, 95% confidence interval 0.5% to 5.2%).

Tested on arm64 KVM guests: on 4 GiB, 16 vCPUs with 64 KiB pages
using virtio-balloon (v1) and with a test reporting driver pushing
free pages below low_wmark_pages(zone) mid-pass (v2: stops after one
nents=1 report, matching unmodified behavior instead of repeating
nents=1 reports up to budget).

Fixes: 36e66c554b5c ("mm: introduce Reported pages")
Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>

---
Changes since v1:
- Re-check zone_watermark_ok() against low_wmark_pages(zone) after
  draining a partial batch, so concurrent memory pressure does not
  cause repeated nents=1 reports (pointed out by sashiko-bot).

v1: https://lore.kernel.org/r/20261218075639.940070-1-xavier.qyxia@gmail.com

 mm/page_reporting.c | 45 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 32 insertions(+), 13 deletions(-)

diff --git a/mm/page_reporting.c b/mm/page_reporting.c
index de587be17..a399152e5 100644
--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -149,9 +149,9 @@ page_reporting_drain(struct page_reporting_dev_info *prdev,
 }
 
 /*
- * The page reporting cycle consists of 4 stages, fill, report, drain, and
- * idle. We will cycle through the first 3 stages until we cannot obtain a
- * full scatterlist of pages, in that case we will switch to idle.
+ * The page reporting cycle consists of 4 stages, fill, report, drain,
+ * and idle. Repeat the first 3 stages until no more pages can be
+ * collected.
  */
 static int
 page_reporting_cycle(struct page_reporting_dev_info *prdev, struct zone *zone,
@@ -162,6 +162,7 @@ page_reporting_cycle(struct page_reporting_dev_info *prdev, struct zone *zone,
 	struct list_head *list = &area->free_list[mt];
 	unsigned int page_len = PAGE_SIZE << order;
 	struct page *page, *next;
+	unsigned int nents;
 	long budget;
 	int err = 0;
 
@@ -206,16 +207,22 @@ page_reporting_cycle(struct page_reporting_dev_info *prdev, struct zone *zone,
 
 		/* Attempt to pull page from list and place in scatterlist */
 		if (*offset) {
-			if (!__isolate_free_page(page, order)) {
+			if (__isolate_free_page(page, order)) {
+				/* Add page to scatter list */
+				--(*offset);
+				sg_set_page(&sgl[*offset], page, page_len, 0);
+
+				continue;
+			}
+
+			/*
+			 * Pending pages may cause the watermark check to fail.
+			 * Report them before retrying.
+			 */
+			if (*offset == prdev->capacity) {
 				next = page;
 				break;
 			}
-
-			/* Add page to scatter list */
-			--(*offset);
-			sg_set_page(&sgl[*offset], page, page_len, 0);
-
-			continue;
 		}
 
 		/*
@@ -229,10 +236,12 @@ page_reporting_cycle(struct page_reporting_dev_info *prdev, struct zone *zone,
 		/* release lock before waiting on report processing */
 		spin_unlock_irq(&zone->lock);
 
+		nents = prdev->capacity - *offset;
+
 		/* begin processing pages in local list */
-		err = prdev->report(prdev, sgl, prdev->capacity);
+		err = prdev->report(prdev, &sgl[*offset], nents);
 
-		/* reset offset since the full list was reported */
+		/* reset offset since the pending pages were reported */
 		*offset = prdev->capacity;
 
 		/* update budget to reflect call to report function */
@@ -242,7 +251,8 @@ page_reporting_cycle(struct page_reporting_dev_info *prdev, struct zone *zone,
 		spin_lock_irq(&zone->lock);
 
 		/* flush reported pages from the sg list */
-		page_reporting_drain(prdev, sgl, prdev->capacity, !err);
+		page_reporting_drain(prdev, &sgl[prdev->capacity - nents], nents,
+				     !err);
 
 		/*
 		 * Reset next to first entry, the old next isn't valid
@@ -253,6 +263,15 @@ page_reporting_cycle(struct page_reporting_dev_info *prdev, struct zone *zone,
 		/* exit on error */
 		if (err)
 			break;
+
+		/*
+		 * Stop retrying after a partial batch if free memory is
+		 * below the low watermark.
+		 */
+		if (nents < prdev->capacity &&
+		    !zone_watermark_ok(zone, 0, low_wmark_pages(zone), 0,
+				       ALLOC_CMA))
+			break;
 	}
 
 	/* Rotate any leftover pages to the head of the freelist */

