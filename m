Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2923F606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=rguChNQ7
Received: by kanga.kvack.org (Postfix)
	id 2249D6B05B9; Wed, 16 Dec 2026 05:10:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FC356B05C3; Wed, 16 Dec 2026 05:10:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C4AA6B05D3; Wed, 16 Dec 2026 05:10:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D2B5B6B05B9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:10:28 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AB82F120916
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:10:27 +0000 (UTC)
X-FDA: 85549426494.12.4BEC1CB
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	by imf26.hostedemail.com (Postfix) with ESMTP id 5CAF714000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:10:25 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=rguChNQ7;
	spf=pass (imf26.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415825;
	b=dE6fILVFLB1SLY4X7HSxRG4jq5smWT3vzIB1dgW0/TyYs121TF8ipEslp1Ktv8M0/oit/A
	iOfCUBV/dbaDcNrbikUCvYJEUJPS6F381gs9+JRkU3zGWhtj2gKuRT+xmF4ukWY9IaiJE6
	M92diifXVU2iBoLkQIn1iFA6j1Yv4o4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415825;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xSWKLtmIsaGHnOge3S7Gu1Z9tCd7fXlRE4XQMxM7H2I=;
	b=v+OAK/THdGR2cTXjWMYvLU0KHZLPdXF8Hbwh8JS1RivgckjslFBdHcIXsoVxS1GOQZPiUr
	G3+eP8OlW3sTe6U8eELgegaYzZLX+oPuVq/AiARof1uQ4tYiLK9530VM6/hyKXuSgBxKVH
	dfDQuTDNvuBnwF1hF4rRde5iQSIdbKY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=rguChNQ7;
	spf=pass (imf26.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415825; x=1828951825;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xSWKLtmIsaGHnOge3S7Gu1Z9tCd7fXlRE4XQMxM7H2I=;
  b=rguChNQ7bqsCDQT+ClqUiK7vkwOrBw1KxRBoos9OzSFdcBwA46GjlqcF
   R6tyzcRjvQlTYGyiZsE5fCEP9sLMKVO7O3McpGpybJA25Md0WHMXappL7
   RL5RdES4BpLKzTuFO8vCeLx+NZ36PYstOpWgYh13I+WpHueTk4sedcTVw
   nHZaAQ8cNsdUM/Tz2+6pvQv9oDi0njRo4ywR77WpCr9sOFTakWI9jnfyh
   SqTkkqIJiztCbfUGSNB3cphLM8zoSd/61oP1QmAMWrsgz17RLwjv/c26n
   Dg5fzOlZG2cuUjp4NVaontnL3AIRqU7UKA/NNcaCtH+MaXbX0qKOvz2EM
   Q==;
X-CSE-ConnectionGUID: To7cePLXSGCnjg/Vln4/iA==
X-CSE-MsgGUID: dwEIU7LGSu6CIG6nmWIhaA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37097801"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:10:24 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:19832]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id e8ef2c9c-1445-4dd3-99d2-27388bd24076; Wed, 16 Dec 2026 10:10:24 +0000 (UTC)
X-Farcaster-Flow-ID: e8ef2c9c-1445-4dd3-99d2-27388bd24076
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:10:23 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:10:20 +0000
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
Subject: [PATCH v2 25/40] nitro_enclaves: Read the interrupt multiplexer geometry at probe
Date: Wed, 16 Dec 2026 09:55:01 +0000
Message-ID: <c9fba807d0455aafd7938df4702b315f83e8cd78.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: kabfiig8cisk4acedseze6f5jpmoqfy7
X-Rspam-User:
X-Rspamd-Queue-Id: 5CAF714000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797415825-408703
X-HE-Meta: U2FsdGVkX18SXzSaPbZ07Ji9Op58JaFjXvVRqLy8IPmwzC4a42zp1qpXa+d17Nmia9jDy8IhQSwRCWHlVeM57psAf1XY29nSIyqAAnttEHoAAPAEplsKo15/1roYBLBGe4rknnTjSJqxpcv+Vdla8240lGFPN9xO93gGP7ZBNrsDEbNr3W9F0TsqvNXNLFPiJbqPYxXPcb7izvYK2tST2MbzUkB53r+dM4/H5m8SvfFvK5pgAXhug+Oy5TC2xB4l73oOHhmzEf2VesA9OzwfIhdmYQCyxt9JaDjtNjT7tWspS5KfTSxM1n/OyGbrK8Zg1KaKoCZbRlF/FWSHcdTpRYZgeIOC0H1rRfOZ+5oIcAA35kPT6WkgdKvf0x+8Gnl71NFjVEcSNlAwqCGV3jx8HN+raLY+RfdBe5bUpOnJrsHFSFuAcnIfOjFr8Jy/YfA0fyFHC28dJs/lWSkhBFkDSJyx7Pv0+f8n+t40bpun/eVPAyLgRTTpUAzpYVRsiKkoTrSm08M2U50HBK4cyoorYR14DtCOuJk667sD8gWGNkz01PyQwjdW9uTvvtlByVcD1m8URW6Q152A2ONsIZTnW3meRAdgzumF648cRzjqE1Erwbs9swnsAVBr4yJQqu9Ed+j0zRtD3b3zCBvLRCpy/sWxYrt6Ar/WYrp6j5ejga9t9E48vXKCaCPEaF2PHzJ5m5/4mXKynJNLKbKG+7s3ZAq4b+8hoDR4JqeFU0y+QiRE6D5Zdm9zOVfGLznVYFJ6T/S53ZWU8frBjEHLoGIpr0qe8vho9gIMrjIv+M8uXu46qD8RGvQ9xKBW81shKeWy8Sgg8zYC+VqWdEpG5nUO3QiK8p251gyf58quT30Yn48CDWRYhBuJhWonaFa6uelT9yskwNDe7iwrgYrbn4Aj3vMBdGmMDxQ4OKdT+2pJzhnXh7e6PmMi1FiYQltcI5jUd5cNIBtCZ+S2gFE5N9Z
 qGAQXP6w
 Cozt91Voo789BV5Ivpm9wiir4eWKS3king5h4L0XI8clkVy6ee2D+66ADN0EjtFssFSKexsWSR+R5HAfXrHww5pmj76xvPm+G1uOV6AbEl7+1fQ1Haa/BaG+ZAatV+bmGgLsOL9uPRxGXSqxDH45pj9gtt5zzdKlwczlsCUgbmgEaae+mH1QFbXlc870c1keTlReaVOVwgl/WT+70xp9FHF9YfE39ipTIkjKJAJAguw/wsjFqtAGH7R5GS7QwJ8vUce8VSl7XB5GSdm7K7Wkg2z91OpnXHD2ophyymaB6ASNfSaH4vv2/89fch0Rfs7dHlgAw8+0lgpfswUBJEIkKLoFe0l9yic+YlrjgwOqST3QGNhJHJEhcshedu+JKYgbxcAemiiPrxxnfrcE0NOQxRHZ2w9G2OUEXOBodMFfTJbUchnbG7rFAjLJdIdswf95DZAYWFzivhsU3rqQSQsV9rhY5SrkhUh8SV5/M+9mhJ6XB0Ta9Cea7x0H74rnkvms4+K3Czu4vTbo7NwK/v7lerNpcbAg0dfcQ2NpGy1dk6N//bbVO4FhM8aKC5aXLx5T92UC1ncRLuoGOvcnsdJbNji/Xz2EWHteyf+mVBq/nZedev9+he0yMzHRw6yzLdC62/pqx5zHoBgOEHrr+vMpqXxGnnKQfa+ZQVYI6lqjioFm1rEPlKn5c0BciyIyanCazJ605diMj241wzbnb7mdmd1mr1uW3NcLemfHvLQR2VV0BgCCZ9xf3ZFd7ZV+If9M4l+skzp1ztkbgaUWJoNZks+VxtP6dodtVZi2ZYZTYuMJ3ec6xesQIA3EWQXPm9jojfvJmAUW16RZth2mSlp0LWnx52BepFeeuhciaYZedJO6WztESVKqwOUQ9wQvinktKucBYTL+3A8UIC9h0IM1uP7tyu647wmOCF6dDSgwzQ0sj66aoOmuHXgDasQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation to support per-virtqueue events for Nitro Sandboxes, read
the geometry of the interrupt multiplexer at probe. The interrupt
multiplexer is built into the nitro_enclaves device. It is a pool of
MSI-X vectors that the device shares between the virtqueues of every
sandbox: it raises a pooled vector and records in a bitmap which queues
signalled. NE_MUX_NUM_VECTORS holds the size of the pool and
NE_MUX_VECTOR_BASE its first vector.

Read them only on a device with the PCI vendor-specific capability that
defines them. Leave the pool unused when it is larger than
NE_MUX_MAX_VECTORS or than the vectors of the device, or when it
overlaps the reply and event vectors.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.c | 60 ++++++++++++++++++++++--
 drivers/virt/nitro_enclaves/ne_pci_dev.h | 27 ++++++++++-
 2 files changed, 81 insertions(+), 6 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index d2dbad05a6ee8..eb4abc995a465 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -559,6 +559,55 @@ static void ne_teardown_msix(struct pci_dev *pdev)
 	pci_free_irq_vectors(pdev);
 }
 
+/**
+ * ne_mux_setup() - Read the interrupt multiplexer geometry from the device.
+ * @pdev:	PCI device to read the multiplexer geometry of.
+ *
+ * The multiplexer registers only exist on a device that publishes a
+ * vendor-specific capability, so a device without one leaves the pool unused
+ * and reads no multiplexer register at all.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0 on success.
+ */
+static int ne_mux_setup(struct pci_dev *pdev)
+{
+	struct ne_pci_dev *ne_pci_dev = pci_get_drvdata(pdev);
+	int msix_nr_vecs = 0;
+	u32 nr_vecs = 0;
+	u32 vec_base = 0;
+
+	if (!ne_pci_dev->has_vendor_cap)
+		return 0;
+
+	nr_vecs = ioread16(ne_pci_dev->iomem_base + NE_MUX_NUM_VECTORS);
+	if (!nr_vecs)
+		return 0;
+
+	vec_base = ioread16(ne_pci_dev->iomem_base + NE_MUX_VECTOR_BASE);
+	msix_nr_vecs = pci_msix_vec_count(pdev);
+
+	/*
+	 * An enclave whose queues cannot reach the pool binds them to the
+	 * reply and event vectors instead, which costs interrupt throughput
+	 * and no functionality. Refusing to probe would take Nitro Enclaves
+	 * away from the parent altogether.
+	 */
+	if (nr_vecs > NE_MUX_MAX_VECTORS || vec_base <= NE_VEC_EVENT ||
+	    msix_nr_vecs < 0 || vec_base + nr_vecs > (u32)msix_nr_vecs) {
+		dev_dbg(&pdev->dev, "Unusable multiplexer pool of %u vectors at vector %u\n",
+			nr_vecs, vec_base);
+
+		return 0;
+	}
+
+	ne_pci_dev->mux_nr_vecs = nr_vecs;
+	ne_pci_dev->mux_vec_base = vec_base;
+
+	return 0;
+}
+
 /**
  * ne_pci_dev_enable() - Select the PCI device version and enable it.
  * @pdev:	PCI device to select version for and then enable.
@@ -1616,10 +1665,11 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	ne_pci_dev->pdev = pdev;
 
 	/*
-	 * The registers past the command interface only exist on a device that
-	 * publishes a vendor-specific capability, and a read of a register the
-	 * device does not implement has no defined value. The answer holds for
-	 * the life of the device, so look it up once here.
+	 * Launch flags, the multiplexer and the slot pool registers are
+	 * implemented by a device that publishes a vendor-specific capability,
+	 * and a read of a register the device does not implement has no defined
+	 * value. The answer holds
+	 * for the life of the device, so look it up once here.
 	 */
 	ne_pci_dev->has_vendor_cap =
 		pci_find_capability(pdev, PCI_CAP_ID_VNDR) != 0;
@@ -1640,6 +1690,8 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto teardown_msix;
 	}
 
+	ne_mux_setup(pdev);
+
 	down_write(&ne_devs.lock);
 
 	/*
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 599234de6abb4..80fec90199a89 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -56,6 +56,12 @@
  */
 #define NE_COMMAND		(0x0004)
 
+/**
+ * NE_MUX_VECTOR_BASE - (2 bytes) Register holding the first MSI-X vector of
+ *			the interrupt multiplexer pool (Read-Only).
+ */
+#define NE_MUX_VECTOR_BASE	(0x0008)
+
 /**
  * NE_EVTCNT - (4 bytes) Register to notify the driver that a reply or a device
  *	       event is available (Read-Only):
@@ -84,6 +90,12 @@
  */
 #define NE_RECV_DATA		(0x0100)
 
+/**
+ * NE_MUX_NUM_VECTORS - (2 bytes) Register holding the number of MSI-X vectors
+ *			in the interrupt multiplexer pool (Read-Only).
+ */
+#define NE_MUX_NUM_VECTORS	(0x01f0)
+
 /**
  * DOC: Device MMIO buffer sizes
  */
@@ -148,6 +160,11 @@
  */
 #define NE_VEC_EVENT		(1)
 
+/**
+ * NE_MUX_MAX_VECTORS - Largest interrupt multiplexer pool the driver accepts.
+ */
+#define NE_MUX_MAX_VECTORS	(256)
+
 /**
  * enum ne_pci_dev_cmd_type - Device command types.
  * @INVALID_CMD:		Invalid command.
@@ -606,9 +623,13 @@ struct ne_slot_pool_run {
  *				enclave state scanning and propagation to the
  *				enclave process.
  * @has_vendor_cap:		Whether the PCI device publishes a vendor-specific
- *				capability, and with it the registers past the
- *				command interface.
+ *				capability, and with it the multiplexer and slot
+ *				pool registers.
  * @iomem_base :		MMIO region of the PCI device.
+ * @mux_nr_vecs:		Number of MSI-X vectors in the interrupt
+ *				multiplexer pool.
+ * @mux_vec_base:		First MSI-X vector of the interrupt multiplexer
+ *				pool.
  * @notify_work:		Work item for every received out-of-band event.
  * @pci_dev_mutex:		Mutex for accessing the PCI device MMIO space.
  * @pdev:			PCI device data structure.
@@ -638,6 +659,8 @@ struct ne_pci_dev {
 	struct workqueue_struct	*event_wq;
 	bool			has_vendor_cap;
 	void __iomem		*iomem_base;
+	u32			mux_nr_vecs;
+	u32			mux_vec_base;
 	struct work_struct	notify_work;
 	struct mutex		pci_dev_mutex;
 	struct pci_dev		*pdev;
-- 
2.47.1


