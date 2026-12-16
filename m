Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D72B0606A6B7
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=SvwHH0LD
Received: by kanga.kvack.org (Postfix)
	id EFD996B05B8; Wed, 16 Dec 2026 05:14:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED62D6B05C3; Wed, 16 Dec 2026 05:14:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEB5B6B05C8; Wed, 16 Dec 2026 05:14:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BA5826B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:14:06 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 546C71C41DD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:14:06 +0000 (UTC)
X-FDA: 85549435692.01.F79F135
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1A35240009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:14:03 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=SvwHH0LD;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf01.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416044;
	b=A0TOr8fxzGJXC+KMdw2i2+e3zspzJwME7vlUC9myg/4ZMvdp6JXx053VcTe3coL8KiDvK5
	MlqS0BPbLAVzRa2DRXKMOwh8a73WL57mJtAFRAIN6OFiNmCSKj5wsp9LRX4ocI7TPSZArd
	n+eHqetyMJMOrVzfOTS/IBfYMu0p34M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416044;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M2ZcKBvt1lrQHfNrCJB4SK10VM5HYUYejttUSXM8tCY=;
	b=UIIY0P0v1zP0WAGqjozHssXsyxffJTgJ5jTfsRuEpZu575xJmrFlwXf7vgYf2eGXTWObg3
	/JJ8YNVh0hO9GCfYTDtKdkub+g3rES1zxszOjHx7dG9VJnrhfhWQJKns8P+fWfCOotHRd3
	B8bee7uOzGWap17bZv2ewyWHVfo5OdA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=SvwHH0LD;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf01.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416044; x=1828952044;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=M2ZcKBvt1lrQHfNrCJB4SK10VM5HYUYejttUSXM8tCY=;
  b=SvwHH0LDyCvCWM8ExQa3vcNXUi7ItRmCKb6Ig/r2PZZAXd1nOUPKBW53
   XOc0wG559amyKn/BhFBcI8q1jjwxVlNpdyQ5YwNV4eToiCM86vXdxb10+
   3ktIpAXVAik2kcPwnqK+BW8BScs4X4F/7qt753ZGrjaJxDg6uZcdV+f2d
   nk8oO4djmgw0EK2+EYQk0LGsAv/3N93Gbwgo4o6T5P04PqgXd5EKVgf4v
   vWEvz0BWi946XduW/it77hFEP01ltYrey9Y+MEPFxjXsVJ8leqiFhNzo0
   uQdBDGyqj5AusSFDwEzO7hgLkJYGDtbB/l4TKpFHhsF2hiEvjJZ3FLiW9
   g==;
X-CSE-ConnectionGUID: 2BGfPzqJSEaSfjBteuC6ZQ==
X-CSE-MsgGUID: zasSz+47ShiOettiTpBBeA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36967494"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:14:00 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:19298]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 4faa37db-f6d2-47dc-9e27-cc9c5b39fe22; Wed, 16 Dec 2026 10:14:00 +0000 (UTC)
X-Farcaster-Flow-ID: 4faa37db-f6d2-47dc-9e27-cc9c5b39fe22
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:13:59 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:13:55 +0000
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
Subject: [PATCH v2 31/40] nitro_enclaves: Map the doorbell window at probe
Date: Wed, 16 Dec 2026 09:55:07 +0000
Message-ID: <de2452d99f4ec8f95eaa1b2f810b9550e97ab8b0.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: a54i1aba4guzf46ihrw5yuur6ay1u9ad
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1A35240009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797416043-878094
X-HE-Meta: U2FsdGVkX1+I9cyPmWhsjwMfxW1oS0AcLM06hn5uSs3WtwRSFpzgXImo+/yUqF4F5TvQ5cYmMWo/8uiJQ+iilyFekSDqR0nQsacWekdmjTdt5vPwn10OCPx6jt+oMGoAeAF4om1BfpGLEbYwkVOz5O0VPGNgxzcEpm1GhVPSZhzTFaih0/xvElGx3rKw1V1jTVH6C9syPTbXfcXpJ2/NEjR+pvkbZs7KnGCw41JmpfOXe2HmDYHk2GY6YbBfQKJhONXDBh+yy/RF6cnY5p+SbcpajE9x3DVUC4nkwzrjWnj4wdVJj9yyREYg5S78vBn6wuJ6m/o6p8rVP6dy70Eq9UqgLAqXA+auomBKHOvSObu0cK9EUWixmO9TgpxzUSlx/rcr8NWflgRppEnE6FYYDtYXlNBImp1POqsiHvm50ytvUVGjNqgMHM++B0I18U/uOAY7TcHnYg6euCvp0zRDPBB724qtBGux6dUcfP0Yk7rB4Ut5Lt8COKPt1CB9RTinjqNb6xDTSknQq7PgJ2wXbXnVo9gaHwWj9iknDBc5xVMVV06SSCAvd/RqB4dLPV3P/z0acWGu/kRfiN+BQhgUVE02cMtEXuwJoTHuhKy61dZ2xiK1TVU9M2h9cO/84kxGjcdOILAGarfw3CBIVj1HX1jelTDkzpG/Az2uDAhTFLG2zMYppfrSOo9UNZnxNVDdwahTN6/dKxyFJhivy5OfoDkV36p7FT5qrB6sCifVyyFYKCAALnGxzv5p8J8uaSxLK/GTO6oRgaK4ygW2x9I2LhnAclBKtroL36t4f8AHC4NHELkTmdM8gZMmLNSrJ3R8bVbKEmmnj0d6PZ3GEQ9XQ/azi3LNeMBSMMUTk5iaQ63yxFCugGpljdq2LMFWDub4aS4RFshFMb2A3MEMNcY4T0XXAXw3WFoXe0ZJuH/rpSsjuSQ1MumZXNd2ec5avPJdCGUHWThYp1pZ0OjRcbb
 7fJeNV0d
 ulaMf736qTy8GyFICaojqh0OlaYTSlJYIMhRdfEfS5OKeA+xJdvZxUoJSVh3sLmeGXqckYh8l2r2IZB7mvHhLVXTMwBsOUvv2B4GzC2bcQVfX34nb89P/eU61k0uScNXeFJe6lqDANG+rEq08EX44JUCAD9lX5j3AMbvAKkdO0N9qUi2oQs19TM9lFkReD26Kq1wXlmN3eaLlESGJi83MibB2Ks8QssVXo3bZToMXzj5VxAB1znKaPhITWnjW+GmNclPblD1/JfdfKY6RTXzaHz8hhxQNvzvuHDvYq4slpt+GEoTy2/HznvkNpkdDO8BJnTaB7oORy8Ol2uG4Dnk+G8DwF9FvpNvgavuOLWfodmO9giy4KPqddwr3VOmveNVFQ1mqHC6p136iDrT2ivRr9jQ4ZXExCA9MO6oMOtif8LfE+yRy1jFnW53/Kc0UcNqys9j+p3DJ2WLRgRhDZYMprIdd6DXroACOqgrMmPAQIiV8QMV25ZFYzEMTAkILWbpAW05H4w3ZfJyVQbeVTsIiL82n6OHjIYUPWoEcA45AWeiGexN1C6vXKmja4vRCLoAnQgc30DCVavURg21ykRq9izI7NEHQoXofY4DBMwROhjLn4V8s69xOlTI9czwn7CtE4mMo2+DviBkHDEMD4KZBwutiEByWXxLrHA7+U4PeZQEu6O1g2htxKW18DFYi8/j9Wgg7JzGbq5qywICL03FpNpXLqIyQ9s5C3qJrYU/thNFG9DMRWlkcMiaWWILPpNctszIszh+6LN8Of+AnMt9td1Jyl5xY9AkOnvTiSJfak2fF7HjcnRj+MNEI4FLFuqEeNFNNWyr3pToa7rodRNHp6Hs3QZykOOWApZdlmTUfkzuAnRNdMr5W70a7eustg8O0oVQa9u3W34FzqjZfnqG+/VLpyU0lnFSnmj4gTKtsvfNQIIU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation to support notifying a sandbox virtqueue from the parent,
map the doorbell window of the NE PCI device. The doorbell window is a
second MMIO BAR of the device holding an array of two-byte doorbells; a
write to the doorbell of a virtqueue tells the device that the queue has
data waiting for the sandbox.

A device that does not offer the window serves every enclave operation
that does not involve a virtqueue, so keep the mapping optional and let
probe carry on without it. Record the length of the window so that a
doorbell offset can be bounded against it.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.c | 17 +++++++++++++++++
 drivers/virt/nitro_enclaves/ne_pci_dev.h |  9 +++++++++
 2 files changed, 26 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index 096be948cba08..8c70f7cdf35e3 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -2010,6 +2010,15 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto release_pci_regions;
 	}
 
+	/*
+	 * A device without a doorbell window serves every enclave operation
+	 * that does not involve a virtqueue, so carry on without one.
+	 */
+	ne_pci_dev->doorbell_base = pci_iomap(pdev, PCI_BAR_NE_DOORBELL, 0);
+	if (ne_pci_dev->doorbell_base)
+		ne_pci_dev->doorbell_len =
+			pci_resource_len(pdev, PCI_BAR_NE_DOORBELL);
+
 	pci_set_drvdata(pdev, ne_pci_dev);
 
 	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
@@ -2128,6 +2137,8 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	ne_teardown_msix(pdev);
 iounmap_pci_bar:
 	pci_set_drvdata(pdev, NULL);
+	if (ne_pci_dev->doorbell_base)
+		pci_iounmap(pdev, ne_pci_dev->doorbell_base);
 	pci_iounmap(pdev, ne_pci_dev->iomem_base);
 release_pci_regions:
 	pci_release_regions(pdev);
@@ -2169,6 +2180,9 @@ static void ne_pci_remove(struct pci_dev *pdev)
 
 	pci_set_drvdata(pdev, NULL);
 
+	if (ne_pci_dev->doorbell_base)
+		pci_iounmap(pdev, ne_pci_dev->doorbell_base);
+
 	pci_iounmap(pdev, ne_pci_dev->iomem_base);
 
 	pci_release_regions(pdev);
@@ -2213,6 +2227,9 @@ static void ne_pci_shutdown(struct pci_dev *pdev)
 
 	pci_set_drvdata(pdev, NULL);
 
+	if (ne_pci_dev->doorbell_base)
+		pci_iounmap(pdev, ne_pci_dev->doorbell_base);
+
 	pci_iounmap(pdev, ne_pci_dev->iomem_base);
 
 	pci_release_regions(pdev);
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 3731772b51e6d..ed04f431976a7 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -33,6 +33,10 @@
  * PCI_BAR_NE - Nitro Enclaves PCI device MMIO BAR.
  */
 #define PCI_BAR_NE		(0x03)
+/**
+ * PCI_BAR_NE_DOORBELL - Nitro Enclaves PCI device virtqueue doorbell BAR.
+ */
+#define PCI_BAR_NE_DOORBELL	(0x04)
 
 /**
  * DOC: Device registers in the NE PCI device MMIO BAR
@@ -726,6 +730,9 @@ struct ne_mux_binding {
  *				could not be made, and the calls that take it
  *				turn such a pointer down themselves, so it is
  *				kept as it came.
+ * @doorbell_base:		Virtqueue doorbell window of the PCI device, NULL
+ *				on a device that does not offer one.
+ * @doorbell_len:		Length of the virtqueue doorbell window.
  * @enclaves_list:		List of the enclaves managed by the PCI device.
  * @enclaves_list_mutex:	Mutex for accessing the list of enclaves.
  * @event_wq:			Work queue for handling out-of-band events
@@ -768,6 +775,8 @@ struct ne_pci_dev {
 	bool			failed;
 	wait_queue_head_t	cmd_reply_wait_q;
 	struct dentry		*debugfs_dir;
+	void __iomem		*doorbell_base;
+	resource_size_t		doorbell_len;
 	struct list_head	enclaves_list;
 	struct mutex		enclaves_list_mutex;
 	struct workqueue_struct	*event_wq;
-- 
2.47.1


