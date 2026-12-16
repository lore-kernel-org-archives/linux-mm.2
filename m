Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2818606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=OeJUaE0Y
Received: by kanga.kvack.org (Postfix)
	id 038EC6B05BA; Wed, 16 Dec 2026 05:18:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 010C36B05BF; Wed, 16 Dec 2026 05:18:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E42DE6B05C1; Wed, 16 Dec 2026 05:18:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5DCC36B05BF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:18:14 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 11D04C0928
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:18:13 +0000 (UTC)
X-FDA: 85549446066.18.EAB9A0D
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf27.hostedemail.com (Postfix) with ESMTP id B9D5E40005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:18:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=OeJUaE0Y;
	spf=pass (imf27.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416291;
	b=DH4WR0s+knp3vTHCzg9U+4u6DtJDBPSNPkV+uO2ssn7CS3m/rZO3IV54mhfs/L+TmTSVZv
	y5tzVlW+XtJmP3SCIWE28cgNAVmP0gOaV0/2b9x0XButOYmOIW2FPJCDEsrsppn817q1GZ
	gj777pPfAfMU15Zb2hGXfSYjTVDPQHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416291;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eszzHt0TiA51R9ykRcAH5gqG6kNKk8MPSIzG62ZmGaM=;
	b=tXtP9JubY0tpR1unxNXDXbHkMuOn+tFRYD2P+tjxwi1GoTOXIcb02rauPCDT8NvW+sCsMb
	LdMOJvEoSg9OQcjg3OPPOyUBfGqxuJfp5HEds1Cwgj5z8vrpt3GNT7DFpI8TQXEZ1GBv6O
	/jbGZuxmQJ1dmq3Od7yciE+dxXjhdhw=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=OeJUaE0Y;
	spf=pass (imf27.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416290; x=1828952290;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eszzHt0TiA51R9ykRcAH5gqG6kNKk8MPSIzG62ZmGaM=;
  b=OeJUaE0Y9LYaW4t5beG9geBO9jlMSCTDYRuEuxhD+QzosD0HHISr5BAE
   7yRiKcbefb7Ng/9Wn5nhBYa1qwyAY8i93VqcDUgzNceMm8fcXvABTSRg/
   3fBok9+V62ukxbFssV+hPUuzpb++tNfSAGGvXhu3g7JvXTzOnTvLSuh7f
   WdfrZ3pfmKMZj2pEkVkbBVGV4kYNsJZP/r1Qxtu0nmW3uitGhQG0zCaj8
   AwXiCHhJQC1R8UMY+xZHeSaeEFvXaqOy913c9cq0HqSczJeiMujg3Ksba
   EjTRpamJdtWYbVz/arN9XKJPKMdWHFwm8FYou6HrkoEXyS/SSWr0yjNlR
   Q==;
X-CSE-ConnectionGUID: n7peWzMmR2qr2WfgsCS5QA==
X-CSE-MsgGUID: o+sDdBcrRYqHEg3HFnk7og==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36928515"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:18:09 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:23707]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.41.20:2525] with esmtp (Farcaster)
 id 1092cf54-80fa-473f-a2cc-d5b6082098c6; Wed, 16 Dec 2026 10:18:09 +0000 (UTC)
X-Farcaster-Flow-ID: 1092cf54-80fa-473f-a2cc-d5b6082098c6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:18:08 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:18:05 +0000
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
Subject: [PATCH v2 38/40] nitro_enclaves: Add NE_GET_CAPS
Date: Wed, 16 Dec 2026 09:55:14 +0000
Message-ID: <6488526b17a272fa3fdd3215ff46b0dd9ddd8f4f.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: rq98wkccbxn469j739c4xu7x9jnpr34p
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B9D5E40005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797416290-523525
X-HE-Meta: U2FsdGVkX1/67fpDLLlQBcG0GIF9vavnFI4DS59Q9mxw8CzWFiBVX8lxSnHPuSFFtSKTmaWz/EAkULAx4SdC+05tKzsax5UDur2mLqKDr+Y+oXkpTntB776VBxQaj3LVwOiTUybV1WGYYNniOU+UVUth24DydzkaMpipuJFhYMzivJKGto4wvB2t/+VkTYDfqsfaN4Uwq0C12l/f4rri4pzompRVA5qOiOWG+X/rjD3Wq0ICmv7bre4knT3X7Ln+UyFwhejE+msnaOo2Mad4CJY9+4y36LaSId2nCpLvYxuJMZHANCuzIBdiLKcPOBAdztL8X4FVz0oOhbxGZvr7rLrgFX/a95J7EADPHhW83gQ4TEYq29wFRUb4/9ajXsus24QtRzhAlERS1idm/VhSr+FbAIEiNBHPLBj7CT/iQQtnVBQjvC6hRUfFn0/FsG9hnkBkj/4Qlm+MfCjqP4wgePyOXk5OKyEj8ybNV4qxXhU5hYg0c4gSHAMe6vBz7xvgEYBhZuuDyIzitdZfucK2beEW+L0sfMlMXpGx5u93Q/oFG24y+SEkNinPhqm5TghMt2K1zaqSFI+rC9XXwrEmbHQRA0exM5b9JjgmX2ws7OJs47RCjxG2l/RX42EejCY7PmcoFGNDSPkjFplpp3J/hr8tr3e3i3c3fOaPHi2hgd00GkLUtNmJuO8kLU2mh0cqSkcT3QkATZTlSUdo2WzQWG21yEgyNAYwM00Yh7fmtlskSfR6VQd3vULwOBN18TQTvQBKKpnglzGSex343pzADbxGiS1AIGQFSfMspAuuO4NynpKTFETVYJX8DfoVk2jvEsZ17d1o6QikrfiR0whPSWaosSJmSw2SDtBvUrlsyLvooEFkRYtupOas5Ttn3H7YBIl8ziFGl0gdPlTZ/cQ9MDwKdsMYfy8lbJlBfEbUV6RsUbUY8/QfsbE16kBi08nc6mv5aSehUyNS6/KOn83
 bPXpK26d
 lwMZO0q4mru/f+bmfeZ8Uwc6rEgPLuCEgl5OScvbJMrSc6xg39Yk8PACpfdueQay9u/D5vreAdAlx77Zu1q1yBuB8GSyalzX1gxugXH3gfxPIH8Yqu6IA5mveA7ZkajP6as3sPmXu3lsfEtWol67eSEmChrZGBS7rupNrOYqSs6n4mltehNI6ljnkvlM7HjEbg8MIGILEr8f/iAfHrmJe8RT3gKQ8/rvI1rMmcp6ORbh2niM5zp6w63YjVfXDMF2MOepVgj/sw3PprZWx+PQq4ViRB/XZn51Xqjf5RK2QqfP1csR+V8XgVX19sWFQrKvJ2F043V+/RVsNzQKPulM4TNLAj9HW01dkMT/bKW5qh7YShkfXSmkcC92mvls4CnMUMdYshFtangDeYDFk1iuzvtUd6jlBeGrUxN730d+0DXoVrvVtGUtlEivpI+v3xFxBSRnJtv6Yu4+y1ciNyUGbu20oF9CgB0VGkJduFIoc/5wi5jpwENdrT1k9XJpVte/nDCadPIcABxKdcLCQaFlh92wQsCHO5xe6qkwFd91jmkB/meAjNI16patm0K/z1HtH1kHiyju2rY4rJKF3KBIwTfLW59226qOyEbi5LSnJHOBIzsajvTDXoGOn8wJJ3jOofqBdlYBWA/Tz9cs/eaJYON3Z9/Q45MDB85S01PuUW8P6vTY9RoSmPGfFhWf9eNnNlkuvKBoMDW6sQNRt6sgHf2k08F0Mo+Z/tzHQKie/n1LDUYkxsB01SzCuFeN+udNIFfpf9/zm83ySbTjaFB5ZV/ND7nx+FLzH/9rrWeS1IUohJz8UnYw00QO/VTgEg6WxWxiGyR1nqbPUtYNEf3HqkMn5i8vFJkbgPMw9dHtEKIuXtRg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

User space that launches Nitro Sandboxes needs to know which of the new
calls and launch flags the kernel and the host implement, how many
devices a slot takes, the size of the info page, the queue limit per
device and the configuration space NE_ADD_DEVICE takes, before it
allocates or fills them.

Add the NE_GET_CAPS ioctl on the /dev/nitro_enclaves fd. struct ne_caps
reports those sizes, the NE_CAP_* bits of the optional calls this kernel
implements, NE_ABI_VERSION, and how many bytes the kernel filled in.

supported_matched_flags reports the matched launch flags this kernel
passes on, and hypervisor_matched_flags those the device reports.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c |  73 +++++++++++++
 drivers/virt/nitro_enclaves/ne_pci_dev.c  |  33 ++++++
 drivers/virt/nitro_enclaves/ne_pci_dev.h  |  22 ++++
 include/uapi/linux/nitro_enclaves.h       | 124 +++++++++++++++++++++-
 4 files changed, 251 insertions(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index b720f00971bf3..17d9e2adde702 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -156,6 +156,19 @@ static_assert(sizeof(struct ne_enclave_start_info) == 16);
 static_assert(offsetof(struct ne_enclave_start_info, flags) == 0);
 static_assert(offsetof(struct ne_enclave_start_info, enclave_cid) == 8);
 
+static_assert(sizeof(struct ne_caps) == 64);
+static_assert(offsetof(struct ne_caps, struct_size) == 0);
+static_assert(offsetof(struct ne_caps, abi_version) == 4);
+static_assert(offsetof(struct ne_caps, caps) == 8);
+static_assert(offsetof(struct ne_caps, supported_matched_flags) == 16);
+static_assert(offsetof(struct ne_caps, max_devices) == 24);
+static_assert(offsetof(struct ne_caps, max_vqs_per_device) == 28);
+static_assert(offsetof(struct ne_caps, max_config_size) == 32);
+static_assert(offsetof(struct ne_caps, reserved) == 36);
+static_assert(offsetof(struct ne_caps, info_page_size) == 40);
+static_assert(offsetof(struct ne_caps, info_page_align) == 48);
+static_assert(offsetof(struct ne_caps, hypervisor_matched_flags) == 56);
+
 /**
  * NE_EIF_LOAD_OFFSET - The offset where to copy the Enclave Image Format (EIF)
  *			image in enclave memory.
@@ -3983,6 +3996,66 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 	/* Extensible Argument ioctls */
 	switch (NE_EA_IOCTL(cmd)) {
+	case NE_EA_IOCTL(NE_GET_CAPS): {
+		struct ne_caps caps = {};
+		struct ne_caps __user *uargs = (void __user *)arg;
+		struct ne_pci_dev *ne_pci_dev;
+		unsigned int usize = _IOC_SIZE(cmd);
+		size_t wsize;
+		u32 asize;
+		int rc;
+
+		if (usize < offsetofend(struct ne_caps, supported_matched_flags))
+			return -EINVAL;
+
+		if (get_user(asize, &uargs->struct_size))
+			return -EFAULT;
+
+		if (asize < offsetofend(struct ne_caps, supported_matched_flags))
+			return -EINVAL;
+
+		wsize = min3((size_t)asize, (size_t)usize, sizeof(caps));
+
+		caps.struct_size = wsize;
+		caps.abi_version = NE_ABI_VERSION;
+		caps.caps = NE_CAP_CREATE_VM2 | NE_CAP_DEVICES;
+		caps.supported_matched_flags = NE_ENCLAVE_FLAG_VALID_MASK &
+					       NE_ENCLAVE_FLAG_MATCHED_MASK;
+		caps.max_vqs_per_device = NE_MAX_VQS;
+		caps.max_config_size = sizeof_field(struct ne_add_device_args,
+						    device_config);
+		caps.info_page_size = NE_INFO_PAGE_SIZE;
+		caps.info_page_align = NE_INFO_PAGE_ALIGN;
+
+		/*
+		 * Hold ne_devs.lock over the register reads alone, so that a
+		 * fault on the argument does not hold up an unbind of the
+		 * device.
+		 */
+		rc = down_read_killable(&ne_devs.lock);
+		if (rc)
+			return rc;
+
+		ne_pci_dev = ne_devs.ne_pci_dev;
+		if (ne_pci_dev) {
+			u32 matched_flags;
+			u16 max_devices;
+
+			ne_read_device_caps(ne_pci_dev, &matched_flags,
+					    &max_devices);
+
+			caps.max_devices = max_devices;
+			caps.hypervisor_matched_flags = matched_flags;
+		}
+
+		up_read(&ne_devs.lock);
+
+		if (copy_to_user(uargs, &caps, wsize))
+			return -EFAULT;
+
+		return 0;
+	}
+
 	case NE_EA_IOCTL(NE_CREATE_VM2): {
 		struct ne_create_vm_args args;
 		struct ne_create_vm_args __user *uargs = (void __user *)arg;
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index 8c70f7cdf35e3..892cf2698c773 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -1114,6 +1114,39 @@ static void ne_slot_pool_read_geometry(struct pci_dev *pdev)
 	ne_pci_dev->slot_pool_gran = size;
 }
 
+/**
+ * ne_read_device_caps() - Read what the device reports about itself.
+ * @ne_pci_dev:	PCI device state to read the registers of.
+ * @matched_flags:	Where the launch flags the device reports go.
+ * @max_devices:	Where the number of devices it reports goes.
+ *
+ * The registers are part of the block a vendor-specific capability publishes,
+ * so a device without one is not read at all and both values come back zero.
+ * A device that has the block and reports zero in one of them names no value
+ * for it, which is also what a device predating that register reads as. A
+ * caller cannot tell those apart, so a zero is not an answer it can refuse a
+ * launch on.
+ *
+ * The registers are read on every call. A hypervisor update changes
+ * which flags the host implements and how many devices it lets one enclave
+ * have, so a caller asking after one gets what the host implements now.
+ *
+ * Context: Process context.
+ */
+void ne_read_device_caps(struct ne_pci_dev *ne_pci_dev, u32 *matched_flags,
+			 u16 *max_devices)
+{
+	*matched_flags = 0;
+	*max_devices = 0;
+
+	if (!ne_pci_dev->has_vendor_cap)
+		return;
+
+	*matched_flags = ioread32(ne_pci_dev->iomem_base + NE_MATCHED_FLAGS) &
+			 NE_ENCLAVE_FLAG_MATCHED_MASK;
+	*max_devices = ioread16(ne_pci_dev->iomem_base + NE_MAX_DEVICES);
+}
+
 /**
  * ne_slot_pool_alloc_run() - Allocate one run for the slot pool.
  * @nr_pages:	Number of pages in the run.
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index ed04f431976a7..92b0ad972c3b0 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -177,6 +177,24 @@
  */
 #define NE_SLOT_POOL_BASE_SIZE	(0x0208)
 
+/**
+ * DOC: Device capability registers in the NE PCI device MMIO BAR
+ */
+
+/**
+ * NE_MATCHED_FLAGS - (4 bytes) Register reporting which of the launch flags in
+ *		      NE_ENCLAVE_FLAG_MATCHED_MASK the device implements, zero
+ *		      on a device that reports none (Read-Only).
+ */
+#define NE_MATCHED_FLAGS	(0x01fc)
+
+/**
+ * NE_MAX_DEVICES - (2 bytes) Register reporting how many devices the device
+ *		    lets one enclave have, zero on a device that reports no
+ *		    number (Read-Only).
+ */
+#define NE_MAX_DEVICES		(0x020e)
+
 /**
  * DOC: MSI-X interrupt vectors
  */
@@ -878,6 +896,10 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_type,
  */
 void ne_mux_binding_free_rcu(struct ne_mux_binding *binding);
 
+/* Read what the device reports about itself, zero where it reports nothing. */
+void ne_read_device_caps(struct ne_pci_dev *ne_pci_dev, u32 *matched_flags,
+			 u16 *max_devices);
+
 /* Nitro Enclaves (NE) PCI device driver */
 extern struct pci_driver ne_pci_driver;
 
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index fd56ac6d27629..708b62eed9e52 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -129,7 +129,9 @@
 /**
  * NE_ENCLAVE_FLAG_MATCHED_MASK - The launch flags the hypervisor enumerates.
  *				  It answers for them before a slot is
- *				  allocated with them.
+ *				  allocated with them, and
+ *				  &ne_caps.supported_matched_flags reports the
+ *				  ones this kernel passes on.
  */
 #define NE_ENCLAVE_FLAG_MATCHED_MASK	(0xffc0u)
 
@@ -185,6 +187,114 @@ struct ne_create_vm_args {
  */
 #define NE_CREATE_VM2			_IOWR(0xAE, 0x30, struct ne_create_vm_args)
 
+/**
+ * NE_ABI_VERSION - Revision of this interface the kernel implements, reported
+ *		    in &ne_caps.abi_version. It counts additions to the
+ *		    interface as a whole. Some additions carry a %NE_CAP_* bit,
+ *		    and a caller after one of those reads its bit. An addition
+ *		    with no bit is probed by issuing the call, which a kernel
+ *		    that does not implement it turns down with ENOTTY.
+ */
+#define NE_ABI_VERSION			(1)
+
+/**
+ * NE_CAP_CREATE_VM2 - This kernel implements %NE_CREATE_VM2.
+ */
+#define NE_CAP_CREATE_VM2		(1ULL << 0)
+
+/**
+ * NE_CAP_DEVICES - This kernel implements %NE_SET_INFO_PAGE,
+ *			 %NE_ADD_DEVICE, %NE_SET_NOTIFY_EVENTFD and
+ *			 %NE_SET_VRING_CALL.
+ */
+#define NE_CAP_DEVICES			(1ULL << 1)
+
+/**
+ * struct ne_caps - What this kernel implements, and what the device it reaches
+ *		    reports about itself (in / out).
+ * @struct_size:	Bytes of this structure the caller has (in), and the bytes
+ *			the kernel filled in (out). A caller that finds a shorter
+ *			value than it asked for has the fields past that point
+ *			unwritten, which is a different answer from a zero.
+ * @abi_version:	%NE_ABI_VERSION this kernel implements (out).
+ * @caps:		%NE_CAP_* bits (out). A set bit says this kernel
+ *			implements the calls that bit's own documentation
+ *			lists, and not that the device the caller reaches will
+ *			serve them, which is what that device's answer to the
+ *			call says. Support for a launch flag outside
+ *			%NE_ENCLAVE_FLAG_MATCHED_MASK is reported here or, in
+ *			the end, by what %NE_CREATE_VM2 does with it.
+ * @supported_matched_flags: The launch flags inside
+ *			%NE_ENCLAVE_FLAG_MATCHED_MASK this kernel passes to the
+ *			hypervisor (out). A set bit says the bit is accepted on
+ *			its own, not that every combination is. Bits outside that
+ *			mask read zero here whatever the hypervisor does with
+ *			them, so a caller masks its request before comparing.
+ * @max_devices:	Devices one enclave may have, as the hypervisor reports
+ *			the number (out). It answers a request past it itself,
+ *			so this is what a caller plans against rather than what
+ *			it is held to. Zero names no number, which is what a
+ *			device reporting no number, a device publishing no
+ *			vendor capability, a device predating the register and
+ *			no device bound at all leave here, so a zero bounds no
+ *			request and %NE_ADD_DEVICE is what answers.
+ * @max_vqs_per_device:	Largest @num_vqs %NE_ADD_DEVICE takes (out).
+ * @max_config_size:	Largest @config_size %NE_ADD_DEVICE takes (out).
+ * @reserved:		Zero (out).
+ * @info_page_size:	Size the %NE_SET_INFO_PAGE allocation has to have (out).
+ * @info_page_align:	Alignment it has to have (out).
+ * @hypervisor_matched_flags: The launch flags inside
+ *			%NE_ENCLAVE_FLAG_MATCHED_MASK the hypervisor reports it
+ *			implements (out). @supported_matched_flags is what this
+ *			kernel passes on and is the same on every host; this is
+ *			what the host behind the device answers for. A caller
+ *			requires a flag in @supported_matched_flags always, and
+ *			in this field as well when this field is non-zero.
+ *			Zero names no flag, which is what a device reporting
+ *			no flag, a device publishing no vendor capability, a
+ *			device predating the register and no device bound at
+ *			all leave here, so a zero refuses no flag and
+ *			%NE_CREATE_VM2 is what says so.
+ */
+struct ne_caps {
+	__u32	struct_size;
+	__u32	abi_version;
+	__u64	caps;
+	__u64	supported_matched_flags;
+	__u32	max_devices;
+	__u32	max_vqs_per_device;
+	__u32	max_config_size;
+	__u32	reserved;
+	__u64	info_page_size;
+	__u64	info_page_align;
+	__u64	hypervisor_matched_flags;
+};
+
+/**
+ * NE_GET_CAPS - The command is used to read what this kernel implements and
+ *		 what the device it reaches reports about itself, so that a
+ *		 caller sizes its allocations and reads which launch flags will
+ *		 be passed on and answered for. The ioctl can be invoked on the
+ *		 /dev/nitro_enclaves fd at any time, including before an
+ *		 enclave exists.
+ *
+ *		 The argument carries its own length in @struct_size, and the
+ *		 kernel writes back how many bytes it filled, so a caller built
+ *		 against a header this kernel predates can tell a field this
+ *		 kernel never wrote from one it wrote a zero into.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0					- Logic successfully completed.
+ * * -1					- There was a failure in the ioctl logic.
+ * On failure, errno is set to:
+ * * EFAULT				- Argument read or write failure.
+ * * EINVAL				- The argument stops before
+ *					  @supported_matched_flags, or @struct_size
+ *					  names a length that stops before it.
+ */
+#define NE_GET_CAPS			_IOWR(0xAE, 0x29, struct ne_caps)
+
 /**
  * NE_ADD_VCPU - The command is used to set a vCPU for an enclave. The vCPU can
  *		 be auto-chosen from the NE CPU pool or it can be set by the
@@ -613,6 +723,18 @@ struct ne_set_info_page_args {
  */
 #define NE_SET_INFO_PAGE		_IOW(0xAE, 0x25, struct ne_set_info_page_args)
 
+/**
+ * NE_INFO_PAGE_SIZE - Size the info page allocation has to have, reported in
+ *		       &ne_caps.info_page_size.
+ */
+#define NE_INFO_PAGE_SIZE		(0x200000)
+
+/**
+ * NE_INFO_PAGE_ALIGN - Alignment the info page allocation has to have,
+ *			reported in &ne_caps.info_page_align.
+ */
+#define NE_INFO_PAGE_ALIGN		(0x200000)
+
 /**
  * NE_MAX_VQS - Highest number of virtqueues one device may have.
  */
-- 
2.47.1


