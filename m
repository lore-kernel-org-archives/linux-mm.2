Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BCB8606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QBMyOLr6
Received: by kanga.kvack.org (Postfix)
	id 513D16B05B8; Wed, 16 Dec 2026 04:56:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4EB5F6B05B9; Wed, 16 Dec 2026 04:56:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 400BF6B05BA; Wed, 16 Dec 2026 04:56:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B9E126B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:56:50 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B37291C4326
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:56:48 +0000 (UTC)
X-FDA: 85549392096.09.118749C
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	by imf16.hostedemail.com (Postfix) with ESMTP id 71AA5180003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:56:46 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=QBMyOLr6;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf16.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 50.112.246.219 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415006;
	b=FOse1GtRNb3W4ZdtYJtGaCDpuBHT2oRQY5YgYrh9g87d35AAm8d/s5hwECCfrqM+apd31E
	9n0ScakqAbzUnav9d1ywXI4tdxHTsn6lVHB7vJZ+C7aHSmSV1wAdO4U5yTUJT2bjwVQ1OW
	S6il9x92hBzAlCDYLW5zg+FuwfsABeM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yWqt2PwS88ljtw1zUXk1eogZTLssnKGDtkk1eW3WtOw=;
	b=Q9k8zYUZdpHGADss+kZxkLkeZwsLOAvnftLReA/mpxyR6vtSIf33SbvoSHMSdEwdd2LPIb
	fPjcv7Ugsye3Y2e+CtKva4M5GrhklRUBtWGKf8EA7e7V4860sr5Ycs9nJvWgXbtSWbAVdz
	Zdl6icpujlJ25HN4+Leq0DDTNqdEaiM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=QBMyOLr6;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf16.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 50.112.246.219 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415006; x=1828951006;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yWqt2PwS88ljtw1zUXk1eogZTLssnKGDtkk1eW3WtOw=;
  b=QBMyOLr6CZxwdmodIhPk+SJj/T+2TFWYTLnMi6vB6F0C4+HQUl9isVsb
   5pesK81C5ZxycluW41L9l72Wr/g7t5HZinwdvIe3f7X+Sm8z6Zj+E20XQ
   SOcWry6N4iqfK3hwcoUg4srq6SMPoMOxry8Ls+P9LfhVZ8yU4746PbSWk
   w5o3WuH/BAlZhCebm6Bm6Sa2uBVsA+nBaWPQSZVOLXZoIw4OyR/cOiaAI
   ebG8zmgdBSZJkSxOEV0iICiXjONZs76RgPdPaTzkFyoSLXUVr6WDqp1zy
   of+3157nwI0h0y4xaLyXvGWqgu49DYporZ1/W0F94p+5uXxj1wdC4A2sZ
   Q==;
X-CSE-ConnectionGUID: DlNnf8X0QcykVBuK/pNCFw==
X-CSE-MsgGUID: Jj5bNRLESHyXCpeb5V6cOg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36942874"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:56:40 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:15458]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id bdfd304a-5fe2-42dd-953b-f27f750ca9f5; Wed, 16 Dec 2026 09:56:40 +0000 (UTC)
X-Farcaster-Flow-ID: bdfd304a-5fe2-42dd-953b-f27f750ca9f5
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:56:40 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:56:36 +0000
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
Subject: [PATCH v2 02/40] nitro_enclaves: Add NE_ADD_ANY_VCPU
Date: Wed, 16 Dec 2026 09:54:38 +0000
Message-ID: <60eff6bd78ab07ef423375e6f4f86e5cf4ceeb12.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jfewhyknx55q84uha4cu99dyaxhojbr1
X-Rspamd-Queue-Id: 71AA5180003
X-HE-Tag: 1797415006-649770
X-HE-Meta: U2FsdGVkX1/NUn4DxIK5pUZS1OcrGxZq+//ffmNrBfdhDuHRbrwiyxvsCsgeWrXL6jLE4ey4jSvGoOgbCV02hz4tLb7nQp2wEObGUYsvRbyq4G/ErKluM91HTUBhPKLX4G2RJ8oF4aDyuQ0OmDGRJF1v7kCDNON8mI9CetPHNpAZnUXy8lCoJ8erHUJK/aU0MBd6KyV6oIb1Jw961fliYF4CU1dw7p1/a+EsogM85d1tw6OtaPL3kXGdnYNEZepyoTjO7Mhk7BNMOBT+6eho/g8LBRzLqaVj1OfhYjSby6dH6NjfdzyxQ9ob3NIqgUC7fq8qnuNYS7Qf3+qPOfwUaAiYAXzm+eM8Woqrz1p1dRaajlgN+0PpZqpKPC4QWWh4g4T+Pi2IqKk5FLqrO5+4rGvP3wDcqG+zmZ4pN2cN+we9L56KTa+GhBbbLaNG9f+js6Kdn9fD83/Cyanh3ZY4P++3jKn8ERQ6ilRmYJ3w6Qh/elxmIrBwk5SCXLX5/Sv6JALqSUNfC2opbhkBNGW3C13adzNSNDqCF5ssMw+GtAsAjnitxPvBY5iHFSPky8oV4lfFRtCeqAbuWUJ3HUoXAyRhKR5E+hjLngHa69vaAfcdGG8DlGBsGA/QvWKzUKhTAuQ81kVB1CxvAsdZWtr1ZNPusTMAIx89yuBFUK5dX4z9aDkfw2ZUDKSSoGx6MWTPGxitlTTNBRqzcgN/JPA/X8h3TRxC4g/tlrnemipoNlA6VRYyI+7bJRWAMrBE6BSfwW2+leyGQsOCgoqOR5TDv7aTkr0U7Tp1jWJhDKEuXxXEZKbNZkvrtFIB2T4JLZh1drAg6wiB5M67jHJxdTlJ6zWh+wvY8cplKOr6dfU00Qkq5TdpSLPTVNJdcG0yrp6ZviVruleDu5fwo1/8KCow8f9MExa5S3C/iaPAyTVpbZ71igDacrG6M1tZTWpvmzBgnF3aOST6oJTxjY9nf0C
 PXwSwWoD
 fUKqp3ZaZU8oHoRTZsj2dIiifDlmQ0g7EWsUpQx42Zn2SpA/RcHe6TRm46OAGVPlvBqHOYeFbpYV9hCDEoeqT0ST/pVGJ/jp0aAN+333P+p5sg5+hdyyevSCjRh/X9IsATV+jBWqevcfojnlWRAELLRPhMajkFVQsA53ypfx2BP0jgA5ZC+kf3GKV6g9sgyGN0Nb9XWGiOklTSNdXSdxbwnHrRZkmijiWEct8PAZbXqAMBvoXE18FqrU/MWxs1LTgwe6RCtZO4CCt7DMVhSwpKco+tiTfTSLQhgrjqFpl0t3YeoGaAww0nArYznhyLgNtV4bn/kvQVrqjeRar21+ShI/R05cRpLfNvtPczlPnaJSFbpjx0TJ7I8uv3vN1RXNX3wn0/bui9q/hmO4Pbv2DGPUlGbnNAxakLtJdhM8X3NjbVuitZmTSmfHcLcV2BO66saNnMyqOi4dX1ce4EFESslmXk9jr1jh1kDqAMrI7I/oErevjylsHgCuqpwmo6YgFzPE8FiqfWfTaXqOaWcKjg0fsz32w9eRsP4VhC8460SZWV3FMTVsGwyD2o0LPvOzzuwDd0mJKG4xdDWQQgZEO21YMCUbvPU+23ZHcNcaDRRy2bMdXDMthuTPiO+xvF39GGY99oXCCR6X4qdvC4kAtVLlmMN36RSIpwtKR3trID0ydyOi+A4F4msfJ0F8Bfk2V+I0P93iSJZFTprz+Jr2Ktg4pIataaDqFYFD1AlmqbyiE4Mwx+51A9oc3bdNClunrLjv9CPb5Y9mfazhyVzKp+bDRloDDVjJQcZj4lO1h2FsVStMRLP8euxMlYslt3Wkyxok/ww7rwusuMBVkrIFE/DBYZ1woQoxqrxYdRwXOKEPV9LE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A Nitro Sandbox can span multiple NUMA nodes. The current NE_ADD_VCPU ioctl
only takes a target CPU id as input or a special ANY id. With NUMA, we want
to be able to take any CPU from a specific NUMA node. Add a new
NE_ADD_ANY_VCPU ioctl with nid parameter to select the target node. The new
ioctl returns the selected CPU id or NE_ERR_NO_CPUS_AVAIL_IN_POOL.

To already prepare for later argument extension, filter out the size field
of the ioctl and handle the fields we know about.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 92 ++++++++++++++++++++++-
 include/uapi/linux/nitro_enclaves.h       | 54 +++++++++++++
 2 files changed, 145 insertions(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 18521e68493bb..8c3e8d0354e51 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -9,11 +9,13 @@
  */
 
 #include <linux/anon_inodes.h>
+#include <linux/build_bug.h>
 #include <linux/capability.h>
 #include <linux/cpu.h>
 #include <linux/device.h>
 #include <linux/file.h>
 #include <linux/hugetlb.h>
+#include <linux/ioctl.h>
 #include <linux/kernel.h>
 #include <linux/limits.h>
 #include <linux/list.h>
@@ -24,12 +26,15 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/nitro_enclaves.h>
+#include <linux/nodemask.h>
 #include <linux/numa.h>
 #include <linux/pci.h>
 #include <linux/poll.h>
 #include <linux/range.h>
 #include <linux/slab.h>
+#include <linux/stddef.h>
 #include <linux/types.h>
+#include <linux/uaccess.h>
 #include <uapi/linux/vm_sockets.h>
 
 #include "ne_misc_dev.h"
@@ -42,6 +47,23 @@
  */
 #define NE_CPUS_SIZE		(512)
 
+/**
+ * NE_EA_IOCTL() - Mask the size and direction bits out of an ioctl command, so
+ *		   that an Extensible Argument ioctl matches whatever size of
+ *		   argument the caller passed. The direction bits go with them,
+ *		   so a caller that spells the command _IOW(), _IOR() or
+ *		   _IOWR() reaches the same handler, and the handler decides
+ *		   what it reads and writes.
+ * @cmd:	The ioctl command to mask.
+ */
+#define NE_EA_IOCTL(cmd)	((cmd) & ~(IOC_INOUT | IOCSIZE_MASK))
+
+/*
+ * NE_NUMA_ANY reaches the core allocator as a node id, so the uapi spelling
+ * and the kernel one have to agree.
+ */
+static_assert(NE_NUMA_ANY == NUMA_NO_NODE);
+
 /**
  * NE_EIF_LOAD_OFFSET - The offset where to copy the Enclave Image Format (EIF)
  *			image in enclave memory.
@@ -398,7 +420,8 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	 * multiple NUMA nodes, set numa_node to NUMA_NO_NODE; the pool is then
 	 * treated as node-agnostic for placement and memory-locality checks.
 	 * A CPU that reports no node at all is refused, because otherwise such
-	 * a CPU would join a single-node pool and turn it into a spanning one.
+	 * a CPU would join a single-node pool and turn it into a spanning one,
+	 * and its core would be unreachable through a node-named pick.
 	 */
 	for_each_cpu(cpu, cpu_pool) {
 		int nid = cpu_to_node(cpu);
@@ -1711,6 +1734,73 @@ static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned lo
 
 		return 0;
 	}
+	}
+
+	/* Extensible Argument ioctls */
+	switch (NE_EA_IOCTL(cmd)) {
+	case NE_EA_IOCTL(NE_ADD_ANY_VCPU): {
+		struct ne_add_any_vcpu_args __user *uargs = (void __user *)arg;
+		unsigned int usize = _IOC_SIZE(cmd);
+		struct ne_add_any_vcpu_args args;
+		u32 vcpu_id = 0;
+		int rc;
+
+		if (usize < offsetofend(struct ne_add_any_vcpu_args, vcpu_id))
+			return -EINVAL;
+
+		rc = copy_struct_from_user(&args, sizeof(args), uargs, usize);
+		if (rc)
+			return rc;
+
+		if (args.numa_node != NE_NUMA_ANY &&
+		    (args.numa_node < 0 || args.numa_node >= nr_node_ids ||
+		     !node_state(args.numa_node, N_POSSIBLE))) {
+			dev_err_ratelimited(ne_misc_dev.this_device,
+					    "Invalid NUMA node %d\n", args.numa_node);
+
+			return -EINVAL;
+		}
+
+		rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+		if (rc)
+			return rc;
+
+		if (ne_enclave->state != NE_STATE_INIT) {
+			dev_err_ratelimited(ne_misc_dev.this_device,
+					    "Enclave is not in init state\n");
+
+			mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+			return -NE_ERR_NOT_IN_INIT_STATE;
+		}
+
+		rc = ne_get_cpu_from_cpu_pool(ne_enclave, &vcpu_id, args.numa_node);
+		if (rc < 0) {
+			dev_err_ratelimited(ne_misc_dev.this_device,
+					    "Error in get CPU from pool [rc=%d node=%d]\n",
+					    rc, args.numa_node);
+
+			mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+			return rc;
+		}
+
+		rc = ne_add_vcpu_ioctl(ne_enclave, vcpu_id);
+		if (rc < 0) {
+			mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+			return rc;
+		}
+
+		mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+		args.vcpu_id = vcpu_id;
+
+		if (copy_to_user(uargs, &args, min_t(size_t, usize, sizeof(args))))
+			return -EFAULT;
+
+		return 0;
+	}
 
 	default:
 		return -ENOTTY;
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index 206546f24748e..e266b8a611c92 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -83,6 +83,60 @@
  */
 #define NE_ADD_VCPU			_IOWR(0xAE, 0x21, __u32)
 
+/**
+ * struct ne_add_any_vcpu_args - Argument for %NE_ADD_ANY_VCPU.
+ * @numa_node:	The NUMA node the vCPU has to come from, or %NE_NUMA_ANY for
+ *		any node.
+ * @vcpu_id:	The vCPU id the kernel chose, set on success. Ignored on
+ *		input.
+ */
+struct ne_add_any_vcpu_args {
+	__s32	numa_node;
+	__u32	vcpu_id;
+};
+
+/**
+ * NE_NUMA_ANY - Value for &struct ne_add_any_vcpu_args.numa_node that asks for
+ *		 a vCPU from any NUMA node.
+ */
+#define NE_NUMA_ANY			(-1)
+
+/**
+ * NE_ADD_ANY_VCPU - The command is used to set a vCPU for an enclave, chosen
+ *		     from the NE CPU pool. @numa_node confines the choice to
+ *		     one NUMA node; %NE_NUMA_ANY leaves it unconstrained. A
+ *		     caller that spreads an enclave over several nodes asks
+ *		     for each node in turn and stops when a node runs out.
+ *		     @vcpu_id carries back the vCPU id the kernel chose, so
+ *		     a caller collects the enclave's vCPU set as it builds
+ *		     it.
+ *		     The ioctl can be invoked on the enclave fd, before an
+ *		     enclave is started.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0				- Logic successfully completed.
+ * * -1				- There was a failure in the ioctl logic.
+ * On failure, errno is set to:
+ * * ENODEV			- The NE PCI device is not available.
+ * * EFAULT			- Argument read or write-back failure.
+ * * EINVAL			- The argument is shorter than @vcpu_id, or
+ *				  @numa_node is neither %NE_NUMA_ANY nor a
+ *				  possible NUMA node.
+ * * EIO			- Current task mm is not the same as the one
+ *				  that created the enclave.
+ * * E2BIG			- The argument is longer than this kernel knows
+ *				  about and the excess is not all zero.
+ * * NE_ERR_NOT_IN_INIT_STATE	- The enclave is not in init state (init =
+ *				  before being started).
+ * * NE_ERR_NO_CPUS_AVAIL_IN_POOL - No CPUs available in the NE CPU pool on
+ *				  @numa_node.
+ * * NE_ERR_VCPU_INVALID_CPU_CORE - The core the pool handed back is outside
+ *				  the enclave's core slots.
+ * * Error codes from the NE PCI device request.
+ */
+#define NE_ADD_ANY_VCPU			_IOWR(0xAE, 0x2D, struct ne_add_any_vcpu_args)
+
 /**
  * NE_GET_IMAGE_LOAD_INFO - The command is used to get information needed for
  *			    in-memory enclave image loading e.g. offset in
-- 
2.47.1


