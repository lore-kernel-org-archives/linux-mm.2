Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A840606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=bZTH4UMf
Received: by kanga.kvack.org (Postfix)
	id CC3B96B05B3; Thu, 17 Dec 2026 05:49:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6CCE6B05B4; Thu, 17 Dec 2026 05:49:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5C246B05B5; Thu, 17 Dec 2026 05:49:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id ED32B6B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:25 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D056C12027F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:23 +0000 (UTC)
X-FDA: 85553153406.16.5059D4C
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	by imf27.hostedemail.com (Postfix) with ESMTP id D0DE44000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:20 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=bZTH4UMf;
	spf=pass (imf27.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504561;
	b=h12NyzWVd0iY4mCOdE8vj0cpSu+LGfO1TDHtxWsS+d9P8rhHyeXmhI9a7s7sYoVEngbieL
	s59HY47R8Tt4YPaZYSxKsdLNNLzNsuRU/v4gredwFYVwSpVvuIW75jOGbyUdYix+LpPTIP
	3ydNSBO4kaad580GUAnPGJ1anpx0rCE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504561;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wLK7h2cZie2En6sWZvXuFSAADf7MQtop6jCLzT3TgZI=;
	b=PK9ySJRd5fuqpHPTdypzLOfQfl+G7oPir81muIctGbDRCz/lgGw1n8EZP7VA7HnAz2Ep5S
	3C1KD2uRF8BGam77IvVtGSnImNStsCYbrd/7IliKpUoMAPh74r3jYEl5qWDz1bfDTRvJ5J
	nDMxmgXdIq3DAzyShnpR7vPCf6jLGtQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=bZTH4UMf;
	spf=pass (imf27.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104918epoutp04191726a875c17855e33ef50f931e2cac~yBN9UAG9j1003110031epoutp04T
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104918epoutp04191726a875c17855e33ef50f931e2cac~yBN9UAG9j1003110031epoutp04T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504558;
	bh=wLK7h2cZie2En6sWZvXuFSAADf7MQtop6jCLzT3TgZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bZTH4UMfP+MLgqerKsEjmwMJp0F52LmJNIuYSE9ALrN7Xevyu+l7afGJqAEUY4lRA
	 yvYCQ5kGTSp4cgQa8Sez8zASt442sWqe23wx1FVsDvRO0e3ZflrbvQXZmjv6C+EFqP
	 E3YHrxeKCsgM3jiUEHJ2lz8+m75PU80RBmVXLmso=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104918epcas5p38d8cecd9c86ffa6cb2edef906582d3bc~yBN84zBPj1805618056epcas5p3w;
	Thu, 17 Dec 2026 10:49:18 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.89]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jqnbK0y4Fz2SSKZ; Thu, 17 Dec
	2026 10:49:17 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261217100648epcas5p3c69ae19ecd0ffae9a29b09732b8e727c~yAo2vfKvu1057510575epcas5p3D;
	Thu, 17 Dec 2026 10:06:48 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100646epsmtip10ddca86073f917190d493da1c1534fc5~yAo09T2272727027270epsmtip1W;
	Thu, 17 Dec 2026 10:06:46 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 02/14] cxl/cram: hotplug the region as a private NUMA
 node
Date: Thu, 17 Dec 2026 23:23:41 +0530
Message-Id: <20261217175353.3734845-3-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100648epcas5p3c69ae19ecd0ffae9a29b09732b8e727c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100648epcas5p3c69ae19ecd0ffae9a29b09732b8e727c
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100648epcas5p3c69ae19ecd0ffae9a29b09732b8e727c@epcas5p3.samsung.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D0DE44000C
X-Rspam-User:
X-Stat-Signature: 3h477atgewk8xhhxcncum9b814ytoaud
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797504560-758165
X-HE-Meta: U2FsdGVkX1+snDM9euwLJqJVAGquIs4sAqLwzEEs2U9Nb4/E/50sKlqYX/T+MDxPdi9SY8j1T7+6kT5A2skN7aCyWI5SjivzG+U6vvXZUyQiG65rxpZp40nNqyDIGbB9dimJgtUoF/L0vIo6lRRtXjEDIXiPpROK3c6bKhtugNxuG0AMe5XmQW9ZTGPy2KYrSosBFxG/BmymyqW/kpCbqhWp+DfnqzlO/hygpJ9MvuV7Hnn/6pSySN6/4U2reHVFZbrBU52ecSj9uTQvXafI4Ln0lN+yN9zAlkf+8kOimdxOljAkcKNFMNhzc7Nm+mHgKIOqFiFAq5BoKPQ9odepTeXDbNZb3DUuoWCmwSQYA2U67yXFkXhYdCw2DIi5KdAmmHIYMm/RxFX6jL0UZG/GgXYf0rGUmK09QC5yHgMtIqZRgufKjksB61xH9WVq64taG1B92t0dzXEsmqg9ycttGUfDYSmkPCX/G6D65IDr0D8nUuaDVD3H1NQTghyyyoWj1j0OspJ05ppu+0nW9ZY7IEiEqaZZTjg2yK7hYNg8m/Wn2Ih2BSAR2OVNqO1fLNB4ebZKPMOdASjMLS7LTA8XiWIzhUoz7vw8B0vZzRZEEZ9FYR/BF7m/KekHGjWsUaTogbOe6POwLSdSprEx676QZ+/0vomasm9X4YM3QR5J5RVTOsTcYbX1ByCdzqMf3YEfgnEmMutjshukXTBPF+0soA0lEdUc3ISOtPqw0kZuIi1cF7BFwtoUAU341nJW8aIysClORcD9LZiH5HfWj0kUzR3P4ymioITv17ImWfEPreOuKTZrxBVWpAQgMVDDg/FGTaheZ74doaIOspRuiH11yOzCKuTgVl4hlsuKUDYxwkFDOecgnbx81Un6QY4Xr8rAOVqyiAcV0egCrSAL+rXSYgU/Q1kUjfPn2zh8nrVtBahGUolj0wo6aDyQ8/3LHgOpFKuarvU97NUqLxm2kRt
 RQv82bRH
 W4S4d2r8kTXfkemCiV/uC5jUwY4E14Tv6FkCGIijLhThLiHf/9V/Qr1D8ijDmQNtuOOENuKPiXDB8ZJH1Q8edI/EYAOGseuza1haxiQETrSFEz4Qj4MLC1v0rAOg0y1sK2Mb8tjvW6NjkLVL2ejIqTMH3kjvqwjKJXPcDYkFkGrq5VkssqN/u9Y3FyYW387vx/K+5TSWTdS0lI4gkYbhJ4Q0DusY5eEZyVzKpGw5FWOqzN0AL+I31cTPyejtitMTlspji9s1yQ0519m9laSYDadgvb3UflsONa+TqxuoZCYnz1OJOEsWIitFyShTi5HV9Q//5wei2GNypryL1y/dck3Zyj+9Lc26nmCHgWUqe9J+eaTWvp32zkyyloYl+2lB4ccn8C0qQvfD/55VAMt9tkaV6ndKuiZMMQmScAkF7bvZPqKE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CXL Compressed RAM (CRAM) leverages privagte node infra for MM
interfacing. The isolation at MM buddy allocator is provided by private
node layer. And all the MM callbacks to CRAM should route through private
nodes.

This commit register the region as an N_MEMORY_PRIVATE node, online it
MOVABLE. The capabilities HOTUNPLUG, RECLAIM and DEMOTION are enabled
for now. Rest will be enabled as needed.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/Kconfig  |   2 +
 drivers/cxl/cram/Makefile |   2 +-
 drivers/cxl/cram/cram.c   |  18 ++++++
 drivers/cxl/cram/cram.h   |  10 ++++
 drivers/cxl/cram/node.c   | 112 ++++++++++++++++++++++++++++++++++++++
 5 files changed, 143 insertions(+), 1 deletion(-)
 create mode 100644 drivers/cxl/cram/node.c

diff --git a/drivers/cxl/cram/Kconfig b/drivers/cxl/cram/Kconfig
index b69de1acf2a2..f91c03cd94fd 100644
--- a/drivers/cxl/cram/Kconfig
+++ b/drivers/cxl/cram/Kconfig
@@ -3,6 +3,8 @@ config CXL_CRAM
 	bool "CXL: CRAM compressed memory core driver"
 	depends on CXL_REGION
 	depends on CXL_MEM
+	depends on MEMORY_HOTPLUG
+	depends on NUMA
 	select AUXILIARY_BUS
 	help
 	  Core driver for CXL Type-3 compressed-memory (CRAM) devices.
diff --git a/drivers/cxl/cram/Makefile b/drivers/cxl/cram/Makefile
index 2efe1d7f8048..c82f81ba5513 100644
--- a/drivers/cxl/cram/Makefile
+++ b/drivers/cxl/cram/Makefile
@@ -2,4 +2,4 @@
 ccflags-y += -I$(srctree)/drivers/cxl
 
 obj-$(CONFIG_CXL_CRAM) += cxl_cram.o
-cxl_cram-y := cram.o vendor.o
+cxl_cram-y := cram.o node.o vendor.o
diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
index cbe728d2fd40..928c5a1b64a0 100644
--- a/drivers/cxl/cram/cram.c
+++ b/drivers/cxl/cram/cram.c
@@ -95,12 +95,21 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 		goto err_free;
 	}
 
+	rc = cxl_cram_node_register(ctx);
+	if (rc) {
+		dev_err(&auxdev->dev, "node registration failed: %d\n", rc);
+		goto err_vendor;
+	}
+
 	dev_set_drvdata(&auxdev->dev, ctx);
 	dev_info(&auxdev->dev,
 		 "CRAM core bound: vendor %s, nid=%d, range=%pra\n",
 		 vops->name, nid, &ctx->range);
 	return 0;
 
+err_vendor:
+	if (vops->remove)
+		vops->remove(ctx->vendor_data);
 err_free:
 	kfree(ctx);
 err_module:
@@ -115,6 +124,14 @@ static void cxl_cram_remove(struct auxiliary_device *auxdev)
 	if (!ctx)
 		return;
 
+	/* Node removal. A busy node makes offline fail with -EBUSY. */
+	if (cxl_cram_node_unregister(ctx)) {
+		dev_warn(&auxdev->dev,
+			 "node %d removal failed\n",
+			 ctx->nid);
+		return;
+	}
+
 	if (ctx->vops->remove)
 		ctx->vops->remove(ctx->vendor_data);
 	module_put(ctx->vops->owner);
@@ -144,6 +161,7 @@ static int __init cxl_cram_init(void)
 static void __exit cxl_cram_exit(void)
 {
 	auxiliary_driver_unregister(&cxl_cram_driver);
+	cxl_cram_memory_types_release();
 }
 module_init(cxl_cram_init);
 module_exit(cxl_cram_exit);
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index 134e7054a452..61873dc446dc 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -8,11 +8,13 @@
 
 #include <linux/types.h>
 #include <linux/range.h>
+#include <linux/node_private.h>
 #include <cxl/cxl.h>
 #include "cxl.h"
 #include "cxlmem.h"
 
 struct cxl_cram_vendor_ops;
+struct memory_dev_type;
 
 /* Per-device CRAM driver context. */
 struct cxl_cram_ctx {
@@ -24,6 +26,10 @@ struct cxl_cram_ctx {
 
 	int			nid;
 	struct range		range;
+
+	/* node lifecycle */
+	struct node_private	np;
+	struct memory_dev_type	*mtype;
 };
 
 /* vendor lookup */
@@ -32,4 +38,8 @@ const struct cxl_cram_vendor_ops *cxl_cram_vendor_lookup(u16 vendor_id,
 /* Helper to make sure that cram is attached after vendor registration */
 void cxl_cram_attach_pending(void);
 
+int cxl_cram_node_register(struct cxl_cram_ctx *ctx);
+int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx);
+void cxl_cram_memory_types_release(void);
+
 #endif /* _CXL_CRAM_INTERNAL_H */
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
new file mode 100644
index 000000000000..1116ee1c2eed
--- /dev/null
+++ b/drivers/cxl/cram/node.c
@@ -0,0 +1,112 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * node.c - private NUMA node lifecycle for the CRAM core driver
+ *
+ * A CRAM region is hotplugged as an N_MEMORY_PRIVATE node owned by this.
+ */
+
+#include <linux/module.h>
+#include <linux/list.h>
+#include <linux/node_private.h>
+#include <linux/memory_hotplug.h>
+#include <linux/memory-tiers.h>
+#include <linux/swap.h>
+#include <cxl/cxl.h>
+#include "cxl.h"
+#include "cxlmem.h"
+#include "cram.h"
+
+/*
+ * The node sits below DRAM.  adistance algorithms can override this
+ * when available.
+ */
+#define CRAM_DEFAULT_ADISTANCE	(MEMTIER_ADISTANCE_DRAM * 5)
+
+#define CRAM_NP_CAPS							\
+	(NODE_PRIVATE_CAP_RECLAIM | NODE_PRIVATE_CAP_HOTUNPLUG |	\
+	 NODE_PRIVATE_CAP_DEMOTION)
+
+static LIST_HEAD(cram_memory_types);
+
+/**
+ * cxl_cram_node_register() - hotplug the region as a private NUMA node
+ * @ctx: device context
+ *
+ * Binds the node to a CRAM memory type, registers the node owner and
+ * hotplugs the region online-movable.
+ *
+ * Return: 0 on success, -errno otherwise.
+ */
+int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
+{
+	struct memory_dev_type *mtype;
+	int adist, rc;
+
+	/* Pin the core for the node's lifetime. */
+	if (!try_module_get(THIS_MODULE))
+		return -ENODEV;
+
+	adist = CRAM_DEFAULT_ADISTANCE;
+	mt_calc_adistance(ctx->nid, &adist);
+	mtype = mt_find_alloc_memory_type(adist, &cram_memory_types);
+	if (IS_ERR(mtype)) {
+		rc = PTR_ERR(mtype);
+		goto err_module;
+	}
+	init_node_memory_type(ctx->nid, mtype);
+	ctx->mtype = mtype;
+
+	ctx->np.owner = ctx;
+	ctx->np.caps = CRAM_NP_CAPS;
+
+	rc = add_private_memory_driver_managed(ctx->nid, ctx->range.start,
+					       range_len(&ctx->range),
+					       "System RAM (cram)",
+					       MHP_MERGE_RESOURCE,
+					       MMOP_ONLINE_MOVABLE, &ctx->np);
+	if (rc)
+		goto err_memtype;
+
+	/* Start kswapd on the private node for LRU aging and writeback. */
+	kswapd_run(ctx->nid);
+
+	dev_info(ctx->cxlds->dev, "node %d up: range=%pra\n",
+		 ctx->nid, &ctx->range);
+	return 0;
+
+err_memtype:
+	clear_node_memory_type(ctx->nid, mtype);
+err_module:
+	module_put(THIS_MODULE);
+	return rc;
+}
+
+/**
+ * cxl_cram_node_unregister() - remove the private node
+ * @ctx: device context
+ *
+ * Offlines and removes the node's whole range.  On failure the node
+ * stays up and the caller must retain @ctx.
+ *
+ * Return: 0 when the node is gone, -errno when it could not be removed.
+ */
+int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
+{
+	int rc;
+
+	rc = offline_and_remove_memory_ranges(&ctx->range, 1);
+	if (rc)
+		return rc;
+
+	kswapd_stop(ctx->nid);
+	clear_node_memory_type(ctx->nid, ctx->mtype);
+	module_put(THIS_MODULE);
+
+	dev_info(ctx->cxlds->dev, "node %d down\n", ctx->nid);
+	return 0;
+}
+
+void cxl_cram_memory_types_release(void)
+{
+	mt_put_memory_types(&cram_memory_types);
+}

