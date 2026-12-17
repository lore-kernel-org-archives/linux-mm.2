Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E7AC606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6198OrN
Received: by kanga.kvack.org (Postfix)
	id 1BF4E6B05DE; Thu, 17 Dec 2026 15:58:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 196886B05E0; Thu, 17 Dec 2026 15:58:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 082EA6B05DE; Thu, 17 Dec 2026 15:58:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A6DAC6B05DE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:44 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 35048804B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:44 +0000 (UTC)
X-FDA: 85554688968.10.2408A7A
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7982B40009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:42 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=y6198OrN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.133 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541122;
	b=ESeB6B7yniTEh1EowfRZ06ZI+RviFHpRHgkvvVuDREOLfcj2XMqW4pX1ih9EKYiSehbXUz
	60CvDww40aqYQbBoQi4GnlIYlN7YLh/iUnGLTEoeR00VCIFMopaSGmL4YdoJS2OmWiiLH7
	IYyz5bVa3c2h/lI8cAXUalJxOc8oF6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541122;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NhQAg2KFCDbAfoglzOrzTIOZRHKk7iIC2hQR9TDyImU=;
	b=ZS5p/78/n/Qom09aa77af+Fd/SrrhrQG98Junn0lhGRDzCy5Yoc27/DYYGy1PTwyW+NmW3
	CvturEPXu01OgawS6M9MZ7EfTrNMyi+O6zbM9j9AN0qvMSns6Bey0TbMTxRTRZ4/9BMgOt
	kKp0e06A/sKUp3t8iOinO0WXvGYUNFA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=y6198OrN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.133 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b50788d48eso1274947b3.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541121; x=1798145921; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NhQAg2KFCDbAfoglzOrzTIOZRHKk7iIC2hQR9TDyImU=;
        b=y6198OrNeLDw8HmmdsBudCMI2EgM36JaRMe2lJ112D5+nq6c7YFMJoDQVVnvW6jOmu
         okTQCpb8st7ddUbbdDBpwD43fkF57WvjRg79x79hmSLu7XXLLw0H1wmCDHQhTaELSMYD
         4Y16HKtrSuUh5ILDvknIYcQ8MMusxy8CGN87tW7FGvdkZpxbTYuoA8P0JCEL8222eU/A
         pcEMS2jmMkBHa6/9JJHyAOIwdULDWaS+gDA+IAPYmGrRJF8HcSBGMK9aB87pnK7D2miN
         93nF43c/ICNE791xNV5JiQ540uMldtX+uz6MRrIg6r66yWRccWV1nmCMkwBda6W8aOeB
         UcKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541121; x=1798145921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NhQAg2KFCDbAfoglzOrzTIOZRHKk7iIC2hQR9TDyImU=;
        b=Ch421cFQ4a53kdj0/3SAgZrkTNgnfHFEvo7wor3SBwCFQOkqZ4/y4DGpEw6HtZ54HB
         9xlqynPkQb9HORPeSguZcOMZaRjAzk5zt8w3LWxKmYoXg37iBpfEai8IHNNPRH1FLvRO
         MMd3s+5Ht0w3PUN+lg7CEfoXBmTWxSH4wL1Nmn6MzcxMF2VZTreOT5FZWEE/m2Yiw1sH
         72LAxZCs+dGdWccP7+NqpzqYQQa6FpwoHb61bPTSgjkyJL+y+UiRux0IfSsDOZiJutGY
         S/a5NtCuw7wJVoMMASbu0aG0a1TyjEIUJd/PuooWQtZ4PCFMQNG8HnbmJ5ntuGPurDjr
         jduQ==
X-Forwarded-Encrypted: i=1; AL+hErEG9RRcOSQWepL7fTEtBDRRBKYFGlayBiG9sius8v5ak+wPLlk9TX3DroU+arQjf4ToPuoMJvTZpA==@kvack.org
X-Gm-Message-State: AB4q+uHfvUckD1RCjtvOyxmaotpKpFLksenVzHuR1sMQZd+oY5QXpajx
	nhxaQDEuJrBBN3/gfDxXUr3ZCQUFQrFjL1HvV9O4zYn+A7E0615w8XcfJz9Ooji8+g==
X-Gm-Gg: AZFdTZdZ1gBNdrIRPy6z5xX4cx8FBaYHJa+0su3nQlu3bArM8x6XqObCG89KoO0NXVo
	oXavjGq3eeMAwZtx+5JC/Fxbe4KfG66iIJsWojQ/v2f4IF1i28o53DwPQHHBjZn5fBwb0+GTmxZ
	CMY38xLvOTb4br+vCzkQcT0fJ5nEd2D28pcA+4dZaEDXWI7nUwdAtJzsOggsMERlSHkoHpBS+Jd
	sispRh0Nu8HIECuok+cU3r3DfjJktRx3/W1urfqedTG6z+fM1X8d1C9nTFxPxj2rEsyhE2BR4pT
	0m3tvVy2FjzdcyqjESIwTXJ9G2PYlZY1SpXfIHS5yK5U+1jokRHWJpNYM8HWm6AYqkas6PVnPFc
	3fiJJW+Xhnj1TqE37KVJfOKNM/kYfTzpOpS+HU8rNlnu/5Pe5gH5bJeHrASv1IVxhSZIlaKhNTT
	NJccfL/UbbdCgqEyXj+6A4NhnLJGrPW7/0mhpdnII1WVxozplNBkwFTCDj7pDynxzqPGzDfJ+sH
	QeQ9FxZ9MY317ebulHEjQA/mhEN/6/v3fei+0WRsdCwE8c2iPTkky1tdkpW22NOk358EA7loBCe
	d3tJc/VunFqhMJxvB5vMVaODKG51013dPjHbePGTsZGm01ftWLUoo+zWp/zvUhgszZSbMxaiM63
	Acz4h4WXYhKv0hhY7L7+lr4JubeTBMmZ4hV/P+TA=
X-Received: by 2002:a05:690c:5303:b0:8b4:f2bc:7c39 with SMTP id 00721157ae682-8b7d89a8245mr7910737b3.15.1797541121539;
        Thu, 17 Dec 2026 12:58:41 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a843394asm44601627b3.13.2026.12.17.12.58.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:40 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Thu, 17 Dec 2026 12:58:38 -0800
Message-ID: <20261217205838.42752-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 7982B40009
X-Stat-Signature: pzea4obwuh1mxzf6g96n79e1meh4p8z3
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797541122-87558
X-HE-Meta: U2FsdGVkX19aSeB9yMPEvNqvbjs+X1ul4jhuNe3P3FYGNbfn+LoybZiKmVBG4TXtbTAvgk701ONrineaCB+9mLgLUOintMDlRv1p9Or2FaK+rAwHDwtf6vCkFe1vMAvM2tywfvugdrsfsrrrYVNzkoDOXLgNjKSqzuceUoqeY4AGAfr33rpUS/MDyy8ZQX/AOHpkG8SJdfv2FIBO3NZSgfxUYbvYl7vN1Q2XlZmfHjjUH9VtMuf5bMoKyJG1ccsoGaU9MDZlECjPgUY0uY/BAGY9xfAsI80jdXil6V22gVTpkQGjdOBFJ49NyD0WbIh6eYrsfIrUCezg9GC5hB7cTH/CUOICLugt/1LV7jcUDoe5aklLEDCp8OO1dvbsLrJWyTMLakNrC68u7UWhiHD++3itwPXsVjqgCfeuOhFvPB9xJJOHzq1GdITXaNepV2CF4qCGRVzbxL7akQwILgq1NVrnhsrSqx9tQmsjTolKLHrJE9cVQ3rcZZtyk21RuE7sqwUzxYH82HAPbk2raMGJgQb22rVyMl2GBhXRX72N/AtBNo7njU7h5ymKliDLBLoHfiwqB4yA+rj5XR9WEgfarunFNBSHv+1dbHz317LwFSk/bssVWTCadx+0UZWUIUV/7fq1qTfc21h4ycmtfGqsNZ6K6AWjCtb4ultDZlhixG6EPA/q6caM3lsDbq577k/B8dg3ailQjeGuO+tE9OP+qX9vOFTG/E+cRy8unXagJdCDRupJmTQNNq3awgeRxnA1ezX+eZrPOH5WqqgE80ossWNS1jMNbKQCxgMHVuua21/SlCy5pIlsdJ2pziiWIjgNPnHRfOcOWu2P9QbDkVnrh01ZipEGTsbHCd3sYrP01WP/VKCjABS7CiDK2m8PXaaz+N+/5/dq/VnSeYqrJK9LGLfOO+ZiDzQ8fndNWOviLil9rAcnROzp6h7UR6FZSQhMg9PqhP/oSh16Lw+SWgk
 UoBER3SM
 SboUTpm2YCo3sW8QAgneYFp6dkmuhcnWu4Vpp8MUiDsgAUM/ZWqgwUFtKyXytjXRvOzv4/NmZRVNWnuwOXOoG/IkH3fS/oapZq1BYjHOnnIiKVaCJvMKnSbJPaxlWn548K/UmfJAKpto9Grd7kQpAFIlBWG7y6SawxgwF0BczFhRnq3yblo7Dt4yB5TYHaS8xnmMpe0sTUZx4CGyKDL3PA8Kbpb/AIpoC3DRpfldqmRjgupV3Kl8gGV7eMFefiLf+hrptPc5iYLKtqYRgkKl/TK6o0K1h6EhdhoG/o2CoP7tYYbSL/yk08LBGzpHfkBD4RxEHW1KtzqSUaBzRjOxnYlNmR+SvDA5NpKMvDGOoDACqdYtXk/lvG+ZQ2QwwzBm4EzXKIvHG5abov4/0xzVZSVINOL+191HRNsIr2692KDg1FTl9dqW39o88Am2e1UQaWoth1BbcdZIzia9ubKVkPst4u7zQEM7Av8Oul8IFppGLSmeysHTfdkvr+5NGoWvBMftVSPaduXPT0zBbqr5KY3XtIP7kscP9wjV5sRfgs7CO4aGS0qbZNVnI1uDW8QcleKS2cJ8/F5/HGdnY5DLYg/ULqx71qYqjGRaESLktkOqo2g0ueLZ29oH1HMXH/Yo7WLI2zBG6eF33+W6MpURQ/avnvWqQhyjQuNwL4yDTibrc3/twWyxe/wNIrVBzoBxH/ayEa0J5aeIIrBUNb5Qz7GjZ810IiKn3Cagu02oG1H4O8A7ncwznbFYZ5XoqfVqEVV+y8Gpa4Su/g0CMSM0q+3l0jQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the temporal goal tuner, the effective size quota only tells
whether a quota goal is met.  It does not tell how close the goal's
current value is to its target value.  User-space tools that adjust
goals at runtime need that to know whether a change has settled, and the
current value of a DAMON-measured metric such as node_eligible_mem_bp is
not exposed by any other interface.

Add a tracepoint emitted for each quota-goal evaluation, carrying
context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), the goal's
metric, target_value and current_value, the node id for node metrics,
and the memcg id for memcg metrics.  The current value is the one used
for the score, after complement handling.  The node id is NUMA_NO_NODE
and the memcg id is zero for metrics that do not use them.  context_idx
is zero, as for the other DAMOS tracepoints.

Suggested-by: SeongJae Park <sj@kernel.org>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
Changes from v1:
v1: https://lore.kernel.org/damon/20261003202727.3673-1-ravis.opensrc@gmail.com/
- Generalized from damos_node_eligible_mem_bp to damos_quota_goal
  covering all quota goal metrics (SeongJae Park).
- Ordered 8-byte fields (target_value, current_value, memcg_id) ahead
  of 4-byte fields in TP_STRUCT__entry to avoid internal padding holes
  and guarded emission with trace_damos_quota_goal_enabled() first
  (Steven Rostedt).
- Updated the tracepoint comment to "Per quota-goal evaluation." and
  kept context_idx consistent with other DAMOS tracepoints (Kunwu Chan).
- Added goal_idx (matching sysfs goals/<G>) so multiple goals in the
  same scheme with identical metric, target, and IDs can be
  distinguished in trace output.

 include/trace/events/damon.h | 37 ++++++++++++++++++++++++++++++++++++
 include/trace/events/damon.h | 37 ++++++++++++++++++++++++++++++++++++
 mm/damon/core.c              | 36 +++++++++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
index 8851727ae162..19c4b1529ae1 100644
--- a/include/trace/events/damon.h
+++ b/include/trace/events/damon.h
@@ -74,6 +74,43 @@ TRACE_EVENT(damos_esz,
 			__entry->esz)
 );
 
+/* Per quota-goal evaluation. */
+TRACE_EVENT(damos_quota_goal,
+	    TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
+		     unsigned int goal_idx, unsigned int metric, int nid,
+		     u64 memcg_id, unsigned long target_value,
+		     unsigned long current_value),
+
+	    TP_ARGS(context_idx, scheme_idx, goal_idx, metric, nid, memcg_id,
+		    target_value, current_value),
+
+	    TP_STRUCT__entry(__field(unsigned long, target_value)
+			     __field(unsigned long, current_value)
+			     __field(u64, memcg_id)
+			     __field(unsigned int, context_idx)
+			     __field(unsigned int, scheme_idx)
+			     __field(unsigned int, goal_idx)
+			     __field(unsigned int, metric)
+			     __field(int, nid)
+	    ),
+
+	    TP_fast_assign(__entry->target_value = target_value;
+			   __entry->current_value = current_value;
+			   __entry->memcg_id = memcg_id;
+			   __entry->context_idx = context_idx;
+			   __entry->scheme_idx = scheme_idx;
+			   __entry->goal_idx = goal_idx;
+			   __entry->metric = metric;
+			   __entry->nid = nid;
+	    ),
+
+	    TP_printk("ctx_idx=%u scheme_idx=%u goal_idx=%u metric=%u nid=%d memcg_id=%llu target_value=%lu current_value=%lu",
+		      __entry->context_idx, __entry->scheme_idx,
+		      __entry->goal_idx, __entry->metric, __entry->nid,
+		      __entry->memcg_id, __entry->target_value,
+		      __entry->current_value)
+);
+
 TRACE_EVENT_CONDITION(damos_before_apply,
 
 	TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..c0fe26e18af8 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3424,18 +3424,54 @@ static void damos_set_quota_goal_current_value(struct damon_ctx *c,
 		goal->current_value = 0;
 }
 
+static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
+				   unsigned int goal_idx,
+				   struct damos_quota_goal *goal)
+{
+	unsigned int cidx = 0, sidx = 0;
+	struct damos *siter;
+	int nid = NUMA_NO_NODE;
+	u64 memcg_id = 0;
+
+	damon_for_each_scheme(siter, c) {
+		if (siter == s)
+			break;
+		sidx++;
+	}
+	switch (goal->metric) {
+	case DAMOS_QUOTA_NODE_MEMCG_USED_BP:
+	case DAMOS_QUOTA_NODE_MEMCG_FREE_BP:
+		memcg_id = goal->memcg_id;
+		fallthrough;
+	case DAMOS_QUOTA_NODE_MEM_USED_BP:
+	case DAMOS_QUOTA_NODE_MEM_FREE_BP:
+	case DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:
+		nid = goal->nid;
+		break;
+	default:
+		break;
+	}
+	trace_damos_quota_goal(cidx, sidx, goal_idx, goal->metric, nid,
+			       memcg_id, goal->target_value,
+			       goal->current_value);
+}
+
 /* Return the highest score since it makes schemes least aggressive */
 static unsigned long damos_quota_score(struct damon_ctx *c, struct damos *s)
 {
 	struct damos_quota_goal *goal;
 	struct damos_quota *quota = &s->quota;
 	unsigned long highest_score = 0;
+	unsigned int goal_idx = 0;
 
 	damos_for_each_quota_goal(goal, quota) {
 		damos_set_quota_goal_current_value(c, s, goal);
+		if (trace_damos_quota_goal_enabled())
+			damos_trace_quota_goal(c, s, goal_idx, goal);
 		highest_score = max(highest_score,
 				mult_frac(goal->current_value, 10000,
 					goal->target_value));
+		goal_idx++;
 	}
 
 	return highest_score;

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.54.0 (Apple Git-157)


