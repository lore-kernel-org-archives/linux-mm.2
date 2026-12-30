Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6078606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 12:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1YDt4b9
Received: by kanga.kvack.org (Postfix)
	id F188A6B05C6; Wed, 30 Dec 2026 07:42:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC97C6B05C7; Wed, 30 Dec 2026 07:42:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB7826B05C8; Wed, 30 Dec 2026 07:42:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AE2CD6B05C6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:42:06 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3C812A89BE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:42:06 +0000 (UTC)
X-FDA: 85600611852.06.37A391B
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf03.hostedemail.com (Postfix) with ESMTP id 857412000D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:42:04 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D1YDt4b9;
	spf=pass (imf03.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798634524;
	b=BhlTfRJDlFmdODj8ezBDJpGrUXrzXxKKqsyY9Qb6sWLzRT+jGZuDfnWaMNBs44JqbJ/qgA
	dQAiZ0qC/MRJkAKf1TLn9ZWIrZUXUk+ePnD8rMGQZ9LYa8v71aZzaP1UXvsf5N48QfTTBC
	iOnWcnk62+YLCKQMJGkkhHbk9HTfDqA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798634524;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=D40utI/JTacYnCH+akQaqU844xkcYlVVNtMRceith4Q=;
	b=YslhdOwBybWhEVpgjusTa/8G69zpWnX7Z4BgnVPZj6utxehpw9q7QlHvAMqyFomRj/KaV9
	070KxTAuA46/xGvNrOUOnv+edZROOHAgKd7vEVwcTWgmTrzROuqdsDOmiNBIHDa1dNwVEg
	3nft8Bh/LQ1QKENvcWJZ7GjJf3po2vE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D1YDt4b9;
	spf=pass (imf03.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f29820c39fso2211336b3a.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634523; x=1799239323; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D40utI/JTacYnCH+akQaqU844xkcYlVVNtMRceith4Q=;
        b=D1YDt4b92jjuw9f22CFS9/bKqUsJuKeQO4Da6u3bltVbJNi2YCeEDkDceaoL/5G2Is
         S3OI1hq2ffxh81MfJWdux0Sn4HT2dSvsET6NWT+wB7vsVekcrLE5G02t4ZEzWWY1fVCL
         6QK8/kmrTKZ6Kh2NueZ2UqJAqoc4E6beuCu/nWgmCk87Z5nX7xtAmKMExK3Oi8TlEKhs
         515gx9XqQG4y4Mg7N34bhs38meWj3krJ85zOHIrDvpgrnqLvXbTR0pNDCc933QJ685Br
         0NNVc8syhtYyo9LXVvgyjEP8seZ9BUw8gB6vCrM5H29/eu69uDg/LBeWNhmkTKC73GSo
         N8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634523; x=1799239323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D40utI/JTacYnCH+akQaqU844xkcYlVVNtMRceith4Q=;
        b=AeyOwFaqyWYdkdc5ROZEroMLWU3OOixAheByX6Cnoam8zL3rox6G5yhFuvr7GETwsc
         SDBiBn9t1wZt+JQnFs1x6DW1OA9dyh9GXhaU41d3gEse7W8lYG2tZHA6Rkt2a1RjRy5D
         /QzZ10xzOPQLSHL7Uuxwl7lJ9b8vOy8NDfYyhnhNVgLmC3WnnYnI8436Zmt8KC5k53Fe
         U5WcTroytAn9TkEpodqIdI6USUrwAGGeJRTx66Z2m0Q20GK+T8mhEGBb9fBFSKK2lhdV
         TmJ09iuBuwJSScbf8Gc+XIeyoZKWPsbU16UX0WUQONBdulTD3wt3qD6wEQrnDNKjW0C/
         VrYg==
X-Gm-Message-State: AB4q+uEUGiitZOU5Cx8ENopdRLHvGGNiWbE/fVMxCaWPd6H4c4cDLeR7
	v1aAp+9ABIkWjqEFhIvGyEBtZRhINpAxR/+JPCYWNyLHN1KWNmomUuAA
X-Gm-Gg: AZFdTZd7gjxZArz4n2MkAPKnHPhcfO1ok51sD+DyUgwLpYQYz/V++vyU351OLSGAvJI
	tu4QIF3tby8lKAMXg9y+A3a1jTArIZUKVNEgex8qBiq5P1ukBt173uzqMQWeA5gySAgNr5IVX/U
	AiVxjW4nABTerWQ/MA0Wc9WqgM2LNvhDNhEkN1wt4hsMbsKOH5i2j+9iqPZjpzOlermxdg2LaKT
	8oEMmwucbWxQ0KlWH3cRPqGvKjarBBRf7LGl98kuQ/cVCOsYrOvOlcnzfysHqPOLrRoNkGh3bTM
	UDqZsb4vC46l/nGNN7tNSNRsa33i5sFCxP1hsbPievYkhmFH1Ugokhxb8l3zmnJSENBSU/wsdiM
	f040vYc9xSJ7VSRA9zwqnwBpfKK0pkgf772kt2JnOXa7i0Y+z48wMdHICYxB50AQ0zKOQHTmpCw
	gBZyfBOWtUWer4YyfF41/3GADrPxczViRdc6YZnZ0gYfoL4GHlFylbr0PayJrQnnLVYva0l2P/L
	Ab3zBK71ZM7LApQZPV9YDVTVYEkqLmDeQnydi84aYDpOvxtsHOl8atUhSacfjAyJ0w3a5C3P5BS
	qY6B0wyzpBCfMGejzJIZSUhblguwCIq8EwBLREHLJnCgnfWBa7PT/WI9U7Ae04AlDTIUMb0oHyb
	WMqwCqBaFxBKDAgdDaOeOzE9EvoAETDMm2/HlI45BuTsPr1wOVN5+lkev3H0CJIfjQw==
X-Received: by 2002:a05:6a00:331a:b0:8a0:683b:f662 with SMTP id d2e1a72fcca58-8f274b9e8d2mr19823472b3a.5.1798634523332;
        Wed, 30 Dec 2026 04:42:03 -0800 (PST)
Received: from szth-acg-baixin10897724.szth.baidu.com ([120.72.52.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm25181343b3a.45.2026.12.30.04.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:42:03 -0800 (PST)
From: Xavier Xia <xavier.qyxia@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: linux-mm@kvack.org,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ying Huang <huang.ying.caritas@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Xavier Xia <xavier.qyxia@gmail.com>
Subject: [PATCH v2] mm/page_alloc: make decay_pcp_high() always make progress
Date: Wed, 30 Dec 2026 20:38:45 +0800
Message-ID: <20261230123845.2439799-1-xavier.qyxia@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 857412000D
X-Stat-Signature: aotrsegnh3eponekm566cbztmyfgnztc
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798634524-140950
X-HE-Meta: U2FsdGVkX19+KoXgDecQKsFdxiuIz2EtDLcYQMhzFoc1QIX81lz/ZYSoGOF5TzSYoMGbC4NkQgQReSqt1p5PWlJkR2O76A+rSk+VyHhD9jHQGluaX6oKHj5G2yZKNmEs7F/jyhsV3GOixOyAYj1yGEz2nHPRzOsJVBFYOUVg3v6RJjd7+8H8SRNDIhF6PbK5nvNOuKlTUILBIpYonF1A62JXABufHOXJgfUWaYu38TfgMIb+9txF4fQcpQGJ26HQn1d9eueQ1B6/eWU8xTzgNPFpSRj6maea08cI5AlNohb3rglbDBZpL7ONWoS4e2quBRcd6EWMC0MeZQNyWRS/VxM660shNhxCwlf8Xb8k0AvC1GPRi+Waax8ZX5K401fw5tPjxKw4amGhjAws7noC5z7AcclZA69fdcOXMaBLjpYn+EXg+SJfRSec6cfytEv+cN0f8l1SHhjWWF6dgNi/4kszYTEZLbsgp3TYOyniZaNUoVA9gTl1KHeghvX5dLZpqHQe6DWo6ZSaRw2uVcH1yTJdOpbOIeLd6eiIEAcP/GaAKssBksh5CzzR+rBM41rKagrY20OGhDPQWjM7gDCpP7C3Nm5JqHKIotM6W47l9OmdB/YsPUd3AwsXUkMQHUIfTUOsg70V+7G7cfULiG+/pnFbcManmG6bgPskxaXLA9qhAPrhTPrFW4hqRbUHwgYixMis9SzXBsRbGLX5FAJZbuUETBT+0fcAUEsNtnmAAGmDyVEJZrerG2UAKumMgi2I6UH69Q2pboBLVolKEJgUY8/xO3DRSzHgOway1SMoF8BlQc1CPA53bVmPy6zjtFLDvxVtJummCfOyk+yewDA8pd1aSty9+HhfJPGct8fQJfHzkB5vNujNBrfnrJpQjAG81r4X5GJRwLIJp9GRPaYprNg4Bha+l76PoeD6gqIckDDQd4uu3WmGbOC9zoZs80D3anqaV3kEZtZ6YQ+SNDM
 EydE3ft5
 kJD7Zn2qPwFPwzbbVFONIAh/6tmsyvNbwlB3qdO1P4Xn+VVryg78pqf/wsCgBoiuEAsCaJgG7IMqfA2J1R4oyBhbl/6qmbZ/Ld7CEpqT/WQBGKHf2qPb+mziATV2WJWygGwhuewvxuOuROkDqlKp5R8V2+wluQT1Y01PZXA/Wv7GQSxOVhbJxaK12ecw6MD3UgJZaO88Mckh/EVnVxLh5jku63CHZLs18Jm0y1wWB5wmDhkSJEpwYq12EBBYooftBUu6GgAztzmD7TEVVLwBI614FvjHpmdAGLN6YhhzVdtvLWqhaK3OrLFkCR5cntB+ZwiWB6a2vqV8oyqocLAX1+ED59t3Fo7p8YL4uoCMTWnKvAG3AMVc8zLAF7VMx5qnoUzSLUuCJADG1/e9BJBkdD8Eot+uS9w14yL/yL85r8jMbe+Q4hdDOhDhFkZJhzJQdRzCSAHh30MfWSZFu/xEEv0iMkoUlIjKjNQGlG+nfSkTx9aJYWN+JnipE+lIMkZv8X6FAomKwI5d4VepzOqNb7i1z0HYmBEHAbT7CwIhRy/pzsrdCh3I8t5AWVsY5CuZf197c8x8AfScVaXU/FbomRf3E6EDgEfDKgSqJ6zHpBzMsUtpArP3v/+cXV/WjfQYCT32K5HdVLszlgphnM6gyzYHlHJFH1IzDSc5TS2Gv1Ga/4Lt+WPanw391AXJLgiKwmV6ehJ6qvlm7BOxEkyPBzZ6wjQBzipYAtElcDp2TbgoqRbJfKFR46X5aMLIe0igH2EvJKP1eGCWDiWIkCmmllkbM/Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

decay_pcp_high() lowers pcp->high towards high_min, but the decrement
pcp->high >> 3 is zero once pcp->high is below 8.  The limit then stays
above high_min, for example at 7 with high_min 6, and decay_pcp_high()
reports work left to do on every call.  The vmstat worker keeps
re-arming itself once per stat interval instead of stopping while the
CPU is idle.

Drop pcp->count - (batch << CONFIG_PCP_BATCH_SCALE_MAX) from the new
limit calculation, clamp the per-call decrement to [1, max_drain], and
cap to_drain at max_drain separately.  When pcp->count is more than
max_drain above pcp->high, which free_pages_nolock() lets happen, the
old limit went up instead of down.  With this change pcp->high always
decreases towards high_min without outpacing the per-call drain limit,
one call never frees more than max_drain pages, and the worker runs
again while pcp->count is still above high_min.

The stall needs high_min below 7, which requires batch 1: with 4 KiB
pages, zones with less than 48 MiB of managed pages.  In a guest with
a 40 MiB ZONE_NORMAL and high_min 6, pcp->high settled at 7 and the
vmstat worker kept running once a second for the rest of a 40 s idle
window on an unmodified kernel, while with this change it reached 6
and the worker stopped (4 boots each).

In a second guest, a test module put 600 pages on the list of one CPU
through free_pages_nolock(): pcp->high went up from 178 to 595 on an
unmodified kernel, while with this change it only went down and each
call freed 32 pages (4 boots each).  With batch 63 and a full list
under a limit of 64113, the list stayed within pcp->high, and from
the second call on both came down by 2016 per call as on the
unmodified kernel (4 boots).  With a nearly empty list under such a
limit, pcp->high now comes down by max_drain per call instead of an
eighth, so the worker stopped after 25 calls instead of 12 (4 and 2
boots).

Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
Assisted-by: Codex:GPT-6.3 Astra
Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>

---
Changes since v1:
- Decouple pcp->high decay from the drain limit so decay_pcp_high()
  never raises pcp->high when pcp->count exceeds pcp->high (suggested
  by Dev Jain).
- Also cap the per-call pcp->high decrement at max_drain so that large
  pcp->high values (> 8 * max_drain) do not drop faster than the drain
  budget and leave pcp->count above pcp->high.

v1: https://lore.kernel.org/r/20261215121904.3777003-1-xavier.qyxia@gmail.com

 mm/page_alloc.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c..68cd60242 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2584,24 +2584,26 @@ static int rmqueue_bulk(struct zone *zone, unsigned int order,
  */
 bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 {
-	int high_min, to_drain, to_drain_batched, batch;
+	int high_min, to_drain, to_drain_batched, batch, max_drain;
 	bool todo = false;
 
 	high_min = READ_ONCE(pcp->high_min);
 	batch = READ_ONCE(pcp->batch);
+	max_drain = batch << CONFIG_PCP_BATCH_SCALE_MAX;
 	/*
 	 * Decrease pcp->high periodically to try to free possible
 	 * idle PCP pages.  And, avoid to free too many pages to
 	 * control latency.  This caps pcp->high decrement too.
 	 */
 	if (pcp->high > high_min) {
-		pcp->high = max3(pcp->count - (batch << CONFIG_PCP_BATCH_SCALE_MAX),
-				 pcp->high - (pcp->high >> 3), high_min);
+		int decay = clamp(pcp->high >> 3, 1, max_drain);
+
+		pcp->high = max(pcp->high - decay, high_min);
 		if (pcp->high > high_min)
 			todo = true;
 	}
 
-	to_drain = pcp->count - pcp->high;
+	to_drain = min(pcp->count - pcp->high, max_drain);
 	while (to_drain > 0) {
 		to_drain_batched = min(to_drain, batch);
 		pcp_spin_lock_nopin(pcp);

