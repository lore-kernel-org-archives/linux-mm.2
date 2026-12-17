Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70031606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=CKtH6tBl
Received: by kanga.kvack.org (Postfix)
	id 3C3CD6B05B6; Thu, 17 Dec 2026 05:49:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 393EA6B05B7; Thu, 17 Dec 2026 05:49:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 282E16B05B8; Thu, 17 Dec 2026 05:49:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9FE396B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:31 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E223140293
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:30 +0000 (UTC)
X-FDA: 85553153700.30.B4D615A
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	by imf22.hostedemail.com (Postfix) with ESMTP id BD484C0007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:27 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=CKtH6tBl;
	spf=pass (imf22.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504568;
	b=Jn4iE3BYUimpw/fgAJeZD21/t0vrFm+08jqOXXfgGnIILaxR1SwRYtRRunefY6TNIds3cx
	IrAbB6WbJpZzPF1cOPhm6DWYZsNXSv4dRgUKangMeaEmTR/Goih0xJh0Lh/9mTXmmenjQc
	/DITKbq7J+pWMDh7avTHmlmGKen9jv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ca0aeLB1G2bcryup4zYr87XDx/Bcy7/LAEeuUqD0D64=;
	b=e5kbJn2YJtdnSaD1/NPYNVQx1VAJRyuK02yMIo1ZEmN7gEeJvVt1V3fp+Rvd+KfBww6lO4
	9PGDXgJV318OmtgOxVQgMEvBTC4VPA9fBM5uzqD/8bSi3+q9JzMScTc4Xde1an/D2olST3
	BzBx/CsfgJ6f1WI51XnZ+SFsJsiAlJ8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=CKtH6tBl;
	spf=pass (imf22.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104924epoutp03ff9499401e9f3bad1f529448a27c1542~yBODQASwF0559805598epoutp03q
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104924epoutp03ff9499401e9f3bad1f529448a27c1542~yBODQASwF0559805598epoutp03q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504564;
	bh=ca0aeLB1G2bcryup4zYr87XDx/Bcy7/LAEeuUqD0D64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CKtH6tBlavbpJa0CSJVvtHlhaapSDfydbGCCr2Q0cHCDhSbgKFuVIgc2jxMEG03+W
	 dhMvV1Be/1Hw56QmMlEzAFGt41icxReyEkgJ5VrB+j1ilrbS8nVPvjeNVKFnR7Eg+C
	 P9K8gq4yf7JAL8aadUVNgdia2nsvDpRlWl1bTPyU=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261217104924epcas5p2d5d84fad93b939565b0dbf11c4b20514~yBOCnKVJ-0448104481epcas5p2o;
	Thu, 17 Dec 2026 10:49:24 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.95]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jqnbR3DwLz6B9m9; Thu, 17 Dec
	2026 10:49:23 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595~yAo70BK7x0268302683epcas5p4L;
	Thu, 17 Dec 2026 10:06:54 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100652epsmtip13d52b586a26cdc835824ab1fbe3e8075~yAo5wUMH_2727027270epsmtip1Y;
	Thu, 17 Dec 2026 10:06:51 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 04/14] cxl/cram: use credits for private-node demotion
 admission
Date: Thu, 17 Dec 2026 23:23:43 +0530
Message-Id: <20261217175353.3734845-5-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595@epcas5p4.samsung.com>
X-Stat-Signature: zra1durr35gh6ic4qjtjthwogcrxbubp
X-Rspam-User:
X-Rspamd-Queue-Id: BD484C0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797504567-288152
X-HE-Meta: U2FsdGVkX187rfrUSxwHfvQ6UOdixaWfR6xkQCT6y0xH+GONNGp1Ribn6H6vvnldFZzmZVuuR+C0siHC9OeYpd8OJ8EBpYgl0RlcpesYLNCSKpNC5Rlq3uEDMhw5v1hvTcFZ5Xr0d6PNXb+Pe6ygR3eiB4aPDPWgwng3zbPPhTy8NlETJcgb8I3OMgrqA+AMKQREyGctrvGN1DsASGBjOaWHEW76ASKRMTwRepBWT1htYWo7jTvZCTy6A+UGzQID4z3Y2mkUwLAPTeJNtUHjnnb+1oGbn8OGMUcbo5+FNf6+nm6UtEr5BugIx1GVyCS0ZvQ3dKSTwqS0AydCdEmsjha2ABA0c5CjTsJOYfmAmZV5AoFV6+DQLnaF/QxxDpVOPfX8hUCHr+gaU8QeEKlawQ9cTeBsurGtV7AJftXc9726i2XU2MrMTyk8OhPUgGTwsZGShIgjxsrzQOWV/HIDFdjV1bERAV4iMTwS86s0EsQ7U1zB61BGAkqTaFAKst5cHnKKXJP5yGup6VJm6W8UxeTr9FI0t705bPzyHeIP4XA8/E1GAXHLYzMrV9MUF3vZgRG7FxJpoxCSIWYuekLp3FNy+kBmKLqyXLQ1WF5jDNgk1IJD8qFQE0Ia6EvL+ow4hPnv9Sz65DZ1Tx2ycWMqKZQSTGujxxWHODXjkiDThi6a2P3SYzCV3ScUcpImJmwF9lJrtM05w9kr9OJ6YS5I1U/FDdehd9dS6wOxXpuLAug9sT6j6qnNRyUWLAAV11mOOQVeAz7oM0gBRuGOvhtBzpVzh/V1Kzf+/3y1BSKzfqVyJYfSlv9PysRMto99gPLaxNhVCEORWZcA0PiwxzPQmvAfawoVV06Vl6bAeOsBzQaHGQY+dzwgF21fWCSrRqZeBjXgwZ6nEdoT1gEQ7V2Wv3PSwjpjWETrCSLJVi1GiaEVFc1GnclZzKyZa/CyX40llQik10gNIaXi/mV7HV1
 O49UTRRZ
 zqXJrUdEaFpgJpWiCRxtZafAXX9BF94By2B6kX0U5f8AWLVdjNlOPf+ysxzkCYgfa0/lKVAY+PDb87HVxl69BBWZrJfECMMrGrVAz9/cTm5+1M8W+ARS5i+f8vNXxhrKZPUVIoocP7000OyAVkoVJlGxqdMzQbF6VF+QFbEhfRsI0mkeoyoIpD4Fbvyuc8RA6mPHPmp1N+76kgUGZm/ZHXz1X8js1shotBuNEm5RgId0CdKbD6/lZaR7LsiRTmyG12CzFn/oMs5eTr5cks/o7VZ0Cx/t4oQGn5RpY6F/m45ftLOa6bbZIax3ZZ7b10etIkI2nJXGrSl8mT1UIXiTGr6cb5GBZ+/m1jqZ5OPUFLN/3tvQh2cxgb04jmKl5DXhiF2n2zVskSvrM40ILo5wR/7Uh0j6Za3nIcAtFVFboD4NqIpk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add allow_placement() and placement_done() callbacks to node_private so
the node owner can admit and retire a demotion batch.  Keep the generic
memory-tier target selection unchanged: demote_folio_list() dispatches
private targets to a private-node helper, which asks the owner to admit
the batch and falls back to another allowed target when admission is
refused.

The helper admits up to the requested page count, moves only whole
folios that fit within a partial grant, and leaves larger folios for a
later attempt.  It retires the whole grant through placement_done()
after migration, including pages that failed to migrate, so the owner
can reconcile unused backing against its own capacity telemetry.

Wire CRAM to this interface: allow_placement() books credits from the
demotion client and placement_done() retires the admitted batch.  This
prevents demotion from overrunning thin-provisioned backing while
letting the mm demotion path fall back to another target when CRAM
refuses.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/cram.c      |  3 ++
 drivers/cxl/cram/cram.h      |  2 +
 drivers/cxl/cram/node.c      | 30 +++++++++++
 include/linux/node_private.h | 63 +++++++++++++++++++++++
 mm/vmscan.c                  | 98 ++++++++++++++++++++++++++++++++++++
 5 files changed, 196 insertions(+)

diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
index bc1a1d8ad6d1..0ba4a145f5c2 100644
--- a/drivers/cxl/cram/cram.c
+++ b/drivers/cxl/cram/cram.c
@@ -121,6 +121,8 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 
 	mem_credit_pool_init(&ctx->credits, MEM_CREDIT_THIN, 1,
 			     &cxl_cram_credit_ops, ctx);
+	mem_credit_client_register(&ctx->credits, &ctx->demotion_client,
+				   MEM_CREDIT_UNLIMITED);
 
 	rc = cxl_cram_node_register(ctx);
 	if (rc) {
@@ -135,6 +137,7 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 	return 0;
 
 err_credit:
+	mem_credit_client_unregister(&ctx->demotion_client);
 	mem_credit_close(&ctx->credits);
 	mem_credit_pool_destroy(&ctx->credits);
 err_vendor:
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index 82cec626924d..d752c8fb3e8e 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -34,6 +34,8 @@ struct cxl_cram_ctx {
 
 	/* Credit pool to manage memory overcommitment */
 	struct mem_credit_pool	credits;
+	/* demotion client management */
+	struct mem_credit_client demotion_client;
 };
 
 /* vendor lookup */
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index b861cb2f2447..ded99997c2ff 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -31,6 +31,32 @@
 
 static LIST_HEAD(cram_memory_types);
 
+/*
+ * Admission fn for node_private.allow_placement. Book the batch from
+ * the credit pool; the completion hook retires it.
+ */
+static unsigned long cram_np_allow_placement(struct node_private *np,
+					     unsigned long nr_pages)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(np, struct cxl_cram_ctx, np);
+
+	return mem_credit_begin(&ctx->demotion_client, MEM_CREDIT_THIN,
+				nr_pages);
+}
+
+static void cram_np_placement_done(struct node_private *np,
+				   unsigned long nr_granted,
+				   unsigned long nr_succeeded)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(np, struct cxl_cram_ctx, np);
+
+	/* Need to cover the admitted batch, not just the pages that landed */
+	(void)nr_succeeded;
+	mem_credit_end(&ctx->demotion_client, MEM_CREDIT_THIN, nr_granted);
+}
+
 /**
  * cxl_cram_node_register() - hotplug the region as a private NUMA node
  * @ctx: device context
@@ -61,6 +87,8 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
 
 	ctx->np.owner = ctx;
 	ctx->np.caps = CRAM_NP_CAPS;
+	ctx->np.allow_placement = cram_np_allow_placement;
+	ctx->np.placement_done = cram_np_placement_done;
 
 	rc = add_private_memory_driver_managed(ctx->nid, ctx->range.start,
 					       range_len(&ctx->range),
@@ -111,6 +139,8 @@ int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
 	if (rc)
 		return rc;
 
+	mem_credit_client_unregister(&ctx->demotion_client);
+
 	kswapd_stop(ctx->nid);
 	clear_node_memory_type(ctx->nid, ctx->mtype);
 	module_put(THIS_MODULE);
diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 6f568bc0d46c..3b7b127fb27f 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -6,6 +6,8 @@
 #include <linux/nodemask.h>
 
 struct page;
+struct list_head;
+struct pglist_data;
 
 /*
  * Per-node service opt-ins (node_private.caps).  A private node is isolated
@@ -29,10 +31,17 @@ struct page;
  * @owner: Opaque driver identifier
  * @caps: NODE_PRIVATE_CAP_* service opt-ins for the node (zero by default;
  *	  individual capabilities are defined and consumed by later changes)
+ * @allow_placement: optional batch admission for demotion
+ * @placement_done: optional completion hook for @allow_placement
  */
 struct node_private {
 	void *owner;
 	unsigned long caps;
+	unsigned long (*allow_placement)(struct node_private *np,
+					 unsigned long nr_pages);
+	void (*placement_done)(struct node_private *np,
+			       unsigned long nr_granted,
+			       unsigned long nr_succeeded);
 };
 
 #ifdef CONFIG_NUMA
@@ -145,6 +154,54 @@ static inline bool node_allows_demotion(int nid)
 	return ret;
 }
 
+/* Finish an admitted demotion batch. */
+static inline void node_private_placement_done(int nid,
+					       unsigned long nr_granted,
+					       unsigned long nr_succeeded)
+{
+	struct node_private *np;
+
+	if (!nr_granted)
+		return;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	if (np && np->placement_done)
+		np->placement_done(np, nr_granted, nr_succeeded);
+	rcu_read_unlock();
+}
+
+/*
+ * Ask a private target's owner to admit a demotion batch.  A node
+ * that is not private, or an owner without an admission hook, admits
+ * everything; an owner without demotion capability refuses.
+ */
+static inline bool node_private_admit_demotion(int nid, unsigned long nr_pages,
+					       unsigned long *granted)
+{
+	struct node_private *np;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE)) {
+		*granted = nr_pages;
+		return true;
+	}
+
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	if (!np || !(np->caps & NODE_PRIVATE_CAP_DEMOTION))
+		return false;
+	if (!np->allow_placement) {
+		*granted = nr_pages;
+		return true;
+	}
+
+	*granted = np->allow_placement(np, nr_pages);
+	if (unlikely(*granted > nr_pages)) {
+		WARN_ON_ONCE(1);
+		*granted = nr_pages;
+	}
+
+	return *granted > 0;
+}
+
 /**
  * node_allows_numa_balancing - may NUMA balancing scan/migrate this node?
  * @nid: the node to test
@@ -228,6 +285,12 @@ static inline bool node_allows_demotion(int nid)
 	return true;
 }
 
+static inline void node_private_placement_done(int nid,
+					       unsigned long nr_granted,
+					       unsigned long nr_succeeded)
+{
+}
+
 static inline bool node_allows_numa_balancing(int nid)
 {
 	return true;
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 57b6b1766dca..a3109f82fc17 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -43,6 +43,7 @@
 #include <linux/delayacct.h>
 #include <linux/sysctl.h>
 #include <linux/memory-tiers.h>
+#include <linux/node_private.h>
 #include <linux/oom.h>
 #include <linux/folio_batch.h>
 #include <linux/prefetch.h>
@@ -996,6 +997,99 @@ static struct folio *alloc_demote_folio(struct folio *src,
 	return alloc_migration_target(src, (unsigned long)mtc);
 }
 
+/*
+ * Demote to an owner-managed private target, based on what the owner
+ * admits.  allow_placement() grants the pages one attempt may place;
+ * a refusing owner falls back to another allowed target, the same way
+ * target selection skips nodes the caller does not allow.
+ * placement_done() retires the grant even when every migration failed;
+ * the owner reconciles unconsumed backing with its own capacity telemetry.
+ */
+static unsigned int demote_folio_list_private(struct list_head *demote_folios,
+					      struct pglist_data *pgdat,
+					      int target_nid,
+					      nodemask_t *allowed_mask)
+{
+	struct migration_target_control mtc = {
+		/*
+		 * Allocate from 'node', or fail quickly and quietly.
+		 * When this happens, 'page' will likely just be discarded
+		 * instead of migrated.
+		 */
+		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
+			__GFP_NOMEMALLOC | GFP_NOWAIT,
+		.nmask = allowed_mask,
+		.reason = MR_DEMOTION,
+	};
+	unsigned int nr_succeeded = 0;
+	unsigned long nr_pages = 0, nr_granted = 0, nr_batch = 0;
+	nodemask_t tried = NODE_MASK_NONE;
+	struct folio *folio, *next;
+
+	list_for_each_entry(folio, demote_folios, lru)
+		nr_pages += folio_nr_pages(folio);
+	if (!nr_pages)
+		return 0;
+
+	rcu_read_lock();
+	for (;;) {
+		if (node_private_admit_demotion(target_nid, nr_pages,
+						&nr_granted))
+			break;
+		/* The owner refused; try another allowed target. */
+		node_set(target_nid, tried);
+		node_clear(target_nid, *allowed_mask);
+		target_nid = next_demotion_node(pgdat->node_id,
+						allowed_mask);
+		if (target_nid == NUMA_NO_NODE ||
+		    node_isset(target_nid, tried)) {
+			rcu_read_unlock();
+			return 0;
+		}
+	}
+	rcu_read_unlock();
+
+	if (WARN_ON_ONCE(nr_granted > nr_pages))
+		nr_granted = nr_pages;
+	if (!nr_granted)
+		return 0;
+
+	mtc.nid = target_nid;
+
+	/* Demotion ignores all cpuset and mempolicy settings */
+	if (nr_granted < nr_pages) {
+		LIST_HEAD(batch);
+
+		list_for_each_entry_safe(folio, next, demote_folios, lru) {
+			unsigned long pages = folio_nr_pages(folio);
+
+			if (pages > nr_granted - nr_batch)
+				continue;
+			list_move_tail(&folio->lru, &batch);
+			nr_batch += pages;
+			if (nr_batch == nr_granted)
+				break;
+		}
+
+		migrate_pages(&batch, alloc_demote_folio, NULL,
+			      (unsigned long)&mtc, MIGRATE_ASYNC, MR_DEMOTION,
+			      &nr_succeeded);
+
+		/* Failures stay on @batch; restore them before the
+		 * unattempted tail.
+		 */
+		list_splice_init(&batch, demote_folios);
+	} else {
+		migrate_pages(demote_folios, alloc_demote_folio, NULL,
+			      (unsigned long)&mtc, MIGRATE_ASYNC, MR_DEMOTION,
+			      &nr_succeeded);
+	}
+
+	node_private_placement_done(target_nid, nr_granted, nr_succeeded);
+
+	return nr_succeeded;
+}
+
 /*
  * Take folios on @demote_folios and attempt to demote them to another node.
  * Folios which are not demoted are left on @demote_folios.
@@ -1033,6 +1127,10 @@ static unsigned int demote_folio_list(struct list_head *demote_folios,
 		/* No lower-tier nodes or nodes were hot-unplugged. */
 		return 0;
 
+	if (node_is_private(target_nid))
+		return demote_folio_list_private(demote_folios, pgdat,
+						 target_nid, &allowed_mask);
+
 	mtc.nid = target_nid;
 
 	/* Demotion ignores all cpuset and mempolicy settings */

