Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C3DB606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXBBDlB0
Received: by kanga.kvack.org (Postfix)
	id 88BDA6B063E; Thu, 17 Dec 2026 16:00:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 82B576B0643; Thu, 17 Dec 2026 16:00:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A2836B0641; Thu, 17 Dec 2026 16:00:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 31EA26B0640
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:00:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 75AB7160421
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:15 +0000 (UTC)
X-FDA: 85554692790.14.F5C4A7C
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8E8A340014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:13 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sXBBDlB0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541213;
	b=KMYZ+vNNAHffKCOjnurp7QrrniMJymdlL4Dl4eTeeuow87BXwRD1KPocIGcrIlvo22P0ij
	BQkAW0bbzIsclcfjA4UswxYvE5u5+uCFjKceVvhE3Q9PgxbnTJ8Z0KaBKMoKxbcr5TWUIo
	jXvDX+6yzEzf5fXv/HacWyhM71iDAjY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541213;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nFrBIZJaz1h3geQ/Uil3o1tQsmr2DZr0ELCeED6AubM=;
	b=J2S2sMuZdNitGmyeKBz6RVAPs3mSTWqNJ7wtokXbtR2sDklXya/pkkqytzGmXJwKR20xnV
	WSnrLpFWlofzjnE/Q3vbo+zXjWOvDpniXbGIwuCvpfjQM4qlQjR9pmnQInclwlda1Lm3Pp
	r0+HA9Ac3tZ2uw3RoIj0tpHq9q16t3I=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sXBBDlB0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d1c50fddso2590557b3.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541210; x=1798146010; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFrBIZJaz1h3geQ/Uil3o1tQsmr2DZr0ELCeED6AubM=;
        b=sXBBDlB0fSOgojg9T7F5nuYKe7EX0pCG3fsYDxJe8Jb5BnRqzVAbOiVK8CqjWoZ2zC
         X5dqNNRQavqD+gOIlEYCudnZDuVLGL1b8Ouh14vZvxICPkXCO1FN2B3OHRV7RnwE2/Sr
         +D12duuU/Wd17pMaCArt1u3fVB/0qvC543S3Fk2EsUBwmak2Qb4fckXI7c1uIpEbp701
         VXtMfW+zh3Le+jd+SpQnRZAtrytDQCJhvWnCPZxY9eBRyatNRDvt5ixNvQR2T0n5ddmd
         RhNWyw+wVd3B79s32qS0xOQn42+8hSr6oYIY+4+DJV3o82UHBmvaAiuDZL69PzZGXrg/
         4jGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541210; x=1798146010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nFrBIZJaz1h3geQ/Uil3o1tQsmr2DZr0ELCeED6AubM=;
        b=znh9mSG9nJ10yvn4Y57cYikA4co1dPxP+ErMoGehJ5QDU3XBBdJ0doiVxvVGDt1RbM
         pzpgFA5TSgkJecJ1MagmUWokMzR7hQqDEITE8Q56b2bzCQ92dvh05RKa7NIJ6PtG3kXU
         BIrkdCUNxsVDjVWkhgVJEbhIRU9Kq7VERLpjt/ti0O2AtsBR7HfKVklLRSg30eSbvtjr
         hxU0iH/ItLpTwUk4g8y2fzwiLeCYsHya4SygW2NfyhCHaITFpzL9cSBZKIXfkPfg7veb
         Zdv9e9aJ8PcRUSortl/wObupcm9E66xoWqrutpUcZn5VUgL60r1yWwrbgaWUsyPe0K/G
         yKmA==
X-Forwarded-Encrypted: i=1; AL+hErGAxXNZMSOqbaURw38D+ks32G3ayKT+Y90e8mxl5B7F70Oy+aKoePiGB0+zfirbi/leWqJOjHGfvA==@kvack.org
X-Gm-Message-State: AB4q+uGvO7Z/+rOwHx2dNUgVnLFUCg3VoHnEOGp84TWl55S1ZtZvYsJ+
	UYJXSKprcDd5eIh0ekohkr77kfdwHKrqot3OlAAljVMpcjMFed01i9Y=
X-Gm-Gg: AZFdTZfJQi/sg7VyYD4XgK61bDgQcWOqOOQ6SidvTuRxdlaMFfYlqEMkNveAYH59R96
	z62ptHyBWevxljjiSD7Byyv43dOyV1qssXEjnnm/q7La5kTjtdKQaI7H5veg/lWr99YbdU9dMfb
	jBDV0LscMyeUaW33zHP/qtl0kmQpE5/w+MzUqnOw6eXsxHyS6UsF5bCXm+jgB0yqevS5dSPJsv3
	3iODqhO290xEmKpSxi+c9Ln1dZkMljMQaeEeHBUTKt4k2tntcLwCrI8mwBiAT2LegE9ikP6R42t
	d8cjSLvztYcFj/EEduEl7WFpFhyryaX0wjQ4klqIkuCsuvPx+4ZVEY/Je9BQGCXIQ5icx55bY3E
	ZHnhGmp/G/XEjL7vQJGo8gQp0MWf/rGvhrJ0CZtl1Rm3bhk7WufLcB7J3d+bz4cm8kKYkW64tR3
	1nOsAoU2RyHLptSdrVjgRGpUUx3m4Da8PO3PJmvWYbhUzr8N9ql5g0WTBWGhQdHxuGFsKMrObWs
	6e9UOu4fQSLID46+wwdp2L3Zpf8kGhL57QML2TR28LNuWxAxSisdNNcOIn5Hn1tLBYnUWTTjZJY
	COf0bT+FZ9uJuvZqITmPJ5aqVBOVMmeJSExErQis3EvuLKNeO9otPHjb1ptrm+6uHm1gvXCVAXf
	yigafwQ4ruzn/RWTHKg==
X-Received: by 2002:a05:690c:c4e6:b0:8b7:31bd:5d80 with SMTP id 00721157ae682-8b7d89b96c3mr14569657b3.24.1797541210027;
        Thu, 17 Dec 2026 13:00:10 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:09 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v5 2/6] mm/damon: add hardware-sampled memory access reports
Date: Thu, 17 Dec 2026 12:59:58 -0800
Message-ID: <20261217210002.42911-3-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: swtgtqp4p83b1ahyys4d6dnq8poaz7nr
X-Rspamd-Queue-Id: 8E8A340014
X-HE-Tag: 1797541213-589888
X-HE-Meta: U2FsdGVkX19dvKU3KSRXF6AHGgNQXrgjrbvFwGHGSxwb2QCwzySD1HBr9ghC6tMNb9BYnRvf+98YuU1hXFvP72/LThV4EujbkOE/Ds8LJOWeAbXlcgUR22mfPFawblYnjEH/pYFM+74OoWkxTtxpC/Q9a7UEuXUDDYUwEXijonvdU4LVh08TNFzzq4DTIO/OeWoPoKis6CMXYlpZu3tQmT2dAXhXx/rUDXKIYo6vgI5yEF5sQse2wR5inyCVs6l6a5rX5rTx6nS+WPGj89aPJrzFZqb01P7OgkFYIt77GxRmbWbtEeRWjWC+jPsEHKHqtq5UCFzEJcfjn4CKQcWFPQu4QYMKfObeQ5uulAx7ncNwByX/K6afac07GN7fXtqlPfLDFZlme4+USUO1G1wSFgRg3s5EbBTZmiud82AfQ+U9Mak4k+w6YV1/E3/NOqUe6nDmMlE6HGD1LAGwLPiY9FVDuLqRIKStvokXAgBvu1pz7OvaPjQROYi65+LAe+01fd9f557l/5r3xkS7AmYHj7lbJwSyejEhPuIdWiBojrqhA/hKkuOYbpdVl7eSx3X5port8GsGewgy6ogrNZ6FIYLJUnFHvHnTPgKJB4988F85PqaUG/5sMg1qcQG741nAB6wwv7df96nYGxZgnA0qlTxCOuMsmALlMV90+v37+kUUvQ2iYhsqLNKCupk5lSr6MXSG+z/1Ln1iGp6oEHMpjkG2Dfe5cAV4HOMNeSn7mfXkKN5W5PgR4Ay3bwv9fos4tlPliHgRKIZK70R+yIqsGeh6hNf6CzplQw/eozTClWiw+0F3hwMdm/wijsgKioamU1NJbro/e+eo8hqGk4lBg8bZMDjyCLD3ltkOyKo56Q7oTC4QkNRnqC2+00eBlmiJh1qYih5ufENJ5/7ufEb4ByDJyXWQ1Ss3xuLWVpTdYBBP/rgvepo/S/tma7HmTHEryj2KzGzQ/hX01o3s/m7
 3l+uxT2d
 6M2edEllCpeldYyLGYVu9KgoWS4ziAx9saGWwkhc00sCn5OicmOdonFHCiTmfi+Q2W5Czu5kaTgT09jmSqgcUzBm4nsRwydFaGmFqnl29HSvOm5K+3+IggjHPOPMf10sXnEizJkRcUUlbMb1YXdZniCVt8mwC4Gzf//DfA1BYDTQqFs9/L8j/Qe8k6PtRxPpZ7etjsID6zMM1YDUoGFD1qMlY5aFlYHDknjGtIqm3Ey/MZ4T7nLt86SI1M+T8/Crmxof6iRqYfcw5dm5GumFaxM1TADi0wFtmaCKAMst735XYfKu3s5G2D+xjjeZsjPleZpbBX9GfY+Ium/p9+hCS6sPO9TP6GCoT9BgpQezCwaFAIqTE2D7HtjgnwtAz+cP3mYuWoE/OXG7S2vgb52L0xX4hlulIwJ95zD3rgYxInM43d/2SJqOf/vXQmiGthdIRH3cuLvrDkwNaMAbOMfYWxYLUaVlgg2cF8a4z/h7Q0Ws4CLyQOFLghzz1luSasqnGBlVpboXhQ5WjCVaQm5kKubvXZe1v5KvPGtUrNdejd85qF9CSy4Okom9/fyVgH226VHljdgq4MzGtAFkvH08HH1JViBdlEOxbWdZvRiQzVnwUAH2n9TMs1kyKI6g1NC8CD33U009iSvTO49Re3VCANFZiQkVjQOi020Rwg3Uj9EqqnmtLT55dg3Z1+mQRwj52dIEML4rn8BWRROuuzdcX2v5xGaOACSSmH9ORDFPnPAgtznwUPUjmt1TNrfI2FmOGKPOEgy+m2hfXp0c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The report queue currently supports user-supplied address ranges with no
way to tag reports by producer or match hardware-sampled physical byte
ranges against a whole DAMON region.

Add DAMON_REPORT_TYPE_HW_SAMPLE along with optional producer_id and
sample metadata (size, cpu, tid, is_write) on struct damon_report.  Add
damon_report_exist_for_producer() to match optional non-zero producer
IDs, and wire physical address report_made probes to pass
filter->report_producer_id and match hw_sample reports against the
region's physical byte range [r_start, r_end).

Zero-initialize new probe filters and user reports, keep existing
single-address user_report matching unchanged, and add a paddr KUnit
test covering non-unit addr_unit overlap, producer_id filtering, and
bidirectional hw_sample/user_report isolation.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 Documentation/mm/damon/design.rst |   5 ++
 include/linux/damon.h             |  26 +++++++-
 mm/damon/core.c                   |  40 ++++++++++--
 mm/damon/paddr.c                  |  44 ++++++++++---
 mm/damon/sysfs.c                  |   8 ++-
 mm/damon/tests/paddr-kunit.h      | 105 ++++++++++++++++++++++++++++++
 6 files changed, 211 insertions(+), 17 deletions(-)

diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index 7c3fcd094d39..cd8f9808af40 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -468,6 +468,11 @@ Below report types are supported.
   address range of the memory to report for.  This type of report is not
   automatically generated and submitted to DAMON.  The user should manually
   generate and submit each report using the interface.
+- ``hw_sample``: Hardware-sampled memory access report.  Its range uses
+  physical byte addresses.  Producers can tag reports with a producer ID
+  and include access size, CPU, thread ID, and whether the access was a
+  store.  A physical address probe can match recent overlapping reports,
+  optionally restricted to a specific producer ID.
 
 The data attribute probe supports the reports.  The probes can be configured to
 hit for a given memory region if a specific type of valid reports that are
diff --git a/include/linux/damon.h b/include/linux/damon.h
index 93adff192b2a..fd439ef2de92 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -819,10 +819,12 @@ struct damon_intervals_goal {
  *
  * @DAMON_REPORT_TYPE_NONE:		Not a real report.
  * @DAMON_REPORT_TYPE_USER_REPORT:	User-generated report.
+ * @DAMON_REPORT_TYPE_HW_SAMPLE: Hardware-sampled memory access report.
  */
 enum damon_report_type {
 	DAMON_REPORT_TYPE_NONE,
 	DAMON_REPORT_TYPE_USER_REPORT,
+	DAMON_REPORT_TYPE_HW_SAMPLE,
 };
 
 /**
@@ -830,10 +832,20 @@ enum damon_report_type {
  *
  * @type:	Type of the report.
  * @addr_range:	The address range of the memory to report for.
+ * @size:	Access byte size when known (0 when unknown).
+ * @producer_id:	Monotonic producer identifier (0 when untagged).
+ * @cpu:	CPU of the sample (0 when unavailable).
+ * @tid:	Thread ID of the sample (0 when unavailable).
+ * @is_write:	True if the sample is known to describe a store.
  */
 struct damon_report {
 	enum damon_report_type type;
 	struct damon_addr_range addr_range;
+	unsigned long size;
+	u64 producer_id;
+	unsigned int cpu;
+	pid_t tid;
+	bool is_write;
 /* private: */
 	/* when this report is generated */
 	unsigned long jiffies;
@@ -895,8 +907,10 @@ enum damon_filter_type {
  * @memcg_id:	Memcg id of the question if @type is DAMON_FILTER_MEMCG.
  * @range_min:	Minimum value of range arguments.
  * @range_max:	Maximum value of range arguments.
- * @report_type:	Type of the report, if @type is
- *			DAMON_FILTER_TYPE_REPORT_MADE..
+ * @report_type:		Type of the report, if @type is
+ *				DAMON_FILTER_TYPE_REPORT_MADE.
+ * @report_producer_id:		Optional producer identifier to match (0 for
+ *				any producer).
  */
 struct damon_filter {
 	enum damon_filter_type type;
@@ -908,7 +922,10 @@ struct damon_filter {
 			unsigned long range_min;
 			unsigned long range_max;
 		};
-		enum damon_report_type report_type;
+		struct {
+			enum damon_report_type report_type;
+			u64 report_producer_id;
+		};
 	};
 /* private: */
 	/* Siblings list. */
@@ -1364,6 +1381,9 @@ int damon_submit_report(struct damon_report *report);
 bool damon_report_exist(enum damon_report_type report_type,
 		struct damon_addr_range *addr_range,
 		unsigned long jiffies_old);
+bool damon_report_exist_for_producer(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range,
+		unsigned long jiffies_old, u64 producer_id);
 
 void damon_report_access(struct damon_access_report *report);
 #ifdef CONFIG_MMU
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 911d7737c7b5..c458b88c1654 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -182,7 +182,7 @@ struct damon_filter *damon_new_filter(enum damon_filter_type type,
 {
 	struct damon_filter *filter;
 
-	filter = kmalloc_obj(*filter);
+	filter = kzalloc_obj(*filter);
 	if (!filter)
 		return NULL;
 	filter->type = type;
@@ -1934,6 +1934,7 @@ static int damon_commit_filter(struct damon_filter *dst,
 		break;
 	case DAMON_FILTER_TYPE_REPORT_MADE:
 		dst->report_type = src->report_type;
+		dst->report_producer_id = src->report_producer_id;
 		break;
 	default:
 		break;
@@ -1980,6 +1981,8 @@ static int damon_commit_filters(struct damon_probe *dst,
 			break;
 		case DAMON_FILTER_TYPE_REPORT_MADE:
 			new_filter->report_type = src_filter->report_type;
+			new_filter->report_producer_id =
+				src_filter->report_producer_id;
 			break;
 		default:
 			break;
@@ -2736,6 +2739,11 @@ int damon_submit_report(struct damon_report *report)
 	dst_report->type = report->type;
 	dst_report->addr_range = report->addr_range;
 	dst_report->jiffies = report->jiffies;
+	dst_report->size = report->size;
+	dst_report->producer_id = report->producer_id;
+	dst_report->cpu = report->cpu;
+	dst_report->tid = report->tid;
+	dst_report->is_write = report->is_write;
 	raw_write_seqcount_end(&dst_report->seq);
 	atomic_set_release(&queue->tail, (int)next_tail);
 	/* cmpxchg is known to be faster than xchg */
@@ -2744,16 +2752,18 @@ int damon_submit_report(struct damon_report *report)
 }
 
 /**
- * damon_report_exist() - Find if a report of a given condition exists.
+ * damon_report_exist_for_producer() - Find if a matching report exists.
  *
  * @report_type:	Type of the report.
  * @addr_range:		Address range of the report.
  * @jiffies_old:	Oldest jiffies to find the report for.
+ * @producer_id:	Producer ID to match, or 0 for any producer.
  *
- * Returns true if the report is found, false otherwise.
+ * Returns true if a matching report is found, false otherwise.
  */
-bool damon_report_exist(enum damon_report_type report_type,
-		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+bool damon_report_exist_for_producer(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range,
+		unsigned long jiffies_old, u64 producer_id)
 {
 	struct damon_report_queue *queue;
 	unsigned int idx, nr_read, seq;
@@ -2768,6 +2778,7 @@ bool damon_report_exist(enum damon_report_type report_type,
 		enum damon_report_type r_type;
 		struct damon_addr_range r_range;
 		unsigned long r_jiffies;
+		u64 r_producer_id;
 
 		if (idx)
 			idx--;
@@ -2779,6 +2790,7 @@ bool damon_report_exist(enum damon_report_type report_type,
 		r_type = queue->reports[idx].type;
 		r_range = queue->reports[idx].addr_range;
 		r_jiffies = queue->reports[idx].jiffies;
+		r_producer_id = queue->reports[idx].producer_id;
 		if (read_seqcount_retry(&queue->reports[idx].seq, seq))
 			continue;
 
@@ -2788,6 +2800,8 @@ bool damon_report_exist(enum damon_report_type report_type,
 			break;
 		if (r_type != report_type)
 			continue;
+		if (producer_id && r_producer_id != producer_id)
+			continue;
 		if (addr_range->end <= r_range.start ||
 				r_range.end <= addr_range->start)
 			continue;
@@ -2797,6 +2811,22 @@ bool damon_report_exist(enum damon_report_type report_type,
 	return found;
 }
 
+/**
+ * damon_report_exist() - Find if a report of a given condition exists.
+ *
+ * @report_type:	Type of the report.
+ * @addr_range:		Address range of the report.
+ * @jiffies_old:	Oldest jiffies to find the report for.
+ *
+ * Returns true if the report is found, false otherwise.
+ */
+bool damon_report_exist(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+{
+	return damon_report_exist_for_producer(report_type, addr_range,
+					       jiffies_old, 0);
+}
+
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index b544665c6cfb..015f5b0d6f3b 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -199,7 +199,8 @@ static void damon_pa_prep_probes(struct damon_ctx *ctx, bool set_samples)
 }
 
 static bool damon_pa_filter_match(struct damon_filter *filter,
-		struct folio *folio, phys_addr_t pa, struct damon_ctx *ctx)
+				  struct folio *folio, struct damon_region *r,
+				  phys_addr_t pa, struct damon_ctx *ctx)
 {
 	bool matched = false;
 	struct damon_addr_range addr_range;
@@ -218,11 +219,37 @@ static bool damon_pa_filter_match(struct damon_filter *filter,
 			matched = damon_folio_young(folio) == false;
 		break;
 	case DAMON_FILTER_TYPE_REPORT_MADE:
-		addr_range.start = damon_pa_core_addr(pa, ctx->addr_unit);
-		addr_range.end = addr_range.start + 1;
-		matched = damon_report_exist(filter->report_type, &addr_range,
+		if (filter->report_type == DAMON_REPORT_TYPE_HW_SAMPLE) {
+			if (r) {
+				phys_addr_t r_start, r_end;
+
+				r_start = damon_phys_addr(r->ar.start,
+							  ctx->addr_unit);
+				r_end = damon_phys_addr(r->ar.end,
+							ctx->addr_unit);
+				if (r_start >= ULONG_MAX)
+					return !filter->matching;
+				addr_range.start = r_start;
+				addr_range.end = min_t(phys_addr_t, r_end,
+						       ULONG_MAX);
+				if (addr_range.end <= addr_range.start)
+					return !filter->matching;
+			} else {
+				if (pa >= ULONG_MAX)
+					return !filter->matching;
+				addr_range.start = pa;
+				addr_range.end = addr_range.start + 1;
+			}
+		} else {
+			addr_range.start = damon_pa_core_addr(pa,
+							      ctx->addr_unit);
+			addr_range.end = addr_range.start + 1;
+		}
+		matched = damon_report_exist_for_producer(filter->report_type,
+				&addr_range,
 				jiffies -
-				usecs_to_jiffies(ctx->attrs.sample_interval));
+				usecs_to_jiffies(ctx->attrs.sample_interval),
+				filter->report_producer_id);
 		break;
 	default:
 		return damon_ops_filter_match(filter, folio);
@@ -231,13 +258,14 @@ static bool damon_pa_filter_match(struct damon_filter *filter,
 }
 
 static bool damon_pa_filter_pass(struct folio *folio, struct damon_probe *p,
-		phys_addr_t pa, struct damon_ctx *ctx)
+				 struct damon_region *r, phys_addr_t pa,
+				 struct damon_ctx *ctx)
 {
 	struct damon_filter *f;
 	bool pass = true;
 
 	damon_for_each_filter(f, p) {
-		if (damon_pa_filter_match(f, folio, pa, ctx)) {
+		if (damon_pa_filter_match(f, folio, r, pa, ctx)) {
 			pass = f->allow;
 			break;
 		}
@@ -267,7 +295,7 @@ static unsigned int damon_pa_apply_probes(struct damon_ctx *ctx,
 					ctx->addr_unit);
 			folio = damon_get_folio(PHYS_PFN(pa));
 			damon_for_each_probe(p, ctx) {
-				if (damon_pa_filter_pass(folio, p, pa, ctx))
+				if (damon_pa_filter_pass(folio, p, r, pa, ctx))
 					r->probe_hits[i]++;
 				i++;
 			}
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 0381a19b6dd3..246a01e831fb 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -1191,6 +1191,10 @@ damon_sysfs_report_type_names[] = {
 		.type = DAMON_REPORT_TYPE_USER_REPORT,
 		.name = "user_report",
 	},
+	{
+		.type = DAMON_REPORT_TYPE_HW_SAMPLE,
+		.name = "hw_sample",
+	},
 };
 
 static ssize_t filter_report_type_show(struct kobject *kobj,
@@ -3158,6 +3162,8 @@ static ssize_t report_type_store(struct kobject *kobj,
 
 		type_name = &damon_sysfs_report_type_names[i];
 		if (sysfs_streq(buf, type_name->name)) {
+			if (type_name->type != DAMON_REPORT_TYPE_USER_REPORT)
+				break;
 			producer->report_type = type_name->type;
 			ret = count;
 			break;
@@ -3180,7 +3186,7 @@ static ssize_t producer_state_store(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
-	struct damon_report report;
+	struct damon_report report = {};
 	int err;
 
 	if (sysfs_streq(buf, "on")) {
diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
index 0f17c819e141..6617f15ab751 100644
--- a/mm/damon/tests/paddr-kunit.h
+++ b/mm/damon/tests/paddr-kunit.h
@@ -31,9 +31,114 @@ static void damon_test_pa_addr_over_4g(struct kunit *test)
 #endif
 }
 
+static void damon_test_pa_hw_sample_filter(struct kunit *test)
+{
+	struct damon_ctx *ctx = damon_new_ctx();
+	struct damon_probe *probe;
+	struct damon_filter *filter;
+	struct damon_region hot_r = {
+		.ar = { .start = SZ_1M / SZ_4K, .end = SZ_2M / SZ_4K },
+	};
+	struct damon_region cold_r = {
+		.ar = { .start = SZ_2M / SZ_4K, .end = SZ_4M / SZ_4K },
+	};
+	struct damon_region iso_hw_r = {
+		.ar = {
+			.start = SZ_1M + SZ_128K,
+			.end = SZ_1M + SZ_128K + SZ_4K,
+		},
+	};
+	struct damon_region iso_user_r = {
+		.ar = { .start = SZ_8M, .end = SZ_8M + SZ_4K },
+	};
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_HW_SAMPLE,
+		.addr_range = {
+			.start = SZ_1M + SZ_128K,
+			.end = SZ_1M + SZ_128K + SZ_4K,
+		},
+		.size = SZ_4K,
+		.producer_id = 7,
+		.cpu = 1,
+		.tid = 42,
+		.is_write = true,
+	};
+	struct damon_report user_report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = SZ_8M, .end = SZ_8M + SZ_4K },
+		.producer_id = 9,
+	};
+
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	ctx->addr_unit = SZ_4K;
+	ctx->attrs.sample_interval = 1000000;
+
+	probe = damon_new_probe();
+	KUNIT_ASSERT_NOT_NULL(test, probe);
+	filter = damon_new_filter(DAMON_FILTER_TYPE_REPORT_MADE, true, true);
+	KUNIT_ASSERT_NOT_NULL(test, filter);
+	filter->report_type = DAMON_REPORT_TYPE_HW_SAMPLE;
+	damon_add_filter(probe, filter);
+	damon_add_probe(ctx, probe);
+
+	KUNIT_ASSERT_EQ(test, damon_submit_report(&report), 0);
+	/* Region overlap matches even when sampling_addr points elsewhere. */
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &hot_r, SZ_1M,
+					       ctx));
+	/* Matching producer_id passes; mismatched producer_id is rejected. */
+	filter->report_producer_id = 7;
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &hot_r, SZ_1M,
+					       ctx));
+	filter->report_producer_id = 8;
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &hot_r, SZ_1M,
+						ctx));
+	filter->report_producer_id = 0;
+	/* Unreported region is rejected. */
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &cold_r, SZ_2M,
+						ctx));
+
+	/*
+	 * Pure report-type isolation: use addr_unit == 1 so both hw_sample
+	 * and user_report look up identical numerical ranges.
+	 */
+	ctx->addr_unit = 1;
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &iso_hw_r,
+					       SZ_1M + SZ_128K, ctx));
+	filter->report_type = DAMON_REPORT_TYPE_USER_REPORT;
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &iso_hw_r,
+						SZ_1M + SZ_128K, ctx));
+
+	KUNIT_ASSERT_EQ(test, damon_submit_report(&user_report), 0);
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &iso_user_r,
+					       SZ_8M, ctx));
+	filter->report_producer_id = 9;
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &iso_user_r,
+					       SZ_8M, ctx));
+	filter->report_producer_id = 10;
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &iso_user_r,
+						SZ_8M, ctx));
+	filter->report_producer_id = 0;
+	filter->report_type = DAMON_REPORT_TYPE_HW_SAMPLE;
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &iso_user_r,
+						SZ_8M, ctx));
+
+	damon_destroy_ctx(ctx);
+}
+
 static struct kunit_case damon_paddr_test_cases[] = {
 	KUNIT_CASE(damon_test_pa_core_addr),
 	KUNIT_CASE(damon_test_pa_addr_over_4g),
+	KUNIT_CASE(damon_test_pa_hw_sample_filter),
 	{},
 };
 
-- 
2.54.0 (Apple Git-157)


