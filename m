Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C1E0606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YZGA47XX
Received: by kanga.kvack.org (Postfix)
	id 330226B05D7; Sat, 12 Dec 2026 06:27:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E08A6B05D8; Sat, 12 Dec 2026 06:27:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D0566B05D9; Sat, 12 Dec 2026 06:27:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E40E66B05D7
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:27:30 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D86221C46DE
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:27:29 +0000 (UTC)
X-FDA: 85535105418.04.B936061
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	by imf31.hostedemail.com (Postfix) with ESMTP id 95E0820006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:27:27 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=YZGA47XX;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf31.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074848;
	b=JPkOG0om3Z2p+CbnoQmtHZctuzWVJZGnKwNeNMVPGlW62Yge3yXyw43K+NJkzhaS3IjhsV
	I9QjxiAIAuE1kq2N5zAp2ZlrHk3FQ9LUwmTc3c2enhDRW/9WpBXRDvSOH1aFAiOPDAGWPt
	0TfuMC1PQqmjZgZ2ZOhzQipsFVLaiwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074847;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V7atT6C+NFkLW3TUFHYTAtErs0AnGKMrU7sy5MM2DPo=;
	b=KD8srTlkJp9pRdYnUPt9HTeuqlXXhLAWEuRmCc3h4uHPGWncx1xSd+BDLALppJ4+jw9Fdm
	OpTf/AhAM6lBFxy/wOe1ADsPx5my4nL+K8RpwXNLOMa/WvFZKv3FwUlsdKTu39r4eWjUtY
	HajOM/tpiZNFORJgV6YkwDIcB+ivWTA=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=YZGA47XX;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf31.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074847; x=1828610847;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=V7atT6C+NFkLW3TUFHYTAtErs0AnGKMrU7sy5MM2DPo=;
  b=YZGA47XXDWF5c+3FZG5hSf7x3gJ/RKOcEdQJvp22QakOGnArZQyjo1bZ
   1ywsxZyZfeOTQDFypsFeUesHChVC6D2/vPB+MYBHoRNrgYmfYFUnw4htR
   FpO8X8nFAJx6FPy3/9zzJK3OyUpnUlBZs33x5o2lWrDD7v2fKkyXnClBF
   NWRRMNkf3ex1ZjNrLE2rEiFwl1JtO5WffP6rBUnyljLF3iB8m72VNEzBO
   9ILZnaaHAj9KIsZma9NjSfD/RbMSNy24XOKUDZMkvAn+YkYy3wIxImrRp
   xMmUbLuw66EJ0DFLH/B+0LzHR8XEwswR5H4uTC7ffwA6ZpobAJctn/aEH
   w==;
X-CSE-ConnectionGUID: aVIdRm7ERDGtNODjhfE13A==
X-CSE-MsgGUID: iXrHTL3UQrOBQKA9zgUeQw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36707044"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:27:26 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:9883]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.41.20:2525] with esmtp (Farcaster)
 id ae89a00b-2110-4012-b1b9-2504487e4979; Sat, 12 Dec 2026 11:27:26 +0000 (UTC)
X-Farcaster-Flow-ID: ae89a00b-2110-4012-b1b9-2504487e4979
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:27:25 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:27:22 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v3 22/23] nitro_enclaves: Index CPU pool cores by sibling mask
Date: Sat, 12 Dec 2026 11:14:12 +0000
Message-ID: <b77689a09de1617ce43260708b80474499a36663.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wmscjhsm174rjukkc5tzo948ihao18zb
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 95E0820006
X-HE-Tag: 1797074847-292411
X-HE-Meta: U2FsdGVkX186e2t+HH8CgGWhB6jhw3lP114CUmn7JIl4BxloYP625iWUHuy1PnsrRolmw13+c+xIf7Y2bBjQg0XVrtse7xUJ/6ViRN0orcPynhmfSMGLmbdYxPIp1WsRxQoIz65f+Dk/SqsvIEDPfGcZnds+rEhovJtwRvskFEj0OdkjKads91iNqTFOs0qSpDQPbr2abDjZoh3+uurwnBIZIC2ON77KYNMt6TfVl36KvlhjvGKTSZGsr8veRBv5W/sIS2yUM6fdoqXam/plyCUM0v4LpBCxRnc7Za3KWPrG6JbHILzlDg713vGVc9yD5tExrLy1Uq7zDdhHBjBgKPVEs98+Z+RV0PddsC5kK6joRTskmk9adz0g2rmHC/am54Fqn3jf1j83G8vKom1AizxCWfOfQWlG6ihfNRe6u/BKv9P3q+p/Pjo1REofcieP2Bu7to0u7ZeXLu5XnpXjONeE+8rNDxWUt959G+xZfpNCVZitRVU5nkg1ZHKnDDscul6jKY3bnETmeYSCb/v+S882Da2jcxFctNrPFtH60kXdHGXg8vSpgnwyT6QgvelLcJTIEVQ8xk+WqjWWrZCABeTnev0uoq46m/flleb94jh57aDbHJRrofwhmtts9noCY8WbMtrFZrXD6n1Msu07rka9lvPZ3DUb2UPVzhSXZisx18cArDTNAkerP+fmn/+t1P+K7pGcfTpNOZgwZq6sWe/k7WXu2LrNg5QSNChTymfWufPSNbBgo48Cyy4uLxh1X50T7vzW5ur/xTTmlf2Pc6+sRTkcaHnhd+5wVsuxypBteAnzotSxRa8eVY8xI7OiD6tQfv/1SgxGsCK0XkJEUd/8z3BhCHeoG0JA9vy4hWEL2hnIH/f0xSLpRYBt5gq8zFfzO+/ioBRf3r2t50NV+oumJRTaH3UkrB0HPFjv7s8nrPTKaSvW5fIrcRs4Kc3lAiTRp2vJdBSwbAIUtZo
 3NCX2XE2
 Cz3wvS1k/dyCMdtPNt+F1WgB4M9tWllKaiyOZpPvSVSQCnTyycvkuaHAQ2tmovt7xRa7YRMwAeFmRc108Jq4n59ZUWUB45VPC5eu32s0pLuVwTySmjh0pjgWpz2Zsb/VltDEFYs/XgtadrcgmXiViwRFy9nMfaNpnL4XvC20BzUORjFwdZc7XbjSc4ygLmqM9/E/bFH62yQaxitTyhOKmFss1DMgGUacHf+kqDhxQ3mYy+eKp0nq8m6RbubTfnjxnl1xhVbIB//f7ykq8+O+WKQQMu/lPsfopc6w4be98aYBE2bgKd5JzLfrKwNEfdthZdDbHSJfgwtDSsMxssuLYM/xokKrlqN0hopH3vyM6PEqaOk7oSXKgBHnyS8WNGK5pgJybKTT6rxALVUtq4M7ZdC2V2OfGRO+hDu4DY8qYnyP0jy5YFiu63serDEW5gQ9fAMexm52ILfEab0wVS5qF836dtflf9+jcFj9e5IappAncnjzsWfNquUp3W34Mid9w2Jl/R1dX17i8D34ZNS9kn/CDoxyaTO4fb/Eg+wsHf/eLSP+f9vvsAkTG2EDcLvr5jFOhbX6+8bA12i35EXolxzIYQ7yTCWaZVuesmm5GBqMsiidVq83K78pCo6POgV812G/ofYB9E+l0+6rGblryjYrJ4gKOFIfwoXELefAbDKGLZ4iDX75xvwwaC5RGThVAOqNHKCF64rFc8vLEkmW5aW+bdqzdAR7uCMPeSDLTjTHclLFq9iPjaeteus8FQ30kAbgK/GgIOdhir1Sn1JYXQYyehVcEQYTT+tjRoxnlpAAQkrKExj6Iis3dKEM7cr3UjBXKVzAmvr9yH9rk4QO5ByZIiJk/TtWYuLVvw0wSU0GYwF6d8HGou/SEaLI4oTFlmbeHBd2PKa1fzEdutcNdzJzZMxBLQkWWj/XuiKsT/fAp26oKRYZ4Z2QLLQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An enclave on a host whose CPU pool spans two packages can get the
threads of a core on a different package. The pool indexes
avail_threads_per_core[] by topology_core_id(), which is package-local
on x86, so two cores in different packages share one entry.

Walk the sibling mask of each pool CPU instead, in
ne_build_core_slots(), which gives each core its own entry and counts
the cores of the pool. An enclave copies that count at NE_CREATE_VM.
NE_ADD_VCPU now bounds vcpu_id by nr_cpu_ids instead of the thread count
of the pool, so an id above the old bound that the pool does not hold
answers NE_ERR_VCPU_NOT_IN_CPU_POOL instead of NE_ERR_INVALID_VCPU.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Return the slots in local arrays for the reworked pool setup
  - Build the slots under the CPU hotplug read lock, not the pool mutex

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 171 ++++++++++++++--------
 drivers/virt/nitro_enclaves/ne_misc_dev.h |  16 +-
 2 files changed, 116 insertions(+), 71 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 36c3c2390bd51..574439ef67de7 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -18,6 +18,7 @@
 #include <linux/limits.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
+#include <linux/minmax.h>
 #include <linux/mm.h>
 #include <linux/mman.h>
 #include <linux/module.h>
@@ -116,23 +117,23 @@ static const struct kernel_param *ne_cpus_kp;
 /**
  * struct ne_cpu_pool - CPU pool used for Nitro Enclaves.
  * @avail_threads_per_core:	Available full CPU cores to be dedicated to
- *				enclave(s). The cpumasks from the array, indexed
- *				by core id, contain all the threads from the
- *				available cores, that are not set for created
- *				enclave(s). The full CPU cores are part of the
- *				NE CPU pool.
+ *				enclave(s). Each cpumask in the array holds the
+ *				threads of one core in the pool that are not set
+ *				for created enclave(s). Slots are handed out as
+ *				cores are discovered and carry no meaning
+ *				outside the driver.
  * @mutex:			Mutex for the access to the NE CPU pool.
- * @nr_parent_vm_cores :	The size of the available threads per core array.
- *				The total number of CPU cores available on the
- *				primary / parent VM.
- * @nr_threads_per_core:	The number of threads that a full CPU core has.
+ * @nr_parent_vm_cores :	The size of the available threads per core array,
+ *				one slot per full CPU core in the pool. Counted
+ *				from the pool rather than derived from a thread
+ *				count, so a machine whose cores do not all have
+ *				the same number of threads is sized correctly.
  * @numa_node:			NUMA node of the CPUs in the pool.
  */
 struct ne_cpu_pool {
 	cpumask_var_t	*avail_threads_per_core;
 	struct mutex	mutex;
 	unsigned int	nr_parent_vm_cores;
-	unsigned int	nr_threads_per_core;
 	int		numa_node;
 };
 
@@ -213,12 +214,96 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
 
 	ne_cpu_pool.avail_threads_per_core = NULL;
 	ne_cpu_pool.nr_parent_vm_cores = 0;
-	ne_cpu_pool.nr_threads_per_core = 0;
 	ne_cpu_pool.numa_node = -1;
 
 	mutex_unlock(&ne_cpu_pool.mutex);
 }
 
+/**
+ * ne_build_core_slots() - Group the CPU pool into full cores and give each one
+ *			   a slot of the NE CPU pool arrays.
+ * @cpu_pool:	The CPU pool as parsed out of the ne_cpus parameter.
+ * @slots:	Returns the array with one cpumask per core of the pool.
+ * @nr_cores:	Returns the size of the array.
+ *
+ * The slots preserve the CPU topology of the pool once its CPUs are offlined.
+ * topology_core_id() is package-local on x86, so two cores in different
+ * packages report the same id and would share a slot. The per-CPU sibling
+ * cpumask identifies a core on the architectures this driver builds for, so
+ * walk that instead: once to count the cores the pool holds, and once to hand
+ * each of them the next free slot. Counting first sizes the arrays to the pool,
+ * so the walk has a slot for every core it finds.
+ *
+ * Context: Process context. This function is called with the CPU hotplug read
+ *	    lock held.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+static int ne_build_core_slots(const struct cpumask *cpu_pool,
+			       cpumask_var_t **slots, unsigned int *nr_cores)
+{
+	unsigned int cpu = 0;
+	unsigned int cpu_sibling = 0;
+	unsigned int i = 0;
+	unsigned int next_core_idx = 0;
+	unsigned int nr = 0;
+	cpumask_var_t *threads_per_core = NULL;
+	cpumask_var_t processed;
+	int rc = -ENOMEM;
+
+	if (!zalloc_cpumask_var(&processed, GFP_KERNEL))
+		return -ENOMEM;
+
+	for_each_cpu(cpu, cpu_pool) {
+		if (cpumask_test_cpu(cpu, processed))
+			continue;
+
+		cpumask_or(processed, processed, topology_sibling_cpumask(cpu));
+
+		nr++;
+	}
+
+	threads_per_core = kzalloc_objs(*threads_per_core, nr);
+	if (!threads_per_core)
+		goto free_processed;
+
+	for (i = 0; i < nr; i++)
+		if (!zalloc_cpumask_var(&threads_per_core[i], GFP_KERNEL))
+			goto free_slots;
+
+	cpumask_clear(processed);
+
+	for_each_cpu(cpu, cpu_pool) {
+		if (cpumask_test_cpu(cpu, processed))
+			continue;
+
+		for_each_cpu(cpu_sibling, topology_sibling_cpumask(cpu)) {
+			if (!cpumask_test_cpu(cpu_sibling, cpu_pool))
+				continue;
+
+			cpumask_set_cpu(cpu_sibling, threads_per_core[next_core_idx]);
+			cpumask_set_cpu(cpu_sibling, processed);
+		}
+
+		next_core_idx++;
+	}
+
+	free_cpumask_var(processed);
+
+	*slots = threads_per_core;
+	*nr_cores = nr;
+
+	return 0;
+
+free_slots:
+	ne_free_core_slots(threads_per_core, nr);
+free_processed:
+	free_cpumask_var(processed);
+
+	return rc;
+}
+
 /**
  * ne_setup_cpu_pool() - Set the NE CPU pool after handling sanity checks such
  *			 as not sharing CPU cores with the primary / parent VM
@@ -227,7 +312,7 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  *			 pool after the checks passed.
  * @cpu_pool:	The CPU mask used for setting NE CPU pool.
  *
- * The topology of the pool - online state, sibling masks, core ids - is read
+ * The topology of the pool - online state, sibling masks, core slots - is read
  * under the CPU hotplug read lock. The lock is dropped before the pool CPUs are
  * offlined, because remove_cpu() takes the write side of the same percpu-rwsem.
  * Nothing reads topology after the drop.
@@ -241,12 +326,9 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  */
 static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 {
-	int core_id = -1;
 	unsigned int cpu = 0;
 	unsigned int cpu_sibling = 0;
-	unsigned int i = 0;
 	unsigned int nr_parent_vm_cores = 0;
-	unsigned int nr_threads_per_core = 0;
 	int numa_node = -1;
 	int rc = -EINVAL;
 	cpumask_var_t *threads_per_core = NULL;
@@ -264,7 +346,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 	/*
 	 * Check if the CPUs are online, to further get info about them
-	 * e.g. numa node, core id, siblings.
+	 * e.g. numa node, siblings.
 	 */
 	for_each_cpu(cpu, cpu_pool)
 		if (cpu_is_offline(cpu)) {
@@ -342,44 +424,9 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 		}
 	}
 
-	/* Calculate the number of threads from a full CPU core. */
-	cpu = cpumask_any(cpu_pool);
-	for_each_cpu(cpu_sibling, topology_sibling_cpumask(cpu))
-		nr_threads_per_core++;
-
-	nr_parent_vm_cores = nr_cpu_ids / nr_threads_per_core;
-
-	threads_per_core = kzalloc_objs(*threads_per_core, nr_parent_vm_cores);
-	if (!threads_per_core) {
-		rc = -ENOMEM;
-
+	rc = ne_build_core_slots(cpu_pool, &threads_per_core, &nr_parent_vm_cores);
+	if (rc < 0)
 		goto unlock_hotplug;
-	}
-
-	for (i = 0; i < nr_parent_vm_cores; i++)
-		if (!zalloc_cpumask_var(&threads_per_core[i], GFP_KERNEL)) {
-			rc = -ENOMEM;
-
-			goto free_cores_cpumask;
-		}
-
-	/*
-	 * Split the NE CPU pool in threads per core to keep the CPU topology
-	 * after offlining the CPUs.
-	 */
-	for_each_cpu(cpu, cpu_pool) {
-		core_id = topology_core_id(cpu);
-		if (core_id < 0 || core_id >= nr_parent_vm_cores) {
-			pr_err("%s: Invalid core id  %d for CPU %d\n",
-			       ne_misc_dev.name, core_id, cpu);
-
-			rc = -EINVAL;
-
-			goto free_cores_cpumask;
-		}
-
-		cpumask_set_cpu(cpu, threads_per_core[core_id]);
-	}
 
 	cpus_read_unlock();
 
@@ -410,7 +457,6 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 	ne_cpu_pool.avail_threads_per_core = threads_per_core;
 	ne_cpu_pool.nr_parent_vm_cores = nr_parent_vm_cores;
-	ne_cpu_pool.nr_threads_per_core = nr_threads_per_core;
 	ne_cpu_pool.numa_node = numa_node;
 
 	mutex_unlock(&ne_cpu_pool.mutex);
@@ -424,8 +470,6 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 	return rc;
 
-free_cores_cpumask:
-	ne_free_core_slots(threads_per_core, nr_parent_vm_cores);
 unlock_hotplug:
 	cpus_read_unlock();
 
@@ -740,7 +784,8 @@ static int ne_set_enclave_threads_per_core(struct ne_enclave *ne_enclave,
 		return -NE_ERR_VCPU_NOT_IN_CPU_POOL;
 	}
 
-	if (core_id >= ne_enclave->nr_parent_vm_cores) {
+	if (core_id >= min(ne_enclave->nr_parent_vm_cores,
+			   ne_cpu_pool.nr_parent_vm_cores)) {
 		dev_err_ratelimited(ne_misc_dev.this_device,
 				    "Invalid core id %d - ne_enclave\n", core_id);
 
@@ -1378,8 +1423,7 @@ static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned lo
 			return -NE_ERR_NOT_IN_INIT_STATE;
 		}
 
-		if (vcpu_id >= (ne_enclave->nr_parent_vm_cores *
-		    ne_enclave->nr_threads_per_core)) {
+		if (vcpu_id >= nr_cpu_ids) {
 			dev_err_ratelimited(ne_misc_dev.this_device,
 					    "vCPU id higher than max CPU id\n");
 
@@ -1668,18 +1712,22 @@ static void ne_enclave_remove_all_mem_region_entries(struct ne_enclave *ne_encla
  */
 static void ne_enclave_remove_all_vcpu_id_entries(struct ne_enclave *ne_enclave)
 {
+	unsigned int nr_cores = 0;
 	unsigned int cpu = 0;
 	unsigned int i = 0;
 
 	mutex_lock(&ne_cpu_pool.mutex);
 
-	for (i = 0; i < ne_enclave->nr_parent_vm_cores; i++) {
+	nr_cores = min(ne_enclave->nr_parent_vm_cores,
+		       ne_cpu_pool.nr_parent_vm_cores);
+
+	for (i = 0; i < nr_cores; i++)
 		for_each_cpu(cpu, ne_enclave->threads_per_core[i])
 			/* Update the available NE CPU pool. */
 			cpumask_set_cpu(cpu, ne_cpu_pool.avail_threads_per_core[i]);
 
+	for (i = 0; i < ne_enclave->nr_parent_vm_cores; i++)
 		free_cpumask_var(ne_enclave->threads_per_core[i]);
-	}
 
 	mutex_unlock(&ne_cpu_pool.mutex);
 
@@ -1924,7 +1972,6 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 __user *slot_ui
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	ne_enclave->nr_parent_vm_cores = ne_cpu_pool.nr_parent_vm_cores;
-	ne_enclave->nr_threads_per_core = ne_cpu_pool.nr_threads_per_core;
 	ne_enclave->numa_node = ne_cpu_pool.numa_node;
 
 	mutex_unlock(&ne_cpu_pool.mutex);
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index 4031d5d23eb00..283c17558f2a3 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -50,18 +50,17 @@ struct ne_mem_region {
  * @mem_size:			Enclave memory size.
  * @mm :			Enclave process abstraction mm data struct.
  * @nr_mem_regions:		Number of memory regions associated with the enclave.
- * @nr_parent_vm_cores :	The size of the threads per core array. The
- *				total number of CPU cores available on the
- *				parent / primary VM.
- * @nr_threads_per_core:	The number of threads that a full CPU core has.
+ * @nr_parent_vm_cores :	The size of the threads per core array, one slot
+ *				per full CPU core in the NE CPU pool the enclave
+ *				was created from.
  * @nr_vcpus:			Number of vcpus associated with the enclave.
  * @numa_node:			NUMA node of the enclave memory and CPUs.
  * @slot_uid:			Slot unique id mapped to the enclave.
  * @state:			Enclave state, updated during enclave lifetime.
- * @threads_per_core:		Enclave full CPU cores array, indexed by core id,
- *				consisting of cpumasks with all their threads.
- *				Full CPU cores are taken from the NE CPU pool
- *				and are available to the enclave.
+ * @threads_per_core:		Enclave full CPU cores array. Each cpumask in the
+ *				array holds the threads of one core taken from
+ *				the NE CPU pool and available to the enclave,
+ *				at the index of that core's slot in the pool.
  * @vcpu_ids:			Cpumask of the vCPUs that are set for the enclave.
  */
 struct ne_enclave {
@@ -76,7 +75,6 @@ struct ne_enclave {
 	struct mm_struct	*mm;
 	unsigned int		nr_mem_regions;
 	unsigned int		nr_parent_vm_cores;
-	unsigned int		nr_threads_per_core;
 	unsigned int		nr_vcpus;
 	int			numa_node;
 	u64			slot_uid;
-- 
2.47.1


