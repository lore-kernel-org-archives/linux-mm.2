Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37252606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=EOMluWsg
Received: by kanga.kvack.org (Postfix)
	id 4C9BC6B05B4; Wed, 16 Dec 2026 05:16:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 479F56B05B5; Wed, 16 Dec 2026 05:16:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 390F76B05C8; Wed, 16 Dec 2026 05:16:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 15CFB6B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:16:32 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0B2D3C091F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:16:26 +0000 (UTC)
X-FDA: 85549441572.15.B01C6EC
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf30.hostedemail.com (Postfix) with ESMTP id C92C08000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:16:23 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=EOMluWsg;
	spf=pass (imf30.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416184;
	b=2OypEPEkX0CgLqwuCqc7EwEGwBUtpCFhAasSL7G3udfi4nJUvi25XkG/ieQ9r6BqN4wydZ
	S095wzmb9u38wddje8heRP/GVfuO3XX39vVfC4nqzp2u4n9o8JNgz4CH8lD/+gd3/yDtqE
	oMCfQJaweJni8Nf/Wn6HISccjnE0GQU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VOGCCLYCSaeGU4Ea511wzw3KT5KT8ZGDvZK2ABhCHf4=;
	b=wnzOWZA1dx0C7RMgoKTnsdn5EQRUt9xnnytRsZItk0Ima/kSomMgPJYMXfnenu9kxZN2l6
	Qfda3SknyaG6A8uJO57P9IhFyfwD0GYKd2P/LcEoNasaqcIYS816051ocm9uz7Y+LnQx52
	qAmI8Kau1ODFy5mHTSbCIMXfUYsTO0g=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=EOMluWsg;
	spf=pass (imf30.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416183; x=1828952183;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VOGCCLYCSaeGU4Ea511wzw3KT5KT8ZGDvZK2ABhCHf4=;
  b=EOMluWsgdF+U/DyOzaf9Za0JPmlpxzrKnSexTyy96wLsbPHk5utWADke
   xiE6hnezlqWcw62xs8YoXD0gX73Y54NOqpQLbGeS4XIXk2mbodvR2q6tI
   k/1M17hVe3HkoutW1FUxV2d5WKr9QrhKBuIiRRFHCzfMU9tZIpRM3ikTB
   l1KB/MC79DT/llIjvudtmFk0Z0/9L/X9bqUVEYlN08K6kg3zlR20jzqdG
   fQMISO4419Ldpofj4+c7vFgdDlMqOWltvxFfezahkpk+4kj18YgAAbJ6v
   M+IARFyO6wQZ0wK1rdbVKWptQpme7g/rUCiAv98D2I0o1EVYu213Le14+
   A==;
X-CSE-ConnectionGUID: rMfOI8tuSDqRgD9JLHh62Q==
X-CSE-MsgGUID: cL/HfdVLSOCnDcl2Wbhp+g==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36928246"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:16:22 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:20607]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id 647c29b8-798d-40f3-8751-8cd4d6e1a69d; Wed, 16 Dec 2026 10:16:22 +0000 (UTC)
X-Farcaster-Flow-ID: 647c29b8-798d-40f3-8751-8cd4d6e1a69d
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:16:21 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:16:17 +0000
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
Subject: [PATCH v2 35/40] nitro_enclaves: Add NE_ENCLAVE_DIRECT_MODE
Date: Wed, 16 Dec 2026 09:55:11 +0000
Message-ID: <f8f36793f8d7d4326fb98716953288461d344f98.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: hpz98ysp3r5kg8bxi85h1q53zd4otqsj
X-Rspam-User:
X-Rspamd-Queue-Id: C92C08000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797416183-916677
X-HE-Meta: U2FsdGVkX1+m0n5klVn1oJ1KTkxR8frhFe23l5VcI65A/xext+G7aK+9Rx6vZbuCdwGJ++CykR1DxszFb7WlbgjXY9pEuAUj7fo1BBxxg4hUyd4hoZMrMBvIpNIMu5kLpo6xaT6nKGn1pEnZ+X3acYcFM8Zky9eaKDhFudLg5XLDOzJTFNNirbjrZBUdm945cJ3K5BXDUrtwm7XnVPsebN/y5RWSEJ+taaJkZDHn2BgTlbClgyhsVtqJ5km08LGEJfIPniU9uXtSyH/jpwxjbKeZXzkaIR2kyJc/s9X93FHODKbtIGV3LVolsqhRw1cr2It/oCgLuzOcXcZOsQOUuc0jQMWmgcw1lMkNojK8BM3c1xClAgI9yW7WmMCcqpt82EBYVlDAxKVBDFmEx/1ddJShcHLQKbpNj6PvrWoxk9mLD1KzLmSUAMoGHAMgenMPy/q30VaKmOCWcCUrJoEqkDl11+L3VVINQ1wsBh0rTVoi2+H5AAGtfAA/bXljItj33HBqorzkTD9NUbNpXO3QStRKiB4kT9oGQhjT8wq5zTy0r7jPQpZJ6dVswd1J5+PgZHuQB0gPpfTzjEPpU4gg/UWaAzWoIzBALk3HosO03ISC8hOGonHUEbRHTQM4GQEQYfTkvUoMEIaT1cy5bZKiKlwa4APO9DRk9z6ik5CN9Q3AtsaWuFVTvSTjwYJusgd5J7BpS0w6VAuWXVqGhjsNatfaN5WQ1UPKjpNdJYTFnf6cHwOnHmMSfBc4kFVxMVR9Z1ClnfiMbTVOWvx0Va/Vr6bEnpFSpLBp3aSs4IC0VSIOrpDCfWULYGqK8rTfl2bDW16rwYUJix1RYQFgePW9f6bR8X1lNJY1IfjCQbpY/KEoojIl9Bjjzd4WD9Mj7L+7uNcAhR0HHenk+cHjr+XcIsx3Bt340aYz85IS5O5+XuywTBJ7NdIN4yq1cz1YAnBXmvlBkycFoFcYvQ6HZGN
 Wjf+dKJS
 ZciRXDl5iVy9XnPjKkNHAZM4fGxX9WcOIQMCUbfTPNCKKPsOxlXOZ3WkppT+2yBapEJl70/C+Vzth7aZKhEu/EM7zu7zhVpLxyZDBwyzZppVmkgyp2ROuAG66XFdlkIGq84BkCEmouvR0Fl2Ukp/Jklw6mQZ4m2SW2Wu/sqchqGFZA0zjtTWUHWvIYCT6LlupBAyCYVXgsFi8FIh+a0s9lmQ+ZP8iNYBWYf3+IGwSJ3BBzgZHtmQ+MSoo5oqt7Jj+/P50fN7uq8638dApLMb/MTH7bboJz5ETR/2rLj6mR2rjRkBDzkRI+vxrhWveC/DfPmmH8QOjmztiOhUsSbHBr36w4ArNJj6s5ehmFjdh2AgGnflcZM7zVem+4zQzvwD0bE2EUxJ9vgbHpvapI8U1C7okyIdL2t/n+KZ85GBJuUOdG4VgeDkGhxTxyexzYACX67qHblkx9ntzgLeI7HarptNIpJZe7Kqh8li8bnVLIc/HwF/HOSTUjpDGAA3HsasslYa5Ztt+8N2o2woz2Z91T3LSmJXT5Wae971Mp9/awQZP4niMX90h4ChOW0jij0TfJA1XTkF56757oVMwn9+Q758ESFFtD7ZqdZYZAuFyMXTRuqUagqs8wxkZ5f1r3h1/iDLoI99S/Mu2xZtTnBjgL1BT2ZbGj1q+hLpFZsxKWFmDq3bxRAVNcuqfD1GE1VlpfLtgvme92OUKgkpfHgcDOcZDVLtdOBE2Q522bWOf35GBLIB48mkgN0Cc/uRa68MxDJhWZ2q7JoNaIm9+D6ujdrvxnqRTkzEmTeYKTFQ4bigfk1GUGMIMDu6gWkBVslLGjfJxBOfHwkn1zEGK9eCL81iKqxODyyQ+NrxbZxQubLA1hAU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nitro Sandboxes introduce a mode called direct mode, in which the parent
keeps access to most of the memory it donates to the sandbox. This mode
disables any attestation, but enables guest kernels that are not aware
of the Device Memory Buffer (DMB) to work. A DMB-aware guest kernel
places its virtqueues and buffers in memory the device provides, so the
parent needs access to that memory only.

Add NE_ENCLAVE_DIRECT_MODE, which asks the hypervisor for a direct-mode
slot. Allow NE_ADD_MEMORY_REGION to use an NE_MEMORY_SHARED allocation
for a slot that carries this flag.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Leave recording the launch flags to the PCIe mode patch

 Documentation/virt/ne_overview.rst        |  4 +++-
 drivers/virt/nitro_enclaves/ne_misc_dev.c |  7 +++++--
 drivers/virt/nitro_enclaves/ne_misc_dev.h |  3 ++-
 include/uapi/linux/nitro_enclaves.h       | 19 +++++++++++++++++--
 4 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_overview.rst
index 012fcb394a2ef..5984fd32ec07a 100644
--- a/Documentation/virt/ne_overview.rst
+++ b/Documentation/virt/ne_overview.rst
@@ -183,7 +183,9 @@ memory region per contiguous run it is made of, or fewer where runs turn out
 to be physically adjacent. It also ends writing: the memory is the enclave's
 from that point, so an image goes in first. It takes private allocations
 only, since memory the parent can still reach is not memory the enclave has
-to itself.
+to itself. A slot allocated with NE_ENCLAVE_DIRECT_MODE asks for an enclave
+whose memory the parent keeps access to, and takes a shared allocation as a
+memory region.
 
 An enclave's memory is laid out in the order its allocations are given to it,
 and the offset NE_GET_IMAGE_LOAD_INFO returns is an offset into that layout.
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 1b06d8a6097dc..efd8cfa375f7a 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -4880,9 +4880,12 @@ static int ne_add_memory_region_ioctl(struct ne_enclave *ne_enclave,
 	/*
 	 * The parent may map a shared allocation and keeps any mapping it has
 	 * for as long as the allocation lives. Memory a region is made of is
-	 * the enclave's alone.
+	 * the enclave's alone, unless the slot was allocated for an enclave
+	 * whose memory the parent keeps access to, which is what
+	 * NE_ENCLAVE_DIRECT_MODE asks for.
 	 */
-	if (mem->shared) {
+	if (mem->shared &&
+	    !(ne_enclave->launch_flags & NE_ENCLAVE_DIRECT_MODE)) {
 		dev_err_ratelimited(ne_misc_dev.this_device,
 				    "The memory region allocation is shared\n");
 
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index bdcda83791f97..23e5908a9e8a7 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -22,7 +22,8 @@
 /*
  * NE_ENCLAVE_FLAG_VALID_MASK - Every launch flag this kernel passes on.
  */
-#define NE_ENCLAVE_FLAG_VALID_MASK	(NE_ENCLAVE_PCIE_MODE | \
+#define NE_ENCLAVE_FLAG_VALID_MASK	(NE_ENCLAVE_DIRECT_MODE | \
+					 NE_ENCLAVE_PCIE_MODE | \
 					 NE_ENCLAVE_PCIE_VSOCK_MODE | \
 					 NE_ENCLAVE_PCIE_VIRTIO_MODE | \
 					 NE_ENCLAVE_PCIE_NUMA_MODE)
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index b5545365b4289..aed07a828e3e3 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -58,6 +58,17 @@
  */
 #define NE_ENCLAVE_PCIE_MODE		(1u << 6)
 
+/**
+ * NE_ENCLAVE_DIRECT_MODE - Allocate a slot whose memory the parent keeps
+ *			    access to. The enclave produces no attestation,
+ *			    since nothing separates its memory from the VM that
+ *			    launched it. An %NE_MEMORY_SHARED allocation can be
+ *			    given to such a slot as a memory region, which a
+ *			    slot without this flag refuses. Requires
+ *			    NE_ENCLAVE_PCIE_MODE.
+ */
+#define NE_ENCLAVE_DIRECT_MODE		(1u << 1)
+
 /**
  * NE_ENCLAVE_PCIE_VSOCK_MODE - Allocate a slot whose PCIe bus holds one
  *				virtio-vsock device, attached before the enclave
@@ -439,7 +450,9 @@ struct ne_add_memory_region_args {
  *			  enclave image goes in before this call. The allocation
  *			  has to be %NE_MEMORY_PRIVATE, since memory the parent
  *			  can still reach is not memory the enclave has to
- *			  itself.
+ *			  itself, unless the slot was allocated with
+ *			  %NE_ENCLAVE_DIRECT_MODE, which asks for an enclave
+ *			  whose memory the parent keeps access to.
  *			  An enclave's memory is laid out in the order its
  *			  allocations are given to it, and the offset from
  *			  %NE_GET_IMAGE_LOAD_INFO is an offset into that layout,
@@ -460,7 +473,9 @@ struct ne_add_memory_region_args {
  * * EINVAL				- The argument is shorter than @flags, or @fd
  *					  is not a descriptor from %NE_ALLOC_MEMORY, or
  *					  the allocation was made for another enclave,
- *					  or the allocation is %NE_MEMORY_SHARED.
+ *					  or the allocation is %NE_MEMORY_SHARED
+ *					  and the slot was not allocated with
+ *					  %NE_ENCLAVE_DIRECT_MODE.
  * * EIO				- Current task mm is not the same as the one
  *					  that created the enclave.
  * * E2BIG				- The argument is longer than this kernel knows
-- 
2.47.1


