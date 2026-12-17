Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D175606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=c1L1WWmJ
Received: by kanga.kvack.org (Postfix)
	id 3E3B16B05B8; Thu, 17 Dec 2026 05:49:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 394526B05B9; Thu, 17 Dec 2026 05:49:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 283576B05BA; Thu, 17 Dec 2026 05:49:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ECE4D6B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:39 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 69BD714028A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:39 +0000 (UTC)
X-FDA: 85553154078.22.AE2639C
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	by imf13.hostedemail.com (Postfix) with ESMTP id E763120008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:36 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=c1L1WWmJ;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf13.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504577;
	b=uiQWNqk9IEOaDWKl9sX3W3XMql1C5ksqTdKqyTHEZxKPxDkY19ZUxY+96URrv3GNEsVCcz
	of0MIvLKAIoxR7noezLWQhMHG+XeHhNoRlNem3K2fJmuPN9bYpCdp4/DJhZI/UvsgoZqRh
	0LRKnuZPOr+0t2fzhHgbgutdIobmSOo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WfiBoF7JYGj4nyrfbJ66z3OA/1IUKSRYQpsKEmFwVSE=;
	b=7BTO94AlqnY8J26WcAtLS9NpR1J/TXOt9Pq9qVuX2oD1EkvTnFdiTYAVjGkPtDvetoxPlQ
	QVdbNMjVJHvhBebNnNnIS3UnB+2qJMqlYXtmG2rYatGYSmzCu4XnW6ArRtvGF/XOt7+F8H
	YBs0k7VIYcg4qW9fBe3w2+9mc4d64Es=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=c1L1WWmJ;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf13.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104934epoutp030fc4a64230f29d2c7d5593d4791f452a~yBOMMGpBK0531605316epoutp03D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:34 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104934epoutp030fc4a64230f29d2c7d5593d4791f452a~yBOMMGpBK0531605316epoutp03D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504574;
	bh=WfiBoF7JYGj4nyrfbJ66z3OA/1IUKSRYQpsKEmFwVSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=c1L1WWmJhLXegGyy01uVrU9rhYb0p4umcDDMbvWK9QuFbWeN4CeiNJvSr4wBTLrTf
	 6uV3q/M+CNP8FZUFuYIb+8YQee9lVZLLaGjDfUYMPse5113F7epInDM6EMw5Aq/UJB
	 Ng9VeL89S6+3JdnG/d6AWO4zOCA13Zn79i1zuZus=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104933epcas5p3b73999af8c4f5e13d1ed86e4822cfd67~yBOLZLnV42945729457epcas5p3a;
	Thu, 17 Dec 2026 10:49:33 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.86]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jqnbc4Rchz2SSKZ; Thu, 17 Dec
	2026 10:49:32 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261217100700epcas5p2d666fea16d88535cb809476417c2ce37~yApBND7ly2668726687epcas5p2C;
	Thu, 17 Dec 2026 10:07:00 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100658epsmtip1cd0aa2a78c33f60f1bfbe27ce4f1d7e0~yAo-nlpWd2996129961epsmtip1R;
	Thu, 17 Dec 2026 10:06:58 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 07/14] cxl/cram: add a simulated test cram vendor driver
Date: Thu, 17 Dec 2026 23:23:46 +0530
Message-Id: <20261217175353.3734845-8-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100700epcas5p2d666fea16d88535cb809476417c2ce37
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100700epcas5p2d666fea16d88535cb809476417c2ce37
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100700epcas5p2d666fea16d88535cb809476417c2ce37@epcas5p2.samsung.com>
X-Stat-Signature: o8yq9o9t8y7pj41ipzssxy38ex4gdf37
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E763120008
X-Rspamd-Server: rspam07
X-HE-Tag: 1797504576-77992
X-HE-Meta: U2FsdGVkX1+oHTBY1PnpjG2y8wNH8iC2xAJYSI8zxjwd4jjyb1RnOYYdiqHq3luSBqPhIlnTI74maIZRbEsnZtZkJp2/l1TIvrKB7DsiW3uJeJEoaaBGoFaIXB84gA/2L3OFqMaJLcuz6XJZnKkEE4y1ugCFo9ynuHjXt5j64TzKeHnwPr9In03LBJLtqnDKo/zoewY3lQ13oFjzEy4PNiySr8A726jMTGQNTsqGTexRFeqfVRCrPHeUFa3b4ebJ690jxnBSeKshYMk1FAo28pIiXihY4hHwfovZT5IdENVC7CM6Gq+YtOjc5ZaoCY+RxnUFSAPiWpeiyg9VOQ0GYZWl9/WSbVnjAyh6NPx2UzITrJ8hx0brqCRsVXeIuntx8uWxpHtdFlSUp75VaMyYvANLGij8rmxQEDFIW0LT+93xm0JCf1TaUhdmCFm0f9K02demECN5uyhVz+8CbfG92UJO7qwAx+Y+YhUk0AL0ux456oT3f5gK/2msotzN9tcpATp6T5I2VWYGB0De5sWAxyDCPCR4oa5ACp98Yt5sEEtWkQf/jAcVFLUZ8M4XUkA341sBUT7r801aJ3ictDbFvt72rIU6AzRnujLbnYapA59BCu2T6+kBIpukHt3i11HRExOX61m3hCeXZcD7o58aCvYhh/44lvogE5DUsfhOH1nkbtrltgOHQpmXUTnd/ZJos9PocRkY0kLF0GzhlTN4s+qblA/wKHHblxqjpFwNLVgz9JawocJjiyNawgwbXXjUWw8doz/F8mOUxQIrVyeOSsx7vT1yg5ZpLqTg32NjqLm4z4zpp8+tehM98bRaaJ/mvg13g6zbvb4CX3ID5WfkJnCtzxq7gQFY1lOmHqvl8XIqWCjgxV1MoHtOHfkCf9pqdroYvDI25kmEikuOSP+/6e1oVCiXtNkE+2mzZzhyAdJpI1rcK47ho+OdTbDjRkFJ37GvS7REk5pULErJi+J
 wSIEa7aO
 1nSdsKpj3VMjLP+SgyLh/bCSs6FZCU1d5RIgOsnePm4aBGkmJpHOv3TYAZPn9pB2qgxBtalAQs7TfIzY+x46F+NbMx4EMBqPhGNY04mXArrL2r2OkUPDkw5pXCd6y+4XbEoXUlGVeTPupwOxVrFEHkkFqcJGrwZMNUwgiIJCbt1HKZaQQCXszNJUX5jfMLDUboWJYsDJAMoQLoVS71xAfYmh/0k/nifFTPjHO0CA3LX33EE0lJb8DIISxSc7XwJXtMEMTAScvQo51fEMwrojCuNb1lt7lGTYcRt3bOy5N+MUrFMXGr2N3zrd2vBETtrGrq+PT4bovRAceTufBMrl6DSYAKY5aNCEeEl5rdf9pub2la2kWg0Kwy9uygvXC1FStyRrCp0Ve8iD8i6M5szRruxit+qUbghAYOGPkSe+EKPjaNmM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a software vendor that models a 1:1 compressed device for testing the
vendor ABI, credit admission, replenish, and trim paths without hardware.

It reports capacity from the CRAM node's free pages, implements a no-op
trim, and can be matched with vendor_id/device_id module parameters.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/Kconfig     |  21 ++++++
 drivers/cxl/cram/Makefile    |   2 +
 drivers/cxl/cram/cram_test.c | 141 +++++++++++++++++++++++++++++++++++
 drivers/cxl/cram/vendor.c    |  26 +++++++
 include/cxl/cram_vendor.h    |   3 +
 5 files changed, 193 insertions(+)
 create mode 100644 drivers/cxl/cram/cram_test.c

diff --git a/drivers/cxl/cram/Kconfig b/drivers/cxl/cram/Kconfig
index 9f3a879e426a..032e7cdcf77c 100644
--- a/drivers/cxl/cram/Kconfig
+++ b/drivers/cxl/cram/Kconfig
@@ -17,3 +17,24 @@ config CXL_CRAM
 
 	  Say Y to include CRAM support.  Device-specific support is
 	  provided by vendor drivers selected separately.
+
+menu "CXL CRAM vendor drivers"
+
+config CXL_CRAM_VENDOR_TEST
+	tristate "CXL CRAM: software test vendor"
+	depends on CXL_CRAM
+	help
+	  A software model of a 1:1 compressed-memory device with no
+	  mailbox or backing store: the device's remaining capacity is
+	  the CRAM node's free page count, and a trim has no media to
+	  update.  It exercises the vendor registration, probe, credit
+	  admission, replenish, and trim paths end to end and is the
+	  in-tree consumer of the CRAM vendor API.
+
+	  The endpoint it claims is set by the vendor_id and device_id
+	  module parameters (default 0x1d1d:0x0001); without a matching
+	  endpoint it stays unbound.
+
+	  If unsure, say N.
+
+endmenu
diff --git a/drivers/cxl/cram/Makefile b/drivers/cxl/cram/Makefile
index f8ffe47239cf..3ae22480f2d8 100644
--- a/drivers/cxl/cram/Makefile
+++ b/drivers/cxl/cram/Makefile
@@ -2,4 +2,6 @@
 ccflags-y += -I$(srctree)/drivers/cxl
 
 obj-$(CONFIG_CXL_CRAM) += cxl_cram.o
+obj-$(CONFIG_CXL_CRAM_VENDOR_TEST) += cram_test.o
+
 cxl_cram-y := cram.o credit.o node.o vendor.o
diff --git a/drivers/cxl/cram/cram_test.c b/drivers/cxl/cram/cram_test.c
new file mode 100644
index 000000000000..bb35a07e4dae
--- /dev/null
+++ b/drivers/cxl/cram/cram_test.c
@@ -0,0 +1,141 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Software test vendor for the CRAM core.
+ *
+ * Models a 1:1 device with no mailbox: capacity follows the CRAM node's
+ * free pages, and trim has no media to update.
+ */
+
+#include <linux/module.h>
+#include <linux/slab.h>
+#include <linux/mm.h>
+#include <linux/mmzone.h>
+#include <linux/nodemask.h>
+#include <linux/vmstat.h>
+#include <linux/range.h>
+#include <cxl/cram_vendor.h>
+
+#define CRAM_TEST_MAX_RANGES		64
+#define CRAM_TEST_MAX_PAGES_PER_RANGE	0x10000
+
+/* Simulated compression ratio: one media page per host page. */
+#define TEST_ZRATIO			1
+
+static unsigned short vendor_id = 0x1d1d;
+module_param(vendor_id, ushort, 0444);
+MODULE_PARM_DESC(vendor_id,
+		 "PCI vendor ID of the emulated endpoint to claim (default 0x1d1d)");
+
+static unsigned short device_id = 0x0001;
+module_param(device_id, ushort, 0444);
+MODULE_PARM_DESC(device_id,
+		 "PCI device ID of the emulated endpoint to claim (default 0x0001)");
+
+struct cram_test_ctx {
+	struct cxl_cram_ctx	*core;
+};
+
+static int cram_test_probe(struct cxl_cram_ctx *ctx, void **vendor_data)
+{
+	struct cram_test_ctx *tctx;
+
+	tctx = kzalloc_obj(*tctx, GFP_KERNEL);
+	if (!tctx)
+		return -ENOMEM;
+
+	tctx->core = ctx;
+	cxl_cram_set_trim_limits(ctx, CRAM_TEST_MAX_RANGES,
+				 CRAM_TEST_MAX_PAGES_PER_RANGE);
+
+	*vendor_data = tctx;
+	return 0;
+}
+
+static void cram_test_remove(void *vendor_data)
+{
+	kfree(vendor_data);
+}
+
+static int cram_test_trim_batch(void *vendor_data,
+				const struct cram_trim_range *ranges,
+				unsigned int nr_ranges)
+{
+	/* 1:1 media: capacity follows the node's free pages, nothing to do. */
+	return 0;
+}
+
+static int cram_test_trim_status(void *vendor_data, u32 *rd, u32 *wr)
+{
+	/* Synchronous model: the batch is complete on submit. */
+	*rd = 0;
+	*wr = 0;
+	return 0;
+}
+
+static u64 cram_test_query_capacity(void *vendor_data)
+{
+	struct cram_test_ctx *tctx = vendor_data;
+	struct cxl_cram_ctx *ctx = tctx->core;
+	struct range range = cxl_cram_range(ctx);
+	u64 total = range_len(&range) >> PAGE_SHIFT;
+	struct pglist_data *pgdat;
+	u64 free = 0;
+	int nid = cxl_cram_nid(ctx);
+	enum zone_type z;
+
+	/*
+	 * The credit pool is seeded before the node is hotplugged, so the
+	 * buddy counters do not exist yet.  An empty device has its full
+	 * capacity; the next replenish tracks the online node.
+	 */
+	if (!node_online(nid))
+		return total;
+
+	pgdat = NODE_DATA(nid);
+	for (z = 0; z < MAX_NR_ZONES; z++)
+		free += zone_page_state(&pgdat->node_zones[z], NR_FREE_PAGES);
+
+	return min_t(u64, free, total);
+}
+
+static u64 cram_test_query_zratio(void *vendor_data)
+{
+	return TEST_ZRATIO;
+}
+
+static u64 cram_test_query_zratio_configured(void *vendor_data)
+{
+	return TEST_ZRATIO;
+}
+
+static struct cxl_cram_vendor_ops cram_test_ops = {
+	.owner		= THIS_MODULE,
+	.name		= "cram test",
+	.probe		= cram_test_probe,
+	.remove		= cram_test_remove,
+	.trim_batch	= cram_test_trim_batch,
+	.trim_status	= cram_test_trim_status,
+	.query_capacity	= cram_test_query_capacity,
+	.query_zratio	= cram_test_query_zratio,
+	.query_zratio_configured = cram_test_query_zratio_configured,
+};
+
+static int __init cram_test_init(void)
+{
+	cram_test_ops.vendor_id = vendor_id;
+	cram_test_ops.device_id = device_id;
+
+	return cxl_cram_vendor_register(&cram_test_ops);
+}
+
+static void __exit cram_test_exit(void)
+{
+	cxl_cram_vendor_unregister(&cram_test_ops);
+}
+
+module_init(cram_test_init);
+module_exit(cram_test_exit);
+
+MODULE_DESCRIPTION("CXL CRAM: software test vendor (1:1 compression)");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("CXL_CRAM");
diff --git a/drivers/cxl/cram/vendor.c b/drivers/cxl/cram/vendor.c
index 680463c8b267..87a4d68eb8ce 100644
--- a/drivers/cxl/cram/vendor.c
+++ b/drivers/cxl/cram/vendor.c
@@ -118,6 +118,32 @@ struct device *cxl_cram_dev(struct cxl_cram_ctx *ctx)
 }
 EXPORT_SYMBOL_NS_GPL(cxl_cram_dev, "CXL_CRAM");
 
+/**
+ * cxl_cram_nid() - NUMA node the CRAM region is hotplugged on
+ * @ctx: device context
+ *
+ * Vendors use this to correlate device capacity with the node whose
+ * memory it backs.
+ */
+int cxl_cram_nid(struct cxl_cram_ctx *ctx)
+{
+	return ctx->nid;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_nid, "CXL_CRAM");
+
+/**
+ * cxl_cram_range() - HPA range of the CRAM region
+ * @ctx: device context
+ *
+ * A vendor can derive the region's page count from this without
+ * reaching into the core's private context.
+ */
+struct range cxl_cram_range(struct cxl_cram_ctx *ctx)
+{
+	return ctx->range;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_range, "CXL_CRAM");
+
 /*
  * Standard trim wire format: a 16-bit count header followed by
  * {HPA, opcode echo, page count} entries.  Vendors whose devices speak
diff --git a/include/cxl/cram_vendor.h b/include/cxl/cram_vendor.h
index daffb88d9102..e3cdb5f2d037 100644
--- a/include/cxl/cram_vendor.h
+++ b/include/cxl/cram_vendor.h
@@ -11,6 +11,7 @@
 #define _CXL_CRAM_VENDOR_H
 
 #include <linux/types.h>
+#include <linux/range.h>
 
 struct cxl_cram_ctx;
 struct device;
@@ -68,6 +69,8 @@ int cxl_cram_mbox(struct cxl_cram_ctx *ctx, u16 opcode,
 		  void *out, size_t size_out, size_t min_out);
 
 struct device *cxl_cram_dev(struct cxl_cram_ctx *ctx);
+int cxl_cram_nid(struct cxl_cram_ctx *ctx);
+struct range cxl_cram_range(struct cxl_cram_ctx *ctx);
 void cxl_cram_set_trim_limits(struct cxl_cram_ctx *ctx,
 			      unsigned int max_ranges,
 			      unsigned int max_pages_per_range);

