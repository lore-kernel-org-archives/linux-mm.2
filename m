Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61275606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Y46cA99q
Received: by kanga.kvack.org (Postfix)
	id 6CA636B05BC; Thu, 17 Dec 2026 05:49:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67A376B05BD; Thu, 17 Dec 2026 05:49:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5692B6B05BE; Thu, 17 Dec 2026 05:49:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 263F66B05BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:44 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EA95CC02AE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:37 +0000 (UTC)
X-FDA: 85553153994.05.1FF54B3
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	by imf22.hostedemail.com (Postfix) with ESMTP id 30036C0004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:35 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=Y46cA99q;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf22.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.25 as permitted sender) smtp.mailfrom=arun.george@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504575;
	b=dcUF8I7DZKovPdGcWa99AW1oumxDaS4Wdk+d7YQ3tFHUXo88Vpa2fJhX+yFr6lpbh/wydn
	ubU/ZMHVH7Be+QiO68SwHSIKSUzp30BewpqShjV5v1QvE15VCva/oH8zIscOJg8B/gqOMH
	u5LBvBCZkiTVnn+kq9ByyXqzL/LBp5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504575;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EpC/v3H3d3Qrya4UULBSyI5QtTQoIbB3SPAXYWraAP8=;
	b=BsGnATxej67O0PwX3OvgLyYtQKup46+vPfznMNeDU+FOmPi0FCMsGArr7aTUGJ5ZEaa8bm
	Q5GWbgkj+REkeCnpZqFg5TMLPY1pGftBHB/YCk6SZOZ8Mj52rwKPVhhA9P4L0jcGz+oMmq
	Ll3U95lfCxaPctnXj39+Nc2JgkxdiCU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=Y46cA99q;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf22.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.25 as permitted sender) smtp.mailfrom=arun.george@samsung.com
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261217104931epoutp02d494289a69902e13f02a7bb5ac2ea42f~yBOJVOISB1868618686epoutp02C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:31 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261217104931epoutp02d494289a69902e13f02a7bb5ac2ea42f~yBOJVOISB1868618686epoutp02C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504571;
	bh=EpC/v3H3d3Qrya4UULBSyI5QtTQoIbB3SPAXYWraAP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Y46cA99q50qtEE7bqaM4SLBuPKSRGfoiGA4SJzLlIO/ztgV8Kx9QCZY+2yJQYp99o
	 EqNp5YbXIvrf7uGqifM5WcJTUWPO6bt+obRODDMnmQ2Db9COaLQ2Yte9SVZHKZJtq5
	 dcBX4TVnB6wWLz4vDPBp0Q4rj9BpCKr2q7toAr+s=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261217104930epcas5p43b30acf730e2228f27e6466917bc81b2~yBOIdsnXz3108531085epcas5p4H;
	Thu, 17 Dec 2026 10:49:30 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.91]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jqnbY3Yxfz2SSKX; Thu, 17 Dec
	2026 10:49:29 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261217100658epcas5p4f578c84b1f8bd82edd0f3135dad0551e~yAo-YkosP2363323633epcas5p4k;
	Thu, 17 Dec 2026 10:06:58 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100656epsmtip11c002fad1e41858ede3a2e3daae9902d~yAo90-Ri-2996129961epsmtip1Q;
	Thu, 17 Dec 2026 10:06:56 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 06/14] cxl/cram: trim freed pages through page reporting
Date: Thu, 17 Dec 2026 23:23:45 +0530
Message-Id: <20261217175353.3734845-7-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100658epcas5p4f578c84b1f8bd82edd0f3135dad0551e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100658epcas5p4f578c84b1f8bd82edd0f3135dad0551e
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100658epcas5p4f578c84b1f8bd82edd0f3135dad0551e@epcas5p4.samsung.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: mcg66songr41e4rg8qt6h3pdmrwzei6y
X-Rspamd-Queue-Id: 30036C0004
X-HE-Tag: 1797504574-524767
X-HE-Meta: U2FsdGVkX188GTKuKCrh6ndWMzr9HpYMF5QY5EGY01dwO0nL/Hn3jhvHrUi2C27Cgix+aZE7/xw0QKrNMEgnofTv8SmS05mHHGZ8qCLgn4JFTG2JcsQTq9WQC1FYQjB8YzxmgNasoro7KSzGroUlamL6mDXW39orqpHoyKF1Fzyi/1VD2sJnf7w4PxXoOKUwdPxF6PZgqUXuy/sbGVSpbdsVX0haI2O9ClKbHkddUZs56WSCZ+p0NClzqPAoc5rb4HE1CQwJku1zg+X8qqFbjlbGIO705fKesR/1ye3gVYPFqIwlUXnyWI03LhqY5TKN+5r5XnfkosH017upTtCXpasIP5fgPU9hQzkd36wuAEcziSPZkEWULxf7EhAOI7A9m9Nse5Z1tjB3MkMyVMQDpgdYUZ2zyLa6km6GqVjnylPC8IyWiY8eEELHO4SpGlv6UmoIc1iepTJ8us4ZG9WZoKy5wU+poUGuC9C5JiPa+EbiQ4wLTNYw1qkFJREvUxcb51+okvOrdFtvr35Y+W4VYoohZZmSTkj8xqHepAfT/XE56bNmBx6bq1yITJfQ5CvghpESUKYQjGf7bYdQawB6I5W09piAQ04JpTXR50ETRzCAQs/LvTVP3cCkqcduedsT6uIkV9s5AvpL0XXn3SDgUQxbK01109VE1e8y7glj1NTJyuDQF68VAyRM7c3vINM5DUPTLXbOl0Hwbjfyh7C0TtvESarZvAfLA9L3EmrkfUmS6EAgBSurbLB8heH+FEJgnOBVaK0Ipti4z5kAPlUDep/wLFHsgVUOhYo139VBhrIMYU53+yLvhnhDg/dRPnz1S8EYHH46M/EH3JMs0M94ixKJfMrdQnETmyhinXIwVXNSHZtgQbvK4KoFhsFgetzJEesut0AgAwNy5/hWbTXqa+FCO/wFuQT2ZUw8zxZI870ocofWm4breJ+KWwykVeipxpzURyzlUSLbTtnl7S6
 V/QKhHSJ
 5YMs2zioxJngzgIy912iG7nRyfAUyJ8H49KsTxTaaHjh5HmrU1llQK/z23hjHYd7Sus8M3Pwz7shW0oOcSVsZPsiYnYcDzaEz8Pb11aKuwED0PMHoMW2ZYnqFi7/doEwMGbxmoU0ny4HOZCpllu5X+UU8+qajNd0tpLpsGRuuQgoU365uUvUGmcS0+gJIAcQZlfSXA5pEZAUIfLUany8gasu8xfDx6EjW/AFryiHbjDdLBtQRx5iXmMrjvSe3zGiOPzz7hppoRXiDmSoVUMhU3S1h5OE1XU4W+/QDPiePYC4r2R0BN0yRb/rvdtT4NG+RV0YaDe0iZNvYkoWtPmj/0ZRTyYdP/N97cEHTcSO1OEd88AC6xNRI0HdPJRipsBruIFN0aHeos/tNjXbB9w4tDtFaxB3Yt9+lhshkIIB82wHKSbO3EAq2wYCQOb3ullsF+PWtutiZPbpYpku3p5EjUmxBan9i+pkszXSy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register the CRAM node as a free-page reporter so freed blocks can be
trimmed and their device backing reused.  If another reporter owns the
global slot, fall back to a bounded sweep of the node's free lists.

Both paths use the vendor trim_batch() and recharge credits after
query_capacity().  A timeout quarantines further trims rather than
returning unreleased blocks to the allocator.

Signed-off-by: Arun George <arun.george@samsung.com>
Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
---
 drivers/cxl/cram/Kconfig |   1 +
 drivers/cxl/cram/cram.h  |  25 +++
 drivers/cxl/cram/node.c  | 439 ++++++++++++++++++++++++++++++++++++++-
 include/linux/mm.h       |  15 ++
 mm/page_alloc.c          |  77 +++++++
 5 files changed, 555 insertions(+), 2 deletions(-)

diff --git a/drivers/cxl/cram/Kconfig b/drivers/cxl/cram/Kconfig
index f91c03cd94fd..9f3a879e426a 100644
--- a/drivers/cxl/cram/Kconfig
+++ b/drivers/cxl/cram/Kconfig
@@ -6,6 +6,7 @@ config CXL_CRAM
 	depends on MEMORY_HOTPLUG
 	depends on NUMA
 	select AUXILIARY_BUS
+	select PAGE_REPORTING
 	help
 	  Core driver for CXL Type-3 compressed-memory (CRAM) devices.
 
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index 453874314227..141b76eed89e 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -8,6 +8,10 @@
 
 #include <linux/types.h>
 #include <linux/range.h>
+#include <linux/atomic.h>
+#include <linux/mm.h>
+#include <linux/workqueue.h>
+#include <linux/page_reporting.h>
 #include <linux/node_private.h>
 #include <linux/mem_credits.h>
 #include <cxl/cxl.h>
@@ -15,6 +19,7 @@
 #include "cxlmem.h"
 
 struct cxl_cram_vendor_ops;
+struct cram_trim_range;
 struct memory_dev_type;
 
 /* Per-device CRAM driver context. */
@@ -44,6 +49,26 @@ struct cxl_cram_ctx {
 	struct mem_credit_pool	credits;
 	/* demotion client management */
 	struct mem_credit_client demotion_client;
+
+	/* trim sweep (node.c) */
+	struct workqueue_struct	*trim_wq;
+	struct delayed_work	sweep_work;
+	bool			sweep_stopped;
+	bool			trim_enabled;
+	struct node_free_block	*sweep_blocks;
+	unsigned int		held_blocks;
+	struct cram_trim_range	*sweep_ranges;
+	/* serializes vendor trim and trim_status calls */
+	struct mutex		trim_lock;
+	bool			trim_undrained;
+	unsigned long		undrained_pages;
+	atomic_long_t		trim_ok;
+	atomic_long_t		trim_fail;
+	atomic_long_t		fence_timeout;
+
+	/* the trim source is mm free-page reporting, one per kernel */
+	struct page_reporting_dev_info prdev;
+	bool			reporting_registered;
 };
 
 /* vendor lookup */
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index ded99997c2ff..26b60ffa30e2 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -7,11 +7,18 @@
 
 #include <linux/module.h>
 #include <linux/list.h>
+#include <linux/slab.h>
+#include <linux/delay.h>
+#include <linux/jiffies.h>
+#include <linux/mutex.h>
+#include <linux/mm.h>
+#include <linux/page_reporting.h>
 #include <linux/node_private.h>
 #include <linux/memory_hotplug.h>
 #include <linux/memory-tiers.h>
 #include <linux/swap.h>
 #include <cxl/cxl.h>
+#include <cxl/cram_vendor.h>
 #include "cxl.h"
 #include "cxlmem.h"
 #include "cram.h"
@@ -29,6 +36,14 @@
 /* How often the pool re-reads device free space. */
 #define CRAM_REPLENISH_INTERVAL_MS	100
 
+/* Trim sweep pacing and bounds. */
+#define CRAM_SWEEP_INTERVAL_MS		1000
+#define CRAM_SWEEP_BUSY_INTERVAL_MS	250
+#define CRAM_TRIM_TRIGGER_PAGES		16384UL
+#define CRAM_TRIM_MAX_BLOCKS		1024
+#define CRAM_TRIM_DRAIN_POLL_US		2000
+#define CRAM_TRIM_DRAIN_TIMEOUT_MS	5000
+
 static LIST_HEAD(cram_memory_types);
 
 /*
@@ -57,6 +72,312 @@ static void cram_np_placement_done(struct node_private *np,
 	mem_credit_end(&ctx->demotion_client, MEM_CREDIT_THIN, nr_granted);
 }
 
+/*
+ * Trim plumbing.  A page sitting in a buddy free list still owns device
+ * backing, so freed pages must be reported to the device before that
+ * backing can be reused.  The primary source is mm free-page reporting
+ * (cram_report_pages); when another reporter owns the single global
+ * slot, a bounded sweep feeds the same trim path instead.
+ */
+static bool cxl_cram_drain_fence(struct cxl_cram_ctx *ctx,
+				 unsigned int batch,
+				 unsigned long batch_pages)
+{
+	unsigned long deadline =
+		jiffies + msecs_to_jiffies(CRAM_TRIM_DRAIN_TIMEOUT_MS);
+	u32 rd = ctx->last_trim_rd, wr = ctx->last_trim_wr;
+	bool drained = false;
+
+	if (rd == wr)
+		return true;
+
+	do {
+		int rc;
+
+		usleep_range(CRAM_TRIM_DRAIN_POLL_US,
+			     CRAM_TRIM_DRAIN_POLL_US * 2);
+		rc = ctx->vops->trim_status(ctx->vendor_data, &rd, &wr);
+		if (rc < 0) {
+			dev_err_ratelimited(ctx->cxlds->dev,
+					    "trim drain poll failed: %d (rd %u wr %u)\n",
+					    rc, rd, wr);
+			atomic_long_inc(&ctx->fence_timeout);
+			return false;
+		}
+		drained = rd == wr;
+	} while (!drained && time_before(jiffies, deadline));
+
+	if (!drained) {
+		atomic_long_inc(&ctx->fence_timeout);
+		dev_err_ratelimited(ctx->cxlds->dev,
+				    "trim drain fence timed out (bound %ums): rd %u wr %u (%u ranges, %lu pages)\n",
+				    CRAM_TRIM_DRAIN_TIMEOUT_MS, rd, wr,
+				    batch, batch_pages);
+	} else {
+		dev_dbg(ctx->cxlds->dev,
+			"trim drain fence: %u ranges drained\n", batch);
+	}
+	return drained;
+}
+
+static int __cxl_cram_trim_held(struct cxl_cram_ctx *ctx,
+				const struct node_free_block *blocks,
+				unsigned int n)
+{
+	unsigned int max_batch = max_t(unsigned int, ctx->max_batch_ranges, 1);
+	unsigned int max_pages = ctx->max_trim_pages_per_range;
+	unsigned int r = 0, fill = 0;
+
+	while (r < n || fill) {
+		unsigned long batch_pages = 0;
+		unsigned int left;
+		int rc;
+
+		while (r < n && fill < max_batch) {
+			unsigned long start_pfn = page_to_pfn(blocks[r].page);
+			unsigned long pages = 1UL << blocks[r].order;
+			unsigned long off = 0;
+
+			while (off < pages && fill < max_batch) {
+				unsigned long take = max_pages ?
+					min(pages - off,
+					    (unsigned long)max_pages) :
+					pages - off;
+
+				ctx->sweep_ranges[fill].start_pfn =
+					start_pfn + off;
+				ctx->sweep_ranges[fill].nr_pages = take;
+				off += take;
+				fill++;
+			}
+			if (off == pages)
+				r++;
+			if (fill == max_batch)
+				break;
+		}
+
+		for (left = 0; left < fill; left++)
+			batch_pages += ctx->sweep_ranges[left].nr_pages;
+
+		rc = ctx->vops->trim_batch(ctx->vendor_data,
+					   ctx->sweep_ranges, fill);
+		if (rc)
+			return rc;
+
+		if (ctx->vops->trim_status &&
+		    !cxl_cram_drain_fence(ctx, fill, batch_pages))
+			return -EAGAIN;
+
+		fill = 0;
+	}
+
+	return 0;
+}
+
+static int cxl_cram_trim_held(struct cxl_cram_ctx *ctx,
+			      const struct node_free_block *blocks,
+			      unsigned int n)
+{
+	int rc;
+
+	if (!ctx->vops->trim_batch)
+		return -EOPNOTSUPP;
+
+	mutex_lock(&ctx->trim_lock);
+	rc = __cxl_cram_trim_held(ctx, blocks, n);
+	mutex_unlock(&ctx->trim_lock);
+
+	return rc;
+}
+
+static int cram_report_pages(struct page_reporting_dev_info *prdev,
+			     struct scatterlist *sgl, unsigned int nents)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(prdev, struct cxl_cram_ctx, prdev);
+	struct node_free_block blocks[PAGE_REPORTING_CAPACITY];
+	unsigned long collected = 0;
+	unsigned int n = 0;
+	struct scatterlist *sg;
+	int i, rc;
+
+	if (!READ_ONCE(ctx->trim_enabled) || READ_ONCE(ctx->sweep_stopped))
+		return -EBUSY;
+	if (READ_ONCE(ctx->trim_undrained))
+		return -EAGAIN;
+
+	for_each_sg(sgl, sg, nents, i) {
+		unsigned int order = get_order(sg->length);
+
+		if (page_to_nid(sg_page(sg)) != ctx->nid)
+			continue;
+		blocks[n].page = sg_page(sg);
+		blocks[n].order = order;
+		n++;
+		collected += 1UL << order;
+	}
+
+	if (!n)
+		return 0;
+
+	rc = cxl_cram_trim_held(ctx, blocks, n);
+	if (rc == -EAGAIN) {
+		WRITE_ONCE(ctx->trim_undrained, true);
+		WRITE_ONCE(ctx->undrained_pages,
+			   READ_ONCE(ctx->undrained_pages) + collected);
+		return rc;
+	}
+	if (rc) {
+		atomic_long_add(collected, &ctx->trim_fail);
+		return rc;
+	}
+	atomic_long_add(collected, &ctx->trim_ok);
+	mem_credit_replenish(&ctx->credits);
+	return 0;
+}
+
+static void cxl_cram_release_held(struct cxl_cram_ctx *ctx)
+{
+	unsigned int i;
+
+	for (i = 0; i < ctx->held_blocks; i++) {
+		release_node_free_block(ctx->sweep_blocks[i].page,
+					ctx->sweep_blocks[i].order);
+		if ((i & 255) == 255)
+			cond_resched();
+	}
+	ctx->held_blocks = 0;
+	WRITE_ONCE(ctx->undrained_pages, 0);
+}
+
+static void cram_release_sweep_blocks(struct cxl_cram_ctx *ctx,
+				      unsigned int n)
+{
+	unsigned int i;
+
+	for (i = 0; i < n; i++) {
+		release_node_free_block(ctx->sweep_blocks[i].page,
+					ctx->sweep_blocks[i].order);
+		if ((i & 255) == 255)
+			cond_resched();
+	}
+}
+
+static void cxl_cram_sweep_fn(struct work_struct *work)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(work, struct cxl_cram_ctx, sweep_work.work);
+	unsigned long interval = CRAM_SWEEP_INTERVAL_MS;
+	bool did_work = false;
+
+	if (READ_ONCE(ctx->sweep_stopped))
+		return;
+
+	if (READ_ONCE(ctx->trim_undrained)) {
+		u32 rd = ctx->last_trim_rd, wr = ctx->last_trim_wr;
+		bool drained = false;
+
+		if (ctx->vops->trim_status) {
+			int rc;
+
+			mutex_lock(&ctx->trim_lock);
+			rc = ctx->vops->trim_status(ctx->vendor_data, &rd, &wr);
+			mutex_unlock(&ctx->trim_lock);
+			drained = !rc && rd == wr;
+		}
+		if (drained) {
+			WRITE_ONCE(ctx->trim_undrained, false);
+			dev_info(ctx->cxlds->dev,
+				 "node %d trim quarantine lifted (rd %u == wr %u)\n",
+				 ctx->nid, rd, wr);
+			cxl_cram_release_held(ctx);
+			mem_credit_replenish(&ctx->credits);
+			did_work = true;
+		} else {
+			dev_err_ratelimited(ctx->cxlds->dev,
+					    "node %d trim still undrained (rd %u wr %u)\n",
+					    ctx->nid, rd, wr);
+		}
+	}
+
+	if (!ctx->reporting_registered && READ_ONCE(ctx->trim_enabled) &&
+	    !READ_ONCE(ctx->trim_undrained)) {
+		u64 capacity = ctx->vops->query_capacity(ctx->vendor_data);
+
+		if (capacity && capacity < CRAM_TRIM_TRIGGER_PAGES) {
+			unsigned long collected = 0;
+			unsigned int n;
+			int rc;
+
+			n = collect_node_free_blocks(ctx->nid,
+						     ctx->sweep_blocks,
+						     CRAM_TRIM_MAX_BLOCKS,
+						     &collected);
+			if (n) {
+				rc = cxl_cram_trim_held(ctx, ctx->sweep_blocks,
+							n);
+				if (rc == -EAGAIN) {
+					WRITE_ONCE(ctx->trim_undrained, true);
+					ctx->held_blocks = n;
+					WRITE_ONCE(ctx->undrained_pages,
+						   collected);
+					dev_err_ratelimited(ctx->cxlds->dev,
+							    "node %d fallback trim undrained; holding %lu pages\n",
+							    ctx->nid, collected);
+				} else if (rc) {
+					atomic_long_add(collected,
+							&ctx->trim_fail);
+					dev_err_ratelimited(ctx->cxlds->dev,
+							    "node %d trim failed: %d (%lu pages, retrying next sweep)\n",
+							    ctx->nid, rc,
+							    collected);
+				} else {
+					atomic_long_add(collected,
+							&ctx->trim_ok);
+					mem_credit_replenish(&ctx->credits);
+					did_work = true;
+				}
+
+				if (rc != -EAGAIN)
+					cram_release_sweep_blocks(ctx, n);
+			}
+		}
+	}
+
+	if (did_work)
+		interval = CRAM_SWEEP_BUSY_INTERVAL_MS;
+
+	if (!READ_ONCE(ctx->sweep_stopped))
+		queue_delayed_work(ctx->trim_wq, &ctx->sweep_work,
+				   msecs_to_jiffies(interval));
+}
+
+/*
+ * Wait for in-flight demotion attempts to retire their grants.  After the
+ * node is offlined no new attempt can start, but one admitted before the
+ * pool closed may still be migrating.  Timeout leaves the context (and
+ * the client) alive rather than freeing state a completion could still
+ * reach.
+ */
+static bool cxl_cram_drain_demotion(struct cxl_cram_ctx *ctx)
+{
+	unsigned long deadline =
+		jiffies + msecs_to_jiffies(CRAM_TRIM_DRAIN_TIMEOUT_MS);
+	long held;
+
+	while ((held = atomic_long_read(&ctx->demotion_client.st.held))) {
+		if (time_after(jiffies, deadline)) {
+			dev_warn(ctx->cxlds->dev,
+				 "node %d down with %ld demotion credits held\n",
+				 ctx->nid, held);
+			return false;
+		}
+		usleep_range(CRAM_TRIM_DRAIN_POLL_US,
+			     CRAM_TRIM_DRAIN_POLL_US * 2);
+	}
+	return true;
+}
+
 /**
  * cxl_cram_node_register() - hotplug the region as a private NUMA node
  * @ctx: device context
@@ -90,17 +411,74 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
 	ctx->np.allow_placement = cram_np_allow_placement;
 	ctx->np.placement_done = cram_np_placement_done;
 
+	/*
+	 * Trim resources are allocated before the node is hotplugged so a
+	 * failure here unwinds without an online range to remove.  A
+	 * vendor that offers no trim_batch keeps the node without a trim
+	 * source; credits still follow query_capacity.
+	 */
+	ctx->trim_enabled = ctx->vops->trim_batch;
+	if (ctx->trim_enabled) {
+		unsigned int max_ranges;
+
+		max_ranges = max_t(unsigned int, ctx->max_batch_ranges,
+				   CRAM_TRIM_MAX_BLOCKS);
+		ctx->sweep_blocks = kmalloc_array(CRAM_TRIM_MAX_BLOCKS,
+						  sizeof(*ctx->sweep_blocks),
+						  GFP_KERNEL | __GFP_NOWARN);
+		ctx->sweep_ranges = kmalloc_array(max_ranges,
+						  sizeof(*ctx->sweep_ranges),
+						  GFP_KERNEL | __GFP_NOWARN);
+		if (!ctx->sweep_blocks || !ctx->sweep_ranges) {
+			rc = -ENOMEM;
+			goto err_arrays;
+		}
+
+		mutex_init(&ctx->trim_lock);
+		ctx->trim_wq = alloc_workqueue("cram_trim%d", WQ_UNBOUND, 1,
+					       ctx->nid);
+		if (!ctx->trim_wq) {
+			rc = -ENOMEM;
+			goto err_mutex;
+		}
+
+		INIT_DELAYED_WORK(&ctx->sweep_work, cxl_cram_sweep_fn);
+		WRITE_ONCE(ctx->sweep_stopped, false);
+		atomic_long_set(&ctx->trim_ok, 0);
+		atomic_long_set(&ctx->trim_fail, 0);
+		atomic_long_set(&ctx->fence_timeout, 0);
+	}
+
 	rc = add_private_memory_driver_managed(ctx->nid, ctx->range.start,
 					       range_len(&ctx->range),
 					       "System RAM (cram)",
 					       MHP_MERGE_RESOURCE,
 					       MMOP_ONLINE_MOVABLE, &ctx->np);
 	if (rc)
-		goto err_memtype;
+		goto err_wq;
 
 	/* Start kswapd on the private node for LRU aging and writeback. */
 	kswapd_run(ctx->nid);
 
+	if (ctx->trim_enabled) {
+		/*
+		 * Register as THE free-page reporting device (one exists
+		 * per kernel).  -EBUSY means another reporter owns the
+		 * slot; the bounded sweep then drives the same trim path.
+		 */
+		ctx->prdev.report = cram_report_pages;
+		ctx->prdev.order = PAGE_REPORTING_ORDER_UNSPECIFIED;
+		ctx->prdev.capacity = PAGE_REPORTING_CAPACITY;
+		rc = page_reporting_register(&ctx->prdev);
+		ctx->reporting_registered = rc == 0;
+		if (rc)
+			dev_warn(ctx->cxlds->dev,
+				 "free page reporting not registered: %d; falling back to bounded sweep trim\n",
+				 rc);
+
+		queue_delayed_work(ctx->trim_wq, &ctx->sweep_work, 0);
+	}
+
 	rc = mem_credit_replenish_start(&ctx->credits,
 					CRAM_REPLENISH_INTERVAL_MS);
 	if (rc)
@@ -111,7 +489,19 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
 		 ctx->nid, &ctx->range);
 	return 0;
 
-err_memtype:
+err_wq:
+	if (ctx->trim_wq) {
+		destroy_workqueue(ctx->trim_wq);
+		ctx->trim_wq = NULL;
+	}
+err_mutex:
+	if (ctx->trim_enabled)
+		mutex_destroy(&ctx->trim_lock);
+err_arrays:
+	kfree(ctx->sweep_blocks);
+	ctx->sweep_blocks = NULL;
+	kfree(ctx->sweep_ranges);
+	ctx->sweep_ranges = NULL;
 	clear_node_memory_type(ctx->nid, mtype);
 err_module:
 	module_put(THIS_MODULE);
@@ -131,16 +521,61 @@ int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
 {
 	int rc;
 
+	/*
+	 * Quiesce the sweep first: page_reporting_unregister() flushes an
+	 * in-flight reporting cycle, and sweep_stopped makes the sweep
+	 * exit instead of re-arming.
+	 */
+	if (ctx->trim_enabled) {
+		WRITE_ONCE(ctx->sweep_stopped, true);
+		if (ctx->reporting_registered) {
+			page_reporting_unregister(&ctx->prdev);
+			ctx->reporting_registered = false;
+		}
+		cancel_delayed_work_sync(&ctx->sweep_work);
+	}
+
 	/* Stop admission before offlining. */
 	mem_credit_replenish_stop(&ctx->credits);
 	mem_credit_close(&ctx->credits);
 
+	/*
+	 * Return any fallback-held blocks before offlining, or the
+	 * offliner will see them as unaccounted pages.  An undrained
+	 * fence is a known risk on the teardown path; log it.
+	 */
+	if (ctx->trim_enabled) {
+		if (READ_ONCE(ctx->trim_undrained))
+			dev_warn(ctx->cxlds->dev,
+				 "node %d down with trim undrained (%lu pages)\n",
+				 ctx->nid, READ_ONCE(ctx->undrained_pages));
+		cxl_cram_release_held(ctx);
+	}
+
 	rc = offline_and_remove_memory_ranges(&ctx->range, 1);
 	if (rc)
 		return rc;
 
+	/*
+	 * The node is gone, so no new demotion can be admitted.  Drain the
+	 * attempts already in flight before detaching the client: their
+	 * completion callbacks still need this context.
+	 */
+	if (!cxl_cram_drain_demotion(ctx))
+		return -EBUSY;
 	mem_credit_client_unregister(&ctx->demotion_client);
 
+	if (ctx->trim_wq) {
+		destroy_workqueue(ctx->trim_wq);
+		ctx->trim_wq = NULL;
+	}
+	if (ctx->trim_enabled)
+		mutex_destroy(&ctx->trim_lock);
+	kfree(ctx->sweep_blocks);
+	ctx->sweep_blocks = NULL;
+	kfree(ctx->sweep_ranges);
+	ctx->sweep_ranges = NULL;
+
 	kswapd_stop(ctx->nid);
 	clear_node_memory_type(ctx->nid, ctx->mtype);
 	module_put(THIS_MODULE);
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 87feaa5a2b78..cb0fac9ddaad 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5402,4 +5402,19 @@ void map_anon_folio_pte_nopf(struct folio *folio, pte_t *pte,
 		struct vm_area_struct *vma, unsigned long addr,
 		bool uffd_wp);
 
+/**
+ * struct node_free_block - free buddy block held out of a node
+ * @page: base page
+ * @order: buddy order
+ */
+struct node_free_block {
+	struct page *page;
+	unsigned int order;
+};
+
+int collect_node_free_blocks(int nid, struct node_free_block *blocks,
+			     unsigned int max_blocks,
+			     unsigned long *nr_pages);
+void release_node_free_block(struct page *page, unsigned int order);
+
 #endif /* _LINUX_MM_H */
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 9be252fe6dd6..73461cd564f2 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -8111,3 +8111,80 @@ struct page *alloc_pages_nolock_noprof(gfp_t gfp_flags, int nid, unsigned int or
 	return page;
 }
 EXPORT_SYMBOL_GPL(alloc_pages_nolock_noprof);
+
+/**
+ * collect_node_free_blocks() - hold free blocks out of a node
+ * @nid: node to draw from
+ * @blocks: output array
+ * @max_blocks: capacity of @blocks
+ * @nr_pages: out, total pages held
+ *
+ * Return: number of blocks held, 0 if none.
+ */
+int collect_node_free_blocks(int nid, struct node_free_block *blocks,
+			     unsigned int max_blocks,
+			     unsigned long *nr_pages)
+{
+	struct zone *zone;
+	unsigned long pages = 0;
+	unsigned int n = 0;
+
+	*nr_pages = 0;
+	if (!max_blocks)
+		return 0;
+
+	for_each_populated_zone(zone) {
+		unsigned long flags;
+		unsigned int order, mt;
+
+		if (zone_to_nid(zone) != nid)
+			continue;
+
+		spin_lock_irqsave(&zone->lock, flags);
+		/* High orders first: one order-10 block covers 1024 pages. */
+		for (order = NR_PAGE_ORDERS; order-- > 0; ) {
+			struct free_area *area = &zone->free_area[order];
+
+			/* pcp migratypes only: skip HIGHATOMIC and ISOLATE. */
+			for (mt = 0; mt < MIGRATE_PCPTYPES; mt++) {
+				struct page *page;
+
+				page = get_page_from_free_area(area, mt);
+				while (page && n < max_blocks) {
+					del_page_from_free_list(page, zone,
+								order, mt);
+					blocks[n].page = page;
+					blocks[n].order = order;
+					n++;
+					pages += 1UL << order;
+					page = get_page_from_free_area(area,
+								       mt);
+				}
+				if (n >= max_blocks)
+					break;
+			}
+			if (n >= max_blocks)
+				break;
+		}
+		spin_unlock_irqrestore(&zone->lock, flags);
+
+		if (n >= max_blocks)
+			break;
+	}
+
+	*nr_pages = pages;
+	return n;
+}
+EXPORT_SYMBOL_GPL(collect_node_free_blocks);
+
+/**
+ * release_node_free_block() - return a held block
+ * @page: base page
+ * @order: buddy order
+ */
+void release_node_free_block(struct page *page, unsigned int order)
+{
+	free_one_page(page_zone(page), page, page_to_pfn(page), order,
+		      FPI_SKIP_REPORT_NOTIFY);
+}
+EXPORT_SYMBOL_GPL(release_node_free_block);

