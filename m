Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 545CB606A329
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=q/WMQX5H
Received: by kanga.kvack.org (Postfix)
	id 71C176B05C6; Wed, 16 Dec 2026 05:02:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CB556B05C7; Wed, 16 Dec 2026 05:02:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 593A06B05C8; Wed, 16 Dec 2026 05:02:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CE5E16B05C6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:02:08 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2B0BD40E7B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:02:08 +0000 (UTC)
X-FDA: 85549405536.14.470CD39
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	by imf29.hostedemail.com (Postfix) with ESMTP id C064F12000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:02:05 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="q/WMQX5H";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf29.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415326;
	b=MgAjgOrvni8I35NvSPQZwszxJBAfJruj/AogqjB0Lzwe/M8qXT449jed1eo41jtGiWLbcF
	dltgiIxZ9Mf0v3WTLxq1grQnkW4jD44EzyWWwLBF/yGL+0x3MxLSBV+AERiw/DNhI2iBOr
	JN+pBzBwUjk+YEcNXzkE1UMwjni0C8U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DjWfuBH/xzxXyU12hTzUgpg2hTQOhdR7OQIo4j0gVeA=;
	b=yHwGTQc3ccVV+wXcZf4P2uEUP7XkL5xIY60xGXNw8IVdG6sMftJyOpismusk/WmP/4Mo1y
	T9hxGfYfS6mM8RgwuxhlX1yOr+FiDoNYuZg9azRTkZ0CYt5qNYC9JeadTcVavksyq//TIE
	WeRoxcgXtnUXAc8CLbl68VCvAZF4Xrg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="q/WMQX5H";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf29.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415325; x=1828951325;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DjWfuBH/xzxXyU12hTzUgpg2hTQOhdR7OQIo4j0gVeA=;
  b=q/WMQX5H77KB9W/mqn3iEx4j3HKKbnAjMqRY91GasfMHgwnVuyQGrOnF
   WsgI+Ho50Sb1trXsXyVdUGUgyKfWernIZSgN29lj7EqUmZE2MdOIZBnQc
   /tjPeW1JHe9hliKaBn56dwlbphZEoI70STOkM3HxoVksfYpA0g2EiTkte
   Si7WPeEv323SW3pl+vWLcUHlSuO8GUVWV8OWsO8IBHNak5VipOpuRSlfm
   7mJ6XA+6J+yie6nKxepnQO0i0jp5EAFzVCqqDugkcuUCO6Ur3ifWdGvrv
   krIjuzYEXrYiIglhztGrMLhv6KmvZldTC1b2miA4F2szcAlgrwga2I3HJ
   A==;
X-CSE-ConnectionGUID: 7xZZ9D+LRHum0DmD9QpZqQ==
X-CSE-MsgGUID: +V+yDSqqT36+NpdsHSYrqQ==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37044874"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:02:04 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:9031]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id e781d9ba-9f98-470e-b08e-3c0d0f318200; Wed, 16 Dec 2026 10:02:04 +0000 (UTC)
X-Farcaster-Flow-ID: e781d9ba-9f98-470e-b08e-3c0d0f318200
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:02:03 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:01:59 +0000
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
Subject: [PATCH v2 11/40] nitro_enclaves: Add NE_ENCLAVE_PCIE_MODE launch flag
Date: Wed, 16 Dec 2026 09:54:47 +0000
Message-ID: <1b6515914e825089a5dcdfe884a461b4965f67a0.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bcrzkk8k8g46tmnjtx7sy679djeo3ai1
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C064F12000A
X-HE-Tag: 1797415325-953547
X-HE-Meta: U2FsdGVkX1+V3OAkMc4FOkem9m3zrpRkgOn0sfZ7eGDpEKIljGWqShbLfdX5MiJT9Y1Iiu2AG2pWQ27XU/Vxg4vOAaDj4TDkiOHr+M6qpoEWm67pXMPIrpZNYa3PyQmCjgCkK8tJ3WO4YJYiGR89UUeY4cEd2UvAENeTvN4QVjXG4BKUnRFoudmAn1NOw5Z+RUoX3KP6jhycd73cqsNkkPvCs8xJEP+CXyZgtMfdxPFhoL4oNV7btYHWHf2lp26LYVOvJOfPHkMwz728WmoTi083D/1XEfI1kBsqVa6tK3MQh46pbDSNl1oQl+m+nnBuM/k7I55o3Qa2OV2Vz/K0266vb5Z44m5zQwFIbVHFXTr9RCgivBe2Zm3kktkNdO5HSRKmaFJ337O9JgUl9O8ythLdRdZsrPKTCd4KrduexpCwp7DFIRhv1qq4WlolVx1EqfhMOnBns+M1D4e1iiVgbstSPwLct4rYWoXVi/3Ex4kbNcQnnb0bK8JnHPSXwbxvh95nv3vjgKFjHoEvCpDqoEJ3rFlHs5GW2Boiz6LAN2Li6bQNQrgCFFZY5e2TEw9nWZ6ep6ZeeRVvxcrO+acAJdVaZuPrFGQGjOoS7N4LgqKD+C3LRJxcIfl27uXbBo88wT6xSkJxWrHMbKqll23qp/D9sg/nwuyiWdWUvU+Ye8Q6YGO8d7UH983vxH3cx9rd1gnV9oKNcWYg3eV6W+t8OAeMNx2hKfnkQ/r9694/9sc2g2XkTFYeZ7L7NSmO+nYwj+jyah1rNvQbmUmQx/l7lkRSqk18ZwBH0KeuOzw6wXOwDJhcflfggh+kfWJCAV2HYaNzc2J+XDNdx2nAb+ho3BXTfv5EcCeL7TcPAn9uSsYkKBHnu/mbQVw8N+g7kdYfkkkD1w55NdY8LOfWu+tDef1uIrbEKN/vlpPzaAVOEZJAnPvaUkb9F2Oa6hGnvBBu5e2Kax+8mEIqQZpFQ5j
 twsa6TpF
 3xYP4f/f9T4zOCZykoLPHizX64+M2YpCFoUOOfRApe59RV1g+6BrF2LebbTO85S2ELltuevwdk/SsnypEqY7bV55EYJJGkYdgDbNGSOeZ2rG0ce1EVHJmImx0WukPingrwnWZ0TWvccFB+gs8VKcLELSIybPo/teE9wqxWwSaEAkPJ4vmcLkCCIiL/VOk0O4+Rq70QGFylP4MktwCI0zi8Lpt21JezcapI+MT7gtJwyxrgjaBkKKMkK9M1BOU1UWxL23wBCyYdV95Gm81Nb3daI6tNvZ+xjAgIXZqdXDClOKyFfNA5uNAE6b1y0qwGY1UHzSLUSblgenCSz+GubCwnsrLpSmSp9G85XS46pz7jzUpDzIrQEMVqHyFElacciyD4z4AfTlXrFDAhui7gjuT38YTXtgqJ+slcbKgJ8+yMYlfAH4xnJElzkHotte92XYy8Yi23oMpkP3LNaBLJEpH27sg8bpO2BgkqZBhH5biVQBKMfBjiQCQjtAAatXv4L8eU4TLwn/04mkFciODxtRwMvChPtN6wQTcUHjl9CEfpLluYNPXC2cegSKELrArqs5IAGABbUa/BM4WGpLbJz/YVa0NVtsen6TAdilwS/Iy9IOgf8qGiNt4ZRmrZulejH7+fiu3OhLVvCNAFogrt6N+Hf8XibPwrIlPG1n3wVB8sjYIKa7lq1q+vfXt1BggcSZXO+ajA+l7VPCoNLVFBcDMytkblPWKKNgWDVKjE9BpN4xUcrKtFycaPvMo8jHFSuz3ES+BtyS0MKlsNH9IScls3cqtsJJfsCgal62/3NU00oSsoTkN+MvlFymb6lIyLkOALUfg5ngCBo1AiNmphVFF4xywGJ6hOH/kx4Dtzfv4Zc2J1Jt2NHMbi7tKstcnJDoRFFMrH09gSCSSBRfleN3FQhE0AZZFehjrqui7xKTLVw8KsHECizvGMb2X/g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nitro Sandboxes give their guest virtio devices that the parent
provides, on a PCIe bus. The hypervisor sets up that bus when it
allocates the slot, so user space asks for it with a launch flag.

Define NE_ENCLAVE_PCIE_MODE, the first launch flag, and forward it in
SLOT_ALLOC. struct slot_alloc_req gains a flag word, and at offset 0,
over the unused field, a payload_version byte that tells the device to
read it. We send version 1 when a flag is set, and the all-zero request
of today otherwise. Remember the flags a slot was allocated with in
ne_enclave->launch_flags, so that later ioctls can ask how the slot was
made.

A device that takes launch flags publishes a vendor-specific PCI
capability. A device that predates them ignores the flag word and
allocates a plain slot, so refuse a launch flag with -EOPNOTSUPP on a
device without the capability.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Record the launch flags in the enclave here, not in the direct mode patch

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 21 ++++++++++++++++++++-
 drivers/virt/nitro_enclaves/ne_misc_dev.h |  4 ++++
 drivers/virt/nitro_enclaves/ne_pci_dev.h  | 23 +++++++++++++++++++++--
 include/uapi/linux/nitro_enclaves.h       | 14 ++++++++++++++
 4 files changed, 59 insertions(+), 3 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 9b0b31ab6214d..454b3af03e0a8 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -2599,13 +2599,30 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 flags,
 	int rc = -EINVAL;
 	struct slot_alloc_req slot_alloc_req = {};
 
-	if (flags) {
+	if (flags & ~(u64)NE_ENCLAVE_PCIE_MODE) {
 		dev_err_ratelimited(ne_misc_dev.this_device,
 				    "Unknown launch flag bit set 0x%llx\n", flags);
 
 		return -NE_ERR_INVALID_FLAG_VALUE;
 	}
 
+	/*
+	 * A device that takes launch flags publishes a vendor-specific
+	 * capability. One without it takes no launch flags and would allocate a
+	 * slot without the properties they ask for.
+	 */
+	if (flags && !pci_find_capability(ne_pci_dev->pdev, PCI_CAP_ID_VNDR)) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "Device takes no launch flags\n");
+
+		return -EOPNOTSUPP;
+	}
+
+	if (flags) {
+		slot_alloc_req.payload_version = 1;
+		slot_alloc_req.flags = flags;
+	}
+
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
@@ -2627,6 +2644,8 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 flags,
 	if (!ne_enclave)
 		return -ENOMEM;
 
+	ne_enclave->launch_flags = flags;
+
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	ne_enclave->nr_parent_vm_cores = ne_cpu_pool.nr_parent_vm_cores;
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index 8325550a9cb90..3afc4ed785c76 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -116,6 +116,9 @@ struct ne_mem_region {
  * @id:				Id of this enclave, unique for the lifetime of the
  *				driver, recorded in an %NE_ALLOC_MEMORY allocation
  *				as the enclave it was made for.
+ * @launch_flags:		The launch flag word the slot was allocated with,
+ *				as %NE_CREATE_VM2 received it. Read to answer a
+ *				later call the way the slot was asked for.
  * @max_mem_regions:		The maximum number of memory regions that can be
  *				handled by the hypervisor.
  * @mem_regions_list:		Enclave user space memory regions list.
@@ -146,6 +149,7 @@ struct ne_enclave {
 	wait_queue_head_t	eventq;
 	bool			has_event;
 	u64			id;
+	u64			launch_flags;
 	u64			max_mem_regions;
 	struct list_head	mem_regions_list;
 	u64			mem_size;
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 403d941829933..db6e5b3179ab3 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -7,12 +7,14 @@
 #define _NE_PCI_DEV_H_
 
 #include <linux/atomic.h>
+#include <linux/build_bug.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/pci_ids.h>
 #include <linux/rwsem.h>
 #include <linux/sched.h>
+#include <linux/stddef.h>
 #include <linux/wait.h>
 
 /**
@@ -176,12 +178,29 @@ struct enclave_stop_req {
 
 /**
  * struct slot_alloc_req - SLOT_ALLOC request.
- * @unused:	In order to avoid weird sizeof edge cases.
+ * @payload_version:	Wire version at offset 0. Zero is the value a driver
+ *			without launch flags leaves here, and tells the device
+ *			to disregard @reserved and @flags. 1 means @flags is
+ *			valid.
+ * @reserved:		Alignment padding between @payload_version and
+ *			@flags. Zero.
+ * @flags:		Launch flag word from NE_CREATE_VM2, valid when
+ *			@payload_version >= 1.
  */
 struct slot_alloc_req {
-	u8	unused;
+	u8	payload_version;
+	u8	reserved[3];
+	u32	flags;
 };
 
+/*
+ * The device picks these fields out of the payload by offset, so a change
+ * to the layout here changes the SLOT_ALLOC wire format.
+ */
+static_assert(sizeof(struct slot_alloc_req) == 8);
+static_assert(offsetof(struct slot_alloc_req, reserved) == 1);
+static_assert(offsetof(struct slot_alloc_req, flags) == 4);
+
 /**
  * struct slot_free_req - SLOT_FREE request.
  * @slot_uid:	Slot unique id mapped to the slot to free.
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index 51ee0ec411981..53425c7cf4a26 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -46,6 +46,18 @@
  */
 #define NE_CREATE_VM			_IOR(0xAE, 0x20, __u64)
 
+/**
+ * DOC: NE_CREATE_VM2 launch flags
+ */
+
+/**
+ * NE_ENCLAVE_PCIE_MODE - Allocate a slot with a PCIe bus. The
+ *			  hypervisor selects PCIe backing for the slot at
+ *			  SLOT_ALLOC time, so a caller that wants it asks
+ *			  for it here and not at enclave start.
+ */
+#define NE_ENCLAVE_PCIE_MODE		(1u << 6)
+
 /**
  * struct ne_create_vm_args - NE_CREATE_VM2 argument (in / out).
  * @flags:	Launch flags (in). Flags select properties of the
@@ -82,6 +94,8 @@ struct ne_create_vm_args {
  * * EFAULT				- Argument read or write failure.
  * * NE_ERR_INVALID_FLAG_VALUE		- Unknown flag bit set, or
  *					  NE_ENCLAVE_DEBUG_MODE set.
+ * * EOPNOTSUPP			- A launch flag is set and the NE PCI
+ *					  device takes no launch flags.
  * * EINVAL				- The argument stops before @slot_uid.
  * * E2BIG				- The argument carries a field this kernel
  *					  does not know, set to a non-zero value.
-- 
2.47.1


