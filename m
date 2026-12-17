Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E13BA606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=IDgQGKZX
Received: by kanga.kvack.org (Postfix)
	id 718F06B05BD; Thu, 17 Dec 2026 05:49:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6ED2A6B05BE; Thu, 17 Dec 2026 05:49:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56A866B05BF; Thu, 17 Dec 2026 05:49:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2781B6B05BD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:45 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id ACD7C80289
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:44 +0000 (UTC)
X-FDA: 85553154288.16.F7B4762
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1F1BCC0006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:41 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=IDgQGKZX;
	spf=pass (imf22.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504582;
	b=6qiidcyO4+NM4pOgztB3S9KkHHMc9ZlCJk3ENfoOMwtANZAqlc8jGAhi01f/C8b17e+WVA
	K6pZZhIepK9nxAAPOhKGxQP1841bd9jpIrJJfnpYjK9/zH/xOyCZ1ojWaA6IZo4momOniG
	ptZNEKhXoRUk1YnzRFzvgD+dXcl9a+0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i1fVPj82AvbQKcreBYiYCkEPusiBFpG+NzueHSVQrHg=;
	b=i+jkmcUYj2bfo1znrClq59JUcNqPzwJfgha0OX5onnXuQWyf0dimYTsAec6sR65Xao16fp
	85+jTwKlJr7AtQXZcaLiE/8/FWmbjSl9wV7tFmVvvJmxo9Tt5UKQxFvXBWtfHLYnk6/QM+
	tsbwHOhT49Jjr8YHfvaxPzkF1jGjNEU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=IDgQGKZX;
	spf=pass (imf22.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104939epoutp04f5273a24660e3afa227a61b3f57eb6ab~yBORKC4V81128011280epoutp041
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:39 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104939epoutp04f5273a24660e3afa227a61b3f57eb6ab~yBORKC4V81128011280epoutp041
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504579;
	bh=i1fVPj82AvbQKcreBYiYCkEPusiBFpG+NzueHSVQrHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IDgQGKZXpwueeRqDFC5P7SCtvMxDssnCnMx5ac//wP5gELycsuavAeF7NsZK1tvEG
	 brkFKtfpS1rsEDpWhzt/X3hKceYgHCgyI2FybKAbn1Qh0C8TijszuKtVD87Zmo3R9U
	 isAawNSmDCUNTRy4Rg9a3oTsDyUHv4tavcLVCcNk=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104939epcas5p31f911f663666dddbb866d0f96f70e46d~yBOQocid50963809638epcas5p3d;
	Thu, 17 Dec 2026 10:49:39 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.91]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jqnbk3wDjz3hhT3; Thu, 17 Dec
	2026 10:49:38 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261217100703epcas5p4e3cfa9edf835b906344403895d656574~yApEyfYOI2363323633epcas5p40;
	Thu, 17 Dec 2026 10:07:03 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100702epsmtip1b5b3c2d2f019cac2eee5f093e312e083~yApDPnFRs3009130091epsmtip1I;
	Thu, 17 Dec 2026 10:07:02 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 09/14] cxl/cram: enable credit controlled wralloc
 placements in cram
Date: Thu, 17 Dec 2026 23:23:48 +0530
Message-Id: <20261217175353.3734845-10-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100703epcas5p4e3cfa9edf835b906344403895d656574
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100703epcas5p4e3cfa9edf835b906344403895d656574
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100703epcas5p4e3cfa9edf835b906344403895d656574@epcas5p4.samsung.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1F1BCC0006
X-Rspam-User:
X-Stat-Signature: may39qo1w7n7qespo61nc9qayyba8tdj
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797504581-163883
X-HE-Meta: U2FsdGVkX1+1aX2rWnjeCLIOzUFyjB3A0kjRD3oQsf0tvIYEPYSETHpGEeaIEKas6sHI3Y8sAzW2bmCV46u+ljDJyx03kkva5EqzgS7qupgcN6stduoYu7Wd063sJEpMUF73KJcYYpCYfHC5XgVsZIEHa2tq9Tcr1uoModWV5IsCxb1Za8J6QlvJr4ZTT/gbz1t0RNczzU/gYJnAKqyCVGmX6dRqzcLmJYIsej6Ki3uR77UxVULBiQrenDkAhxwnONtLYi5pePIWK7w6upduL7aCmaYGyzqADt3WKrLVSnY8sV8DrKJMy2vHMGmaCZtD8nFZoi9k54ecHvD0dvY2R9hmnk3dfRM2k7HHUpIVnaeKUGmNgX2216u79uTtpU5cGVPoEnmQHYyHqXrNzZkaqeKvUCVdaEKsYHUuKBHH8G7mhooV3ITb3TmtwR+H9vViByM0RQ5Ih//xgtSENbqR9c1FSEXFHuRBHC4EfcBk9LVLU30T73mGV/4PIrXjifBNkQQCYOV4RZHWDllkoGSCxHAS/S/TEYU6R8VG8Tj3fyomX/94iudmMvgVqBKOPIooBGpONxw3kGRqq0d0h7H7ta6YUEylgT7++C3X6med47WW8Hn1jO5MkHkDmFeReMmcdAaHcBWBb6q6RnvkMbdm+L7P/n5dgaNQZAviyp129tnjZqAkzXZdus9dZ+jPne07XdJYac8hVUMWlJ59WM9RXWuhZNChjFRprkRw5td6sdI2COu+eXFmYY7rn6ZOkccNckKv4lRALpyISSpkT1ZPoPxvxa6LMCmZJZSntMumFnHbU5gIUWpLAVwaEzFHdpLuQgTLpxeva6AuG5ukyRCyF6b7/8mGmClz7MVCL5fagRCAEyP83haQZW5CQCTtFAzrGchgFobyv8xPBdTqX0lTDorbtjw5J8/mQPBaZvV8FcNYWnvSmYlrxk9GaZMouIHF9mrRfRS0C2wFQkaBgcX
 7fwhSZ2E
 nEbytTj09WY1nWe+Gu8PTuYhtSmWV8ak0bMcBVgAwxPlqWT2LUiXUyVTnjKU/zIZCBtPEfsrdadlOzoaSonjtT557iHVGEkWr4dGfVXBJiWKZXvMU5Ql68TDw1Y+m2bFyB6D4qiM+mPoMljh4p0i39nH+onGhm6F3deen3d/6+E5MYZ/sUH1r+PX5KWr0J6crIyMAfieRH5ZAZ50TvVOdHzPw+miJkTblayJaGMHhuIrCR3QsZhD0nvsBALyfcWN9VbactxsiBADREsxfM9IufGXaxPIKpvOG5yxHv/vaIKkWWeYE6UmIakfDSg5dq2A7MBT/LTihNPYr91BeWTr3Z8MY/aBplc6Gxo8zdegvp/5wFn/jxqT8CLhRXEzjkMYUyXElFQm8/PCF90ptvmSDmKhfadONrulQijV3GwHFSv6nMFr6Wd8laTMv02BOUXUQ+tpjS8h38FX3HilV5QkpYONEgN9zCXbQKFSy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable wralloc placements in the CXL compressed RAM module (CRAM). Reserve
worst-case backing for CPU-writable placements and hold the credits
until trim returns the backing; abort reservations on error scenarios.

Add a node provisioning policy with two modes.  The default write
controlled mode admits only ops like write-fenced demotion writes and
steers CPU-writable placements to DRAM. Writeable mode admits both
controlled and CPU-writable placements and tracks per-pfn provision so
that trim releases only wralloc pages (write-controlled pages has already
been handled at the end of write op).

The page cost of wralloc is at the configured compression ratio and
called as THICK cost, while the write-controlled one is called
THIN cost (=1).

Signed-off-by: Arun George <arun.george@samsung.com>
Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
---
 drivers/cxl/cram/cram.c |  62 +++++++++++-
 drivers/cxl/cram/cram.h |  29 +++++-
 drivers/cxl/cram/node.c | 212 +++++++++++++++++++++++++++++++++++++++-
 3 files changed, 298 insertions(+), 5 deletions(-)

diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
index 0ba4a145f5c2..cff4ece2c7f9 100644
--- a/drivers/cxl/cram/cram.c
+++ b/drivers/cxl/cram/cram.c
@@ -27,6 +27,48 @@
 
 static struct auxiliary_driver cxl_cram_driver;
 
+/*
+ * Node provisioning policy, selected at bind and handed to
+ * cxl_cram_node_register().  Default write-controlled: only controlled
+ * (demotion) writes land on the node; CPU-writable placements are steered
+ * to DRAM.  Set provision = 1 for writeable regions, which allow both
+ * controlled and CPU-writable placements.
+ */
+static unsigned int provision = CRAM_PROV_WRITE_CONTROLLED;
+module_param(provision, uint, 0444);
+MODULE_PARM_DESC(provision,
+		 "node provisioning: 0=write-controlled (default), 1=writeable");
+
+static enum cram_provision cram_provision_mode(void)
+{
+	if (provision > CRAM_PROV_WRITEABLE) {
+		pr_warn_once("cxl_cram: invalid provision=%u, using write-controlled\n",
+			     provision);
+		return CRAM_PROV_WRITE_CONTROLLED;
+	}
+	return (enum cram_provision)provision;
+}
+
+/*
+ * WRITEABLE credit rate: THIN charges one credit per page, THICK charges
+ * the device's compression ratio.  THICK is the conservative default.
+ */
+static unsigned int wralloc_rate = MEM_CREDIT_THICK;
+module_param(wralloc_rate, uint, 0444);
+MODULE_PARM_DESC(wralloc_rate,
+		 "wralloc credit rate: 1=thin, 2=thick (default)");
+
+static enum mem_credit_consumption_rate cram_wralloc_rate(void)
+{
+	if (wralloc_rate != MEM_CREDIT_THIN &&
+	    wralloc_rate != MEM_CREDIT_THICK) {
+		pr_warn_once("cxl_cram: invalid wralloc_rate=%u, using thick\n",
+			     wralloc_rate);
+		return MEM_CREDIT_THICK;
+	}
+	return (enum mem_credit_consumption_rate)wralloc_rate;
+}
+
 void cxl_cram_attach_pending(void)
 {
 	int rc = driver_attach(&cxl_cram_driver.driver);
@@ -50,6 +92,16 @@ static const struct mem_credit_ops cxl_cram_credit_ops = {
 	.query_free_credits = cxl_cram_query_capacity,
 };
 
+/* THICK reservation cost per page: the configured compression ratio. */
+static unsigned long cram_thick_cost(struct cxl_cram_ctx *ctx)
+{
+	u64 ratio = 0;
+
+	if (ctx->vops->query_zratio_configured)
+		ratio = ctx->vops->query_zratio_configured(ctx->vendor_data);
+	return max_t(u64, ratio, 1);
+}
+
 static int cxl_cram_probe(struct auxiliary_device *auxdev,
 			  const struct auxiliary_device_id *id)
 {
@@ -119,12 +171,15 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 		goto err_vendor;
 	}
 
-	mem_credit_pool_init(&ctx->credits, MEM_CREDIT_THIN, 1,
-			     &cxl_cram_credit_ops, ctx);
+	ctx->wralloc_rate = cram_wralloc_rate();
+	mem_credit_pool_init(&ctx->credits, MEM_CREDIT_THIN,
+			     cram_thick_cost(ctx), &cxl_cram_credit_ops, ctx);
 	mem_credit_client_register(&ctx->credits, &ctx->demotion_client,
 				   MEM_CREDIT_UNLIMITED);
+	mem_credit_client_register(&ctx->credits, &ctx->wralloc_client,
+				   MEM_CREDIT_UNLIMITED);
 
-	rc = cxl_cram_node_register(ctx);
+	rc = cxl_cram_node_register(ctx, cram_provision_mode());
 	if (rc) {
 		dev_err(&auxdev->dev, "node registration failed: %d\n", rc);
 		goto err_credit;
@@ -137,6 +192,7 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 	return 0;
 
 err_credit:
+	mem_credit_client_unregister(&ctx->wralloc_client);
 	mem_credit_client_unregister(&ctx->demotion_client);
 	mem_credit_close(&ctx->credits);
 	mem_credit_pool_destroy(&ctx->credits);
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index 141b76eed89e..b36a35cf04d4 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -22,6 +22,20 @@ struct cxl_cram_vendor_ops;
 struct cram_trim_range;
 struct memory_dev_type;
 
+/*
+ * Region write policy, chosen at node registration.
+ *
+ *   WRITE_CONTROLLED controlled writes only; CPU-writable placements
+ *                    are refused and trims release no wralloc credits.
+ *   WRITEABLE        controlled and CPU-writable placements both land;
+ *                    a per-pfn bitmap attributes trimmed wralloc pages,
+ *                    and the wralloc credit rate is selectable.
+ */
+enum cram_provision {
+	CRAM_PROV_WRITE_CONTROLLED = 0,
+	CRAM_PROV_WRITEABLE = 1,
+};
+
 /* Per-device CRAM driver context. */
 struct cxl_cram_ctx {
 	struct cxl_region	*cxlr;
@@ -49,6 +63,18 @@ struct cxl_cram_ctx {
 	struct mem_credit_pool	credits;
 	/* demotion client management */
 	struct mem_credit_client demotion_client;
+	/* CPU-writable placements hold wralloc credits until trim */
+	struct mem_credit_client wralloc_client;
+	enum cram_provision	provision;
+	enum mem_credit_consumption_rate wralloc_rate;
+
+	/*
+	 * WRITEABLE only: per-pfn marks for pages that landed through the
+	 * wralloc reservation, so trims release only those credits.
+	 */
+	unsigned long		*wralloc_bm;
+	unsigned long		wralloc_pfn_base;
+	unsigned long		wralloc_pfn_cnt;
 
 	/* trim sweep (node.c) */
 	struct workqueue_struct	*trim_wq;
@@ -77,7 +103,8 @@ const struct cxl_cram_vendor_ops *cxl_cram_vendor_lookup(u16 vendor_id,
 /* Helper to make sure that cram is attached after vendor registration */
 void cxl_cram_attach_pending(void);
 
-int cxl_cram_node_register(struct cxl_cram_ctx *ctx);
+int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
+			   enum cram_provision provision);
 int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx);
 void cxl_cram_memory_types_release(void);
 
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 26b60ffa30e2..e1bcbd01b430 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -8,6 +8,7 @@
 #include <linux/module.h>
 #include <linux/list.h>
 #include <linux/slab.h>
+#include <linux/bitmap.h>
 #include <linux/delay.h>
 #include <linux/jiffies.h>
 #include <linux/mutex.h>
@@ -72,6 +73,156 @@ static void cram_np_placement_done(struct node_private *np,
 	mem_credit_end(&ctx->demotion_client, MEM_CREDIT_THIN, nr_granted);
 }
 
+static unsigned long cram_wralloc_page_cost(struct cxl_cram_ctx *ctx)
+{
+	if (ctx->wralloc_rate == MEM_CREDIT_THIN)
+		return 1;
+	return max_t(unsigned long, READ_ONCE(ctx->credits.st.thick_cost), 1);
+}
+
+/*
+ * Reserve the worst case for a CPU-writable placement.  All-or-nothing
+ * so the caller can steer a refusal to DRAM; the grant stays in held
+ * until a trim returns the backing.
+ */
+static unsigned long cram_np_wralloc_reserve(struct node_private *np,
+					     unsigned int order)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(np, struct cxl_cram_ctx, np);
+	unsigned long nr_pages = 1UL << order;
+	unsigned long per = cram_wralloc_page_cost(ctx);
+	unsigned long charge;
+	long spendable;
+	long granted;
+
+	/* Write-controlled regions admit only controlled (demotion) writes. */
+	if (ctx->provision == CRAM_PROV_WRITE_CONTROLLED)
+		return 0;
+
+	if (nr_pages > ULONG_MAX / per)
+		return 0;
+	charge = nr_pages * per;
+	if (charge > LONG_MAX)
+		return 0;
+
+	spendable = atomic_long_read(&ctx->credits.st.credits) -
+		    (long)READ_ONCE(ctx->credits.st.floor);
+	if (spendable < (long)charge)
+		return 0;
+
+	granted = mem_credit_begin(&ctx->wralloc_client, ctx->wralloc_rate,
+				   nr_pages);
+	if (granted != (long)nr_pages) {
+		if (granted > 0)
+			mem_credit_end(&ctx->wralloc_client, ctx->wralloc_rate,
+				       granted);
+		return 0;
+	}
+
+	return granted;
+}
+
+/*
+ * WRITEABLE only: mark the pages a wralloc reservation landed on.  Runs
+ * in the allocation path under RCU; bitmap_set() is non-sleeping.
+ */
+static void cram_np_wralloc_commit(struct node_private *np, unsigned int order,
+				   struct page *page)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(np, struct cxl_cram_ctx, np);
+	unsigned long pfn = page_to_pfn(page);
+	unsigned long cnt = 1UL << order;
+
+	if (!ctx->wralloc_bm)
+		return;
+	if (pfn < ctx->wralloc_pfn_base ||
+	    pfn + cnt > ctx->wralloc_pfn_base + ctx->wralloc_pfn_cnt) {
+		WARN_ONCE(1,
+			  "cxl_cram: node %d wralloc pfn %#lx+%lu outside map\n",
+			  ctx->nid, pfn, cnt);
+		return;
+	}
+	bitmap_set(ctx->wralloc_bm, pfn - ctx->wralloc_pfn_base, cnt);
+}
+
+/*
+ * A granted reservation never landed: return the booking instead of
+ * pinning it until some unrelated trim.
+ */
+static void cram_np_wralloc_abort(struct node_private *np, unsigned int order)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(np, struct cxl_cram_ctx, np);
+
+	mem_credit_end(&ctx->wralloc_client, ctx->wralloc_rate, 1UL << order);
+}
+
+/*
+ * Retire held wralloc reservations for trimmed pages at the selected
+ * wralloc rate, capped at what the client still holds so a mixed
+ * wralloc/demotion trim cannot over-retire and trip mem_credit_end().
+ */
+static void cram_wralloc_release_pages(struct cxl_cram_ctx *ctx,
+				       unsigned long nr_reserved_pages)
+{
+	unsigned long per = cram_wralloc_page_cost(ctx);
+	unsigned long release;
+	long held;
+
+	if (!nr_reserved_pages)
+		return;
+	held = atomic_long_read(&ctx->wralloc_client.st.held);
+	if (held <= 0)
+		return;
+	release = min_t(unsigned long, nr_reserved_pages,
+			(unsigned long)held / per);
+	if (release)
+		mem_credit_end(&ctx->wralloc_client, ctx->wralloc_rate,
+			       release);
+}
+
+/*
+ * Release wralloc credits for trimmed pages.  WRITE_CONTROLLED trims no
+ * wralloc pages; WRITEABLE uses the per-pfn bitmap to release only pages
+ * that came through a wralloc reservation.  cram_wralloc_release_pages()
+ * caps the release at held.
+ */
+static void cram_wralloc_release_blocks(struct cxl_cram_ctx *ctx,
+					const struct node_free_block *blocks,
+					unsigned int n)
+{
+	unsigned long pages = 0;
+	unsigned int i;
+
+	if (ctx->provision == CRAM_PROV_WRITE_CONTROLLED)
+		return;
+
+	for (i = 0; i < n; i++) {
+		unsigned long cnt = 1UL << blocks[i].order;
+
+		if (ctx->wralloc_bm) {
+			unsigned long pfn = page_to_pfn(blocks[i].page);
+			unsigned long idx;
+
+			if (pfn < ctx->wralloc_pfn_base ||
+			    pfn + cnt >
+			    ctx->wralloc_pfn_base + ctx->wralloc_pfn_cnt)
+				continue;
+			idx = pfn - ctx->wralloc_pfn_base;
+			while (cnt--) {
+				if (test_and_clear_bit(idx, ctx->wralloc_bm))
+					pages++;
+				idx++;
+			}
+		}
+	}
+
+	if (pages)
+		cram_wralloc_release_pages(ctx, pages);
+}
+
 /*
  * Trim plumbing.  A page sitting in a buddy free list still owns device
  * backing, so freed pages must be reported to the device before that
@@ -232,6 +383,7 @@ static int cram_report_pages(struct page_reporting_dev_info *prdev,
 		return rc;
 	}
 	atomic_long_add(collected, &ctx->trim_ok);
+	cram_wralloc_release_blocks(ctx, blocks, n);
 	mem_credit_replenish(&ctx->credits);
 	return 0;
 }
@@ -290,6 +442,8 @@ static void cxl_cram_sweep_fn(struct work_struct *work)
 			dev_info(ctx->cxlds->dev,
 				 "node %d trim quarantine lifted (rd %u == wr %u)\n",
 				 ctx->nid, rd, wr);
+			cram_wralloc_release_blocks(ctx, ctx->sweep_blocks,
+						    ctx->held_blocks);
 			cxl_cram_release_held(ctx);
 			mem_credit_replenish(&ctx->credits);
 			did_work = true;
@@ -334,6 +488,8 @@ static void cxl_cram_sweep_fn(struct work_struct *work)
 				} else {
 					atomic_long_add(collected,
 							&ctx->trim_ok);
+					cram_wralloc_release_blocks(ctx,
+								    ctx->sweep_blocks, n);
 					mem_credit_replenish(&ctx->credits);
 					did_work = true;
 				}
@@ -381,13 +537,15 @@ static bool cxl_cram_drain_demotion(struct cxl_cram_ctx *ctx)
 /**
  * cxl_cram_node_register() - hotplug the region as a private NUMA node
  * @ctx: device context
+ * @provision: WRITE_CONTROLLED/WRITEABLE placement policy
  *
  * Binds the node to a CRAM memory type, registers the node owner and
  * hotplugs the region online-movable.
  *
  * Return: 0 on success, -errno otherwise.
  */
-int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
+int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
+			   enum cram_provision provision)
 {
 	struct memory_dev_type *mtype;
 	int adist, rc;
@@ -396,6 +554,8 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
 	if (!try_module_get(THIS_MODULE))
 		return -ENODEV;
 
+	ctx->provision = provision;
+
 	adist = CRAM_DEFAULT_ADISTANCE;
 	mt_calc_adistance(ctx->nid, &adist);
 	mtype = mt_find_alloc_memory_type(adist, &cram_memory_types);
@@ -406,10 +566,39 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
 	init_node_memory_type(ctx->nid, mtype);
 	ctx->mtype = mtype;
 
+	/*
+	 * WRITEABLE needs per-pfn provenance to tell wralloc pages from
+	 * demotion pages at trim time.  Allocate before hotplug.
+	 */
+	if (provision == CRAM_PROV_WRITEABLE) {
+		ctx->wralloc_pfn_base = PHYS_PFN(ctx->range.start);
+		ctx->wralloc_pfn_cnt = range_len(&ctx->range) >> PAGE_SHIFT;
+		ctx->wralloc_bm = bitmap_zalloc(ctx->wralloc_pfn_cnt,
+						GFP_KERNEL | __GFP_NOWARN);
+		if (!ctx->wralloc_bm) {
+			rc = -ENOMEM;
+			goto err_memtype;
+		}
+	}
+
+	/*
+	 * The node service set.  WRITEABLE regions allow both controlled
+	 * and CPU-writable placements; WRITE_CONTROLLED regions refuse
+	 * CPU-writable placements outright.
+	 */
 	ctx->np.owner = ctx;
 	ctx->np.caps = CRAM_NP_CAPS;
 	ctx->np.allow_placement = cram_np_allow_placement;
 	ctx->np.placement_done = cram_np_placement_done;
+	ctx->np.wralloc_reserve = cram_np_wralloc_reserve;
+	switch (provision) {
+	case CRAM_PROV_WRITEABLE:
+		ctx->np.wralloc_commit = cram_np_wralloc_commit;
+		ctx->np.wralloc_abort = cram_np_wralloc_abort;
+		break;
+	case CRAM_PROV_WRITE_CONTROLLED:
+		break;
+	}
 
 	/*
 	 * Trim resources are allocated before the node is hotplugged so a
@@ -502,6 +691,9 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
 	ctx->sweep_blocks = NULL;
 	kfree(ctx->sweep_ranges);
 	ctx->sweep_ranges = NULL;
+err_memtype:
+	bitmap_free(ctx->wralloc_bm);
+	ctx->wralloc_bm = NULL;
 	clear_node_memory_type(ctx->nid, mtype);
 err_module:
 	module_put(THIS_MODULE);
@@ -519,6 +711,7 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
  */
 int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
 {
+	long held;
 	int rc;
 
 	/*
@@ -563,6 +756,21 @@ int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
 	 */
 	if (!cxl_cram_drain_demotion(ctx))
 		return -EBUSY;
+
+	/*
+	 * The node is offline, so no wralloc grant can still be in flight.
+	 * Retire whatever held entries remain before detaching the client;
+	 * they only kept the gate closed for allocations that can no longer
+	 * target this node.
+	 */
+	held = atomic_long_read(&ctx->wralloc_client.st.held);
+	if (held > 0) {
+		unsigned long per = cram_wralloc_page_cost(ctx);
+
+		mem_credit_end(&ctx->wralloc_client, ctx->wralloc_rate,
+			       (unsigned long)held / per);
+	}
+	mem_credit_client_unregister(&ctx->wralloc_client);
 	mem_credit_client_unregister(&ctx->demotion_client);
 
 	if (ctx->trim_wq) {
@@ -575,6 +783,8 @@ int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
 	ctx->sweep_blocks = NULL;
 	kfree(ctx->sweep_ranges);
 	ctx->sweep_ranges = NULL;
+	bitmap_free(ctx->wralloc_bm);
+	ctx->wralloc_bm = NULL;
 
 	kswapd_stop(ctx->nid);
 	clear_node_memory_type(ctx->nid, ctx->mtype);

