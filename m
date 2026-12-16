Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8277606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Tt7lx7n4
Received: by kanga.kvack.org (Postfix)
	id EE1426B05C4; Wed, 16 Dec 2026 05:00:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E91826B05C5; Wed, 16 Dec 2026 05:00:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D816F6B05C6; Wed, 16 Dec 2026 05:00:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B5CA16B05C4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:00:58 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5607B1C437C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:00:58 +0000 (UTC)
X-FDA: 85549402596.01.E459980
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1D15320010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:00:55 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=Tt7lx7n4;
	spf=pass (imf13.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415256;
	b=Nfzm0HL4Rsml/ea+L9adynljl5bFsv1+VnxiAbdjR8M8YWe3P8SgooQswoP9xHF6mWLT+A
	z1im0LLl4v13yOwxPFuJWPh3OwukPPd5IuaZIDb2UD+ZSa9a+xqr9AKiFT6/b77BC4jNqy
	aOF+FzQVuRfgzbWyeiLix+q1k+wZ9JM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415256;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wJjMYgz1PxuwUEJMcsvLW+MBhNnHPcTwlN3u7yQ5KPM=;
	b=tAY4Tv9Woz7BXsPyu9IwZdABCuvXuI+Iyp/aST/nKRJLhLPhfnh1hkGJ197c+iiE7748GY
	3oZ7CA0e99qk2UoyftSg5N4sFukxVf0WumC0pYcYgSCm65wPNyj5ekJLlYNmHUEApFEHnn
	m7E7VO+tDAGCvAlHLtdHUObIFbbH2MI=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=Tt7lx7n4;
	spf=pass (imf13.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415256; x=1828951256;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wJjMYgz1PxuwUEJMcsvLW+MBhNnHPcTwlN3u7yQ5KPM=;
  b=Tt7lx7n4osYZQrvTrLdtjmjAzHzjAxUNxpVFjkFx9VoDaGteSFuFHPGm
   51KLxMmBP5F/a/b9GXOubtiDAqFfSN+Si3b+a3YaEEGSzdCGwNxklAeuV
   Q3aRJHb/NRhY1QzFy9kuiM/0SRA153brUwtM433wygKsVAk0OPpd0Q+Zj
   A+7oZIT1EH0ECwileHw3NNlUA4XApxqdp82brZ1e9Ftzr2I1oPQVpT8BQ
   LSze8Id4jQ/upxwrI3878s/Te5MQRloetfKBXdCq1vK3w4s/OZCcTUsfI
   QJIyWfcaq+3RL5DagLTL6KftBoE9s6IrI6eW5bFFcIpK6PPQ+MLq8OPjw
   w==;
X-CSE-ConnectionGUID: giyeP9LqScaV7M2uTVs2+g==
X-CSE-MsgGUID: UbRNnOzhR7+YIX9FjpxUYw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36926859"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:00:52 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:22020]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id d5bdc3f6-3edd-498d-b8c3-35a33a5ce64c; Wed, 16 Dec 2026 10:00:52 +0000 (UTC)
X-Farcaster-Flow-ID: d5bdc3f6-3edd-498d-b8c3-35a33a5ce64c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:00:52 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:00:48 +0000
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
Subject: [PATCH v2 09/40] nitro_enclaves: Document the memory pool
Date: Wed, 16 Dec 2026 09:54:45 +0000
Message-ID: <09a17f1e7bfdde1a19c3bab16b730cb22e6f29f8.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1D15320010
X-Stat-Signature: xp61zchwx6r6pftm8d6nuccido6jipgb
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797415255-84094
X-HE-Meta: U2FsdGVkX1/WXgl0cZthvOIFpOSf0914Fj0z/ctBDaYnN/J1vw9H2SZEuS1w9aR3/f1/E0+kuSXo5ApZ6Uzndey8HwJnwVSYuXZ0CPC5inqsXbjpubjx/N/T7Q/wXTFL19CbP9Z+aOMVzaVtLlhgLa9CfG9W2DBmPulidnin7VC9e1dQ92G73gdOMe2PzQ/lvfF+PkXV9IgArm6Ujooq8/GHH1OWx2Q8eBQxOU1A0I1W/XLBXd0v2Ym/wA1dXBmpdNjysbdtc4l1HLeIfYAGGaD6OmtNEdRIdxm6lPsXn/XIfWNZN193zSmONsmhZ45gRqaVOHB//nRTYaihCxZjpYtdkVUbjH09WvayN05/efQbd+7AmvUwhFfxHMqRYuhvZ3OxvObyg7wQ2YnpWzsc93aiTO3K2ESsWKIlRmvEdkEdN8Yl1vakg7yJ+TTFW+ebebzlbhCRgY/2D59RAIiOSFDsT3l9rbHXL8iRjS5QW4ndOf9Cpqpc9REYGeFu5r131Z1y/H9zxDnv05N++4nigTOXafd4Yhtif+kzHUnWQpH3aGCIyi+C6gyw703XXBn3PpLRXr6EYB3HEJGQsYHJA/k8iMTWYHsfEtdXnj7+rNas5sRCE2tyFCNRsKeaMVrerhH3n/PJJlZFsw+bcONkQeHP8pXhs0F5sGDnmlEbxV5K0zq83JUo+tFArzMSKiwWVG+vNyqd2l/y0HeQ9P4CF/eBzmOlWBGWQM+e/+tCwsZscr5qNaDCYapy3xj8iOgZjjN8upRzb3JXZu2PK+6giZVNhVmUqbB6CuBXNYd1VGqCW+hD8Im3VWOlpIeOw+UTL4fB2Y46TD4oJFW74gz0vUQqczFSS3K/AWj4X97cDH/xmwWU6FXceVPi90bE9CFaCp0wKQ1i/ueR6UWHrVHGb5NkOplhdbnzrvnZE0gJonwexvjbs1KX6eo63R62vZaKiblrl6kSxAqmiRcXdkJ
 rVi2u5Fp
 bGs6UunMdoNOfjr2CTyPsVDRcvuCEYrwivX8z/6Bw/29pws/Yz7L9qadLp1TOhDoxxC6KDfVaWqUw/Pk0L7b8xlyOUsjgmztfrKnT/OIe6BmIgmHGRk8b7g46cCkC9CuLj4Y2GGh2Kn1GUQETzZ3Are4WQy48Nkd/G7ncnl2MKrLFEw25zwIJ3sbthE5GKkIn0d6O9eqUccNTjRsCqTxIRGoHn0578+Uohex0Y2QLfTSHSMluy2fPejYHDZkedHL45EZSLr6yK7ofSv65F/n5iLiys+/qR1a4vWQDjN1nQbH8a3Gj2s5qSyZvXsS53FONaKLXDYbM/9HrlDWO0uwId//Tb4auToyGcntNH2IjtDUG2Hv8CSSWdqB18cQ17DRkbkUnKbCezyZ/1iuoi4OJ+uep8svTUYDsFQ4IBcThVTvdPeZZODrEAWKDc1SfbA4rmalGL5KhJIcxvYwxpE7G+EJqSXKjYPkBi+I7UpK9rH7Uhr+hGZXx4hFcvYcMBVP6tjeT6OobduhfnuMPCvcFhyQ2b4z22eNqUaDyVhpeRuQfX+7Ft0yzjYPOplvJMl8dDtPMbDsKM9aQwFfDWy4h/7juM0KxB4XoRx+PoVBIrg8Hly1S/34i2KRMp/RiPfTQi7R508WrOnVCpZFtXHlRz06Q1oh6rkyOiMQDWr/sYptTiJ5wA2F7e3qWIHbZqH60UytEXeJFsdXyWy2PzPWoG6JD2E/4ro/5iDIpMWJdbF5hh8v8oyS4YxGBVj3yDrFrWERLsen+SJspE7VKqBGeHFpfuwHDzMqPpcN5WVW4Z6aTcRi54VmSjrdOKGlLxyFhihjf5hs0hqzE3GXoPSozUG5l79NdZx694s4C6DlbmjvulwM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An admin reserving memory for enclaves needs to pick the CMA area and
the kernel parameters that fill it. Document the pool: allocating with
NE_ALLOC_MEMORY, writing the image through the returned descriptor and
adding it with NE_ADD_MEMORY_REGION, the config options a reservation
needs to be reachable, and the difference between private and shared
allocations and how long an allocation lives.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 Documentation/virt/ne_overview.rst | 83 ++++++++++++++++++++++++++++--
 1 file changed, 80 insertions(+), 3 deletions(-)

diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_overview.rst
index 223ee7fdec51b..4c4b7febaff0a 100644
--- a/Documentation/virt/ne_overview.rst
+++ b/Documentation/virt/ne_overview.rst
@@ -113,9 +113,10 @@ each node in turn, and sets numa_node to NE_NUMA_ANY when it does not
 care. Both start from a free thread of a core the enclave already holds,
 and only take a new core once there is none.
 
-The node says where cores come from. An enclave built out of a pool that
-spans nodes has no node of its own, so the rule that its memory be on
-that node does not apply to it and its memory can come from any node.
+The node says where cores come from. NE_ALLOC_MEMORY takes its own node;
+see `Memory pool`_. An enclave built out of a pool that spans
+nodes has no node of its own, so the rule that its memory be on that node
+does not apply to it and its memory can come from any node.
 
 The pool occupancy is readable under
 /sys/devices/virtual/misc/nitro_enclaves/cpu_pool/, and per node under
@@ -124,3 +125,79 @@ online when the device was probed. A node the pool holds nothing on
 reads empty rather than being absent. The driver offlines pool threads,
 so ``nodeN/cpulist`` under /sys/devices/system/node stops listing them
 and answers nothing about the pool.
+
+Memory pool
+-----------
+
+Enclave memory must be physically contiguous, in chunks of at least 2 MiB,
+and, for an enclave whose cores all sit on one node, on that node. It has
+traditionally come from hugetlbfs [2], which provides the hugepage sizes the
+architecture has -- 2 MiB and 1 GiB on x86, and 32 MiB, 512 MiB or 16 GiB on
+arm64 depending on the page size -- and needs the hugepage count managed out
+of band.
+
+The driver can hand that memory out itself, backed per NUMA node by the
+kernel's Contiguous Memory Allocator (CMA). Reserve an area on every node
+you intend to run enclaves on, with the numa_cma= or cma_pernuma= kernel
+parameters documented alongside the rest of them [4]. On a host with one
+online node, cma= reserves the one area there is to reserve and the driver
+uses it.
+
+Reaching a reserved area takes CONFIG_DMA_CMA, which NITRO_ENCLAVES selects,
+so the driver always has it. numa_cma= and cma_pernuma= need
+CONFIG_DMA_NUMA_CMA on top of that, which a host with more than one online
+node enables to name the node a reservation lands on. cma= needs neither, so
+on a host with one online node the driver's own select is the whole
+requirement.
+
+NE_ALLOC_MEMORY on the enclave file descriptor allocates 2 MiB aligned,
+physically contiguous memory from one host NUMA node's CMA area. A request
+that area cannot serve fails with -ENOMEM, so the reservation bounds what the
+enclaves on a node can take between them.
+It returns a file descriptor for the allocation. For an enclave whose cores
+all sit on one node the ioctl refuses any other node, so name the same node
+here and in NE_ADD_ANY_VCPU. An enclave built out of a pool that spans nodes
+has no node of its own and takes memory from any of them.
+
+An allocation is NE_MEMORY_PRIVATE unless the flags say NE_MEMORY_SHARED.
+A private one cannot be mapped, and mmap() on it returns ENODEV. Writing to
+the descriptor places bytes in either kind, which is how an enclave image
+gets into one. There is no read operation on the descriptor.
+
+A shared allocation can also be mapped, at any 2 MiB aligned offset for a
+multiple of 2 MiB, with MAP_SHARED. A caller maps one to keep an address for
+memory it goes on using after handing it over, including after the allocation
+has been donated, which is where writing to the descriptor stops working. Such
+a mapping is readable too, and is the only way to read allocated memory back.
+
+The mapping is VM_PFNMAP, so it holds no struct page references and any DMA pin
+over it returns EFAULT, long-term or not; io_uring buffer registration and RDMA
+memory registration are two that a caller might expect to work and that do not.
+Reaching enclave memory from a device in the primary VM is not something this
+interface offers.
+
+The allocation is accounted against RLIMIT_MEMLOCK. NE_ADD_MEMORY_REGION
+takes the descriptor and gives the enclave the whole allocation, as one
+memory region per contiguous run it is made of, or fewer where runs turn out
+to be physically adjacent. It also ends writing: the memory is the enclave's
+from that point, so an image goes in first. It takes private allocations
+only, since memory the parent can still reach is not memory the enclave has
+to itself.
+
+An enclave's memory is laid out in the order its allocations are given to it,
+and the offset NE_GET_IMAGE_LOAD_INFO returns is an offset into that layout.
+A caller building an enclave out of several allocations therefore picks the
+order first, writes at the offsets that order implies, and gives them away in
+it.
+
+A mapping is populated as it is touched, so it costs page tables for the part
+a caller reaches and not for all of it. It keeps the memory reachable from the
+parent for as long as it lives, so an allocation that is only being handed to
+an enclave stays private.
+
+NE_SET_USER_MEMORY_REGION is unchanged and still takes the address of a
+hugetlbfs region.
+
+The allocation lives until the last of its descriptor, its mappings and the
+regions given from it is gone, so neither closing the descriptor nor
+unmapping takes memory away from a running enclave.
-- 
2.47.1


