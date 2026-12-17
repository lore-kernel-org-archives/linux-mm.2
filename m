Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC7C2606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FRWfkbL8
Received: by kanga.kvack.org (Postfix)
	id C6F8C6B05B7; Thu, 17 Dec 2026 05:49:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C47016B05B8; Thu, 17 Dec 2026 05:49:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5D326B05B9; Thu, 17 Dec 2026 05:49:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7E8286B05B7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:38 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DE7E21A0264
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:32 +0000 (UTC)
X-FDA: 85553153784.24.6455F25
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	by imf30.hostedemail.com (Postfix) with ESMTP id 63C4380002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:30 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=FRWfkbL8;
	spf=pass (imf30.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504570;
	b=mwssry7mueHsx+Yp6oBsSt6UTKswfRfau+fNT8JU1r4riFBUwClviJZU8BFIrpvbJsLUCR
	GIbb/2rfmWLVDvtJhC2JJ5HqWTKh8vTB3OMl5kY9eyJOlaQFM3BK4uEBNRj1qJXCU22vbo
	AlkoYhVz4W0isAnw1MXTcM5LtjVPZ7o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504570;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ka/cxW0jdHiO6yMdck4T/SGk2li5e7K3FHPWxXBtKLc=;
	b=IOtLn1AsViaPn6a417fmsyR7iQ0RleMr8bmmv0R4Rx4DP4u3xCR4c6NuacVr7xl8J52RwD
	ZsxAtlqqloLgZttp4DLESHbIaEk95d/UJx7Ytw0YY6AzncIPIr+5+odeRkB1AHSn4ZCMe6
	xGSzrkgTgwhBOo2ODQEmRvj0WNBVuag=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=FRWfkbL8;
	spf=pass (imf30.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104928epoutp03a699ba9d3ca07edd4295abf0f835631f~yBOGPeD3g0371803718epoutp03Y
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:28 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104928epoutp03a699ba9d3ca07edd4295abf0f835631f~yBOGPeD3g0371803718epoutp03Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504568;
	bh=ka/cxW0jdHiO6yMdck4T/SGk2li5e7K3FHPWxXBtKLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FRWfkbL8E3bRPPlrVbYj+9pIfJRYajD6C3Y0Td9puWEbNfRgApbYW0Nj2BRnn8XG0
	 78VSIwPU4L1iTY0Y58AxAhS6HavJit1XT9pVUYVr6kpWmWhup/AKNo19kvogwzDFpw
	 hiyYDcR2Ifid2/BtbHvpBOI+a5uIkPyHKnHQZHgc=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261217104927epcas5p2fd659c567c93194186b3c77000668a35~yBOF1zPv_0448104481epcas5p2x;
	Thu, 17 Dec 2026 10:49:27 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.90]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jqnbV56Bdz3hhT3; Thu, 17 Dec
	2026 10:49:26 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261217100656epcas5p30b6350eead3ef55f17a76ed37bca4009~yAo9lp18s0823608236epcas5p3i;
	Thu, 17 Dec 2026 10:06:56 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100654epsmtip1325959f35bea0d5ae1bd24356c687384~yAo8Ab0yA2944729447epsmtip1V;
	Thu, 17 Dec 2026 10:06:54 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 05/14] cxl/cram: add trim batching to the vendor
 interface
Date: Thu, 17 Dec 2026 23:23:44 +0530
Message-Id: <20261217175353.3734845-6-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100656epcas5p30b6350eead3ef55f17a76ed37bca4009
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100656epcas5p30b6350eead3ef55f17a76ed37bca4009
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100656epcas5p30b6350eead3ef55f17a76ed37bca4009@epcas5p3.samsung.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 63C4380002
X-Stat-Signature: ph5enjdrqqfzkepxc8umt71kyeq6azk9
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797504570-876242
X-HE-Meta: U2FsdGVkX19dPS74wWxqkBjaKzcebzVjfy5qroLLpez+heWx5lHcLJnJhvqRrmYCEWoKXRd3NsH1SdLwp4xR6BiuxLiVIwkwbgzWzM2MDoLSna29tSW+juGlePCa/jGhLnJJRi95LUZsh7Zl4Wu+7HLEIvZdpd3r+0w+eegR5ry3Mxvbf1cYe9qeYXTBwz8Yl9dbFya5Z9kCwn10dj76I3dmCbO5JMjc8RnK7LARQ/Epigw1BGPSnU6TIu62NLVBcgfv2oUetwU2Y6UuaPHLKB61C3ZLxr8v/g+LIVJCbf2kMvZALIKL9HDpRy8kGBJn3ZgJvXaKPV2Oi27+OQsPpxGCLKs50Q8NUkDPZVrzpjytXeyrB83xN+XzvlAfbmwCBw6oCu/HXdvDrVoIxMePP5xa9gUOd8uL9z/7ZJkBT2y9BJCiaSH46qHkOM3Gk8+MLCMVdUtQvBzxXtt4KS78OemAbNBpVcmJRJvwN66x1TOtwm+Vn/XMsTLzzjZGowQNB1hTpKccbreJcBB+nCSanwb35PbkHEZosKAEt7JHCMTYNURoqJ+9rb+NWrqFuAZ112QSCsIHC9OYvGjlNI7r5L5BiwuMcTgbKyrXs8SYtTOnwS4kzy6fzhdmZQDKnMhQxsUZG0vlW4xReNinqedPyfbitH5Enf/4BzYClIFL2qEh8SCQRRtKctxRYJSMWKtswaTSzIx2mz1rVg0lY4mEqOltxKgEfYTovQZcH7Dbwkl2unoPlHwb9dTbv6jUZzKiU0r68wgFpadQ0QKjaXQ6NlBIQG0Z01tFQHWtfu0PDphKdKA49oPlefuqlrJI3HYTJxLZnT6lwdwtIdsc2mV9i6BF/dQfuPIAMbZl09HsL2EujIvOGPWHWRkSA+apZmNx/EKGE/lqlKtHk0hsxi61qE1LLfVJHyhYwxo0JRtOR1EaeJiI1N7+2uGQwZz+C5CnSSvo8xqXKbKR0zMdoH0
 V8EPdHYu
 xS/waQjXP1WSQ1699XhBYtiD1e9ET7lLSpqa3ftFCVrpSMbHMGHh01shfUvvnNfKsGXrWeJYA6krr0qMsR/XmcGAHbnUMW4KpFR6eqdMqcymmUAJR4Vd6O2qZ+KDlDI510O+KkLP1edDF7KnguU3q+NgkomH7jiW2Z10a1p/2oAyj0mLs4g3fqRvAHuFZT+YgJCJ7l1Swhzx8Z3eFh5FPGOXrASvoCYbg+oKNMuYSsWm+UAE8xjnbt8TgcE66PCFJyHK2NqbYc5BXvXImCeIz6YbmfM2xdpbeEzYaRhBkLuoaBBMKhef7wsL9ucWAR9ELsuuL4A34ToBBLv9ivl5VgozqHiiZg1xIxRTDRnojZbnHqC+dJAA5uqDjMHhj8pQ5nvxNg/6UnHzic8hRw7NQ/iXZz6zrSSgMDYY8gXPne/O9S/s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Publish the trim interface in cram_vendor.h and add the helpers to
vendor.c. Vendors can describe trim spans with
struct cram_trim_range, install device limits with
cxl_cram_set_trim_limits(), and submit a batch with
cxl_cram_std_trim_batch().

Add trim_batch() and trim_status() to the vendor operations,
along with query_zratio() and query_zratio_configured() for
compression-ratio telemetry.

The CRAM core does not call the trim path yet; subsequent changes use
this interface.

Signed-off-by: Arun George <arun.george@samsung.com>
Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
---
 drivers/cxl/cram/cram.h   |   8 +++
 drivers/cxl/cram/vendor.c | 120 ++++++++++++++++++++++++++++++++++++++
 include/cxl/cram_vendor.h |  33 +++++++++++
 3 files changed, 161 insertions(+)

diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index d752c8fb3e8e..453874314227 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -28,6 +28,14 @@ struct cxl_cram_ctx {
 	int			nid;
 	struct range		range;
 
+	/* trim scheduling limits, installed by the vendor at probe */
+	unsigned int		max_batch_ranges;
+	unsigned int		max_trim_pages_per_range;
+
+	/* trim-buffer indices as of the last submitted batch */
+	u32			last_trim_rd;
+	u32			last_trim_wr;
+
 	/* node lifecycle */
 	struct node_private	np;
 	struct memory_dev_type	*mtype;
diff --git a/drivers/cxl/cram/vendor.c b/drivers/cxl/cram/vendor.c
index de16f5252348..680463c8b267 100644
--- a/drivers/cxl/cram/vendor.c
+++ b/drivers/cxl/cram/vendor.c
@@ -5,6 +5,9 @@
 
 #include <linux/module.h>
 #include <linux/device.h>
+#include <linux/slab.h>
+#include <linux/mm.h>
+#include <linux/minmax.h>
 #include <linux/xarray.h>
 #include <cxl/mailbox.h>
 #include <cxl/cram_vendor.h>
@@ -102,3 +105,120 @@ int cxl_cram_mbox(struct cxl_cram_ctx *ctx, u16 opcode,
 	return cxl_internal_send_cmd(ctx->cxl_mbox, &mbox_cmd);
 }
 EXPORT_SYMBOL_NS_GPL(cxl_cram_mbox, "CXL_CRAM");
+
+/**
+ * cxl_cram_dev() - the endpoint device backing this CRAM context
+ * @ctx: device context, valid for the lifetime of a vendor binding
+ *
+ * Vendors use this for logging and capability probing.
+ */
+struct device *cxl_cram_dev(struct cxl_cram_ctx *ctx)
+{
+	return ctx->cxlds->dev;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_dev, "CXL_CRAM");
+
+/*
+ * Standard trim wire format: a 16-bit count header followed by
+ * {HPA, opcode echo, page count} entries.  Vendors whose devices speak
+ * this layout pass their trim opcode to cxl_cram_std_trim_batch() and
+ * never build the payload themselves.
+ */
+struct cxl_cram_trim_entry {
+	__le64 page_addr;
+	__le32 opcode;
+	__le32 num_pages;
+} __packed;
+
+struct cxl_cram_trim_in {
+	__le16 num_trims;
+	struct cxl_cram_trim_entry ranges[];
+} __packed;
+
+struct cxl_cram_trim_out {
+	__le32 trim_buffer_rd;
+	__le32 trim_buffer_wr;
+} __packed;
+
+static unsigned int cxl_cram_trim_max_batch(const struct cxl_cram_ctx *ctx)
+{
+	unsigned int per_payload;
+
+	per_payload = (ctx->cxl_mbox->payload_size -
+		       sizeof(struct cxl_cram_trim_in)) /
+		      sizeof(struct cxl_cram_trim_entry);
+
+	return max_t(unsigned int, per_payload, 1);
+}
+
+/**
+ * cxl_cram_set_trim_limits() - install the device's trim limits
+ * @ctx: device context
+ * @max_ranges: device's maximum entries per trim command (0 = unknown)
+ * @max_pages_per_range: device's maximum pages per entry (0 = unknown)
+ *
+ * Further capped by the mailbox payload size.
+ */
+void cxl_cram_set_trim_limits(struct cxl_cram_ctx *ctx,
+			      unsigned int max_ranges,
+			      unsigned int max_pages_per_range)
+{
+	unsigned int batch = max_ranges ?: 1;
+
+	batch = min(batch, cxl_cram_trim_max_batch(ctx));
+
+	ctx->max_batch_ranges = max(batch, 1);
+	ctx->max_trim_pages_per_range = max_pages_per_range;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_set_trim_limits, "CXL_CRAM");
+
+/**
+ * cxl_cram_std_trim_batch() - submit one batch for trim
+ * @ctx: device context
+ * @opcode: the vendor's trim command opcode
+ * @ranges: trim spans
+ * @nr_ranges: number of entries; must be within the installed limits
+ */
+int cxl_cram_std_trim_batch(struct cxl_cram_ctx *ctx, u16 opcode,
+			    const struct cram_trim_range *ranges,
+			    unsigned int nr_ranges)
+{
+	struct cxl_cram_trim_in *hdr;
+	struct cxl_cram_trim_out out;
+	size_t payload_len;
+	unsigned int i;
+	int rc;
+
+	if (!nr_ranges || nr_ranges > ctx->max_batch_ranges)
+		return -EINVAL;
+
+	if (ctx->max_trim_pages_per_range)
+		for (i = 0; i < nr_ranges; i++)
+			if (ranges[i].nr_pages >
+			    ctx->max_trim_pages_per_range)
+				return -EINVAL;
+
+	payload_len = sizeof(*hdr) + nr_ranges * sizeof(hdr->ranges[0]);
+	hdr = kzalloc(payload_len, GFP_KERNEL);
+	if (!hdr)
+		return -ENOMEM;
+
+	hdr->num_trims = cpu_to_le16(nr_ranges);
+	for (i = 0; i < nr_ranges; i++) {
+		hdr->ranges[i].page_addr =
+			cpu_to_le64((u64)ranges[i].start_pfn << PAGE_SHIFT);
+		hdr->ranges[i].opcode = cpu_to_le32(opcode);
+		hdr->ranges[i].num_pages = cpu_to_le32(ranges[i].nr_pages);
+	}
+
+	rc = cxl_cram_mbox(ctx, opcode, hdr, payload_len, &out,
+			   sizeof(out), sizeof(out));
+	kfree(hdr);
+	if (!rc) {
+		WRITE_ONCE(ctx->last_trim_rd, le32_to_cpu(out.trim_buffer_rd));
+		WRITE_ONCE(ctx->last_trim_wr, le32_to_cpu(out.trim_buffer_wr));
+	}
+
+	return rc;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_std_trim_batch, "CXL_CRAM");
diff --git a/include/cxl/cram_vendor.h b/include/cxl/cram_vendor.h
index 51dbcf4e4f21..daffb88d9102 100644
--- a/include/cxl/cram_vendor.h
+++ b/include/cxl/cram_vendor.h
@@ -3,6 +3,8 @@
  * Registration API for CRAM device vendor drivers.
  *
  * A vendor registers device-specific callbacks by PCI vendor:device ID.
+ * The core creates the per-device context and dispatches to the callbacks.
+ * Vendor code uses only this header, not the core's private header.
  */
 
 #ifndef _CXL_CRAM_VENDOR_H
@@ -11,8 +13,19 @@
 #include <linux/types.h>
 
 struct cxl_cram_ctx;
+struct device;
 struct module;
 
+/**
+ * struct cram_trim_range - one contiguous span to trim, in kernel pfns
+ * @start_pfn: first pfn of the span
+ * @nr_pages: length of the span in pages
+ */
+struct cram_trim_range {
+	unsigned long	start_pfn;
+	unsigned int	nr_pages;
+};
+
 /**
  * struct cxl_cram_vendor_ops - vendor callbacks for one device
  * @owner: module owning these ops
@@ -21,7 +34,11 @@ struct module;
  * @device_id: PCI device ID of the endpoint
  * @probe: bind to the device and return a vendor cookie
  * @remove: optional; free the vendor cookie
+ * @trim_batch: optional; submit one trim command for @nr_ranges spans
+ * @trim_status: optional; report trim-buffer read/write indices
  * @query_capacity: required; free backing in 4KB pages, 0 if unknown
+ * @query_zratio: optional; runtime compression ratio, 0 if unknown
+ * @query_zratio_configured: optional; configured compression ratio
  */
 struct cxl_cram_vendor_ops {
 	struct module *owner;
@@ -31,7 +48,15 @@ struct cxl_cram_vendor_ops {
 
 	int (*probe)(struct cxl_cram_ctx *ctx, void **vendor_data);
 	void (*remove)(void *vendor_data);
+
+	int (*trim_batch)(void *vendor_data,
+			  const struct cram_trim_range *ranges,
+			  unsigned int nr_ranges);
+	int (*trim_status)(void *vendor_data, u32 *rd, u32 *wr);
+
 	u64 (*query_capacity)(void *vendor_data);
+	u64 (*query_zratio)(void *vendor_data);
+	u64 (*query_zratio_configured)(void *vendor_data);
 };
 
 int cxl_cram_vendor_register(const struct cxl_cram_vendor_ops *ops);
@@ -42,4 +67,12 @@ int cxl_cram_mbox(struct cxl_cram_ctx *ctx, u16 opcode,
 		  const void *in, size_t size_in,
 		  void *out, size_t size_out, size_t min_out);
 
+struct device *cxl_cram_dev(struct cxl_cram_ctx *ctx);
+void cxl_cram_set_trim_limits(struct cxl_cram_ctx *ctx,
+			      unsigned int max_ranges,
+			      unsigned int max_pages_per_range);
+int cxl_cram_std_trim_batch(struct cxl_cram_ctx *ctx, u16 opcode,
+			    const struct cram_trim_range *ranges,
+			    unsigned int nr_ranges);
+
 #endif /* _CXL_CRAM_VENDOR_H */

