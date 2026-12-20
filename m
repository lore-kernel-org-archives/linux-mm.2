Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13B35606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcdz71NU
Received: by kanga.kvack.org (Postfix)
	id 134846B05B1; Sun, 20 Dec 2026 14:37:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10C306B05B2; Sun, 20 Dec 2026 14:37:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F15AA6B05B3; Sun, 20 Dec 2026 14:37:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7CDEB6B05B1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:18 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4780A1412AB
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:16 +0000 (UTC)
X-FDA: 85565370072.04.1014EEA
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	by imf24.hostedemail.com (Postfix) with ESMTP id 6D859180013
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:14 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mcdz71NU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.130 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795434;
	b=E8ilDiZsyyOzQkJfnpOq3trcnN3DAHWqsN5vMmC0t9/zPfooX3qXCzYzkw3+tnBOEtPhy1
	eaQ8XFZAdhU1622uw+jqeO7FzYPMw4u9RmOl1GE8deDL89YQY7esn3j1nQLx4F7ZG+XE+l
	V8OR5Ldvix7IUla6sLVa69kwB3LjSLE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795434;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5LDISCm2oll78fbrAI0sxTQQ7hrrD5F2siiR7xedoik=;
	b=ugGRz+5/HYmavvw44J/CoHpXBM51D69Io4Xuc4AR2Lp8hBhQt9mz09XYvehO6eCOiKAU/f
	5GyLo+n7CjwsAb1M/+E1Hj6BGy/CDRLIzrlh4AGoC+IdR27HDjPrUrLBo8kCod/ShZQsgL
	3/X5rjOjItNrUzvX93W0/01pPqv5Ny4=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mcdz71NU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.130 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b8f67cd883so2065337b3.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795433; x=1798400233; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LDISCm2oll78fbrAI0sxTQQ7hrrD5F2siiR7xedoik=;
        b=mcdz71NU/OzeSxhSgy2PPrudK0JKwcak3/ISFNXdkYRfdDiwwPc42eOdg+mt/Adiys
         C5SDZpnxSUbjH4Cm+MgznQXSXyGQc7y+hz8OWD2AsrzMbQoVYYi3NBXQJW2ZGK6QwHy6
         ei3rj7EYXhvSMFJsQdFi3fQ+eMghb1EKLjlBGwIjQqq8AkbqDcUIfuK08+jwKJbU32Nv
         WS+Zj9GjcZ2e8rXLw/KO2c9INkWf1wfZtqZbRfPPCHE4oa16CkiW2HS9SxYPrpfSapyS
         DteMqLz1nWLPsVHIf2Xe3f+5D3tW+AETAAKOzOpMyH0KjDlC1qXJyoB/Tfy7p+YXYSah
         hiuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795433; x=1798400233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LDISCm2oll78fbrAI0sxTQQ7hrrD5F2siiR7xedoik=;
        b=Lsl+iWH2aX0ZHJkCfX06s1QInAuiWhZg7RcOSLkpWrPuX4Emig+26vlSdg+pfa2ili
         j9Ce7/QLsofmMhaA1ppcfLhCkqM8jY5/zdgBcqq8kITj9B0OXrMN8+O39YiKVwxM6t2P
         9ze35/ARsFcjq0IURJ/EZkUzNrh0tJ8OTf017pqWxwJiCiAGRP0eZkw9btzRYevX1XV7
         APkxBRymTYWhp48YuNAkiValv2SzqLsUL0nK7i1MoW/YL+17GQsjoLVxFU7NHuF6OvkP
         wLGuMSOncVr/HM3RUih13xhtV0j+1Eqk7PYJL4YuDUiVLR33mSquOlo412Jq6NjEQWkm
         11xQ==
X-Forwarded-Encrypted: i=1; AL+hErG5r5V6ya/D3GXm0t+BmZqQ8Tm0nS5DfZSoARF8ssR+Z3a4DpdJ4LUo0rfozej7UO7TrmnGcLsIpw==@kvack.org
X-Gm-Message-State: AB4q+uFuSpBZnJHX5rBo08XWxT4RmW1CNKndga9lpFInC3E0F9PHi840
	2qT0ymrZ5/y1xo6a7F8uoX7anpRNFE2uA1nlJgDYPKcZO6yZ5SHfSpe/WzGx4H9RWyOR
X-Gm-Gg: AZFdTZdiXhgkBPKVpiS03JD8nckbVy0uJB2XtMWgVaC7H+MxNRXTgeJa+IIy35rdQ0+
	zoQ7QbxzHV0COEBkiAZwTppuDYn5Hg6wclsxuAH16xh7TEyQRNtvT4MKVhRnqplCV2P/MtPt9Zl
	Jxst0UpyT0Sb1isWG6J+FuLKQg4XXJX2EzfelrpCpu3JIy3oh2zdNjFaBr9AMB+nrGFqaxhDoiU
	V/uvYRADlYQ4GwXvbi6QV3bCVIBtXlgUhrK7EpS7QDZaTONDV0OCeJRlf6BAqp+arkBXP/MmSm8
	90+a5JMB/OofM6PIsg4A97uZMI5qRKS3X6EOXLf6QXeGCd9nCQKVyz6vSAT+haDomb4WT/8Xo8B
	l4I6UO6z8ZMkcySqM3W3JpuJNgd5pQylL+RIT1sC/BLr8Z5c7SrXnWUJmQSUXtDATdeoj4b/yZv
	B7CxVg4ARlYCgcbKAKVjDd2ipyQCtfsZGGTylicOny68IRU3q2yswg7d/xEtZSgKbZemyMSQtbp
	wJJJTSwpZ8O7Ha2wjYfgqOkCMw0lNXFU0o9fVBvl7ixcA5/OX01FALhqjaInUAfp6J7QaYmrXVQ
	B8vCLi9g9ZEiQ3c/8z7hPL7dVT5AhJDK79kPS8r8zTg0bX6NUp7oVJjTYnHxKGmDQY8ZYrN0idj
	RyxNGxwUHxzrC86TXzQ==
X-Received: by 2002:a05:690c:e1c7:10b0:890:c0ab:2303 with SMTP id 00721157ae682-8b8e4d9cf1dmr10052767b3.21.1797795433541;
        Sun, 20 Dec 2026 11:37:13 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm16907907b3.22.2026.12.20.11.37.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:12 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Sun, 20 Dec 2026 11:37:09 -0800
Message-ID: <20261220193709.65224-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205838.42752-1-ravis.opensrc@gmail.com>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com>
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
X-Stat-Signature: n5b76ohnibxt8yscd14sintt7346ifdc
X-Rspamd-Queue-Id: 6D859180013
X-HE-Tag: 1797795434-876343
X-HE-Meta: U2FsdGVkX18DzNnhTk6+rgABgnq6QtWbvYlwN/gbJ0Y95HBxP9mqE8p7wvWMebQ5IgnICi55Kk/ow17k4XkhzxGLZJaM4QUXe2nHUkI78+ZE/2vgL755Rcx1argP1bMrDVyP2RZCSEOwR+4rvqfV8mPmc0bJXphiiKVVsOkTCWXvJqzSgEglGWR4iOJ/viHN8ajACnt2PtfYBMQGu5CjPDUs1Z6i6qBKvqq+BzDNZ4XD78m5n5NfBWYBLqzHmjIXK2F0SvK50ykkcDDVUVjFixYrCelWk96sxoM2G2V1ZBpafXJAlskZ/ix1kaYfxa+ZZJkrdGQ5vFSZ/Fw9QBugv67Qvv5kJl9FfS2WbMsQzCuRrVMOIs4/UGN28t5xLUUpiiwFGV36or2IqMSrxCyLVj7jTUwKefctGojFM+Hbdj3xoVm7zF+vwDvAe641uZwapgWc7M6dCYU65I4sjvdiHnqJ4aX3XHYhzqawrCxN7RsFiZmbUxIeZIzs4g4y63vB5znLWQzDwdMGUIl/8Mn0o8e4o84WqoN35f+6EvfozfNtR2GV6K5GshUaVI4iFZZh85vCsAu8VZmN0uhP6O3vbrHMOc1EdSQrHSVZfsikKudtZrHr4WPM5OYPB/SCGJ0jwsD+LLudrXTgPR+HUlbH5qiR6ba0S2LPTG1MC+XBL8aVZ3JmmTlQCt/tAVWQMN3Ga44WceT8t1DwpEDmCnkavP5i1BOsSGUdjL3lNEtfPR108TYnkN5+6U9WFTqsMVolEKP/pOY07+HFftA2SNZEX/bOAI6acbcCNNRPeB4loNeR7niwISvVuCy3olOPC3IgOXIvPhYgzqBKfh5qXEGnsgftPMFES1WY7pXE3A8/NvFwV7Rvm6J6r8XODiU75XQ7O3+g4hxXk+JxR7MkC0iGEtBB8wlLH5y3KIhkg5F/BUVbUUtb0p1261LSK56fOxaax5DcauwUMsdCpvU9lqr
 g1eGBkAU
 AZpHEACQzlPIKWwERvpsvbXSqNRecY68kWcU/edGKGdRKe0Gkubt06q9GMF/txEJo054PKvusxIhRjEx8EB9hrzpCNzcH9yvJYTiG64L6CSpMPNzVvIZNoBIceed7SHA/cc/sNRdHNpLMWJsmWLIYxnqSV99b+5h7VSemlYs/74EfjdFZPvv8rVyqfB5NNNa4JTULFtXt90+eKc5v8avIb0iNhnaOuJc9a/KpvG/3C6nb+P+aputI3fVl3sdhfdIOBNKxsCHR1GI+v+lx8DrL+TRXb5hzDNDNfWyKIhme4xcbDHb+d6nOtBaWROv/oadC6219moyqjXeku8S7ZscCzDoMpDqv9T+JU9mqHH1XRx8QARQtNa70GslmIBZtDuBGtRVne4qG6DI7i7AYuYHeX8oTKdW+n1ms1cMQ0j56YodtEY+HyDYC0oV/TxZ9sd7KjlWSg7Qydj8i901G0Csl+2as0r2mov6UYWSaF2keBb42Vl0xYbmxVo8WUgq/pPZqR4S09T9XPn40LOOJNn9bl/sVgSZ6aAyADwyGWTnLc+AcJ/qrsGWM0g9ZDIGOin4r7d1+9FEEcYlMbS75wKhDVWtjEC2j/sRNdpx1A3TDNTeRbqk68NhzsVJNBeN3ZNRXWqcgKA5USHH642ZUf3woppODtYwKLw/erDM7W9yFPZu9P29a9woDwYhJ0WwEsAEHNATe4NdpgemKJGTOV/JIlL8BogRo6TsCqjte+thhWIxuC5dgKf+xYq8Z2uecaBuUZv4HuDz/on+Y7ZyxohGWyluSEg==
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
goals at runtime need that to know whether a change has settled, and
the live current value of a DAMON-measured metric such as
node_eligible_mem_bp is not read back through sysfs;
goals/<G>/current_value only stages user_input values.

Add a tracepoint emitted for each quota-goal evaluation, carrying
context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), and the
goal's current_value.  The current value is the one used for the score,
after complement handling.  context_idx is zero, as for the other DAMOS
tracepoints.  The indices let user-space tools associate the value with
the goal configuration they supplied.

Document the tracepoint in the usage guide,
including its fields and current_value units.

Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
Changes from v2:
- Drop metric, target_value, nid and memcg_id. Keep the
  context, scheme and goal indices and current_value; users
  know the dropped values from their settings.
- Use trace_call__damos_quota_goal() under the enabled check,
  as Steven Rostedt suggested.
- Drop the redundant comment and wrap TP_printk.
 Documentation/admin-guide/mm/damon/usage.rst | 37 +++++++++++++++++---
 include/trace/events/damon.h                 | 26 ++++++++++++++
 mm/damon/core.c                              | 19 ++++++++++
 3 files changed, 77 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
index 3258139dc1a9..7a906c3d28b5 100644
--- a/Documentation/admin-guide/mm/damon/usage.rst
+++ b/Documentation/admin-guide/mm/damon/usage.rst
@@ -1077,8 +1077,9 @@ Tracepoints for Monitoring Results
 Users can get the monitoring results via the :ref:`tried_regions
 <sysfs_schemes_tried_regions>`.  The interface is useful for getting a
 snapshot, but it could be inefficient for fully recording all the monitoring
-results.  For the purpose, two trace points, namely ``damon:damon_aggregated``
-and ``damon:damos_before_apply``, are provided.  ``damon:damon_aggregated``
+results.  For the purpose, trace points such as
+``damon:damon_aggregated`` and ``damon:damos_before_apply`` are
+provided.  ``damon:damon_aggregated``
 provides the whole monitoring results, while ``damon:damos_before_apply``
 provides the monitoring results for regions that each DAMON-based Operation
 Scheme (:ref:`DAMOS <damon_design_damos>`) is gonna be applied.  Hence,
@@ -1091,9 +1092,7 @@ While the monitoring is turned on, you could record the tracepoint events and
 show results using tracepoint supporting tools like ``perf``.  For example::
 
     # echo on > kdamonds/0/state
-    # perf record -e damon:damon_aggregated &
-    # sleep 5
-    # kill -9 $(pidof perf)
+    # perf record -a -e damon:damon_aggregated -- sleep 5
     # echo off > kdamonds/0/state
     # perf script
     kdamond.0 46568 [027] 79357.842179: damon:damon_aggregated: target_id=0 nr_regions=11 122509119488-135708762112: 0 864
@@ -1123,3 +1122,31 @@ fields are as usual.  It shows the index of the DAMON context (``ctx_idx=X``)
 of the scheme in the list of the contexts of the context's kdamond, the index
 of the scheme (``scheme_idx=X``) in the list of the schemes of the context, in
 addition to the output of ``damon_aggregated`` tracepoint.
+
+Another tracepoint, ``damon:damos_quota_goal``, reports quota
+goal evaluation for schemes with automatic quota tuning
+goals. It is emitted once per goal each time the scheme's
+quota score is evaluated, for example::
+
+    # perf record -a -e damon:damos_quota_goal -- sleep 5
+    # perf script
+    kdamond.0 46568 [027] 79357.842179: damon:damos_quota_goal: ctx_idx=0 scheme_idx=0 goal_idx=0 current_value=5731
+    [...]
+
+``ctx_idx`` is the index of the DAMON context (currently
+always 0), ``scheme_idx`` is the index of the scheme in the
+context, and ``goal_idx`` is the index of the goal in the
+scheme, matching the ``goals/<G>`` sysfs directory the goal
+was configured through. ``current_value`` is the goal's
+current value as used for the score, after complement
+handling, in the units of the goal's metric: basis points
+for the ``*_bp`` metrics, microseconds for
+``some_mem_psi_us``, and the user-supplied unit for
+``user_input``. Comparing ``current_value`` with the
+goal's configured ``target_value`` over time shows how
+close the goal is to its target and whether a runtime
+change to the goal has settled, which the effective quota
+alone does not show. In particular, the live current value
+of a DAMON-measured metric such as ``node_eligible_mem_bp``
+is not read back through sysfs; ``goals/<G>/current_value``
+only stages ``user_input`` values.
diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
index 4dfc9467ea4b..adaea64f647c 100644
--- a/include/trace/events/damon.h
+++ b/include/trace/events/damon.h
@@ -74,6 +74,32 @@ TRACE_EVENT(damos_esz,
 			__entry->esz)
 );
 
+TRACE_EVENT(damos_quota_goal,
+
+	TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
+		unsigned int goal_idx, unsigned long current_value),
+
+	TP_ARGS(context_idx, scheme_idx, goal_idx, current_value),
+
+	TP_STRUCT__entry(
+		__field(unsigned int, context_idx)
+		__field(unsigned int, scheme_idx)
+		__field(unsigned int, goal_idx)
+		__field(unsigned long, current_value)
+	),
+
+	TP_fast_assign(
+		__entry->context_idx = context_idx;
+		__entry->scheme_idx = scheme_idx;
+		__entry->goal_idx = goal_idx;
+		__entry->current_value = current_value;
+	),
+
+	TP_printk("ctx_idx=%u scheme_idx=%u goal_idx=%u current_value=%lu",
+			__entry->context_idx, __entry->scheme_idx,
+			__entry->goal_idx, __entry->current_value)
+);
+
 TRACE_EVENT_CONDITION(damos_before_apply,
 
 	TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 5077eaf32a34..120a91fda46f 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3906,19 +3906,38 @@ static void damos_set_quota_goal_current_value(struct damon_ctx *c,
 		goal->current_value = 0;
 }
 
+static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
+		unsigned int goal_idx, struct damos_quota_goal *goal)
+{
+	unsigned int cidx = 0, sidx = 0;
+	struct damos *siter;
+
+	damon_for_each_scheme(siter, c) {
+		if (siter == s)
+			break;
+		sidx++;
+	}
+	trace_call__damos_quota_goal(cidx, sidx, goal_idx,
+			goal->current_value);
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
 				damos_ratio_bp_uncapped(
 					goal->current_value,
 					goal->target_value));
+		goal_idx++;
 	}
 
 	return highest_score;

