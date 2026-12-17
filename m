Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF51F606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=WHCaHfLN
Received: by kanga.kvack.org (Postfix)
	id 6064F6B05B2; Thu, 17 Dec 2026 05:49:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B6EE6B05B3; Thu, 17 Dec 2026 05:49:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D1856B05B4; Thu, 17 Dec 2026 05:49:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 17D7D6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:18 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 83D1D12027D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:12 +0000 (UTC)
X-FDA: 85553152944.05.93E4C7B
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	by imf01.hostedemail.com (Postfix) with ESMTP id BF62140008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:09 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=WHCaHfLN;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf01.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504550;
	b=Hp8T7Cm2art1Y/JewF2eYfM2IQGWcVjr9zEAITe4BS+GUOUgCkl4YR8O5u/AdesZE4bko7
	BaZXOKPrJOtYj2f+7dPionDejcDj2q7fMeT0DFTVHoaPl1TSidAqe2bKtLZl5xnYMqW87k
	YGdl/ZvwQwa19sAL9/HP1lIoG06qYeo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504550;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M752E1Wh37IM+i2epA/ieRqZ/fbpbFCoUjLKh/9YDZ8=;
	b=FhCZsQxa8ROx809l9zZOckBKWdmXcKPUn55YoWAUzDGtJIEkf21wpBhemhGDvB2sC51wK/
	Z9KwTYYFAxnGwsNtUT0dysOQw09MAnUBBnpiFXoZQIFWgmQqN5qb+H21JFHO6p0rkyqJUm
	RfTEsLp/EQcr3K6vd7a6sA7xrW+De+o=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=WHCaHfLN;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf01.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104906epoutp04ff9692dfd4b0797702f5f4ef8c7e6524~yBNyb0uj21128011280epoutp04j
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:06 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104906epoutp04ff9692dfd4b0797702f5f4ef8c7e6524~yBNyb0uj21128011280epoutp04j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504546;
	bh=M752E1Wh37IM+i2epA/ieRqZ/fbpbFCoUjLKh/9YDZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WHCaHfLNnrfK6A2Y0f9OneimGbdSWD18Fc4JzOL1khNE3AbcWWzZUx6YxBqzGGfDy
	 I1lBMdA/D0LUCsAFKPhf71VUy3C+X/r+OKDXRGEnR4WxWEZYAXd419c3rgwbTG+zvF
	 HwiQ6lBtaNPd/mWXeBxoS2GJJkgPbCzvr6qtfIbQ=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261217104906epcas5p209c6e4562c756a38732f9d6b9133335a~yBNyAdqVo2863028630epcas5p2r;
	Thu, 17 Dec 2026 10:49:06 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.93]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jqnb54NTLz6B9m9; Thu, 17 Dec
	2026 10:49:05 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261217100646epcas5p34a6ddcee10f34a674a0c4c6677ff59a9~yAo0tUKao3128831288epcas5p3Z;
	Thu, 17 Dec 2026 10:06:46 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100644epsmtip10580aab3f9870bc337a33cf7d2e879e8~yAozI8Fq-2996129961epsmtip1G;
	Thu, 17 Dec 2026 10:06:44 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 01/14] cxl/cram: introduce CRAM core driver and add
 detection
Date: Thu, 17 Dec 2026 23:23:40 +0530
Message-Id: <20261217175353.3734845-2-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100646epcas5p34a6ddcee10f34a674a0c4c6677ff59a9
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100646epcas5p34a6ddcee10f34a674a0c4c6677ff59a9
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100646epcas5p34a6ddcee10f34a674a0c4c6677ff59a9@epcas5p3.samsung.com>
X-Rspamd-Queue-Id: BF62140008
X-Stat-Signature: y1r4ygwiuxgfonpo63fexefowgycy357
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797504549-937279
X-HE-Meta: U2FsdGVkX19fWyCZ4y68aauYqqh9Fy3wQ9P0M6iATtIzjeqbQ2bAYu+oYW1xXDzkHGZLTd1qPx9CzIXLG50W5FQnOMK4hoI8VGLv7fMa0X9pkNnmht1tr5zhilz8IMKa4zEEOuBa+wwzJxS7w7hpkg8xhv1dr+vK/yMM9vWg0I8XGvOM5y8uFab7dteaMFAHDZj2OvUWU07gsKIuOOAxtjC4/jutRT9utsn71yVSKQ4QuKANBq7g0F//neE2P5CayOx8mja9RvKxMZk61Pnb7CDaU4k1lc6CreB5uLNISG86ckTCTl3SVO3m2C25DmWJ2Cwgr9EO8UvWQ47nV6e2ugTFhJo3EKb4tlsifPM3gN3LuEvqqRFRhltVSlLpsIkyKCGCYM91jdMmqyBVr17KAl/OZp1VqbklqNIPSf0oW7S4Vjf9fOpZOio1jVLONgWtmWOugzhJqIcIL/AU86JW/XmwWmudDzHq3o6POBAR8/PAPcSyFCdjfElfjkmsMayxHOHJsoTxkQgEcuNoMhwo7uuXCSP3ylO+HfeC9ZmR7DjEaPGynS/j2gc4FZKGjoYC4KBkPDV+2fGYu4/PQ8ZOniN1nc5I/oUigOEV5zVsPNujXEpRVrSYcS9wr+aej+Os1Wh4Ytyvtbr5WQvbWoviQxqg0U0mDu+4+aikXSk+8ofgSYUIUArSIA2MPyzqq35Rxy0ANZFblDkzKlMd0Z/cyfl5NP1BPIOwgIwrrgPLstIRy/+o1Sd+lTgAPG6f4ZhVOuK75G+hhmXJz5qroHC3mrFomcX62yTO0aKhXRML79QKTehFFzEmFt4AowaHJCdZULbTwGxV9/w+rPMLI6mQq1MoHv+zlDzNi5X6LXkeAde9xlBuy24sWehJ6JWpokYBhDwSuA5FaBS3cdgDJKpWo9a1wTNhVk95Bwjn+i0Q7NVE/YRFzWX8AC7ClI8GPv31cAo4JKkeVXEheOmEwTZ
 9POtWOF5
 P3CjFv2g0wWz0xXhuAMUIhcOWM3I0Oj5Kb5cXULdWNXQZI628vytfR4F8+a8sm6Qd1/afWmXvJ82ZtgcpEEgopqReIeL1osuzZHB4y9grs+YIpWmIleo9gOz0LJ8yEvTFlOuUuZ8Cf+Zn2/tWF+h1/PsUPqvXvfjEKQZFs5WcQz0FUskqjuFUqI3B4lunLhDxrmn3g5mAwjtkcOiP2weM8YjuDQQmSUncFgE0YWhxBLO7DgXpntSTN2BHpVfeiWAdluR7+vrP7fYBkkUmFhaBPX/gn3sbSk/Bgqha3T7wmVqJ8AsCI8T7S8/kUvCMYWy6EBnfWI+xUVNDTfLT8EX1sqm31KPwBYglsPADttb3jx79WjU/mP8QAjlGC0wttjTBj0nmzWfNUpr/QSj0sasM+tqTO1kSFddGICvLNMlxYXzFeckq+bnkiM6mPPfFs/9Obi8sfDLn/9EW+XQaYvxWes4jGTq3C4JVjcJs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a CRAM core driver that takes ownership of a CXL Compressed RAM
(CRAM) region when a matching vendor driver binds. It otherwise leaves
it as DAX in the normal enumeration sequence. The CRAM core provides
the vendor registration infra, mailbox helpers, and probe/teardown.

Detection is done through the auxiliary bus at region probe. It should
ideally be done through CDAT DSMAS entries where the CRAM region is
indicated though specific bits. But none such support is standardized
yet. So falling back to auxilary bus method.

Adds a config option CONFIG_CXL_CRAM to enable/disable CRAM feature.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/Kconfig       |   2 +
 drivers/cxl/Makefile      |   3 +
 drivers/cxl/core/region.c |  53 +++++++++++++
 drivers/cxl/cram/Kconfig  |  16 ++++
 drivers/cxl/cram/Makefile |   5 ++
 drivers/cxl/cram/cram.c   | 153 ++++++++++++++++++++++++++++++++++++++
 drivers/cxl/cram/cram.h   |  35 +++++++++
 drivers/cxl/cram/vendor.c | 104 ++++++++++++++++++++++++++
 include/cxl/cram_vendor.h |  43 +++++++++++
 9 files changed, 414 insertions(+)
 create mode 100644 drivers/cxl/cram/Kconfig
 create mode 100644 drivers/cxl/cram/Makefile
 create mode 100644 drivers/cxl/cram/cram.c
 create mode 100644 drivers/cxl/cram/cram.h
 create mode 100644 drivers/cxl/cram/vendor.c
 create mode 100644 include/cxl/cram_vendor.h

diff --git a/drivers/cxl/Kconfig b/drivers/cxl/Kconfig
index 80aeb0d556bd..62790febcb9b 100644
--- a/drivers/cxl/Kconfig
+++ b/drivers/cxl/Kconfig
@@ -243,4 +243,6 @@ config CXL_ATL
 	depends on CXL_REGION
 	depends on ACPI_PRMT && AMD_NB
 
+source "drivers/cxl/cram/Kconfig"
+
 endif
diff --git a/drivers/cxl/Makefile b/drivers/cxl/Makefile
index 2caa90fa4bf2..a17737b0b559 100644
--- a/drivers/cxl/Makefile
+++ b/drivers/cxl/Makefile
@@ -2,12 +2,15 @@
 
 # Order is important here for the built-in case:
 # - 'core' first for fundamental init
+# - 'cram' next so that its aux driver could be checked and falls back
+#   when nobody claims it
 # - 'port' before platform root drivers like 'acpi' so that CXL-root ports
 #   are immediately enabled
 # - 'mem' and 'pmem' before endpoint drivers so that memdevs are
 #   immediately enabled
 # - 'pci' last, also mirrors the hardware enumeration hierarchy
 obj-y += core/
+obj-$(CONFIG_CXL_CRAM) += cram/
 obj-$(CONFIG_CXL_PORT) += cxl_port.o
 obj-$(CONFIG_CXL_ACPI) += cxl_acpi.o
 obj-$(CONFIG_CXL_PMEM) += cxl_pmem.o
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 1e211542b6b6..3410782ccfed 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -4,6 +4,7 @@
 #include <linux/genalloc.h>
 #include <linux/debugfs.h>
 #include <linux/device.h>
+#include <linux/auxiliary_bus.h>
 #include <linux/module.h>
 #include <linux/memory.h>
 #include <linux/slab.h>
@@ -4190,6 +4191,50 @@ static bool cxl_region_has_memdev_attach(struct cxl_region *cxlr)
 	return false;
 }
 
+#ifdef CONFIG_CXL_CRAM
+/*
+ * Attempt CRAM creation on a CXL Region.
+ *
+ * The CRAM core creates a "cxl.cram" auxiliary device and binds its
+ * driver synchronously. Return: 1 if CRAM claimed the region, 0 if not,
+ * or -errno on errors.
+ */
+static int cxl_region_claim_cram(struct cxl_region *cxlr)
+{
+	struct auxiliary_device *auxdev;
+	bool bound;
+
+	auxdev = auxiliary_device_create(&cxlr->dev, "cxl", "cram", cxlr,
+					 cxlr->id);
+	if (!auxdev) {
+		dev_dbg(&cxlr->dev, "cxl.cram aux create failed\n");
+		return 0;
+	}
+
+	device_lock(&auxdev->dev);
+	bound = device_is_bound(&auxdev->dev);
+	device_unlock(&auxdev->dev);
+
+	if (!bound) {
+		auxiliary_device_destroy(auxdev);
+		dev_dbg(&cxlr->dev, "no CRAM driver bound\n");
+		return 0;
+	}
+
+	if (devm_add_action_or_reset(&cxlr->dev,
+				     auxiliary_device_destroy, auxdev))
+		return -ENOMEM;
+
+	return 1;
+}
+#else
+static int cxl_region_claim_cram(struct cxl_region *cxlr)
+{
+	(void)cxlr;
+	return 0;
+}
+#endif
+
 static int cxl_region_probe(struct device *dev)
 {
 	struct cxl_region *cxlr = to_cxl_region(dev);
@@ -4247,6 +4292,14 @@ static int cxl_region_probe(struct device *dev)
 					p->res->start, p->res->end, cxlr,
 					is_system_ram) > 0)
 			return 0;
+
+		if (IS_ENABLED(CONFIG_CXL_CRAM)) {
+			int claimed = cxl_region_claim_cram(cxlr);
+
+			if (claimed > 0)  /* claimed */
+				return 0;
+			/* Fall back on unclaimed or errors */
+		}
 		return devm_cxl_add_dax_region(cxlr);
 	default:
 		dev_dbg(&cxlr->dev, "unsupported region mode: %d\n",
diff --git a/drivers/cxl/cram/Kconfig b/drivers/cxl/cram/Kconfig
new file mode 100644
index 000000000000..b69de1acf2a2
--- /dev/null
+++ b/drivers/cxl/cram/Kconfig
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config CXL_CRAM
+	bool "CXL: CRAM compressed memory core driver"
+	depends on CXL_REGION
+	depends on CXL_MEM
+	select AUXILIARY_BUS
+	help
+	  Core driver for CXL Type-3 compressed-memory (CRAM) devices.
+
+	  The CXL core offers each CXL RAM region to this driver through a
+	  "cxl.cram" auxiliary device.  When a CRAM vendor driver claims the
+	  device, CRAM owns the region; otherwise the normal enumeration
+          continues.
+
+	  Say Y to include CRAM support.  Device-specific support is
+	  provided by vendor drivers selected separately.
diff --git a/drivers/cxl/cram/Makefile b/drivers/cxl/cram/Makefile
new file mode 100644
index 000000000000..2efe1d7f8048
--- /dev/null
+++ b/drivers/cxl/cram/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0
+ccflags-y += -I$(srctree)/drivers/cxl
+
+obj-$(CONFIG_CXL_CRAM) += cxl_cram.o
+cxl_cram-y := cram.o vendor.o
diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
new file mode 100644
index 000000000000..cbe728d2fd40
--- /dev/null
+++ b/drivers/cxl/cram/cram.c
@@ -0,0 +1,153 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * cram.c - core driver for CXL compressed-memory (CRAM) devices
+ *
+ * The CXL core offers each CXL RAM region to this driver through a
+ * "cxl.cram" auxiliary device.  A CRAM vendor driver claims the device
+ * when the endpoint's PCI vendor:device ID matches a registered ops
+ * table; if nothing claims it, the CXL core continues regular enumeration.
+ *
+ * This driver owns the per-device context and dispatches to the vendor
+ * callbacks.  Device-specific mailbox commands are implemented by vendor
+ * drivers, which register a struct cxl_cram_vendor_ops against the
+ * endpoint's PCI vendor:device ID.
+ */
+
+#include <linux/module.h>
+#include <linux/device.h>
+#include <linux/slab.h>
+#include <linux/auxiliary_bus.h>
+#include <linux/pci.h>
+#include <linux/numa.h>
+#include <cxl/cxl.h>
+#include <cxl/cram_vendor.h>
+#include "cxl.h"
+#include "cxlmem.h"
+#include "cram.h"
+
+static struct auxiliary_driver cxl_cram_driver;
+
+void cxl_cram_attach_pending(void)
+{
+	int rc = driver_attach(&cxl_cram_driver.driver);
+
+	if (rc < 0)
+		pr_debug("cxl_cram: attach pass reported %d\n", rc);
+}
+
+static int cxl_cram_probe(struct auxiliary_device *auxdev,
+			  const struct auxiliary_device_id *id)
+{
+	struct cxl_region *cxlr = auxdev->dev.platform_data;
+	struct cxl_region_params *p = &cxlr->params;
+	const struct cxl_cram_vendor_ops *vops;
+	struct cxl_endpoint_decoder *cxled;
+	struct cxl_dev_state *cxlds;
+	struct cxl_cram_ctx *ctx;
+	struct pci_dev *pdev;
+	int nid, rc;
+
+	/* Support only one target for now. */
+	if (p->nr_targets != 1)
+		return -ENXIO;
+
+	cxled = p->targets[0];
+	cxlds = cxled_to_memdev(cxled)->cxlds;
+	if (!dev_is_pci(cxlds->dev))
+		return -ENODEV;
+	pdev = to_pci_dev(cxlds->dev);
+
+	vops = cxl_cram_vendor_lookup(pdev->vendor, pdev->device);
+	if (!vops) {
+		dev_dbg(&auxdev->dev,
+			"no CRAM vendor driver for %04x:%04x\n",
+			pdev->vendor, pdev->device);
+		return -ENODEV;
+	}
+
+	if (!try_module_get(vops->owner))
+		return -ENODEV;
+
+	nid = phys_to_target_node(cxlr->hpa_range.start);
+	if (nid == NUMA_NO_NODE) {
+		dev_err(&auxdev->dev, "no NUMA node for region HPA %pra\n",
+			&cxlr->hpa_range);
+		rc = -ENXIO;
+		goto err_module;
+	}
+
+	ctx = kzalloc_obj(*ctx, GFP_KERNEL);
+	if (!ctx) {
+		rc = -ENOMEM;
+		goto err_module;
+	}
+
+	ctx->cxlr = cxlr;
+	ctx->cxlds = cxlds;
+	ctx->cxl_mbox = &cxlds->cxl_mbox;
+	ctx->nid = nid;
+	ctx->range = cxlr->hpa_range;
+	ctx->vops = vops;
+
+	rc = vops->probe(ctx, &ctx->vendor_data);
+	if (rc) {
+		dev_err(&auxdev->dev, "vendor probe failed: %d\n", rc);
+		goto err_free;
+	}
+
+	dev_set_drvdata(&auxdev->dev, ctx);
+	dev_info(&auxdev->dev,
+		 "CRAM core bound: vendor %s, nid=%d, range=%pra\n",
+		 vops->name, nid, &ctx->range);
+	return 0;
+
+err_free:
+	kfree(ctx);
+err_module:
+	module_put(vops->owner);
+	return rc;
+}
+
+static void cxl_cram_remove(struct auxiliary_device *auxdev)
+{
+	struct cxl_cram_ctx *ctx = dev_get_drvdata(&auxdev->dev);
+
+	if (!ctx)
+		return;
+
+	if (ctx->vops->remove)
+		ctx->vops->remove(ctx->vendor_data);
+	module_put(ctx->vops->owner);
+	dev_info(&auxdev->dev, "CRAM core unbound from node %d\n", ctx->nid);
+	kfree(ctx);
+	dev_set_drvdata(&auxdev->dev, NULL);
+}
+
+static const struct auxiliary_device_id cxl_cram_id_table[] = {
+	{ .name = "cxl.cram" },
+	{},
+};
+MODULE_DEVICE_TABLE(auxiliary, cxl_cram_id_table);
+
+static struct auxiliary_driver cxl_cram_driver = {
+	.name = "cram",
+	.probe = cxl_cram_probe,
+	.remove = cxl_cram_remove,
+	.id_table = cxl_cram_id_table,
+};
+
+static int __init cxl_cram_init(void)
+{
+	return auxiliary_driver_register(&cxl_cram_driver);
+}
+
+static void __exit cxl_cram_exit(void)
+{
+	auxiliary_driver_unregister(&cxl_cram_driver);
+}
+module_init(cxl_cram_init);
+module_exit(cxl_cram_exit);
+
+MODULE_DESCRIPTION("CXL: CRAM compressed memory core driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("CXL");
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
new file mode 100644
index 000000000000..134e7054a452
--- /dev/null
+++ b/drivers/cxl/cram/cram.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * cram.h - internal shared state for the CRAM core driver
+ */
+
+#ifndef _CXL_CRAM_INTERNAL_H
+#define _CXL_CRAM_INTERNAL_H
+
+#include <linux/types.h>
+#include <linux/range.h>
+#include <cxl/cxl.h>
+#include "cxl.h"
+#include "cxlmem.h"
+
+struct cxl_cram_vendor_ops;
+
+/* Per-device CRAM driver context. */
+struct cxl_cram_ctx {
+	struct cxl_region	*cxlr;
+	struct cxl_dev_state	*cxlds;
+	struct cxl_mailbox	*cxl_mbox;
+	const struct cxl_cram_vendor_ops *vops;
+	void			*vendor_data;
+
+	int			nid;
+	struct range		range;
+};
+
+/* vendor lookup */
+const struct cxl_cram_vendor_ops *cxl_cram_vendor_lookup(u16 vendor_id,
+							 u16 device_id);
+/* Helper to make sure that cram is attached after vendor registration */
+void cxl_cram_attach_pending(void);
+
+#endif /* _CXL_CRAM_INTERNAL_H */
diff --git a/drivers/cxl/cram/vendor.c b/drivers/cxl/cram/vendor.c
new file mode 100644
index 000000000000..de16f5252348
--- /dev/null
+++ b/drivers/cxl/cram/vendor.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * vendor.c - CRAM vendor interface
+ */
+
+#include <linux/module.h>
+#include <linux/device.h>
+#include <linux/xarray.h>
+#include <cxl/mailbox.h>
+#include <cxl/cram_vendor.h>
+#include "cxl.h"
+#include "cxlmem.h"
+#include "cram.h"
+
+/* Vendor registry, keyed by (vendor_id << 16) | device_id. */
+static DEFINE_XARRAY(cxl_cram_vendors);
+static DEFINE_MUTEX(cxl_cram_vendors_lock);
+
+/**
+ * cxl_cram_vendor_register() - publish vendor ops for a device
+ * @ops: callback table; @probe is required.
+ *
+ * Registering triggers a driver_attach() so a vendor that registers
+ * after the core already probed (and rejected) its auxdev gets the
+ * device re-probed.
+ */
+int cxl_cram_vendor_register(const struct cxl_cram_vendor_ops *ops)
+{
+	unsigned long key;
+	int rc;
+
+	if (!ops || !ops->name || !ops->probe)
+		return -EINVAL;
+
+	key = (unsigned long)ops->vendor_id << 16 | ops->device_id;
+
+	mutex_lock(&cxl_cram_vendors_lock);
+	rc = xa_insert(&cxl_cram_vendors, key, (void *)ops, GFP_KERNEL);
+	mutex_unlock(&cxl_cram_vendors_lock);
+
+	if (!rc)
+		cxl_cram_attach_pending();
+
+	return rc;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_vendor_register, "CXL_CRAM");
+
+/**
+ * cxl_cram_vendor_unregister() - remove a vendor ops table
+ * @ops: the table passed to cxl_cram_vendor_register()
+ */
+void cxl_cram_vendor_unregister(const struct cxl_cram_vendor_ops *ops)
+{
+	unsigned long key;
+
+	if (!ops)
+		return;
+
+	key = (unsigned long)ops->vendor_id << 16 | ops->device_id;
+
+	mutex_lock(&cxl_cram_vendors_lock);
+	xa_erase(&cxl_cram_vendors, key);
+	mutex_unlock(&cxl_cram_vendors_lock);
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_vendor_unregister, "CXL_CRAM");
+
+/* Look up the ops for an endpoint. */
+const struct cxl_cram_vendor_ops *
+cxl_cram_vendor_lookup(u16 vendor_id, u16 device_id)
+{
+	unsigned long key = (unsigned long)vendor_id << 16 | device_id;
+
+	return xa_load(&cxl_cram_vendors, key);
+}
+
+/**
+ * cxl_cram_mbox() - execute one mailbox command on the bound device
+ * @ctx: device context
+ * @opcode: vendor command opcode
+ * @in: input payload (may be NULL)
+ * @size_in: size of @in, in bytes (may be 0)
+ * @out: output buffer
+ * @size_out: size of @out, in bytes; the device may return less
+ * @min_out: minimum output size the vendor expects on success
+ *
+ * Thin wrapper over the CXL mailbox transport for vendor drivers.
+ * Return: 0 on success, -errno otherwise.
+ */
+int cxl_cram_mbox(struct cxl_cram_ctx *ctx, u16 opcode,
+		  const void *in, size_t size_in,
+		  void *out, size_t size_out, size_t min_out)
+{
+	struct cxl_mbox_cmd mbox_cmd = {
+		.opcode = opcode,
+		.payload_in = (void *)in,
+		.size_in = size_in,
+		.payload_out = out,
+		.size_out = size_out,
+		.min_out = min_out,
+	};
+
+	return cxl_internal_send_cmd(ctx->cxl_mbox, &mbox_cmd);
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_mbox, "CXL_CRAM");
diff --git a/include/cxl/cram_vendor.h b/include/cxl/cram_vendor.h
new file mode 100644
index 000000000000..febadd389efc
--- /dev/null
+++ b/include/cxl/cram_vendor.h
@@ -0,0 +1,43 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Registration API for CRAM device vendor drivers.
+ *
+ * A vendor registers device-specific callbacks by PCI vendor:device ID.
+ */
+
+#ifndef _CXL_CRAM_VENDOR_H
+#define _CXL_CRAM_VENDOR_H
+
+#include <linux/types.h>
+
+struct cxl_cram_ctx;
+struct module;
+
+/**
+ * struct cxl_cram_vendor_ops - vendor callbacks for one device
+ * @owner: module owning these ops
+ * @name: vendor name
+ * @vendor_id: PCI vendor ID of the endpoint
+ * @device_id: PCI device ID of the endpoint
+ * @probe: bind to the device and return a vendor cookie
+ * @remove: optional; free the vendor cookie
+ */
+struct cxl_cram_vendor_ops {
+	struct module *owner;
+	const char *name;
+	u16 vendor_id;
+	u16 device_id;
+
+	int (*probe)(struct cxl_cram_ctx *ctx, void **vendor_data);
+	void (*remove)(void *vendor_data);
+};
+
+int cxl_cram_vendor_register(const struct cxl_cram_vendor_ops *ops);
+void cxl_cram_vendor_unregister(const struct cxl_cram_vendor_ops *ops);
+
+/* Execute one mailbox command on the bound device. */
+int cxl_cram_mbox(struct cxl_cram_ctx *ctx, u16 opcode,
+		  const void *in, size_t size_in,
+		  void *out, size_t size_out, size_t min_out);
+
+#endif /* _CXL_CRAM_VENDOR_H */

