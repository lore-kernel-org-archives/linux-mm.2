Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD2D2606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=HSWriQ86
Received: by kanga.kvack.org (Postfix)
	id DD2156B05B2; Wed, 16 Dec 2026 05:01:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D82316B05B3; Wed, 16 Dec 2026 05:01:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C49C96B05C6; Wed, 16 Dec 2026 05:01:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A03866B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:01:37 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 44CF7160E38
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:01:37 +0000 (UTC)
X-FDA: 85549404234.22.A27457D
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	by imf01.hostedemail.com (Postfix) with ESMTP id 069CA4001C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:01:34 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=HSWriQ86;
	spf=pass (imf01.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415295;
	b=VaJgKWVyUdYgiKWZvSzbtzUMY7H4TJ99r1qgw0IBbCtGSyQf6+OPTyTu9MAQnTZjG+Uzkj
	X/Sf1kbdiL//Y5B0YMwePPbJNrHBhQACbtAYuBqcImyO+5/nia5QmNMA6rYLTvGpCWIzcp
	KU5WIDE/wW4E+Z8fk7AjUUIzwWqRcJY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IJDuRVvSKNKtygbGWH10JB3vAZyPyPRnEPkGp6GofA0=;
	b=sSZT8Xxca9TGog/ekd0VBKcj3ymbFpNyovpc2ggjxBzaNyWZUOHgZeyQ5/PqsIBSUzPTHn
	4EzsZmwoonFLEDjYjs8Qc/0SeJF5gKgTziPZn/p5dvyO1+f9aQFpMEZbrJY6dY3chDYGET
	MWRTblGWIT3aoZmC/7mepq8ViD5qw7M=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=HSWriQ86;
	spf=pass (imf01.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415295; x=1828951295;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=IJDuRVvSKNKtygbGWH10JB3vAZyPyPRnEPkGp6GofA0=;
  b=HSWriQ86iYGDtAt+qkdvSlrXamQR8euLMt3nI5pw2UKBVOaWAqyHo6zM
   M8l/Pv8iixWLXttg7sMD0fYRywGd8rlsc5dBkAEf5ow5ybZcI3FQTJr3b
   VkL1HQqHa3T8jcnCTtReUBg471qgNJXc+h0StuZRVY9ta1sIb+GBNKq3M
   upt9chlwLV7LCJMaKTIw/eNmaOfftEk4Aj+FsGPRAPBV/pX19VD97GZfY
   dBDK51270YZjc/uo6LEm8Qlch27Kh6oy1Sd25acu4ITctvmxTnxKtrYLz
   mRh3lDu8gbTs87sAdFctkvp6S58+6qKLQjz88o1FaRj/4zp9pWp6iPxYD
   w==;
X-CSE-ConnectionGUID: b0AF8EADRpqQnKvbKVkZhQ==
X-CSE-MsgGUID: Lep2ic9mQhSkvn/7tPKcww==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37044796"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:01:28 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:12988]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.243:2525] with esmtp (Farcaster)
 id ef680987-20dc-4fab-9280-77ed0caeb51f; Wed, 16 Dec 2026 10:01:27 +0000 (UTC)
X-Farcaster-Flow-ID: ef680987-20dc-4fab-9280-77ed0caeb51f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:01:27 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:01:23 +0000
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
Subject: [PATCH v2 10/40] nitro_enclaves: Add NE_CREATE_VM2 with a launch flag word
Date: Wed, 16 Dec 2026 09:54:46 +0000
Message-ID: <988d9332a9e21acffbfb3d19537233900e454fa1.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: bbtian98e4sqm7g8tkchjnie3iqopgzc
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 069CA4001C
X-Rspamd-Server: rspam01
X-HE-Tag: 1797415294-908876
X-HE-Meta: U2FsdGVkX1/c3DoleUjWnambrANX/onMEnX4Yy/WCUx0lXtvo3mCkHZbl1IaQhVO3lP63xhlDg+sB0Qt2dwJEsT88pUNi7CInGhB4YWvRVa9SBB0YF0XRsVjCj55y580q35RxFtG+iBAPz+Jqv/hIBZIWlLUXDM+wSkLclwsajD2CWQTLXTX+K3LTaFswWE8RHvpTS29XSaHllAvSoJGcYgfUbNmSOuGde97yfEbW2WGLKDt1GzjkP42jVQK7xo6gul8MfPSlZAN2bXM6alwhMJkJARMfwymgbaqFeM4f7/HY8CeX06h1Cq5tR+VBdoccx3Mh6Ejv/IqveKU0qCmVqlBLqjBVl8CuaBTSrMn6Lped+OD5E1qTcAQ+A2rUZsr5U15ElQGoo4sxdBGGKAQlEiqtTc5R44y8FXSMzP6YQTY5amGD2JLu33jQIXWBjAJdGqh7ZZZU7IdTzXTGPagWkLfhzCQWzhE3CC5G7QJlLLgEXgk7ITnPH1HKrm27TmzHuXg00Nncq7DsT/OBzRuKDN8OPQUyK+RoB4u30gbVsEGmgRVW0ZWtMTZ/3Wl4uWbUTldl61O+C2uqWHrtgXLv21FrifTLvB/iXH1ivYipFK9DhBHblBLDty9qEgo5lBAM5ixGSrPULB08r/fcvs/yrgf1/Z/cLwCe49HlqRKjGfMGlpU0eQCpRUrVHS3v8suMJIhUCsblh4UzAfqKUzNcwO7/UFbKJACLkXiA6Iq1rshSxrPQC+1CwIFFEWo0Z7epwppj0EuldoogJNDgPnz7H1u4nDa3lLu2UR9/0Wi2oZjTCytAXfpToO3ACr/VLQmYqheGXHvviEED6rwNwKpTCeGUn5DexBDT/ozA5ATxHnNhAJ1YxEbZBVz46QqqxOe3Lm04upZVKxV3t0AJEd669tDEy2DERIEuydSX75xXzf5fpZpyZRKevsRkru5FgH1LcO/ICtYDvV+c87ohMY
 +w07JbvM
 o3KjuA6nMcDOT72u8zTOkZbC41T1ewgTaNnb7MDxxyV4FfuRkhHO75esmfWsa06w942gzdRG9Yeny5ctidq9fSpwgbh4eZ7dovG1a0HLsQhq9si4dPRoOvh3KNH4Kw9wg9wVD+4iG1/f+1Z90T2Tje81zH/AyWz8aH5hmK57MxiO0zGbGmU9U2h/6NuFwJXmKVS86z7LA9YC4rF7ZmjPNERRO0tvlLU2yMM3ZJq0n4oSjy8zuCzSrfgJlO+B3f6Ox2am+0vdl3BhhQ2RpaFAApJh+HWTm11PP6dm5wxgoVHau0/VtIqewXYfYDtP/l3dpeV2/eC8UtQx/la9zYpwPJoDKwBFGJAgrgOPeks0MGfLgpo8kAqj5iWLuLwkCJVJJtRCTNWANnWMF2AfXj+3x2iDIQ3ILF6BDB61LzMhws4wHFu/pB41IjRRZzJ11LjtRfiy0y/dD2btluASFmDQweozay5pinDpsrwJXLVI69s14VhnPEQrRVmh9/bnEXs/FkvwRmqDasH0vNq3eZq76nhvI8DRqWVouKyZoq3oZ/JLswQkKjKdZrGPyqMscMsKVkpS4bzcjD2av3ciEQpKFUw6kWLgHLuuSqh780p5BqZet1Wxi+dv5TW8Pxbujg17eyEkXymodpBmPRRikKez0MqERDWX8mzVj73E64DauNRlHQ7agDtqoUYWrdJ5sGqCZ6iudCSU1uMSnlVvRGj17zeerY9rwWF75C6hgaZdIDoq83cxpZbZ+cuDibnC0N3KaTbwdPSbqIPrY1HdNpTZEMGtK9uPARHzOPGnUy+ROiVP6rubt6h/ZDyGprCcYdNcXkbgad6YYx8J2L1jm2DCyC2/9jP/4VsQDWMIjMRGMTYWH2DNmVzEiltGrURJNwW+wnR1CZ6qN1Jo4UXJx/Aqva6XhXHqD87tFTE2Y5HesDy3KluRm76LcoiGjbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation to support Nitro Sandboxes, whose properties the
hypervisor needs before it allocates a slot, add NE_CREATE_VM2. It takes
a word of launch flags for the slot. The slot id comes back in the
same struct ne_create_vm_args.

No flag is defined in this patch, so any set bit fails with
-NE_ERR_INVALID_FLAG_VALUE.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Say "flags" instead of "flag word" in the uapi documentation

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 53 +++++++++++++++++++++--
 include/uapi/linux/nitro_enclaves.h       | 48 ++++++++++++++++++++
 2 files changed, 97 insertions(+), 4 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 3aa63c09434ed..9b0b31ab6214d 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -2576,6 +2576,8 @@ static const struct file_operations ne_enclave_fops = {
  *			  enclave file descriptor to be further used for enclave
  *			  resources handling e.g. memory regions and CPUs.
  * @ne_pci_dev :	Private data associated with the PCI device.
+ * @flags:		Launch-time flag word from NE_CREATE_VM2, or zero when
+ *			the caller used the flag-less NE_CREATE_VM.
  * @slot_uid:		User pointer to store the generated unique slot id
  *			associated with an enclave to.
  *
@@ -2585,7 +2587,8 @@ static const struct file_operations ne_enclave_fops = {
  * * Enclave fd on success.
  * * Negative return value on failure.
  */
-static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 __user *slot_uid)
+static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 flags,
+			      u64 __user *slot_uid)
 {
 	struct ne_pci_dev_cmd_reply cmd_reply = {};
 	int enclave_fd = -1;
@@ -2596,6 +2599,13 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 __user *slot_ui
 	int rc = -EINVAL;
 	struct slot_alloc_req slot_alloc_req = {};
 
+	if (flags) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "Unknown launch flag bit set 0x%llx\n", flags);
+
+		return -NE_ERR_INVALID_FLAG_VALUE;
+	}
+
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
@@ -2750,7 +2760,44 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		if (ne_pci_dev) {
 			rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
 			if (!rc) {
-				rc = ne_create_vm_ioctl(ne_pci_dev, slot_uid);
+				rc = ne_create_vm_ioctl(ne_pci_dev, 0, slot_uid);
+				mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+			}
+		}
+
+		up_read(&ne_devs.lock);
+
+		return rc;
+	}
+	}
+
+	/* Extensible Argument ioctls */
+	switch (NE_EA_IOCTL(cmd)) {
+	case NE_EA_IOCTL(NE_CREATE_VM2): {
+		struct ne_create_vm_args args;
+		struct ne_create_vm_args __user *uargs = (void __user *)arg;
+		unsigned int usize = _IOC_SIZE(cmd);
+		struct ne_pci_dev *ne_pci_dev;
+		int rc;
+
+		if (usize < offsetofend(struct ne_create_vm_args, slot_uid))
+			return -EINVAL;
+
+		rc = copy_struct_from_user(&args, sizeof(args), uargs, usize);
+		if (rc)
+			return rc;
+
+		rc = down_read_killable(&ne_devs.lock);
+		if (rc)
+			return rc;
+
+		rc = -ENODEV;
+		ne_pci_dev = ne_devs.ne_pci_dev;
+		if (ne_pci_dev) {
+			rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+			if (!rc) {
+				rc = ne_create_vm_ioctl(ne_pci_dev, args.flags,
+							&uargs->slot_uid);
 				mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
 			}
 		}
@@ -2763,8 +2810,6 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	default:
 		return -ENOTTY;
 	}
-
-	return 0;
 }
 
 /*
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index 7797dabc5c18f..51ee0ec411981 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -46,6 +46,54 @@
  */
 #define NE_CREATE_VM			_IOR(0xAE, 0x20, __u64)
 
+/**
+ * struct ne_create_vm_args - NE_CREATE_VM2 argument (in / out).
+ * @flags:	Launch flags (in). Flags select properties of the
+ *		enclave slot that the hypervisor has to know at allocation
+ *		time. NE_ENCLAVE_DEBUG_MODE stays a start-time property and
+ *		is rejected here.
+ * @slot_uid:	Generated unique slot id associated with an enclave (out).
+ */
+struct ne_create_vm_args {
+	__u64	flags;
+	__u64	slot_uid;
+};
+
+/**
+ * NE_CREATE_VM2 - As NE_CREATE_VM, additionally taking launch flags.
+ *		   The flags carry properties of the slot that have to
+ *		   be decided when the slot is allocated rather than when the
+ *		   enclave starts.
+ *
+ *		   NE_CREATE_VM continues to work; calling it is equivalent
+ *		   to calling NE_CREATE_VM2 with zero flags.
+ *
+ *		   The argument is read with copy_struct_from_user(), so a
+ *		   caller built against a header that predates a field this
+ *		   kernel knows leaves that field zero, and a caller that
+ *		   sets a field this kernel does not know is refused.
+ *
+ * Context: Process context.
+ * Return:
+ * * Enclave file descriptor		- As for NE_CREATE_VM.
+ * *  -1				- There was a failure in the ioctl logic.
+ * On failure, errno is set to:
+ * * ENODEV				- The NE PCI device is not available.
+ * * EFAULT				- Argument read or write failure.
+ * * NE_ERR_INVALID_FLAG_VALUE		- Unknown flag bit set, or
+ *					  NE_ENCLAVE_DEBUG_MODE set.
+ * * EINVAL				- The argument stops before @slot_uid.
+ * * E2BIG				- The argument carries a field this kernel
+ *					  does not know, set to a non-zero value.
+ * * ENOMEM				- Memory allocation failure for internal
+ *					  bookkeeping variables.
+ * * NE_ERR_NO_CPUS_AVAIL_IN_POOL	- No NE CPU pool set / no CPUs available
+ *					  in the pool.
+ * * Error codes from get_unused_fd_flags() and anon_inode_getfile().
+ * * Error codes from the NE PCI device request.
+ */
+#define NE_CREATE_VM2			_IOWR(0xAE, 0x30, struct ne_create_vm_args)
+
 /**
  * NE_ADD_VCPU - The command is used to set a vCPU for an enclave. The vCPU can
  *		 be auto-chosen from the NE CPU pool or it can be set by the
-- 
2.47.1


