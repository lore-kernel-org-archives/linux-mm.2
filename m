Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A239E606A32D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=r/Uz0gZG
Received: by kanga.kvack.org (Postfix)
	id B8F3E6B05CD; Wed, 16 Dec 2026 05:05:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3FA06B05CE; Wed, 16 Dec 2026 05:05:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2F8F6B05CF; Wed, 16 Dec 2026 05:05:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 795926B05CD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:05:07 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EA5C2120974
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:05:06 +0000 (UTC)
X-FDA: 85549413012.10.62F9209
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	by imf25.hostedemail.com (Postfix) with ESMTP id A6C77A0011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:05:04 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="r/Uz0gZG";
	spf=pass (imf25.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415505;
	b=nWg7TgJM4Z01t8n7b6TSUd+d6680VLSFtTd04HWQC4vrQjPi57zyZhsN7IJ0VHoIO9ihE6
	KEFaIkDjpuBVCk0SiB1FXMBlGxu/7xm86zwSyfxkolfPrnAaibXAU0POJsrSk5FEcHmpDo
	aVEynwprp/EPbsqfTQ30CVNkInDn4UQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415505;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cjGlEzNGJaYEgsRGuMhpeJz1eSvnShKZmibYuakJGCw=;
	b=6pZtViBRNpYHVKwJZtbcWhKAb8AeA2ue7e0dsvn+MLQ/5GtgL0pdIv9astsiCrquCw84jb
	TOnQ9zL0R+slek9ugFlVZgrmhAFEs2K4K0Ou7IRnZ064qlWBpygnqUalDcNi5shYifg01I
	QCymq2rtAsTn95iJhuusRPb52d5xO2U=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="r/Uz0gZG";
	spf=pass (imf25.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415504; x=1828951504;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cjGlEzNGJaYEgsRGuMhpeJz1eSvnShKZmibYuakJGCw=;
  b=r/Uz0gZGjsxhabdw2kx2PwiSY1QajjXB7ZweGTikhBcm6ta7mzrfE6tR
   2rVuIB+XvIzpJ5GRss9jpxVfA9oC25xt1U6vXUVDsTUSz1EUb0Y8CZjVi
   KAedg+kxFpjoCmh4PT82vRIuV2l1bcSHsMOIRNbx/do00DTazKYIxPxz3
   oinBj58K6ptmnpd5VALo5s9yDqYDYt3KagrcpMRDb1eCg45jka+Z/wQU+
   WxeJLW6lMqxxNJUfPORbHjfINsiO3FfXLdqel7rpDPhGMLAcXvL7dCa9b
   hkjhDGX5Q72AzY6LK6uUV6eVvde10AF3EXk70LkKBUwkMOQ02HbdR/UK/
   w==;
X-CSE-ConnectionGUID: B/mBwJtHTXmyKAt3uZ1rcw==
X-CSE-MsgGUID: rv4wGud7RNqaEK8DcIYqBg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36853689"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:05:03 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:5910]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id ecfa25e7-4fb6-4bf3-9320-dabdf2ce1a90; Wed, 16 Dec 2026 10:05:03 +0000 (UTC)
X-Farcaster-Flow-ID: ecfa25e7-4fb6-4bf3-9320-dabdf2ce1a90
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:05:02 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:04:58 +0000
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
Subject: [PATCH v2 16/40] nitro_enclaves: Turn the command reply into a per-command union
Date: Wed, 16 Dec 2026 09:54:52 +0000
Message-ID: <e11c0c2b4ae9dfd5f2e6feb7742ee5036daa2603.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A6C77A0011
X-Rspam-User:
X-Stat-Signature: jjmwq5tkjhg4iftk5kkjkisdcebx1gom
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797415504-289082
X-HE-Meta: U2FsdGVkX194Hs9p7kmcNm62jGeBfmdPHgdZh5XRYrGBCDdanPvF5nUzco0xD6GlAegWjN3C87eUeDdj+2PyExRV7HVX9oBH0ZrfBeykMpUETLSoGnYALriQP0JzAnVMtVUSoKeiilJ5c8CdWreVRf9qLRXErPQX4z3tYMbgCsM6ikM8flOQe492ktrruhwxPSY/PoKpFwRxk0L07DJORBouMa289AF6IPXvC+uut8UMH+qzYTISH3QghjhwEfbjl6PJH29LbK/cXG+0cBdn8wtxxt8J7xP885tQBN0eZgzSg+D0fI/8dVam8okQ6zpDoAWqBZgcmb+wmOXV7GcxdJ8xa3o2DKhLGACHPChp2xD3siLIHtGsA3/3xf63EQNUuCs4Y5TC8qB9TMdA/uFErOn43+b05uEqavN495EClN5ZF18e9rhSGHCxoAi7MUOpZj/T7MlU9Xe8YPoufDD3bnJmt9bn+RCl4eiZaCGw4TgQebYAkKq9CTfEbYxEZJ5g1QOj0yWgZQETKsc5K4SsBQGbU4DWnOW8mD5U7K6Vlve5NAkI8aK0NadUQvc/A3kYrJuKeO6YvjtEJtPfX+28qeQovgeycOkb+2oYC4iNIO6PEIohxLJYIBV/gc+Zw+eOnGJPwSDwrCbI4suM7F4yp8HGOLvyZb1yt3Kdn59R9yCnHihID0fLTZQ1ju57IU3gdMDejC4gRc0ZK48zhJZf9+BFNj/NojvSbR1Xemg3WnVdWqykba1w/fLpSwUpYyfEtzp/UVDXt8V9wUDnF0pwBd/PxcHFiRFI+Cqd+1KBf6JWKt+KSepzxeJiuQwXor/QteKUs6Ro7N48QKMbFd66/0NGngX8G+FG7WlrRGLwZE8FiZv+6i31dc2Q1oZBZalMO+r+/HBDDx42OxDVcdwBZ4VKRYAbA9JM8KAnRtwJNgzU6CKAFNY6Wn8voVa+w2eH3mAt9X1GGui1lu4e5FC
 cu6iTFkJ
 Uih+PGOyexv3m0Qa7ix7DI/0WCRcSZ6m2hiGT9F7rJjZ2ll9JSLgGzPSlyhecPkuTs9c5xuhGTxBApszNcAg8tlW5dh/FZbYUZ609eS1d4wCmRxOheXsCIn/AeOV/6bJsDG16dlz0ynCTHM2beqr77glq1WBn/JKgJS5DXCavnQyQXxhCAv/Mr2OB/C2tbf9svXJ9k/mi63ljSLMBD3WKR1VhYoEwoQHutbPlgM96zQnA1LmwHPSZgDzjAAH9PB1+Mw4eqVTO0GXCLiY7xm84wJUUZy3mTZDtBptzJ9/1Xha4lZ7BITnBgg427trF4afsp7NphkeBO2JBiuM8Fw/XPKa2CEP+Rc11aVtkqxmNRGyWdC7ZjWLxtZKzO2qrfT3ASxhVWS3zM5XGiVCmF3khACe3XefpnvD+dvSPUuLbCF6ZqRu6uMIJSsPXEdIn9gM4CLVSR7672vMmLePcBHhz2XJzu9dSnHTlLoBxkKtszGoBJe79084/RZj/gKtSwcIkU/Vyd+v4I4wAd5pKkg8SexgbPBF1oe/lPNERiCpLgLbuky5937KO5KscFjKn3tPQh3ywUU4AyAeXamEusoc5jbtOv7ucp2EW5mEjuvh64Uctd0s5PzPpweM0W/A+Abuo2c9jeG8iuyxYqDSsYUAe77itwUJ5vhPP8hDgxPl1M2XRYMiOI4ik97iKOHijcNBMXrFLZt7Do3rZPuBO8ShGTQp312tQDWfKJcFJXsk4UsdPWxAndNOyQPTQrnwwweJKM+8XtWLR/iqomnRumFs7fpBxKv8IwKMtCi1ovL/r1JYHNlzHut+nrP/83BGBIecApC+nXb6/VwVuRti//d2PAGZieTgg+BL9+LgahnVYNB7nqbtTlapSTcV5MjrSRZUua/WZV2/GN59ffKM0Rfp49JEe29svLn8awSQMp5mPD+ruhro=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation to support Nitro Sandboxes, whose commands carry
unrelated payloads in their replies, convert struct ne_pci_dev_cmd_reply
into a per-command union. A command with fields of its own in the reply
gets an arm holding them, and a caller reads the reply through the arm
for the command it issued.

The device writes every reply into the same 72 byte window of the PCI
BAR and picks the offset of each field itself, so we place an arm's
fields at the offsets the flat struct gave them and name the holes where
another command owns the bytes. static_assert() on every offset and on
the total size pins each arm to the layout the device uses.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c |  6 +-
 drivers/virt/nitro_enclaves/ne_pci_dev.c  |  4 +-
 drivers/virt/nitro_enclaves/ne_pci_dev.h  | 86 +++++++++++++++++------
 3 files changed, 71 insertions(+), 25 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index a1a24b80e0f72..b7752fd2d6f59 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -1884,7 +1884,7 @@ static int ne_start_enclave_ioctl(struct ne_enclave *ne_enclave,
 	 */
 	queue_work(ne_devs.ne_pci_dev->event_wq, &ne_devs.ne_pci_dev->notify_work);
 
-	enclave_start_info->enclave_cid = cmd_reply.enclave_cid;
+	enclave_start_info->enclave_cid = cmd_reply.start.enclave_cid;
 
 	return 0;
 }
@@ -2747,11 +2747,11 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 flags,
 	init_waitqueue_head(&ne_enclave->eventq);
 	ne_enclave->has_event = false;
 	mutex_init(&ne_enclave->enclave_info_mutex);
-	ne_enclave->max_mem_regions = cmd_reply.mem_regions;
+	ne_enclave->max_mem_regions = cmd_reply.alloc.mem_regions;
 	INIT_LIST_HEAD(&ne_enclave->contig_regions_list);
 	INIT_LIST_HEAD(&ne_enclave->mem_regions_list);
 	ne_enclave->mm = current->mm;
-	ne_enclave->slot_uid = cmd_reply.slot_uid;
+	ne_enclave->slot_uid = cmd_reply.alloc.slot_uid;
 	ne_enclave->state = NE_STATE_INIT;
 
 	list_add(&ne_enclave->enclave_list_entry, &ne_pci_dev->enclaves_list);
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index 1aed899fa9e93..a4cdc84bfd2cf 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -413,8 +413,8 @@ static void ne_event_work_handler(struct work_struct *work)
 		}
 
 		/* Notify enclave process that the enclave state changed. */
-		if (ne_enclave->state != cmd_reply.state) {
-			WRITE_ONCE(ne_enclave->state, cmd_reply.state);
+		if (ne_enclave->state != cmd_reply.info.state) {
+			WRITE_ONCE(ne_enclave->state, cmd_reply.info.state);
 
 			ne_enclave->has_event = true;
 
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 6ae1728148f7c..1752b78b3c021 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -288,32 +288,78 @@ struct slot_add_info_page_req {
 
 /**
  * struct ne_pci_dev_cmd_reply - NE PCI device command reply.
- * @rc :		Return code of the logic that processed the request.
- * @padding0:		Padding for the overall data structure.
- * @slot_uid:		Valid for all commands except SLOT_COUNT.
- * @enclave_cid:	Valid for ENCLAVE_START command.
- * @slot_count :	Valid for SLOT_COUNT command.
- * @mem_regions:	Valid for SLOT_ALLOC and SLOT_INFO commands.
- * @mem_size:		Valid for SLOT_INFO command.
- * @nr_vcpus:		Valid for SLOT_INFO command.
- * @flags:		Valid for SLOT_INFO command.
- * @state:		Valid for SLOT_INFO command.
- * @padding1:		Padding for the overall data structure.
+ *
+ * The device writes the reply of every command into the same 72-byte
+ * window. A command whose reply carries fields of its own has an arm of
+ * the union below holding them, at the offsets the device writes them
+ * to, and a caller reads through the arm for the command it issued.
+ *
+ * @rc :			Return code of the logic that processed the
+ *				request.
+ * @padding0:			Padding for the overall data structure.
+ * @start:			Fields ENCLAVE_START fills.
+ * @start.slot_uid:		ENCLAVE_START. Slot of the started enclave.
+ * @start.enclave_cid:		ENCLAVE_START. Context ID of the enclave
+ *				vsock device.
+ * @alloc:			Fields SLOT_ALLOC fills.
+ * @alloc.slot_uid:		SLOT_ALLOC. Slot unique id of the new slot.
+ * @alloc.reserved8:		SLOT_ALLOC. Bytes owned by other commands.
+ * @alloc.mem_regions:		SLOT_ALLOC. Maximum number of memory
+ *				regions the slot accepts.
+ * @info:			Fields SLOT_INFO fills.
+ * @info.slot_uid:		SLOT_INFO. Slot the reply describes.
+ * @info.enclave_cid:		SLOT_INFO. Context ID of the enclave vsock
+ *				device.
+ * @info.reserved24:		SLOT_INFO. Bytes owned by other commands.
+ * @info.mem_regions:		SLOT_INFO. Maximum number of memory regions
+ *				the slot accepts.
+ * @info.mem_size:		SLOT_INFO. Memory size added to the slot.
+ * @info.nr_vcpus:		SLOT_INFO. Number of vCPUs added to the slot.
+ * @info.flags:			SLOT_INFO. Slot flags.
+ * @info.state:			SLOT_INFO. Slot state.
+ * @info.padding1:		SLOT_INFO. Padding for the overall data
+ *				structure.
  */
 struct ne_pci_dev_cmd_reply {
 	s32	rc;
 	u8	padding0[4];
-	u64	slot_uid;
-	u64	enclave_cid;
-	u64	slot_count;
-	u64	mem_regions;
-	u64	mem_size;
-	u64	nr_vcpus;
-	u64	flags;
-	u16	state;
-	u8	padding1[6];
+	union {
+		struct {
+			u64	slot_uid;
+			u64	enclave_cid;
+		} start;
+		struct {
+			u64	slot_uid;
+			u64	reserved8[2];
+			u64	mem_regions;
+		} alloc;
+		struct {
+			u64	slot_uid;
+			u64	enclave_cid;
+			u64	reserved24;
+			u64	mem_regions;
+			u64	mem_size;
+			u64	nr_vcpus;
+			u64	flags;
+			u16	state;
+			u8	padding1[6];
+		} info;
+	};
 };
 
+static_assert(sizeof(struct ne_pci_dev_cmd_reply) == 72);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, start.slot_uid) == 8);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, start.enclave_cid) == 16);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, alloc.slot_uid) == 8);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, alloc.mem_regions) == 32);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.slot_uid) == 8);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.enclave_cid) == 16);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.mem_regions) == 32);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.mem_size) == 40);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.nr_vcpus) == 48);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.flags) == 56);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.state) == 64);
+
 /**
  * struct ne_pci_dev - Nitro Enclaves (NE) PCI device.
  * @cmd_reply_avail:		Variable set if a reply has been sent by the
-- 
2.47.1


