Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31B56606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=FP3B2niH
Received: by kanga.kvack.org (Postfix)
	id 5E04F6B05B5; Sat, 12 Dec 2026 06:20:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B87F6B05B7; Sat, 12 Dec 2026 06:20:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CF456B05C6; Sat, 12 Dec 2026 06:20:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DB20E6B05B5
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:20:32 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C45EB80C81
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:20:31 +0000 (UTC)
X-FDA: 85535087862.13.2122E4C
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	by imf27.hostedemail.com (Postfix) with ESMTP id 70E1F40006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:20:29 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=FP3B2niH;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf27.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074429;
	b=lTm7uhAB8VO2S8rV0b5dDBYTAoCzWxuDjDxDtnVkkMCjxbwk3Leflk77hbAWi00AF4N7Sh
	WH+O1OuiS7eS+i60XNDeXcOQKdwU3u2bsOYcGwATkAJbWiPnNaa2EvbyFgq20cRG3qIgix
	qqvTuqvLl/RkfM8lD1NQ9hjAqkI0238=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sOIxTP0N808fbyjapXvdxu7jmG2ryITsbRzV3Ensf84=;
	b=cGWPGMYhHzZK1XWKFxKwfP+6JMe2kNFZ3svJYox63DSiMUjEoHl9bLGkqFwrOjqhFNMQAS
	gsEj82+0Ngj8Gl/o9gVmKuPSu9v1sBAPG89Ft+RbFukeGLho/bEEgJGBiOjGcfN+JGO+5d
	JWAxZ9eyM1bVs50sCFO1xN3IYw2VfCM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=FP3B2niH;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf27.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074429; x=1828610429;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=sOIxTP0N808fbyjapXvdxu7jmG2ryITsbRzV3Ensf84=;
  b=FP3B2niHnCFf4SX4SGNcYslJhmZKnyIYawuu4bNfY8FlSLQ6LsQ2jccN
   Vd1jlRDM2qKaCSwFGWJ3PeYLGK/OPC4YzPGR9SbyfUhr6jxdFVffUgU8I
   wxGnTV3aFUJUAm5M4XV4xBNxeP8v9cG1P65pXe3DyDjhxv5RVYfgNwVjb
   UeUZZzFMvgffK6AFn+q3WtFXFt5ctrtXYB0rdCJcJLyg3ayqKuoRCoEII
   FNyuM0cUVJu28Xlc5ACzRo4r66FGRXb1dOCHL/H92X3VXtgNcr/ZhNPGM
   awZtMzhRmaDqp112A5BOPx50DpR5zK3lFWCAtE8A0PpusKA82/7yX4mT3
   g==;
X-CSE-ConnectionGUID: O7u7vAEkTdqHx/JADFJzbQ==
X-CSE-MsgGUID: eJgPNa75Ttyj4tcD8mgFwA==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36706559"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:20:26 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:25754]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 72b7f6ea-b8a7-4b0e-8877-9fd2609769eb; Sat, 12 Dec 2026 11:20:25 +0000 (UTC)
X-Farcaster-Flow-ID: 72b7f6ea-b8a7-4b0e-8877-9fd2609769eb
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:20:24 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:20:21 +0000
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
Subject: [PATCH v3 10/23] nitro_enclaves: Wait for file operations before unbinding the PCI device
Date: Sat, 12 Dec 2026 11:14:00 +0000
Message-ID: <cdc5beb7afe336f43e47b0b6bb67347006d83767.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: bih7omfm9hpcfwrhorxuuekxhcd7hmks
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 70E1F40006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797074429-340077
X-HE-Meta: U2FsdGVkX19IHbvACwnUu22pxeJNCzqNdCRPOARTqzVOt7Yy1GsFdsS6jKNlXF8QxJjxeig0yFFA0Pf6MaVmOTJqIZ4fbVf+/5kW35DSk/KAC63t8D1/+1C1SdUlk6ib/mRgjoi09S5oeM4cD+HZtKvXPkHOs11YBFyfk3ZrNIAe1ARCqPYZoviFMXCVfyVxs0VuMM1Ek/SG3fhcLdJFOs9LMyy8BU9DqXjtIllSmdTLavfqSi69lmUHfSY1VFS7Bp0AihzqoV9kEI9ZqPeocNV75/ItrhmSFXZC44HNB28q+s6lkfGQT67Jn3+IdAvlz4ko4Y3kgslzZY0HaRuLNIhGXWxIyRCQLihPsFXsSLtsp1K2lXcUAVaXg3a8NIH+jrdZXM1ofpkrR7cal3TcSzeIJFbBqLT/l2UIOZQdXaL7PxyzGIuCT+u5MYw7Gq2uLuhW4mWpZL4UAjvKGiLkKo1o4j219NtUNgGuvLEmw75tp1pWyvu57sGQuQ2JOJEZrrTIKMt9qNMayJ7z14vTCNRl5j9UpWdjcV4nEE0PYfamF3owEMNHBAY7rGY4TQ/44NWSR4TTXWP7RgSFT7NH/11DnOdQFCicw6y7IgJ4/MwfSMKgto2uIi4MrfQueXiBjflsjY+0HjeqS22uWdBTUZIQXpLNKV+FT+bkQyL7QzZpfXn6GiNEKtMVSIZ9Jj0nfqn4x/L6F/3bAWHkTdb18GSXigrmqw16BifDZErIgml7+ETXcVHkmKRsvMoqcb5bFJytsMvPQi8Imd3bV5GDK9TGhsemTPEbh6pMdWQnYkQLi6RQt3L9+gDrMTxSBXX9JdQGh7D8As8cG48J9VF5GRlwu4GApQDANE8UHpAlne2YNdXW2wGOR73IcpCSHBpGK3Es/6VM69uxR6tiSsdY3sh+72NaOHVsLH44pPsCeXeksSBQgsLAjoVVOF4PuatK+HMou+XOfENy/2dcrsA
 jyGIUz+b
 W9xkDoob+NOyXew1jTXoUc71zJy1/zCEAh2c5jZN3P9GuK4ESCwDnLeiq0TK+Ssl9s5hZx1EjC4GRC6jDUc1YtnMMrGuSldr5hRyrprn3Nsaw8MTToDwpG3rwRdXEhzwuduc0z3XFTlurb1PNlSO4eWbw3ZZyZDxYjaXz4LwA8H4MTY3/Ryy/LNZTS9VKX0/9As+8qRqHY0E1Wd8TkoNcfLA5ZwTJ5EnzOqQHOQTObR5OHn27v8r/mFv6/MUsOwaCYVMk5sb2PuPGMLP2X1lWSL2vnMKjP/5JzcNY9WytcNpXaxBUn/SzYcrauuFBsdzxP89LZNNnMJNNkll5tkuOM70pomKTw6wzRr/7ow+r3/2DxpAjb72L2B50ro+H59SK21y2zZPLKKOqsyT7ouO/tRBJAo4pcieKsScwpSnToS9vYnuC8HdfQX22OxZ5r1vJbrAMy5+ls+s14d0yZdPNNlAxj4ZFn7LJ9rbjXPQQRQDJvKiN5UfPCj8IprAGfP4qPnb13dWQnO4scFmMD2+XcbCkDSLxfxteAZrLzKJwnMDLyXrPwktDYIpAapBY/NAGroD/3lwadTwl21xekV3/OiEGagTpKS24NQOg/j20xz67q7KNMhKtnxCm8eNLjqkboSJMwFeMLD8d29StsYSY8rQPEpepf3fGbcr5Tv97J/cyh3N6eb2tXlNROcRyIdFo1/DblhlENh74rWHrW7ge6GGf3p1C2051Yd6SvkFneTQVo+oBLmnLvxkMpWfwZIHu2UbxnbTsr6SiAXIkGmwizLTWxQQGiaq2+om9wPblU3GcZwWFopQItmd+sc1zPwLbhJPmdhsAn/nNzlOcvRiOJ/0U9RjjoTFBvEDLyIWtBHQB8gM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

User space may hold enclave fds and /dev/nitro_enclaves fds across a
sysfs unbind or a hot-unplug of the NE PCI device. Their ioctls and
their release then use ne_devs.ne_pci_dev and ne_misc_dev.this_device
after ne_pci_remove() freed both, or oops on the NULL pointer it
leaves behind.

Add ne_devs.lock, a rw_semaphore that probe and remove hold for writing
and the file operations hold for reading, so that remove waits for the
ones in flight. A release or a remove can hold it for minutes while the
device frees a slot, so the ioctls take it with down_read_killable()
and release, which cannot give up, waits for it in the idle state.
Remove then marks every enclave detached, which wakes its poll like an
out-of-band event, and an ioctl on a detached enclave, or on the misc
device while no device is bound, fails with -ENODEV. A detached enclave
keeps its memory and CPUs on release, because the device that could
confirm that they are free is gone.

A second NE PCI function would overwrite ne_devs.ne_pci_dev at probe, so
refuse it with -EBUSY.

Kiro, an AI coding assistant, found this while checking device removal
with enclave fds still open.

Fixes: 38907e124088 ("nitro_enclaves: Add logic for creating an enclave VM")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v2 -> v3:

  - Wait idle for ne_devs.lock in release and for the enclave list on
    unbind (Sashiko)

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 100 ++++++++++++++++++----
 drivers/virt/nitro_enclaves/ne_misc_dev.h |   8 ++
 drivers/virt/nitro_enclaves/ne_pci_dev.c  |  66 ++++++++++++++
 drivers/virt/nitro_enclaves/ne_pci_dev.h  |  16 ++++
 4 files changed, 174 insertions(+), 16 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 93200ad6bf8c9..e170c0a523e6e 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -78,6 +78,7 @@ static struct miscdevice ne_misc_dev = {
 
 struct ne_devs ne_devs = {
 	.ne_misc_dev	= &ne_misc_dev,
+	.lock		= __RWSEM_INITIALIZER(ne_devs.lock),
 };
 
 /*
@@ -148,20 +149,25 @@ struct ne_phys_contig_mem_regions {
  */
 static int ne_check_enclaves_created(void)
 {
-	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
+	struct ne_pci_dev *ne_pci_dev = NULL;
 	int rc;
 
-	if (!ne_pci_dev)
-		return 0;
-
-	/* A release can hold the list mutex for as long as a slot free takes. */
-	rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+	rc = down_read_killable(&ne_devs.lock);
 	if (rc)
 		return rc;
 
-	rc = !list_empty(&ne_pci_dev->enclaves_list);
+	ne_pci_dev = ne_devs.ne_pci_dev;
+	if (ne_pci_dev) {
+		/* A release can hold the list mutex for as long as a slot free takes. */
+		rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+		if (!rc) {
+			rc = !list_empty(&ne_pci_dev->enclaves_list);
 
-	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+			mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+		}
+	}
+
+	up_read(&ne_devs.lock);
 
 	return rc;
 }
@@ -1188,17 +1194,18 @@ static int ne_start_enclave_ioctl(struct ne_enclave *ne_enclave,
 }
 
 /**
- * ne_enclave_ioctl() - Ioctl function provided by the enclave file.
+ * ne_enclave_do_ioctl() - Ioctl function provided by the enclave file.
  * @file:	File associated with this ioctl function.
  * @cmd:	The command that is set for the ioctl call.
  * @arg:	The argument that is provided for the ioctl call.
  *
- * Context: Process context.
+ * Context: Process context. This function is called with ne_devs.lock held
+ *	    for reading, on an enclave that is not detached.
  * Return:
  * * 0 on success.
  * * Negative return value on failure.
  */
-static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct ne_enclave *ne_enclave = file->private_data;
 
@@ -1445,6 +1452,36 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 	return 0;
 }
 
+/**
+ * ne_enclave_ioctl() - Ioctl function provided by the enclave file.
+ * @file:	File associated with this ioctl function.
+ * @cmd:	The command that is set for the ioctl call.
+ * @arg:	The argument that is provided for the ioctl call.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+{
+	struct ne_enclave *ne_enclave = file->private_data;
+	long rc;
+
+	rc = down_read_killable(&ne_devs.lock);
+	if (rc)
+		return rc;
+
+	if (ne_enclave->detached)
+		rc = -ENODEV;
+	else
+		rc = ne_enclave_do_ioctl(file, cmd, arg);
+
+	up_read(&ne_devs.lock);
+
+	return rc;
+}
+
 /**
  * ne_enclave_remove_all_mem_region_entries() - Remove all memory region entries
  *						from the enclave data structure.
@@ -1597,7 +1634,7 @@ static void ne_enclave_free(struct ne_enclave *ne_enclave)
 static int ne_enclave_release(struct inode *inode, struct file *file)
 {
 	struct ne_enclave *ne_enclave = file->private_data;
-	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
+	struct ne_pci_dev *ne_pci_dev = NULL;
 	int rc;
 
 	if (!ne_enclave)
@@ -1610,6 +1647,25 @@ static int ne_enclave_release(struct inode *inode, struct file *file)
 	if (!ne_enclave->slot_uid)
 		return 0;
 
+	/*
+	 * A remove that waits for another release to free its slot keeps
+	 * this release out for as long, so wait idle.
+	 */
+	ne_down_read_idle(&ne_devs.lock);
+
+	/*
+	 * The device the enclave was created on is gone, and with it the only
+	 * party that can confirm that the slot no longer uses its memory and
+	 * its CPUs, so the enclave keeps both.
+	 */
+	if (ne_enclave->detached) {
+		rc = -ENODEV;
+
+		goto unlock_devs;
+	}
+
+	ne_pci_dev = ne_devs.ne_pci_dev;
+
 	/*
 	 * Acquire the enclave list mutex before the enclave mutex
 	 * in order to avoid deadlocks with @ref ne_event_work_handler.
@@ -1634,6 +1690,9 @@ static int ne_enclave_release(struct inode *inode, struct file *file)
 
 	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
 
+unlock_devs:
+	up_read(&ne_devs.lock);
+
 	return rc;
 }
 
@@ -1831,16 +1890,25 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	switch (cmd) {
 	case NE_CREATE_VM: {
-		struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
+		struct ne_pci_dev *ne_pci_dev = NULL;
 		u64 __user *slot_uid = (void __user *)arg;
 		int rc;
 
-		rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+		rc = down_read_killable(&ne_devs.lock);
 		if (rc)
 			return rc;
 
-		rc = ne_create_vm_ioctl(ne_pci_dev, slot_uid);
-		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+		rc = -ENODEV;
+		ne_pci_dev = ne_devs.ne_pci_dev;
+		if (ne_pci_dev) {
+			rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+			if (!rc) {
+				rc = ne_create_vm_ioctl(ne_pci_dev, slot_uid);
+				mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+			}
+		}
+
+		up_read(&ne_devs.lock);
 
 		return rc;
 	}
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index 2a4d2224babac..4031d5d23eb00 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -12,6 +12,7 @@
 #include <linux/mm.h>
 #include <linux/mutex.h>
 #include <linux/pci.h>
+#include <linux/rwsem.h>
 #include <linux/wait.h>
 
 #include "ne_pci_dev.h"
@@ -35,6 +36,8 @@ struct ne_mem_region {
 /**
  * struct ne_enclave - Per-enclave data used for enclave lifetime management.
  * @enclave_info_mutex :	Mutex for accessing this internal state.
+ * @detached:			The NE PCI device the enclave was created on is
+ *				gone. Written with ne_devs.lock held for writing.
  * @enclave_list_entry :	Entry in the list of created enclaves.
  * @eventq:			Wait queue used for out-of-band event notifications
  *				triggered from the PCI device event handler to
@@ -63,6 +66,7 @@ struct ne_mem_region {
  */
 struct ne_enclave {
 	struct mutex		enclave_info_mutex;
+	bool			detached;
 	struct list_head	enclave_list_entry;
 	wait_queue_head_t	eventq;
 	bool			has_event;
@@ -97,10 +101,14 @@ enum ne_state {
  * struct ne_devs - Data structure to keep refs to the NE misc and PCI devices.
  * @ne_misc_dev:	Nitro Enclaves misc device.
  * @ne_pci_dev :	Nitro Enclaves PCI device.
+ * @lock:	Held for writing while the NE PCI device binds or unbinds, and for
+ *		reading by the file operations that reach it or log through the
+ *		misc device, which goes away with it.
  */
 struct ne_devs {
 	struct miscdevice	*ne_misc_dev;
 	struct ne_pci_dev	*ne_pci_dev;
+	struct rw_semaphore	lock;
 };
 
 /* Nitro Enclaves (NE) data structure for keeping refs to the NE misc and PCI devices. */
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index b1ae8a4fdd83c..6cb0b11e217ba 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -574,6 +574,42 @@ static void ne_pci_dev_disable(struct pci_dev *pdev)
 		dev_err(&pdev->dev, "Error in pci dev disable cmd\n");
 }
 
+/**
+ * ne_pci_dev_detach_enclaves() - Cut the enclaves off the NE PCI device that
+ *				  goes away.
+ * @ne_pci_dev:	Private data associated with the PCI device.
+ *
+ * Context: Process context. This function is called with ne_devs.lock held
+ *	    for writing.
+ */
+static void ne_pci_dev_detach_enclaves(struct ne_pci_dev *ne_pci_dev)
+{
+	struct ne_enclave *ne_enclave = NULL;
+	struct ne_enclave *ne_enclave_tmp = NULL;
+
+	/*
+	 * The event worker can hold the list mutex across a command to every
+	 * running enclave, so wait for it idle.
+	 */
+	ne_mutex_lock_idle(&ne_pci_dev->enclaves_list_mutex);
+
+	list_for_each_entry_safe(ne_enclave, ne_enclave_tmp,
+				 &ne_pci_dev->enclaves_list, enclave_list_entry) {
+		list_del(&ne_enclave->enclave_list_entry);
+
+		mutex_lock(&ne_enclave->enclave_info_mutex);
+
+		ne_enclave->detached = true;
+		ne_enclave->has_event = true;
+
+		wake_up_interruptible(&ne_enclave->eventq);
+
+		mutex_unlock(&ne_enclave->enclave_info_mutex);
+	}
+
+	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+}
+
 /**
  * ne_pci_probe() - Probe function for the NE PCI device.
  * @pdev:	PCI device to match with the NE PCI driver.
@@ -643,6 +679,20 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto teardown_msix;
 	}
 
+	down_write(&ne_devs.lock);
+
+	/*
+	 * The driver keeps a single device in ne_devs, and the enclaves and the
+	 * misc device belong to it.
+	 */
+	if (ne_devs.ne_pci_dev) {
+		dev_err(&pdev->dev, "Another NE PCI device is bound already\n");
+
+		rc = -EBUSY;
+
+		goto unlock_ne_devs;
+	}
+
 	ne_devs.ne_pci_dev = ne_pci_dev;
 
 	rc = misc_register(ne_devs.ne_misc_dev);
@@ -652,10 +702,14 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto disable_ne_pci_dev;
 	}
 
+	up_write(&ne_devs.lock);
+
 	return 0;
 
 disable_ne_pci_dev:
 	ne_devs.ne_pci_dev = NULL;
+unlock_ne_devs:
+	up_write(&ne_devs.lock);
 	ne_pci_dev_disable(pdev);
 teardown_msix:
 	ne_teardown_msix(pdev);
@@ -682,6 +736,10 @@ static void ne_pci_remove(struct pci_dev *pdev)
 {
 	struct ne_pci_dev *ne_pci_dev = pci_get_drvdata(pdev);
 
+	down_write(&ne_devs.lock);
+
+	ne_pci_dev_detach_enclaves(ne_pci_dev);
+
 	misc_deregister(ne_devs.ne_misc_dev);
 
 	ne_devs.ne_pci_dev = NULL;
@@ -699,6 +757,8 @@ static void ne_pci_remove(struct pci_dev *pdev)
 	pci_disable_device(pdev);
 
 	kfree(ne_pci_dev);
+
+	up_write(&ne_devs.lock);
 }
 
 /**
@@ -714,6 +774,10 @@ static void ne_pci_shutdown(struct pci_dev *pdev)
 	if (!ne_pci_dev)
 		return;
 
+	down_write(&ne_devs.lock);
+
+	ne_pci_dev_detach_enclaves(ne_pci_dev);
+
 	misc_deregister(ne_devs.ne_misc_dev);
 
 	ne_devs.ne_pci_dev = NULL;
@@ -731,6 +795,8 @@ static void ne_pci_shutdown(struct pci_dev *pdev)
 	pci_disable_device(pdev);
 
 	kfree(ne_pci_dev);
+
+	up_write(&ne_devs.lock);
 }
 
 /*
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index c38f0bf370bca..403d941829933 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -11,6 +11,7 @@
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/pci_ids.h>
+#include <linux/rwsem.h>
 #include <linux/sched.h>
 #include <linux/wait.h>
 
@@ -335,6 +336,21 @@ static inline void ne_mutex_lock_idle(struct mutex *lock)
 		schedule_timeout_idle(msecs_to_jiffies(NE_LOCK_IDLE_POLL_MSECS));
 }
 
+/**
+ * ne_down_read_idle() - Take a rw_semaphore for reading the way
+ *			 ne_mutex_lock_idle() takes a mutex.
+ * @sem:	The rw_semaphore to take.
+ *
+ * Context: Process context.
+ */
+static inline void ne_down_read_idle(struct rw_semaphore *sem)
+{
+	might_lock_read(sem);
+
+	while (!down_read_trylock(sem))
+		schedule_timeout_idle(msecs_to_jiffies(NE_LOCK_IDLE_POLL_MSECS));
+}
+
 /**
  * ne_do_request() - Submit command request to the PCI device based on the command
  *		     type and retrieve the associated reply.
-- 
2.47.1


