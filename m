Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F0FB606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFvD441A
Received: by kanga.kvack.org (Postfix)
	id 1E6086B05E2; Thu, 17 Dec 2026 15:58:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19E1D6B05E3; Thu, 17 Dec 2026 15:58:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2B216B05E4; Thu, 17 Dec 2026 15:58:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BB5D26B05E2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:53 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5B1911C3B71
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:53 +0000 (UTC)
X-FDA: 85554689346.24.F122BB2
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf05.hostedemail.com (Postfix) with ESMTP id 885AE100013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:51 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wFvD441A;
	spf=pass (imf05.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541131;
	b=5QJrGHRS1lwASqcHtNtIh5nFne53tUXJ0fzYJAIlv7jjGlU6Z/W5C2oQk37uG+tI5tkmPq
	5e3DQQ2GvPj2OPMUr4YSyDXykqGf0z9QVra4+4mW1tRigS+rp98wpXW42Uw9Vm5ULCgj7x
	kGG3EAeHMD4ltjlFTx+QfIh8NSzT+WU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UnOoEFPx/j4FKlKsYe0174KYzACKBexuAD1nr+BzKwo=;
	b=k3Ze6xwtFG0j4TqO44MfXLgEgX6MEdkianoNOlE6Dg0FLW4m6/F6ranc5S5z7HWBEZtkfw
	ibVsgQ0GlH3Ij2EuYZTFBDsdztzhUVWnVxRFzD84XEK2mgEokmFEL7/zdUsUWUiqBM8IcA
	888qcw6oo3TCED1yQkk/YD14RelGDnk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wFvD441A;
	spf=pass (imf05.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b7aeda37d0so5198767b3.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541131; x=1798145931; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnOoEFPx/j4FKlKsYe0174KYzACKBexuAD1nr+BzKwo=;
        b=wFvD441AByEV+8D7m3ku1VY3LzwFgh9kccQ6F6cngTTNPZmRAuIYbF/PUEoyZD5HUv
         hXREPBjIade6ohIhyVL9FHRihvQ4bZpXl9nbAQk+WykyLQaojD/pWpeVtAPaL8KVU4Ru
         l6yw4fshE2ckJhqxiCynG4+bY4yCEk+Q0TLeQrFCGXhx/+wX/ZZcVlUYy3i4s7jWi28T
         awzB3mJjVvrEofaZ6qj26jU4SZVBXbAuQ6K+Pkkf9op/vzVCrFiRBtakLBE8H0tVfAB5
         kgmy0XCY/NNHBjEDhb3M08G7CMUhnenwA200iK3haXmILgYeFQW7KWeDuBYDC6pJssQV
         liVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541131; x=1798145931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnOoEFPx/j4FKlKsYe0174KYzACKBexuAD1nr+BzKwo=;
        b=cc3QwU8dSMkqtVXLN3eAKBIx1mwRhB1jPVLC8OyS0AdOF6uGHcI6EPfRec4jw9POrM
         E9haKYOSQv5VvxB4XlfyZLBZ1TAi4Avm/H1LYGZxWX9P9Vi1WA+NAGWYTRjSARpO02lQ
         qea02vLLFnYoBQEKi9N6YqSkp9a7tKZe2gdXlhd016v6nrJN8wuWOFigNYmWoDoNkGf0
         efadDB2/tuFWlNqz9RXhA20fUQq0wUeaNwM+bSb10Z6nqaCStnNoOxmEYQZBNM5Yjlzm
         CLRfBQSWgkPBxymBBC4zueAjBEXX06iFRfV+AMyrZ6Mq8/KCBUUiVI2Ock+6WN8xUBFO
         insA==
X-Forwarded-Encrypted: i=1; AL+hErHbS0GesGtjDQGYFX3D0EAIVX7U/ftd3k9rswVzKARx+9sWHbFgM/1HfSYA0JfpzA307pC8xPISiw==@kvack.org
X-Gm-Message-State: AB4q+uF78hNC+b1nJxAnWJdAqV/BnkCx2IhdAuiruT8wTNFhCHrr6O7p
	+AjROJE8tfPPT/w75Lq9qGE7LYoh8nxGVzg4aGwiznbpK3XQmeJtVL+XtN3XZjrpUw==
X-Gm-Gg: AZFdTZdOLDrZsi/A4+V7XE8tZ/zg4tfybcsOnXZTqm9yRukmr9QoxaT9fK+faWCdvR5
	vEl9tGaWFH+Br+NK/zpsdeoOcYSyHaFuawBs6r5v+U5G0eN/zFaxN2gpFJefjPdVJlvnrtGTrH7
	t2thUUT4hWkyIokH7hh3JBNa1Bq5WcBt9TX4c7omIQ/SROLryuESLRS56IV3dI0Tm7fnUkFjD7W
	e1amJb8T6QJgGO1QPi/YwLx+xpnmS4ZO0fOjVacgOkkULLjCVPEtTV4sZz+GL51z7ITvQDedA5D
	MHV+bOJQhL4/nzUzptVbrIJtqB2oWJb1yPBW7m0tHXqAtW4d5YRbeDooYrU5rPhApGBM2qdEOYt
	zX1iw7hMUxzzLF4G3bFNUR/eKqCIyhowRQA/5FAiKE2h5n1+PC7ttqhV0sBRKJrRDbdEeu5zUbV
	+sv7opIVekuofRltq/vVOw9IA9QaoU0vOMXiY7ADlQ2/KzGAGoNhH5Yk7UhIcsd+bucV7itnV9F
	XT7gKmPAv7YXL6q2jRsVJecSbRcKvKeKOX1MdYW6v52vhUXIUt+TPiL5lkX10J8JlKeRB9tw9vg
	T0472teaYeGvRBUlh98CTib2c69xjwd35WVFdefyrVsY3LrKFu6aAOt+YKXiI8mqfGakDDb1oNl
	TiWR1Rjg2PbTTgJtMCg==
X-Received: by 2002:a05:690e:450d:20b0:67c:ffe:aa06 with SMTP id 956f58d0204a3-680bd49d927mr1060302d50.55.1797541130676;
        Thu, 17 Dec 2026 12:58:50 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:50 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 3/4] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Thu, 17 Dec 2026 12:58:44 -0800
Message-ID: <20261217205845.42772-4-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 885AE100013
X-Stat-Signature: ny31dxndybufsnatqkb7h7mdezi851kt
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797541131-768732
X-HE-Meta: U2FsdGVkX18bBdQLdaRcmTgYylwF0EIDvaLxBgnX7AF6BekjbaW87pd7xx3+wcosT1UqBztzjTGFLh8GiMMgPk1NNbrTeWkZMjsTE+JhvHYGAcAZSaJpstqX6zxopowzq4Ex7TPkdaZSdWBLoWYtd2XxSG7Bo5QWh1TxYeeTiWoy4aL8gtuzZvLQ0XsnvzNDhIbwRwnyVgxOpW96ZrFY63+UNIlkbnLcxkYohV9fYOxblhQYbTJv1BXyqQSdnr2L/Y8zyIa7yP9d8Y+WK+p5KU6jMgxiFoUq95zc+kfinFMi/knSWZEZ9EXtYY4twAzRHBw0Hyj3t0JPhsaNM0KmSjCsFxmbpDTt6kwtvAa0L6n+eupdhBEF7Mxa5SM8v/ZLTX0ISoaRe9/0bOGS0KaYWUn3/ZxVs8MBsetd1L+lnCNMJYkneLEAv027kpEve01TfJBeLT9Jgih3ihH/hn77u45V6vKvfqUfcJcG/Ns91AzubYlmlKCPZLLbmvG/k22zInaaZzdbcqKmmxBiL3/HSLgZ4FXc7k2S5jVl+aT2NML1UaTEV7tWb5kdzBgsKmysa19pye4LbritqiThL4t718sOVwgPCwjzYbxFJkhHGg4cAV+QHT6zXLwtGqh2sOeMQ/Bhqvs5aFbfU1Nnvn3eoUOlelpiJLcfSGZX1zklX4dyUOp/GNLJem3/7jPVcBW0qFHEKo7JubRMZgh8uNGgSHCO9s+DYbileLwzSF/fYXNkOP+4A3fa4+Jg/MKW8TBUUB7pzpNTdqa5ySy/360cNdKLr6597yepEK+u8G2v1vPqhtx3vbEU/ou5SZhDHsW1bvT6skXXHXzQNW5e4IjnZ06SCbdpTk9OR36VgGETATyTfaCyHfMtD1yMyc2AioUoFpDtweKoS+ivQdSwNVMxusKSyv8btHuWOBXfqgY6xFE+ucETsB1i9cKVI5jeX87pHfNAYvS25SnaoMXD+X0
 q7vVTvIV
 qCwr48G/20ZtOtOS9+TRaA0Ywj5d6ioBPxA/rPpOCEVnDYB2HMGtbZJiOTqdFiTmFEXyt4fw/3oAAByJO5ExIKD/vVukV1UNNgxTLDx0xX1PTsWGrlqzcZhQZjahwx0vC1mxpCSPAgOAiGzdQcWesoimS4NTa7sldYgnDOqfAi3TdrFqC8i4SifBz0VpZNuHKn4lbdf8xNBcSk/9whOvL0fdcMUP/WOYjg+taGNCztlHqVLI4E7A/mYnRh8qv43Sst/aTdFSnXoUnmezo3skDj8sUx1SLil01jyG93Ks43N6x/b51j94ta6Kmvh5m/saOJX8FfSnyeFKMndA5hYyDyMuo3uYjEmzeEbNyyOXxV4mNRu1yrHWVBvEWSQcjkmhbSgiIEQsYfWbPeSoifUkTSGKgbKsLCZMje+2HjhkWbNjqaeVSbWzc1IaMQCjxApL14IsGLywnQfXFWbxpxU5gja3W/d1odte+O8vQhaWG79h2+GTzV6llwSfaEmmSz7xdSg7vnS5pezS4TP2J08whfS26cB65WruuGApsesuHjxYY8V0pcVrQTEdPsk2/HbEwZ/G2/SBiSkTeWQuW/zAzFe1fUbEj9j7EwWRtBJwMQpINZSMQcCcR/Jpd6UGEphhwcfiMlS2LcWDSYHOFOb1pWQAJ6+vxpTuTMPsmGScNS1ZNo/9xlfh8R4iAbi5cFI5PGP/ZTOJHSz650qw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Report submission and lookup currently operate directly on the global
damon_report_queue instance.  Unit tests need to exercise queue
ordering, wraparound, and busy accounting without disturbing active
producers on the global queue.

Extract damon_report_queue_submit() and damon_report_queue_exist()
helpers that accept a struct damon_report_queue pointer, and implement
damon_submit_report() and damon_report_exist() as wrappers around the
global queue with no behavior change.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c | 60 +++++++++++++++++++++++++++++--------------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9e3dfbc54753..6f098a60860c 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2365,23 +2365,14 @@ struct damon_report_queue {
 
 static struct damon_report_queue damon_report_queue;
 
-/**
- * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
- * @report:	The report to enqueue.
- *
- * This function can be called from any context including the NMI context.
- *
- * Return: 0 on success, negative error code otherwise.
- */
-int damon_submit_report(struct damon_report *report)
+static int damon_report_queue_submit(struct damon_report_queue *queue,
+				     struct damon_report *report)
 {
-	struct damon_report_queue *queue;
 	int lock_old_val;
 
 	if (report->addr_range.end <= report->addr_range.start)
 		return -EINVAL;
 
-	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val) {
@@ -2400,6 +2391,19 @@ int damon_submit_report(struct damon_report *report)
 	return 0;
 }
 
+/**
+ * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
+ * @report:	The report to enqueue.
+ *
+ * This function can be called from any context including the NMI context.
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int damon_submit_report(struct damon_report *report)
+{
+	return damon_report_queue_submit(&damon_report_queue, report);
+}
+
 /**
  * damon_report_drops_count() - Read the number of busy report submissions.
  *
@@ -2410,25 +2414,16 @@ unsigned long damon_report_drops_count(void)
 	return (unsigned long)atomic_long_read(&damon_report_queue.drops);
 }
 
-/**
- * damon_report_exist() - Find if a report of a given condition exists.
- *
- * @report_type:	Type of the report.
- * @addr_range:		Address range of the report.
- * @jiffies_old:	Oldest jiffies to find the report for.
- *
- * Returns true if the report is found, false otherwise.
- */
-bool damon_report_exist(enum damon_report_type report_type,
-		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+static bool damon_report_queue_exist(struct damon_report_queue *queue,
+				     enum damon_report_type report_type,
+				     struct damon_addr_range *addr_range,
+				     unsigned long jiffies_old)
 {
-	struct damon_report_queue *queue;
 	int lock_old_val;
 	unsigned int idx, nr_read;
 	struct damon_report *report;
 	bool found = false;
 
-	queue = &damon_report_queue;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 
 	if (lock_old_val)
@@ -2456,6 +2451,23 @@ bool damon_report_exist(enum damon_report_type report_type,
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
+			struct damon_addr_range *addr_range,
+			unsigned long jiffies_old)
+{
+	return damon_report_queue_exist(&damon_report_queue, report_type,
+			addr_range, jiffies_old);
+}
+
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
-- 
2.56.1


