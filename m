Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA9AA606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=l3d2Jzq0
Received: by kanga.kvack.org (Postfix)
	id F1E186B05D4; Wed, 16 Dec 2026 05:11:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF5A06B05D5; Wed, 16 Dec 2026 05:11:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0C0D6B05D6; Wed, 16 Dec 2026 05:11:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 883866B05D4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:11:04 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CFEECC0978
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:11:03 +0000 (UTC)
X-FDA: 85549428006.29.E9A58AD
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	by imf11.hostedemail.com (Postfix) with ESMTP id A6B914000D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:11:01 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=l3d2Jzq0;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf11.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415862;
	b=Y9l6GyZhftUES7H1vqdVsx/L9w02vICUyma82c3vVqPGuIYiCoVw1IVDlhT/f0Qz3YXF6/
	EW1jrTll8y5xnal3YzVFguVZyLQLhIbKsBeedJQmNn25+FHjvanN+ROShTu++oXuKH+yFx
	EPdUdD2OyXUjytOXo9T/VS9nUUiTlRY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415861;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3PwQgUP5kjd3odBNLydufYHnietehqgx5l8IREDPVTM=;
	b=VpsTSLgTrdwxWY5Chpl7q5R8LXKis3HeI3NexA5IBlmvf79vUq4wiIJL7niDMU0rvago99
	To1rDHH+ka1xDmabXAz2PQUnPdt9mqOTaXhsey2M9f0/zIiakcYlYfp3xm6gMGvSxvNFr1
	QnHhKoelz4IXCM9KcrBq9YKEjRTThUQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=l3d2Jzq0;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf11.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415861; x=1828951861;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3PwQgUP5kjd3odBNLydufYHnietehqgx5l8IREDPVTM=;
  b=l3d2Jzq01D97SK+qL8ekF7hePtLu33+cBOCyRpYnJrrUw1b4khwBTvNn
   hr/YPGleUDHaZA8Crq/qbvpYXH8IRHpGXzYvhpfQw2z19GCCJ1W4MjA64
   PHK9j+rhNW74cBs4E0OBYGMYNNB4SXnD7bAaMJ7YUYQ6OPXXPhVq0WRrj
   gEp208zmgNrj445dLuDed0m03fuEUqKksDDwmNjrZpOVKqI6WQtTognHf
   bk2P+zA5KQH9e9BerPDxMUzVLRzhHeEp8tfC6zlKZCoPVyIgdBO7rPElT
   pccUmZWeffJXU+qV38fq65JVJG97Df0C+CXeTsZ+ZvGsOIQbVJHwQJG7m
   A==;
X-CSE-ConnectionGUID: bl9FCa06SnamjUTdlGiKJA==
X-CSE-MsgGUID: t+OTrIqeSkOZetvOgtUk7A==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37193819"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:11:00 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:11520]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 64849dcb-db45-4513-8f9c-e5110d0fd2f0; Wed, 16 Dec 2026 10:11:00 +0000 (UTC)
X-Farcaster-Flow-ID: 64849dcb-db45-4513-8f9c-e5110d0fd2f0
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:10:59 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:10:55 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 26/40] nitro_enclaves: Donate a bitmap page per multiplexed vector
Date: Wed, 16 Dec 2026 09:55:02 +0000
Message-ID: <250a9f32dd8df1d90f779d01dc544d8d0c9f1041.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: asm78ci3oitmscaf9c5zbauwbardryc3
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A6B914000D
X-HE-Tag: 1797415861-333756
X-HE-Meta: U2FsdGVkX1/HIPcjyd1d7tRoBEVtiol0OZO1W+0NyXZ3Wy6B14pNh25BZ3vQ4fd4uUi3FUxpSiCaaHKisOZ/gyxaPxf6yqOTxVy9/eke6QWvgC1nJ+po0KApWgEAUeKV0Xs7cdbwa4oc1stV0QBOEuCQfiv+unrFw/Cz1g2MjzEWwZz8CfJnTKzUgSpNN8DbejVF+9yOJ8Y3DxNQe54WLPd2B8S+IpSQR4yiSBZMglSJ0N2xzMEvZTrIWOwUPfT5M9h/ds38wbb+2b2Y47hF59kk8kpmMGNw6tk4GYkLDQLDP1OOw048IHqJy0qcbJBQnAmjPo2WCS95vaLICAFd6ZalfB5YDl71czlJc5+kTTLFX5iZtKtWTgkYluVpN45M7GjhaBruoPpygsiVuF2QTwMsejLCdkVcM6y0rAIlYGtNWWpN/c4XVhPYBK3K052v97utcaVtWmihqXMbJU3ic7XdJkcsoCtv5FfHF+VDjiXObNP/edF/dYtTezj3oSOsJqdti9n6rby4kaL/RxVuSjievFU+8F8JbVHZatZBPmlPkK+o1r2dw1mzbcdbgV72Uf9Z9GZ/7svMv9tbh2L2r66f7xWAYkX42J1GGQe1b0mMI2tOffY5JdkjbRirVdodgUjs8uaY8dRfQYcL2bLC1CGCZ4JaGOmoCTJjOrnbTmqdRDAuit0+/0mv017oYntVOzeI4rknp7CwUjI8BgFaP3vbp8bwu906T2fIRDvDE4HUYOUBHiE5SQoGlDYI9SPNEOy06pqsfyxEU81GCoOcL98gWiA1hnNJ11Py+irXZJHnwEoCrAs0rhIqHDunAbMG8ttaQxERbKjF3Z8v0m0dw+0jvyEgUdgXXgIpVuZWl3rleTyj82+XDIyRWSdMiXVGBgso//DJWzElD3FduOVWD8xnMl3gPbpc3cTqbOhqXJ7N1vfxOiOM680q2lHk5NjbWt4j04jUpihfUoADic8
 6iJYhP1F
 6iPBZNE4o8r/PDFcXkpBouvkMGIUtZQmvDc75qcARmtEUfZ1zaTCBjAte13+/EzWQHfduA+fvm9nLNkcydyIENeEU9leypLc/U0ehcDV/V2ZtOsyh8x26hW9tslUITa8j40pRZCyNCkhu/4YnUJ1HPLlLabZrVU1sINjyWr32tG5VqyNOGEt144Db8JM/1dXXcdld2Y/3mFGXNzqEINMQvYVFnrg+grzGuENEbppKKO1OHj7OiO8xOHic0Qz0rHoOXczEw9FlEafLKF50+0k/6BceHrVDUuMGhNg4qBqZU3174Nc9KcxC/3ioxn7PwUKHVvi2AJVLnbw3lPXwmbKdoBQ5ux2IQO/txzVe1AUDjdpc36lKyy0ntHHsrt+oAcDYcN1P3uGDE9O9SFYoocFXcC5UIcMjCqPM6b4hndxcwUJ4wLOL4Kvjmbbcxn5h9oVQQ40CTacIrz6gRGeppgv+OqNKIYrE9RW+zydGCDjkq+9xHMsQqPraTRyInaUDOB6+v+ZUbJVvZ9WOlaQio5tITUWe29IRSzAIc0sBPjcSfcwVlrEei990z1I400bWfdbuYwc8fsN/Vb5bNzyk5ut0y9ZorThUvV9gqmdIDeeMKyca0CYiaAX2gQhPy7OIbCYnWl/MUrbVR8J9QhP3KjA90uT5wpCsD14bFs9IgJre3cvECzrtIaEisikDNDSxgvN7sxzt+U1rZxakO3KfQxVa7YHDt80FLJTpy2lD18b/fTZdiWPI49LrMkYDre8zq6/axZPQDLLW0/ggnERyF5q2wbXRwpeA4F3nAZcMw+zzB9zYPqeKF+hchuK2sd2sgGx85V+RiUUF2M7dKjkpEDFndAxlrRkZcW62OqiHyd2ZUXrxo2Q9mkIbz5FYAQcSgzOv/Jkn/VLMevbgnEt/7Kc1PZOQ4aEWgZkzOkoPp0nh8MJA+/8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation to support the interrupt multiplexer, give the device the
bitmaps it records events in. At probe, donate one zeroed page per
pooled vector by writing its address to the matching NE_MUX_DONATE_BASE
slot, and read the outcome from NE_MUX_DONATE_ERR. A page holds
NE_MUX_MAX_BITS queue bits. The device sets the bit of a queue and then
raises the vector even when other bits are set already, which the
dispatch code relies on.

On teardown, write NE_MUX_SHUTDOWN before the pages go back to the
allocator.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.c | 87 +++++++++++++++++++++++-
 drivers/virt/nitro_enclaves/ne_pci_dev.h | 50 ++++++++++++++
 2 files changed, 136 insertions(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index eb4abc995a465..fbee1bca520cc 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -11,6 +11,7 @@
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/err.h>
+#include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/iopoll.h>
 #include <linux/jiffies.h>
 #include <linux/kstrtox.h>
@@ -559,6 +560,32 @@ static void ne_teardown_msix(struct pci_dev *pdev)
 	pci_free_irq_vectors(pdev);
 }
 
+/**
+ * ne_mux_teardown() - Take the interrupt multiplexer bitmaps back from the
+ *		       device.
+ * @pdev:	PCI device to take the multiplexer bitmaps back from.
+ *
+ * Context: Process context.
+ */
+static void ne_mux_teardown(struct pci_dev *pdev)
+{
+	struct ne_pci_dev *ne_pci_dev = pci_get_drvdata(pdev);
+	u32 i = 0;
+
+	if (!ne_pci_dev->mux)
+		return;
+
+	iowrite32(NE_MUX_SHUTDOWN_ON, ne_pci_dev->iomem_base + NE_MUX_SHUTDOWN);
+
+	for (i = 0; i < ne_pci_dev->mux_nr_vecs; i++)
+		free_page((unsigned long)ne_pci_dev->mux[i].bitmap);
+
+	kfree(ne_pci_dev->mux);
+
+	ne_pci_dev->mux = NULL;
+	ne_pci_dev->mux_nr_vecs = 0;
+}
+
 /**
  * ne_mux_setup() - Read the interrupt multiplexer geometry from the device.
  * @pdev:	PCI device to read the multiplexer geometry of.
@@ -570,6 +597,7 @@ static void ne_teardown_msix(struct pci_dev *pdev)
  * Context: Process context.
  * Return:
  * * 0 on success.
+ * * Negative return value on failure.
  */
 static int ne_mux_setup(struct pci_dev *pdev)
 {
@@ -577,6 +605,8 @@ static int ne_mux_setup(struct pci_dev *pdev)
 	int msix_nr_vecs = 0;
 	u32 nr_vecs = 0;
 	u32 vec_base = 0;
+	int rc = -EINVAL;
+	u32 i = 0;
 
 	if (!ne_pci_dev->has_vendor_cap)
 		return 0;
@@ -602,10 +632,54 @@ static int ne_mux_setup(struct pci_dev *pdev)
 		return 0;
 	}
 
+	ne_pci_dev->mux = kcalloc(nr_vecs, sizeof(*ne_pci_dev->mux),
+				  GFP_KERNEL);
+	if (!ne_pci_dev->mux)
+		return -ENOMEM;
+
 	ne_pci_dev->mux_nr_vecs = nr_vecs;
 	ne_pci_dev->mux_vec_base = vec_base;
 
+	for (i = 0; i < nr_vecs; i++) {
+		u16 donate_err = 0;
+
+		ne_pci_dev->mux[i].bitmap = (u64 *)get_zeroed_page(GFP_KERNEL);
+		if (!ne_pci_dev->mux[i].bitmap) {
+			rc = -ENOMEM;
+
+			goto teardown_mux;
+		}
+
+		/*
+		 * On a kernel without a 64-bit MMIO accessor this write is two
+		 * 32-bit writes, low half first, so the device sees a complete
+		 * address only once the high half has arrived. The device is
+		 * expected to take the donation from the high half and not from
+		 * the low one, which is also what lets the outcome be read back
+		 * right after.
+		 */
+		writeq(virt_to_phys(ne_pci_dev->mux[i].bitmap),
+		       ne_pci_dev->iomem_base + NE_MUX_DONATE_BASE +
+		       i * sizeof(u64));
+
+		donate_err = ioread16(ne_pci_dev->iomem_base +
+				      NE_MUX_DONATE_ERR);
+		if (donate_err) {
+			dev_err(&pdev->dev, "Error in bitmap donate for vector %u [err=%u]\n",
+				i, donate_err);
+
+			rc = -EIO;
+
+			goto teardown_mux;
+		}
+	}
+
 	return 0;
+
+teardown_mux:
+	ne_mux_teardown(pdev);
+
+	return rc;
 }
 
 /**
@@ -1690,7 +1764,12 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto teardown_msix;
 	}
 
-	ne_mux_setup(pdev);
+	rc = ne_mux_setup(pdev);
+	if (rc < 0) {
+		dev_err(&pdev->dev, "Error in mux setup [rc=%d]\n", rc);
+
+		goto pci_dev_disable;
+	}
 
 	down_write(&ne_devs.lock);
 
@@ -1759,6 +1838,8 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	ne_devs.ne_pci_dev = NULL;
 unlock_ne_devs:
 	up_write(&ne_devs.lock);
+pci_dev_disable:
+	ne_mux_teardown(pdev);
 	ne_pci_dev_disable(pdev);
 teardown_msix:
 	ne_teardown_msix(pdev);
@@ -1797,6 +1878,8 @@ static void ne_pci_remove(struct pci_dev *pdev)
 
 	ne_devs.ne_pci_dev = NULL;
 
+	ne_mux_teardown(pdev);
+
 	ne_pci_dev_disable(pdev);
 
 	ne_teardown_msix(pdev);
@@ -1839,6 +1922,8 @@ static void ne_pci_shutdown(struct pci_dev *pdev)
 
 	ne_devs.ne_pci_dev = NULL;
 
+	ne_mux_teardown(pdev);
+
 	ne_pci_dev_disable(pdev);
 
 	ne_teardown_msix(pdev);
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 80fec90199a89..35388fa1aed6d 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -96,6 +96,30 @@
  */
 #define NE_MUX_NUM_VECTORS	(0x01f0)
 
+/**
+ * NE_MUX_DONATE_ERR - (2 bytes) Register holding the outcome of the last
+ *		       interrupt multiplexer bitmap donation (Read-Only).
+ */
+#define NE_MUX_DONATE_ERR	(0x01f4)
+
+/**
+ * NE_MUX_SHUTDOWN - (4 bytes) Register to tell the device to stop using every
+ *		     donated interrupt multiplexer bitmap (Write-Only).
+ */
+#define NE_MUX_SHUTDOWN		(0x01f8)
+#define NE_MUX_SHUTDOWN_ON	(0x01)
+
+/**
+ * NE_MUX_DONATE_BASE - (8 bytes per pooled vector) Array of registers to hand
+ *			the device the bitmap of one pooled vector (Read/Write).
+ *
+ * The device sets the bit of an enclave queue in the bitmap of the vector that
+ * queue shares, and then raises that vector's interrupt. It raises for every
+ * bit it sets, whatever the bitmap holds at the time, so bits a driver leaves
+ * in a bitmap never keep a later kick from arriving.
+ */
+#define NE_MUX_DONATE_BASE	(0x0800)
+
 /**
  * DOC: Device MMIO buffer sizes
  */
@@ -165,6 +189,20 @@
  */
 #define NE_MUX_MAX_VECTORS	(256)
 
+/**
+ * NE_MUX_MAX_BITS - Largest number of enclave queues one pooled vector
+ *		     multiplexes, which is how many bits the page donated as its
+ *		     bitmap holds.
+ */
+#define NE_MUX_MAX_BITS		(PAGE_SIZE * BITS_PER_BYTE)
+
+/*
+ * A bitmap is read in u64 words, so the words that span NE_MUX_MAX_BITS bits
+ * have to stay inside the one page donated for it.
+ */
+static_assert(NE_MUX_MAX_BITS / BITS_PER_TYPE(u64) * sizeof(u64) <= PAGE_SIZE,
+	      "the bitmap of a pooled vector has to fit its donated page");
+
 /**
  * enum ne_pci_dev_cmd_type - Device command types.
  * @INVALID_CMD:		Invalid command.
@@ -607,6 +645,16 @@ struct ne_slot_pool_run {
 	unsigned long		nr_pages;
 };
 
+/**
+ * struct ne_mux_vec - Interrupt multiplexer state of one pooled MSI-X vector.
+ * @bitmap:			Page-sized bitmap in which the device sets a bit
+ *				for every enclave queue that signalled through
+ *				this vector.
+ */
+struct ne_mux_vec {
+	u64			*bitmap;
+};
+
 /**
  * struct ne_pci_dev - Nitro Enclaves (NE) PCI device.
  * @cmd_reply_avail:		Variable set if a reply has been sent by the
@@ -626,6 +674,7 @@ struct ne_slot_pool_run {
  *				capability, and with it the multiplexer and slot
  *				pool registers.
  * @iomem_base :		MMIO region of the PCI device.
+ * @mux:			Per-pooled-vector interrupt multiplexer state.
  * @mux_nr_vecs:		Number of MSI-X vectors in the interrupt
  *				multiplexer pool.
  * @mux_vec_base:		First MSI-X vector of the interrupt multiplexer
@@ -659,6 +708,7 @@ struct ne_pci_dev {
 	struct workqueue_struct	*event_wq;
 	bool			has_vendor_cap;
 	void __iomem		*iomem_base;
+	struct ne_mux_vec	*mux;
 	u32			mux_nr_vecs;
 	u32			mux_vec_base;
 	struct work_struct	notify_work;
-- 
2.47.1


