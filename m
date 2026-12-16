Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47DE5606A331
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=mBe/bp/d
Received: by kanga.kvack.org (Postfix)
	id 4BA6E6B05C9; Wed, 16 Dec 2026 05:09:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 491716B05D2; Wed, 16 Dec 2026 05:09:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 380D76B05D3; Wed, 16 Dec 2026 05:09:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F3F806B05C9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:09:20 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 68682120910
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:09:20 +0000 (UTC)
X-FDA: 85549423680.13.C29B385
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2375CC001C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:09:17 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="mBe/bp/d";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf10.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415758;
	b=yQl6yX9Z2uL/PuSxJYSXOhdF673GcbqL1tTRY1my616xopSl3e5YU/TNiJzcxCQcdHHM4X
	OdCc2jLsdI3Rhz1s3k+IBERoYvDFyb/cNwiyXU+GHs0QKHoUlS68roGp4Ms83l/jkQxMTe
	3McioiLaZVRurxn6kSDfeRLQv95+29U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415758;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0M1hPpHEiJ1+pX3ArWreLhq4vIawLmhJVk3SGyzCCgo=;
	b=sVr4HiEqcbltUnofOixRDFCkKy20hi9X8xG0Q9IWeUU/STkbpStoPjzg63Zyuw85ChO67j
	VFvC5fMX/qbOiZ+44eNo2uFnZQ12OniQrSr0FqOWA63wjHOUcsjcr7RFBTSXT9NlAoZykC
	2TpEW2zSh8snoVJDkwShzGvu9+VOrro=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="mBe/bp/d";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf10.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415758; x=1828951758;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0M1hPpHEiJ1+pX3ArWreLhq4vIawLmhJVk3SGyzCCgo=;
  b=mBe/bp/dRfqHX6MwACa68N+9dcGNQvQrbMZJmVpG+pxrjUR4TAvywQIm
   GNFcGArjAgQui1fl+gHXNjhtg3/QQu5ND5GrcSBe+Xg5GitaFdcJma2Ve
   bP4E0gdGNFjUEhntWqsdFhe63pgnRbr4Zz2sssBKEfrAVVxEJ1LgwkccC
   58mockzpB9cWMQMk6gvCb4bqW/D7zPAO4EEGJPqGpQNoa+uCVGfflQj57
   +ce/a1Tjdj0A2xFuhvzZqD5ZJQEGhvqpoEvQ+d5uN+pMOr/aAjZvVnzyl
   lC5j2gbOFx0eVTSO+OCax3aQFVWmoXJvRuCFPwj+gAs9VgTjfoa7I8arO
   Q==;
X-CSE-ConnectionGUID: uvPa/o0nT6K6wNOqwjwB3w==
X-CSE-MsgGUID: OXtCk4UyTGyGYp/qnkC6yw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37097704"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:09:14 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:14426]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id c9d18cbd-135e-4bbb-963d-944d059615c7; Wed, 16 Dec 2026 10:09:14 +0000 (UTC)
X-Farcaster-Flow-ID: c9d18cbd-135e-4bbb-963d-944d059615c7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:09:12 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:09:08 +0000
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
Subject: [PATCH v2 23/40] nitro_enclaves: Add the device add command
Date: Wed, 16 Dec 2026 09:54:59 +0000
Message-ID: <172a22aa494a239275e66c00befe39d49b3d34a7.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: n7p9i1kkj3mdfn3yyn3y6t7xybpr3mb1
X-Rspamd-Queue-Id: 2375CC001C
X-HE-Tag: 1797415757-943562
X-HE-Meta: U2FsdGVkX1+RHsWVz4Psum5JKVqGwkX/iLceDVZs8Vq7xW3t3fZyUd7Ac07IuFmrt+molgwtyOVv9Ft69grw2sD4Fo3iXTBjQgl0VvWI4rCUlMDr3ppBV0XcOq2LrwozKLqqP7perU12VM38owGq1PYJFLyz9O3H6UUXkwjJKQWAXDdR9kHM9sPeE8ePl0XxBr08BKTIkICj0YgMbNN9F+h4bvTW/CO6CNrqGbsUhG5j8F36XLMuAh6G/V8e22hym76sBV0G0ID4Xm9TGCLxIolPnW5Fdyvn1d1OEpZLR9694gSIGjVmLvt2N++EVsFddl4s8SMDysYFtgOZzmi4mxcYRVCx+QZxBMYtIrooKZkTyCdLfJrGB6sl/lFWa9daDZoMvwAEfdnDJVLcpc+t09aarkqXQdwvIPVM64UHnzJ73NpPeIBErDZA2KMqdwqW0cCR7qB7x3jwUgPLK1ZV+wMT1jxYSVrntEPIQ1Cwm28qG38rJcFD/JoVTrJA0EVrVfFmtTCt3OFlmY/qhi8WuglfbTmSlG4AGWzXaqsfRvJ3t0IMV8iZvmSCirmdv4a4EVPtj4Og+gs3Mfa6IGMWu3DjSm/ZT9h7DqSbUIx+X2qwMwllrAFbPE41cApYO8VIxB5R/fy9Dt8QbUmChcBIQw5REbqk437R6qF/0AeE0lpAY97515sAMHvXDKdTWx9nLIm4OmOmEqxjn6bWnnYR+elHSViM7Nx5E756dAoWdZ8W/7CGOruBUEdsiengWY2JD8QA8JUS7D9Jz4eW3EtHRNOH9IkKhqfih/6YHJQ/6lCIdKk06i8QBu9vlNUKZTiYH/DxPx5+O5Ut9oCge7wAEqRjvbBMmGBgd7V3o0BBXkETfx+PyL92a1jSBCYfKCY+BAKGjVjn8+b0852ZL5UMM6ssmMKkuc8b2a8w2avHZC7PMV+WNZsNNW9fKAKfTpCFD6NVbXcrIJ0zxYrd7KB
 5OfpHYID
 87d8TeMsWXAb3BQsYF+p1bjNlbQeLHrRaWDbDuQTCUUbl3RJF8jF3XpVoqQlx7RSQQwG6XsMkTjbp4ZBZufhb/YfqzcHPMa32Kp79DS2LQnaIQIXn0wRjwUqkXL0g3tfYCpAmOAeLt9slP4sOsgrd+5oNWoxtHdzE0O+wmQv5LmqztPPCnZwgunBS3Si7F8PAhB6EjAlmRXb14vR+P7gxTyRC7ORYcqG8VJrUhSVyzwZtGZBdOvrLH86diADXTfhHUBoD7XnAQV80iHPfj3iz3hWUIkyNxSq1hFO761eOkzDomDxVzNB9/U/APM6TdyHzhIdSQM7hX+SNtXEAulOsSTpUH1nOCOYpcd813rGz4m+LkcfdEMdzd5xK6+ilWAfPV1Dz8Rwx4Qy4BbE020GH2sivMilX4//+89fu2JAfEuFCYiHx5l8lTnRh21Da2vbEf1mpU3C+gRvhXWg6EY1YlReUCHMzSZOgX3V3ObOMizE6I6UHa+nfdr6oZg9xwwsjyzoQUixucoPiBwYPjLf6BsBDWI4rJNIpkdc2ZK9eyi4N4N8HaJRSw6Ok9c1Sjge22mh5hmfdQEM3MgJt5Yty1LWTA3bJPKO+aCJ/m97MubMO6LH7WORjrid2f8FiqffOJAhABZVeCi50dSgiAtD9W1L4YTF3AtoU7uc3zWfXkvFwnMWZ9T2XG5fC+wJosMyQ0S3C6eZLFw8ym6snMil3FTKV4oqTbZpzpdXQLpAk5c6q/wa1XK226M/kktwBnLFp4Y1cOhuV70KV0QN0E7AxU9DbQaqrmksMIe8yj4/h3+n6ILQzSV38PLeFAuX0loCATCb9M2gyqPSo7MSXSeEwnNuNyDhi/Gu0skEfniLcfeTaBWfuGH7J2CMSIPrZ1mdk9yeHHKBuiDj7/8lhXlYDhBaD8VsQQwK2+XtNDjd1gAL3urx7DzULsqCuqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation to support Nitro Sandboxes, which allow the parent to
back arbitrary virtio devices, add the command definition for adding
devices to a slot.

The device add command specifies the virtio device shape (type, nr VQs,
features, config space), but also allows to specify backing ranges for
DMB or SHM regions.

The full response with the device information is part of the info page
at the returned offset.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.h | 88 ++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index f43a89810117d..8bc0c34b38c98 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -163,6 +163,7 @@
  * @SLOT_ADD_BULK_VCPUS:	Add a number of vCPUs, not providing CPU ids.
  * @SLOT_ADD_INFO_PAGE:		Give a slot the info page, a memory region the
  *				device writes.
+ * @SLOT_ADD_DEVICE:		Give a slot a device the enclave will drive.
  * @SLOT_POOL_DONATE:		Donate one page of parent memory to the slot
  *				pool.
  * @SLOT_POOL_SHUTDOWN:		Give the whole slot pool back.
@@ -188,6 +189,7 @@ enum ne_pci_dev_cmd_type {
 	SLOT_ADD_BULK_VCPUS	= 11,
 	/* 12 is a command this driver does not implement. */
 	SLOT_ADD_INFO_PAGE	= 13,
+	SLOT_ADD_DEVICE		= 14,
 	SLOT_POOL_DONATE	= 16,
 	SLOT_POOL_SHUTDOWN	= 17,
 	SLOT_POOL_BASE_DONATE	= 25,
@@ -335,6 +337,73 @@ struct slot_add_info_page_req {
 	u64	info_size;
 };
 
+/**
+ * NE_MAX_VQS_PER_DEVICE - Highest number of virtqueues one device may have.
+ */
+#define NE_MAX_VQS_PER_DEVICE		(64)
+
+/**
+ * NE_MAX_BACKING_RANGES - Highest number of memory ranges one device may be
+ *			   backed by.
+ */
+#define NE_MAX_BACKING_RANGES		(4)
+
+/**
+ * struct ne_backing_range - One run of enclave memory a device works out of.
+ * @phys_addr:	Physical address of the run, in the parent's address space.
+ * @size:	Size, in bytes, of the run.
+ */
+struct ne_backing_range {
+	u64	phys_addr;
+	u64	size;
+};
+
+/**
+ * struct ne_vq_wiring - How the enclave reaches one virtqueue of a device.
+ * @msix_vector:		Interrupt vector the device raises for the queue.
+ * @notify_index:		Index the enclave writes to notify the device.
+ * @msix_entry:			Entry in the enclave's interrupt table holding
+ *				@msix_vector.
+ * @doorbell_offset:		Offset of the queue's doorbell in the device's
+ *				doorbell window.
+ */
+struct ne_vq_wiring {
+	u16	msix_vector;
+	u16	notify_index;
+	u16	msix_entry;
+	u16	doorbell_offset;
+};
+
+static_assert(sizeof(struct ne_vq_wiring) == 8);
+
+/**
+ * struct slot_add_device_req - SLOT_ADD_DEVICE request.
+ * @slot_uid:			Slot unique id mapped to the slot to give the
+ *				device to.
+ * @device_type:		Type of device to give the slot.
+ * @num_vqs:			Number of virtqueues the device has, at most
+ *				NE_MAX_VQS_PER_DEVICE.
+ * @device_features:		Feature bits the parent offers the enclave for
+ *				the device.
+ * @config_size:		Number of bytes of @device_config the device
+ *				reads.
+ * @num_backing_ranges:		Number of entries of @backing_ranges the
+ *				device reads, at most NE_MAX_BACKING_RANGES.
+ * @device_config:		Type-specific configuration of the device.
+ * @backing_ranges:		Runs of enclave memory the device works out of.
+ */
+struct slot_add_device_req {
+	u64	slot_uid;
+	u32	device_type;
+	u32	num_vqs;
+	u8	device_features[64];
+	u32	config_size;
+	u32	num_backing_ranges;
+	u8	device_config[64];
+	struct ne_backing_range backing_ranges[NE_MAX_BACKING_RANGES];
+} __packed;
+static_assert(sizeof(struct slot_add_device_req) <= NE_SEND_DATA_SIZE);
+
 /**
  * struct slot_pool_donate_req - SLOT_POOL_DONATE and SLOT_POOL_BASE_DONATE
  *				 request.
@@ -410,6 +479,15 @@ struct slot_pool_mem_donate_req {
  *				slot out of.
  * @limits.reserved14:		SLOT_POOL_GET_LIMITS. Bytes the device writes as
  *				zero.
+ * @add_device:			Fields SLOT_ADD_DEVICE fills.
+ * @add_device.device_uid:	SLOT_ADD_DEVICE. Unique id of the new device.
+ * @add_device.num_vqs:		SLOT_ADD_DEVICE. Number of entries of wiring
+ *				the device wrote to the info page.
+ * @add_device.reserved12:	SLOT_ADD_DEVICE. Bytes owned by other
+ *				commands.
+ * @add_device.vq_wiring_offset:	SLOT_ADD_DEVICE. Offset into the info
+ *				page at which @num_vqs entries of struct
+ *				ne_vq_wiring start.
  */
 struct ne_pci_dev_cmd_reply {
 	s32	rc;
@@ -445,6 +523,12 @@ struct ne_pci_dev_cmd_reply {
 			u16	slots_per_donation;
 			u16	reserved14;
 		} limits;
+		struct {
+			u64	device_uid;
+			u32	num_vqs;
+			u32	reserved12;
+			u64	vq_wiring_offset;
+		} add_device;
 	};
 };
 
@@ -454,6 +538,10 @@ static_assert(offsetof(struct ne_pci_dev_cmd_reply, start.enclave_cid) == 16);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, alloc.slot_uid) == 8);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, alloc.mem_regions) == 32);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.slot_uid) == 8);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, add_device.device_uid) == 8);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, add_device.num_vqs) == 16);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply,
+		       add_device.vq_wiring_offset) == 24);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.enclave_cid) == 16);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.mem_regions) == 32);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.mem_size) == 40);
-- 
2.47.1


