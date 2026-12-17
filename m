Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19CBD606A680
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=KYsLX/78
Received: by kanga.kvack.org (Postfix)
	id 62E786B05C2; Thu, 17 Dec 2026 05:49:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6057D6B05C3; Thu, 17 Dec 2026 05:49:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51B676B05C4; Thu, 17 Dec 2026 05:49:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CAF886B05C2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:57 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A711F1C2350
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:56 +0000 (UTC)
X-FDA: 85553154792.19.C01B7EE
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	by imf10.hostedemail.com (Postfix) with ESMTP id E422CC0010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:53 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b="KYsLX/78";
	spf=pass (imf10.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.24 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504594;
	b=sFRf2LlOJprw9c9Zjn2crbv39RBUOexBLGDkJTjyhdbL+NO0BZ/7dQXC3EyHViptvC29PT
	2xyJGol7hCwYQEgFy+k+C6/FcwrVQpC1mdMtafQZ1bPTXRUznATW4tQmsi36PsBcequCHO
	31q9+XJH7nISrq614R2/qubuauLHlIE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504594;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OtcQ9KzWVnq3TS3k9hqIHIv6o8TDIX7QzaAmfPY8lho=;
	b=Tjqs0hcX1iEciT26QT5oYH9wE/p3EhWE3bZf5y1IFx4tesOGSP088lWg/drToa5FOLgsTr
	YBG/qaUdMXeBC79KIxnlBHdZlqXCMk80/TQyzBPcmuPs4YUNhs3SeZaflk5zkdUe1h//zL
	FDF9VoUcMaMDj38FSoMy1qlFB21UjOA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b="KYsLX/78";
	spf=pass (imf10.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.24 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261217104951epoutp016edc912094fe3b6065af383b0559ad2b~yBOb9Xuda0057200572epoutp01e
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:51 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261217104951epoutp016edc912094fe3b6065af383b0559ad2b~yBOb9Xuda0057200572epoutp01e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504591;
	bh=OtcQ9KzWVnq3TS3k9hqIHIv6o8TDIX7QzaAmfPY8lho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KYsLX/78Jz+ePeJfiU3rZE/l3ZNeEgp1lmizsP+uYiH+W2V7eVrc9aZVhLPRQlcPV
	 llIFUm4aH4I3ZfeEx3UouP7zN4eJwiqv7AbYaL6zBk9j5nF1nohfaVnpiwxiuKCyeB
	 XltG6Ztd4H7c0xJ/Z+7/Co5UUR1FVO0gYMYUzUuI=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104950epcas5p3b12a7ec60e22c55d9ec7810aa77ca0e2~yBObbsRs_1204812048epcas5p3a;
	Thu, 17 Dec 2026 10:49:50 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.86]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jqnby0v35z3hhT7; Thu, 17 Dec
	2026 10:49:50 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261217100711epcas5p4432fd5a7b13f1c677b01d7d34f5457bd~yApMDMaop0268302683epcas5p4D;
	Thu, 17 Dec 2026 10:07:11 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100710epsmtip1365d44b39279198ad9489c0daca6e76a~yApKgaozP3008730087epsmtip1-;
	Thu, 17 Dec 2026 10:07:09 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 13/14] cxl/cram: trigger replenish on credit exhaustion
Date: Thu, 17 Dec 2026 23:23:52 +0530
Message-Id: <20261217175353.3734845-14-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100711epcas5p4432fd5a7b13f1c677b01d7d34f5457bd
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100711epcas5p4432fd5a7b13f1c677b01d7d34f5457bd
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100711epcas5p4432fd5a7b13f1c677b01d7d34f5457bd@epcas5p4.samsung.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E422CC0010
X-Rspam-User:
X-Stat-Signature: ueutrqja78oqugaqak4sxph5y9jf13z9
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797504593-374454
X-HE-Meta: U2FsdGVkX18dZYoqnVxoihtXHqbPTW4CvLZYESmiH4lZ3dToEclq00dYiicFtUbEPvSB2NxTbXuwihlXc3niay6DVrYiRvVo++6nrNW7Rup5zdsxumvW8HPxsnt/7O9RsRgrx4EPbzw8gmRVyY86id2BiT5ltx434L0hQW57VB2H1jsHUIzLLzfakzK7ON62eLvCvBR7zpKMtQX022VOZNgfjbI8dUw2hrBnruthS3x8oohEb8K08/ueueTx3CkaqUBMmGu27TARPFwjaDsIXoGcBggvDjtJNsYaHf5uXiKJOPqibHwHLWk4mdiuciqcPyIlXIiVFGWYOk2ZiO89t67mbV4j4scaK94lZvaLbFjZH4h44EnmHFhxPk7d1cNx9o5XX6Lr7JpfUSibtrBpAP/vcB7e/k7OEJAK5440KbuBlAlR4a3vE27eO601bVWCrPSKJdpar0cS4iATWTGAyi1+ZD09z5orjIhhUCTZG4GWqznP7x4IvHUibCuDnTg9TtgKKMcRhpnWSUjUNZupkzvL9nsLTcrkGdaIpoZrY5Etu57qbu0s3YQOv1mgrU1KNQl4kv/HR06/11yyZoiSueXhQENPH98hjLuauzkL8Z2K296Uy0yQYgiFCP04AtdxFG7tgY9HRp7/tbAgaAZexV0hgG5Aht++FQTecklJUdtkyXQNE9mVzFOCuvGrIkCUIS+OgZA2Zx7h454JQIXgv2PPX9NTOZaf4sE2O7lgEn5WbVFEGZVt0RSwkC0Syohnx2g20gJk1ar75viUzIZtr7BeAgjC2OQxyWoIhkzIRg1ObXe8RIuc4jnq1nbxLD+ll66/qPKpHIKpwZHg0TGu+gwtDuWx4AeLK51uaMs629sVQUdhgd2Kdum0hnuQX6Y3f5aTwz+y8F2qDA21X880BOIRVHVon626u9+LOclCQuBZw82h0IqAIDLvvgtiL7pNaJ8M6AGulI2xA3psE1H
 TywGpeSt
 9f9mZfq1rwFoY5DuUj8czQh8nE9v3lKgJX/Hl5wBZN4AXjKFX1GIEA8duWYjHuCiO3W8VNu422+Mo6tSKVb/wiOO5hulsLucUGpJzBCsYaVZAXcbwZijlD5AxGGNRXiL3zIBa0wX8XqmKDzXRMcsQhyEeMXq3F3EBge8SEataPwQNWbHEHo1nJ/x1GWjz6iATR/b/wn1Rh4YBRa9Lbb5rhWageGIruvTIzkeeFmq4RZXmYx44Cup6SPPOM2cOrzg2gtKOK5C83yFdpxW2TA9yC/AYM1I9Q7LP/SfJ09yHy/4zNfWGvWDtm87WOdZu3PbAh6YC1KR4P4W+U3S1sxEHiku8eXibX4CcgErBmaFGoh/axdQYgjHM/f4CQPKfnkLFxtDJp4OmxbPDrYAsj0FSvDtr789P+A9lT6QLkJxFkGtDv+E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wake the replenish worker early when admission is refused, instead of
waiting for the next timer interval.  Kicks are rate-limited and armed
under the pool lock so stop cannot miss a late queue.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/credit.c   | 40 ++++++++++++++++++++++++++++++++++++-
 drivers/cxl/cram/node.c     |  5 ++++-
 include/linux/mem_credits.h |  4 ++++
 3 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/cxl/cram/credit.c b/drivers/cxl/cram/credit.c
index 6c4b3a2a35b5..25fe950bdf37 100644
--- a/drivers/cxl/cram/credit.c
+++ b/drivers/cxl/cram/credit.c
@@ -116,6 +116,7 @@ void mem_credit_pool_init(struct mem_credit_pool *pool,
 	INIT_DELAYED_WORK(&pool->replenish_work, mem_credit_replenish_work_fn);
 	WRITE_ONCE(pool->interval_ms, 0);
 	WRITE_ONCE(pool->idle_passes, 0);
+	pool->last_kick = 0;
 	WRITE_ONCE(pool->replenish_stopped, true);
 }
 EXPORT_SYMBOL_GPL(mem_credit_pool_init);
@@ -195,8 +196,10 @@ long mem_credit_begin(struct mem_credit_client *client,
 	 */
 	spendable = atomic_long_read(&pool->st.credits) -
 		    (long)READ_ONCE(pool->st.floor);
-	if (spendable <= 0)
+	if (spendable <= 0) {
+		mem_credit_replenish_kick(pool);
 		return 0;
+	}
 
 	avail = client_avail(client, min_t(unsigned long, spendable,
 					   nr_pages * page_cost));
@@ -209,6 +212,7 @@ long mem_credit_begin(struct mem_credit_client *client,
 	took = credit_take(&pool->st.credits, avail);
 	if (unlikely(!took)) {
 		atomic_long_sub(avail, &pool->st.held);
+		mem_credit_replenish_kick(pool);
 		return 0;
 	}
 
@@ -401,11 +405,45 @@ EXPORT_SYMBOL_GPL(mem_credit_replenish_start);
  */
 void mem_credit_replenish_stop(struct mem_credit_pool *pool)
 {
+	spin_lock(&pool->lock);
 	WRITE_ONCE(pool->replenish_stopped, true);
+	spin_unlock(&pool->lock);
 	cancel_delayed_work_sync(&pool->replenish_work);
 }
 EXPORT_SYMBOL_GPL(mem_credit_replenish_stop);
 
+/**
+ * mem_credit_replenish_kick() - wake the replenish worker early
+ * @pool: the pool
+ *
+ * Rate-limited to one kick per half-interval.  Safe in atomic/RCU
+ * context.
+ */
+void mem_credit_replenish_kick(struct mem_credit_pool *pool)
+{
+	unsigned long interval, half, now;
+
+	spin_lock(&pool->lock);
+	if (READ_ONCE(pool->replenish_stopped))
+		goto out;
+
+	interval = READ_ONCE(pool->interval_ms);
+	if (!interval)
+		goto out;
+
+	half = max_t(unsigned long, msecs_to_jiffies(interval) / 2, 1);
+	now = jiffies;
+	if (pool->last_kick &&
+	    time_before(now, pool->last_kick + half))
+		goto out;
+
+	pool->last_kick = now;
+	mod_delayed_work(system_wq, &pool->replenish_work, 0);
+out:
+	spin_unlock(&pool->lock);
+}
+EXPORT_SYMBOL_GPL(mem_credit_replenish_kick);
+
 /**
  * mem_credit_pool_read() - copy the pool counters for diagnostics
  * @pool: the pool to snapshot
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 3e28eabdb3c2..5282d41cacc4 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -157,8 +157,11 @@ static unsigned long cram_np_wralloc_reserve(struct node_private *np,
 
 	spendable = atomic_long_read(&ctx->credits.st.credits) -
 		    (long)READ_ONCE(ctx->credits.st.floor);
-	if (spendable < (long)charge)
+	if (spendable < (long)charge) {
+		/* This refusal bypasses mem_credit_begin(). */
+		mem_credit_replenish_kick(&ctx->credits);
 		return 0;
+	}
 
 	granted = mem_credit_begin(&ctx->wralloc_client, ctx->wralloc_rate,
 				   nr_pages);
diff --git a/include/linux/mem_credits.h b/include/linux/mem_credits.h
index 567830492ffc..d6cc71adbcfa 100644
--- a/include/linux/mem_credits.h
+++ b/include/linux/mem_credits.h
@@ -71,6 +71,8 @@ struct mem_credit_pool_state {
  * @replenish_lock: serializes query and apply
  * @replenish_work: periodic reconcile worker
  * @interval_ms: worker interval
+ * @idle_passes: passes since the last budget change
+ * @last_kick: jiffies of the last exhaustion kick
  * @replenish_stopped: worker has been stopped
  */
 struct mem_credit_pool {
@@ -82,6 +84,7 @@ struct mem_credit_pool {
 	struct delayed_work		replenish_work;
 	unsigned long			interval_ms;
 	unsigned long			idle_passes;	/* since last budget change */
+	unsigned long			last_kick;
 	bool				replenish_stopped;
 };
 
@@ -160,6 +163,7 @@ void mem_credit_close(struct mem_credit_pool *pool);
 int mem_credit_replenish_start(struct mem_credit_pool *pool,
 			       unsigned long interval_ms);
 void mem_credit_replenish_stop(struct mem_credit_pool *pool);
+void mem_credit_replenish_kick(struct mem_credit_pool *pool);
 
 /* Diagnostic snapshots. */
 void mem_credit_pool_read(struct mem_credit_pool *pool,

