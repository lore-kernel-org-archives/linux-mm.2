Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47931606A680
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ekjqU9aF
Received: by kanga.kvack.org (Postfix)
	id 236156B05C0; Thu, 17 Dec 2026 05:49:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EDAF6B05C1; Thu, 17 Dec 2026 05:49:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D5D16B05C2; Thu, 17 Dec 2026 05:49:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B504E6B05C0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:53 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4F270A7B63
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:53 +0000 (UTC)
X-FDA: 85553154666.24.56EA81A
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	by imf08.hostedemail.com (Postfix) with ESMTP id C0AC2160009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:50 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=ekjqU9aF;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf08.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504591;
	b=68sguaVHMo6MLGgOysvMZc3AyoN0Fm2u0OdDACraAWVy7MVgcklw3dGmUxvGQlBz+O7qWu
	8be6FemJjG0ulOoDDrKxmmJbePjB6fEAM/aQjMQQ4kac8Y4yBW+zjV1u09Qm+i1oCrVIll
	mhANV1X1FItfOStjvVDRGa/VFYDkEUc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504591;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U6lRHAp3WdYgXeASn9U2aoO2hb8Lkh289IW6gIr5d/Y=;
	b=5m7i+MNUK3+E3zTF0u6lyhUer98JiFgHc1Y+QvJNXRefFfhsvVjYFr1fuIRkwcATlxkK+N
	Lp69MkpjfIL5KfFici5FRP0FCsLsxWBIVuEXeUkNsPPtJ5hkY1QNVlm+R0/40FwmMcSH80
	lUhno/bDABCwtrG2oCBtcSbAoYAXfiM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=ekjqU9aF;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf08.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104948epoutp04201f63c2afa49c3c22d7a52aff37c9ef~yBOZUCl7s1173611736epoutp048
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:48 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104948epoutp04201f63c2afa49c3c22d7a52aff37c9ef~yBOZUCl7s1173611736epoutp048
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504588;
	bh=U6lRHAp3WdYgXeASn9U2aoO2hb8Lkh289IW6gIr5d/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ekjqU9aFzsj7amk9UlQW/erFbv+FZTfPFAF2OfsvU01bCvlGtiW0vHhmWEOFsq0Fk
	 7By0h98yfIQasBACS46YRrMfeL4/cgKtclbeu3p5ecov95FC3InkKdMrBxq6D0EV7i
	 SHKUKK46oDXB00dknLPVHzwrG4SHgonI8gkzVRx8=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261217104948epcas5p1ddd0dfaf40c2562c4ddeb2b31bfd6255~yBOY2xXdj1609016090epcas5p1L;
	Thu, 17 Dec 2026 10:49:48 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.95]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jqnbv2cpsz2SSKZ; Thu, 17 Dec
	2026 10:49:47 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100709epcas5p1f879c4c992d685b6bf3f593fcbc492a8~yApKRUdYT1947219472epcas5p1h;
	Thu, 17 Dec 2026 10:07:09 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100708epsmtip1b7a67f48d8bc63c44ee8eca33df7edb7~yApIufuLJ3009130091epsmtip1N;
	Thu, 17 Dec 2026 10:07:08 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 12/14] cxl/cram: introduce rate-limiter for cram credit
 pool
Date: Thu, 17 Dec 2026 23:23:51 +0530
Message-Id: <20261217175353.3734845-13-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100709epcas5p1f879c4c992d685b6bf3f593fcbc492a8
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100709epcas5p1f879c4c992d685b6bf3f593fcbc492a8
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100709epcas5p1f879c4c992d685b6bf3f593fcbc492a8@epcas5p1.samsung.com>
X-Stat-Signature: 6aygeh3xpg1c33cutpcxeddtg5hawia4
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C0AC2160009
X-HE-Tag: 1797504590-342515
X-HE-Meta: U2FsdGVkX1/qJpr0o16xUVjcwwwGEcYMuJjSoUAQstFnezq7nQGZLvHvkATWhHJWdFrM4IrKssU5Y5Mm5vRQRhNucb1vg38yzr22aM5VW0puOl2/ISdfZCqwUFUHN005vA+eryDPoJrLegftloCTQyk4Kn5h3Ql65K7SFEQ817WaJhuFs5uwSPseju6+19CNV1qOOjI/SOeFOnljsouyHFWCgR1xQ1r7SdIeOiUOLbtn5zqkTQpMWGTaZH6t6DTlWo4PUs9tWbw4iL6/nZr3AZVFXV8WFqwd1bF6U3sIx6NxYPIFB294OVOZjtaD2mE7fu8E2bySK/0n7UMH2qUYagZZ8jhsRtu6ykXiEGYGsBsIEEzEbua+6SHmC8TG9K7OR/Z+Nx2WGz5XlWpSJllrxh8O7ZdjGXKz5GvRMwFTozxqQujZZ/4NIPhTp8EPLJSEapgkb4pWZ6GpdJ1dJhQLG2yNxY+yZHGZkejuvv8DTQzmrNqAuyoeNvmeYRQppX8nJIBV3iAc0TT/o96JY2/oRSnE9LtlQ/Wluak+H5iwj3uqSdbtPhSCdc+IKj66EFFTlM9PlcnTYePKi5XNqetgxFtTt5ByqFpa405ysntGDFhzE1g9d4OVOcD1zV1ThGsS+9WrUUQBpX6hdfvdmIlETapl6/criH6gpFF5fy4tfXepewq+dlBmmUuvThbVBgdjTqv4AB7e87B2PIDiW+cKBZm1DQkQBV29MVFAMwnC1L6m69AmBKzx0OCntXrPqTA5kjU+IPQqMdU+z8stPA9KQa9LvdJnK0wQp0GfMUPjMgJkqy6idyRF7fXb2WZyZVYq4NpDVbQhXdeaNhbEqEWEbOTIexhqEzqYwfeVOV6zvnbmCFoFcq9hgrkg5KwuV0k+lL1LHwpbjEU4G3iTviUtBkh/wdH4pPifjpDncQsHZUGGMaEuNTr3v+IkL24+41uqjbHMe6ewDV3fJmjsuYL
 GFw1tM79
 b8e9KOvZg0z69i1zoRNwtZfr3T/guJfIuVtn6w38tAxs9zTYjyrZdQUXgtFaWJnbUj82nObCwfB6sqhAymFzB9Rqv+jzbly2AAwU71+lK5Ehp+OuPbRgnCqdiSANLh7dsRro908GR3gGpDYx3XJm4x6QgDDHseswXwT0/8FXQ5Rpzrim5dJqqvmZ1Q1/FfPNjE0bBdrGTksrT4aHhMUfD6orLzxNGo7h9OpSF8kS1qdETmZI/dsjGJw+umY+vfma4AfTi3B7LpydMotnaVT+mveKUzAIJ4+LFqtXPPR9KYpCvTyfpyz5Zyo3DVsVI8Lf2mHtV4L0oeZ9Ra43nQsC66MePcLQ1NCOseDoRgjx7O6QLxPgFHSgLJtMfx7TMHnvqcBcLUXSlD8isJZe6wtUCx5fSsYwVX6vjqYE2pbumMHd1bQw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some compressed memories might require to throttle write bandwidth
while dealing with highly compressible workloads; hence adding a
rate-limiter for the same.

Add a token bucket (pages/sec, 0=off) and spend tokens before credit
admission, so deferred pages do not consume budget.  Refill from the
sweep, capped at one second of tokens.

The sweep worker thread now runs even without a trim source because
it does the refill for rate-limiter as well.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/cram.c |  11 ++++
 drivers/cxl/cram/cram.h |   7 +++
 drivers/cxl/cram/node.c | 112 ++++++++++++++++++++++++++++++++--------
 3 files changed, 108 insertions(+), 22 deletions(-)

diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
index cff4ece2c7f9..1fcd9fe0cebe 100644
--- a/drivers/cxl/cram/cram.c
+++ b/drivers/cxl/cram/cram.c
@@ -39,6 +39,17 @@ module_param(provision, uint, 0444);
 MODULE_PARM_DESC(provision,
 		 "node provisioning: 0=write-controlled (default), 1=writeable");
 
+/*
+ * Demotion ingest cap in pages per second, 0 for unlimited.  THIN
+ * admission has no rate brake while compression holds, so a dump of
+ * compressible pages can overrun the device at full kswapd speed.
+ * Throttling defers admission but does not close the reclaim probe.
+ */
+unsigned int demotion_rate_limit;
+module_param(demotion_rate_limit, uint, 0644);
+MODULE_PARM_DESC(demotion_rate_limit,
+		 "cap demotion into the node at N pages/sec (0=off)");
+
 static enum cram_provision cram_provision_mode(void)
 {
 	if (provision > CRAM_PROV_WRITEABLE) {
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index b36a35cf04d4..cff50d34b4bf 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -36,6 +36,9 @@ enum cram_provision {
 	CRAM_PROV_WRITEABLE = 1,
 };
 
+/* Demotion-rate limit (cram.c), pages/sec, 0 for unlimited. */
+extern unsigned int demotion_rate_limit;
+
 /* Per-device CRAM driver context. */
 struct cxl_cram_ctx {
 	struct cxl_region	*cxlr;
@@ -76,6 +79,10 @@ struct cxl_cram_ctx {
 	unsigned long		wralloc_pfn_base;
 	unsigned long		wralloc_pfn_cnt;
 
+	/* demotion token bucket, refilled by the sweep (node.c) */
+	atomic_long_t		demote_tokens;
+	unsigned long		demote_refill;
+
 	/* trim sweep (node.c) */
 	struct workqueue_struct	*trim_wq;
 	struct delayed_work	sweep_work;
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 1383a1fcef82..3e28eabdb3c2 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -47,6 +47,37 @@
 
 static LIST_HEAD(cram_memory_types);
 
+static unsigned long cram_demote_rate(void)
+{
+	return min_t(u64, READ_ONCE(demotion_rate_limit), LONG_MAX);
+}
+
+/*
+ * Take up to @want pages from the rate-limit bucket.  Lockless; runs
+ * under RCU from demotion target selection.
+ */
+static unsigned long cram_demote_take(struct cxl_cram_ctx *ctx,
+				      unsigned long want)
+{
+	long rate = cram_demote_rate();
+	long tokens;
+
+	if (!rate || !want)
+		return want;
+
+	tokens = atomic_long_read(&ctx->demote_tokens);
+	for (;;) {
+		unsigned long take;
+
+		if (tokens <= 0)
+			return 0;
+		take = min_t(unsigned long, tokens, want);
+		if (atomic_long_try_cmpxchg(&ctx->demote_tokens, &tokens,
+					    tokens - (long)take))
+			return take;
+	}
+}
+
 /*
  * Admission fn for node_private.allow_placement. Book the batch from
  * the credit pool; the completion hook retires it.
@@ -56,9 +87,15 @@ static unsigned long cram_np_allow_placement(struct node_private *np,
 {
 	struct cxl_cram_ctx *ctx =
 		container_of(np, struct cxl_cram_ctx, np);
+	unsigned long admitted, granted;
 
-	return mem_credit_begin(&ctx->demotion_client, MEM_CREDIT_THIN,
-				nr_pages);
+	admitted = cram_demote_take(ctx, nr_pages);
+	granted = mem_credit_begin(&ctx->demotion_client, MEM_CREDIT_THIN,
+				   admitted);
+	if (granted < admitted && READ_ONCE(demotion_rate_limit))
+		atomic_long_add(admitted - granted, &ctx->demote_tokens);
+
+	return granted;
 }
 
 /*
@@ -512,6 +549,32 @@ static void cxl_cram_sweep_fn(struct work_struct *work)
 		}
 	}
 
+	/*
+	 * Refill for the time since the last pass, capped at one second's
+	 * worth so an idle interval cannot bank a burst.  Advance only on
+	 * whole tokens so sub-second passes keep their fraction.
+	 */
+	if (READ_ONCE(demotion_rate_limit)) {
+		long rate = cram_demote_rate();
+		unsigned long now = jiffies;
+		u64 add = (u64)rate * (now - ctx->demote_refill) / HZ;
+
+		if (add) {
+			long cur;
+
+			ctx->demote_refill = now;
+			cur = atomic_long_read(&ctx->demote_tokens);
+			while (cur < rate) {
+				long new = cur + min_t(u64, add,
+						       (u64)(rate - cur));
+
+				if (atomic_long_try_cmpxchg(&ctx->demote_tokens,
+							    &cur, new))
+					break;
+			}
+		}
+	}
+
 	if (did_work)
 		interval = CRAM_SWEEP_BUSY_INTERVAL_MS;
 
@@ -643,20 +706,27 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
 		}
 
 		mutex_init(&ctx->trim_lock);
-		ctx->trim_wq = alloc_workqueue("cram_trim%d", WQ_UNBOUND, 1,
-					       ctx->nid);
-		if (!ctx->trim_wq) {
-			rc = -ENOMEM;
-			goto err_mutex;
-		}
+	}
 
-		INIT_DELAYED_WORK(&ctx->sweep_work, cxl_cram_sweep_fn);
-		WRITE_ONCE(ctx->sweep_stopped, false);
-		atomic_long_set(&ctx->trim_ok, 0);
-		atomic_long_set(&ctx->trim_fail, 0);
-		atomic_long_set(&ctx->fence_timeout, 0);
+	/*
+	 * The sweep also refills the demotion bucket, so it runs even
+	 * without a vendor trim source.
+	 */
+	ctx->trim_wq = alloc_workqueue("cram_trim%d", WQ_UNBOUND, 1,
+				       ctx->nid);
+	if (!ctx->trim_wq) {
+		rc = -ENOMEM;
+		goto err_mutex;
 	}
 
+	INIT_DELAYED_WORK(&ctx->sweep_work, cxl_cram_sweep_fn);
+	WRITE_ONCE(ctx->sweep_stopped, false);
+	atomic_long_set(&ctx->trim_ok, 0);
+	atomic_long_set(&ctx->trim_fail, 0);
+	atomic_long_set(&ctx->fence_timeout, 0);
+	atomic_long_set(&ctx->demote_tokens, cram_demote_rate());
+	ctx->demote_refill = jiffies;
+
 	rc = add_private_memory_driver_managed(ctx->nid, ctx->range.start,
 					       range_len(&ctx->range),
 					       "System RAM (cram)",
@@ -683,10 +753,10 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
 			dev_warn(ctx->cxlds->dev,
 				 "free page reporting not registered: %d; falling back to bounded sweep trim\n",
 				 rc);
-
-		queue_delayed_work(ctx->trim_wq, &ctx->sweep_work, 0);
 	}
 
+	queue_delayed_work(ctx->trim_wq, &ctx->sweep_work, 0);
+
 	rc = mem_credit_replenish_start(&ctx->credits,
 					CRAM_REPLENISH_INTERVAL_MS);
 	if (rc)
@@ -738,14 +808,12 @@ int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
 	 * in-flight reporting cycle, and sweep_stopped makes the sweep
 	 * exit instead of re-arming.
 	 */
-	if (ctx->trim_enabled) {
-		WRITE_ONCE(ctx->sweep_stopped, true);
-		if (ctx->reporting_registered) {
-			page_reporting_unregister(&ctx->prdev);
-			ctx->reporting_registered = false;
-		}
-		cancel_delayed_work_sync(&ctx->sweep_work);
+	WRITE_ONCE(ctx->sweep_stopped, true);
+	if (ctx->reporting_registered) {
+		page_reporting_unregister(&ctx->prdev);
+		ctx->reporting_registered = false;
 	}
+	cancel_delayed_work_sync(&ctx->sweep_work);
 
 	/* Stop admission before offlining. */
 	mem_credit_replenish_stop(&ctx->credits);

