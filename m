Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 804EF606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=endw2c5+
Received: by kanga.kvack.org (Postfix)
	id A6F2F6B00EF; Sat, 12 Dec 2026 06:18:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1FBD6B05B9; Sat, 12 Dec 2026 06:18:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90EEA6B05C2; Sat, 12 Dec 2026 06:18:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 684276B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:18:11 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F0A78A8312
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:18:10 +0000 (UTC)
X-FDA: 85535081940.06.116026A
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8A0DB8000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:18:08 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=endw2c5+;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf30.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074289;
	b=0oKOYCIW83e9ClpkmwCjlZk3p1H5UFq4yjIMy6h8eSWf5RGDnJzvMsDDkOXMJUrZMawP6G
	4FnSMaZIKFd9YJwXUnYx3Ke0MXaLfJVVTH3+PthYM7VwOYBlrAdkJ7hI+KYH2tx7k2/enu
	0T/N+QQgWWFkXnH/XD61YLps1fqpKH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074289;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nbHB18Fh8Dva/JuHZ/KncWrrWENNsTSFSzKDJ8XrKIk=;
	b=CqB3wwOKPrHw7hNut9New5MIXmHPYuNw/F5haGKXlwVFsrhrFgyHRC/HCeAgPPgdBbb+5n
	CasZGFe/Q2VzNpnvlo/Qg+f82gJIBgZormitdV7OqwhAFZrZFc529FpanArLeyLH2wtwsN
	iSZAx0QsOSbhHiJnbUb7eyx9lm3S9Oc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=endw2c5+;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf30.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074288; x=1828610288;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=nbHB18Fh8Dva/JuHZ/KncWrrWENNsTSFSzKDJ8XrKIk=;
  b=endw2c5++vlC+0Qm/tBUpD/LHPYvOr4Z76FBLMLBadRiwavZSixPWTxp
   P3Y4MiRHzUVw5EdSg+6+YneVFt8h3bvrYlEUP2Ez2Y2tJBqNWuZ9CeJDv
   fMowFXjzrcX4NSuL4ZQhh9MkXwzSbxrcyNAKjyZUq5mu4yOhD/9uGpnl8
   4ZuTL4CC2ZwbsNFFz0t0+CkmTTCo5ve0ANtrhaXXZLz/fl+LZhj63UqE0
   Zc7li2gBm5tilCrmjEmhK0lKC6be/bR3YJdHnYzAAE60WtWgZrEzh2YeM
   TGUFidBea5SzKYmw8Hrggmt92NyA4Js8RCXKeMv3L/hVPDvYmHr0E1kDD
   g==;
X-CSE-ConnectionGUID: f+xOUnJbRfiufLL/lNIQuw==
X-CSE-MsgGUID: lg73dJ58RKSs8ie4NwEbHg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36577280"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:18:05 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:28153]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 761e138c-53cb-47db-afe7-491cfa71c374; Sat, 12 Dec 2026 11:18:05 +0000 (UTC)
X-Farcaster-Flow-ID: 761e138c-53cb-47db-afe7-491cfa71c374
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:18:04 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:18:01 +0000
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
Subject: [PATCH v3 06/23] nitro_enclaves: Retry a command the device asks us to retry
Date: Sat, 12 Dec 2026 11:13:56 +0000
Message-ID: <151597e7910d1d64e75b219f9ad2b651efebc3cf.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: m5ee34zs531oxfggjzgsj4o7q6deoewe
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8A0DB8000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797074288-240747
X-HE-Meta: U2FsdGVkX18qWO1z/nvshhPxdMhTJpfRc0UZsQrlowvODyaH+JfZZH8JmqTRP1Ebb8RZPsol/Ww7jdhBcunyN2caeSuoWmlA7EBsZ07R1iOmNw6mqKQAgL2l+TyRLAluGr402ve5HwFD8EvJu38wEm0GLcr3BGEojW2/ihMoJ0WI0y/J42Yhpf2d+hw7UCAxa0S6qbLnpnAoGe8pYZ9488INnwI6fcU4/oHkkRTrd+ua4EDYL2CAoUhPpkBVoxo4qV0EjmVsLtEYzNUfuRPb1ntyyIIv5UrcqM7Fexhu3XX4ti2mzEncFhzec20QSsJE33yv2PGXqQtDasc813d8QFoZ2jXOpFPDyWF7OWNjuECcfJSth/k1/vD8f8fBZX7ELP1REyYX8fs77ZzNzD0sXDeOv6Q4EY/xktz5J6jXgbKvfTZ7/v3FSmz5vNDlSSHZo57D3MXIjRAv0z3VnvjWEcgLemPp9qSzxL20qQmSpJB3bXCvtynGnKUSyLSdWu2IJ8PKbwworDhYCMqbBsIheaTO/gSm2fMZem+d/dtyGjD6kuyiWvEsyWUTYwdUPSws0JxP1am5rDZcreJljsmA1Bfa9uOLWy7ulcdMyyx9a+rEqjKSSVXVVVYZsV3qe3jPWn1+a0W3xIQSFzzegN13kojn+MdswgbUCD7/9HDG3o30iU8H4VsU89uZlLHFb6UOAVCgZNAeT0WvnoTlrH6kkjqEe7xQSbIimbgkPdb7I3LBZEC7847/mets4CzfvP3c9Q5uzuO+Mwt+oG3pOGO723a9rSQSTLsqTGFJG8AK81Mjl2ivq5xFo7tlmeMQm1v8/xiyD+i6Qu27KkkzzLNvUV5hfJ3gI6Q1noDzA1a6+dgFMC0prpOkrLZe3YXBIGR+ecxqY7+L8SpUF1XN5wIDFw3rj6PTMKm3CUZ5i6o4foC+WhTQkE5rcPltwqN/1SSSJv4hOkj2cjhQNPB0aAu
 jleYmftM
 QRjBaY/FrPIJzpDDc85yzQyMyKC7eBVHS8nj3sw9/cCBPkqoVB1kmA4gXb0W9XM/60NEXz3ZnDHbMjOk3UOfz/se6yU63nyNSGQoshK8GRA4q1G4xkKGP4iBdX+DR1AIy8asLQWN13RV7ARfvO+3gvs3f49m6DtCXTTaXvlwcxVVSoThhoY6/XWZjK8C1G0EtJnnAQZC69vTuXbVvMdW1PSTtqAGdNGwZQ2XkDLJJHSUnJCFyDX+as3MqADse1i/Lu+82kQoNq84CsSCCGAd4/+LYwq1DaNdnyXWrnUg7uXgrQmQdR5HSNfuVRKDfmYH47WxG9IymvHgR4KlJsh4sKk/+8T8PfNzR9OcZlJrX9Jxyber+eVT6iN3Y7pY7JbGNJpTpa4uvl/1LmU0i4Xf65uy2CtA/YAztAw79lwE3C14QmdgQPqCQ7BZPtdzS3zsHkm9YvhBxsjgcgVL7s6wJKQeKXg4bxVNl9nODuohQ13F5xpLXO6c0W1tAXueZV+aaIq6UUlwo/R2q2EkvJgW7Y1lk8A/O7eUGGqDJZyKPKkOv8aA9BAHk4g6JwNj+1cCGO0LKAJz0xgu1HNpq9BUjryRd2OfY3jGUPvHnyqmtPeW+CoxV1Z+Ff8MKIh1JaImf39CFHMgUvstVJ8SUWNgNsfnTtAqLVqW3cNTxX9R8sQOH4crCKLb6aeyK2ZJaa4JFJYSkU8iN11BGFmDNBEl3/kkT78/mJPlvGYHycxBxlUbGZQmJQddcdUNhNQ6tHmMIZJFYelG74MWqm4xmUWEOAbz/oFM3r/e5VSvRs8UR3kBMTjFL63PMdrl6G9xVSMuWAq7i4UPSxV1CJUMJiN7uE17Jqwfx9kJoyfofo8CD+A8GhbyOQgPHJ1AnfbtCM80WxpnPnUuwHcqGGgD+rbv5iMrF5N/a+JlXO6StsDAPOYRt+5c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nitro_enclaves device may return -EAGAIN under rare circumstances,
which asks the system to perform the command again. Handle it as gracefully
as possible inside the kernel driver.

Most commands finish almost instantly; give them a 40s timeout. But commands
like free may indicate through -EAGAIN that they are still actively working
on freeling a slot which can take significantly longer. Use 10 minutes for
those.

To ensure that user space still reacts to events during such long timeout
periods, rework some of the locking ordering and use killable locks.
Release has to free the slot of a process that is being killed too, so
it waits for the enclave list in the idle state instead.

With this patch applied, a launch or a release that runs into such a
window waits for it to pass. When the device still asks for a retry once
the time is up, the caller gets -EAGAIN.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v2 -> v3:

  - Wait idle for the enclave list in release, so that a release behind
    another release's slot free is no hung task (Sashiko)

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 59 ++++++++++------
 drivers/virt/nitro_enclaves/ne_pci_dev.c  | 83 ++++++++++++++++++++++-
 drivers/virt/nitro_enclaves/ne_pci_dev.h  | 27 ++++++++
 3 files changed, 148 insertions(+), 21 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 1dd77134e3ccc..04eeea57d3d42 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -142,25 +142,28 @@ struct ne_phys_contig_mem_regions {
  *
  * Context: Process context.
  * Return:
- * * True if at least one enclave is created.
- * * False otherwise.
+ * * 1 if at least one enclave is created.
+ * * 0 otherwise.
+ * * Negative return value if a fatal signal interrupted the wait.
  */
-static bool ne_check_enclaves_created(void)
+static int ne_check_enclaves_created(void)
 {
 	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
-	bool ret = false;
+	int rc;
 
 	if (!ne_pci_dev)
-		return ret;
+		return 0;
 
-	mutex_lock(&ne_pci_dev->enclaves_list_mutex);
+	/* A release can hold the list mutex for as long as a slot free takes. */
+	rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+	if (rc)
+		return rc;
 
-	if (!list_empty(&ne_pci_dev->enclaves_list))
-		ret = true;
+	rc = !list_empty(&ne_pci_dev->enclaves_list);
 
 	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
 
-	return ret;
+	return rc;
 }
 
 /**
@@ -435,7 +438,11 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
-	if (ne_check_enclaves_created()) {
+	rc = ne_check_enclaves_created();
+	if (rc < 0)
+		return rc;
+
+	if (rc) {
 		pr_err("%s: The CPU pool is used by enclave(s)\n", ne_misc_dev.name);
 
 		return -EPERM;
@@ -1155,7 +1162,9 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 		if (copy_from_user(&vcpu_id, (void __user *)arg, sizeof(vcpu_id)))
 			return -EFAULT;
 
-		mutex_lock(&ne_enclave->enclave_info_mutex);
+		rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+		if (rc)
+			return rc;
 
 		if (ne_enclave->state != NE_STATE_INIT) {
 			dev_err_ratelimited(ne_misc_dev.this_device,
@@ -1219,11 +1228,14 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 
 	case NE_GET_IMAGE_LOAD_INFO: {
 		struct ne_image_load_info image_load_info = {};
+		int rc;
 
 		if (copy_from_user(&image_load_info, (void __user *)arg, sizeof(image_load_info)))
 			return -EFAULT;
 
-		mutex_lock(&ne_enclave->enclave_info_mutex);
+		rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+		if (rc)
+			return rc;
 
 		if (ne_enclave->state != NE_STATE_INIT) {
 			dev_err_ratelimited(ne_misc_dev.this_device,
@@ -1267,7 +1279,9 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 			return -NE_ERR_INVALID_FLAG_VALUE;
 		}
 
-		mutex_lock(&ne_enclave->enclave_info_mutex);
+		rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+		if (rc)
+			return rc;
 
 		if (ne_enclave->state != NE_STATE_INIT) {
 			dev_err_ratelimited(ne_misc_dev.this_device,
@@ -1347,7 +1361,9 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 			return -NE_ERR_INVALID_ENCLAVE_CID;
 		}
 
-		mutex_lock(&ne_enclave->enclave_info_mutex);
+		rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+		if (rc)
+			return rc;
 
 		if (ne_enclave->state != NE_STATE_INIT) {
 			dev_err_ratelimited(ne_misc_dev.this_device,
@@ -1561,8 +1577,10 @@ static int ne_enclave_release(struct inode *inode, struct file *file)
 	/*
 	 * Acquire the enclave list mutex before the enclave mutex
 	 * in order to avoid deadlocks with @ref ne_event_work_handler.
+	 * Another release holds the list mutex while the device frees its
+	 * slot, which can take minutes.
 	 */
-	mutex_lock(&ne_pci_dev->enclaves_list_mutex);
+	ne_mutex_lock_idle(&ne_pci_dev->enclaves_list_mutex);
 	mutex_lock(&ne_enclave->enclave_info_mutex);
 
 	/*
@@ -1777,15 +1795,18 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	switch (cmd) {
 	case NE_CREATE_VM: {
-		int enclave_fd = -1;
 		struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
 		u64 __user *slot_uid = (void __user *)arg;
+		int rc;
 
-		mutex_lock(&ne_pci_dev->enclaves_list_mutex);
-		enclave_fd = ne_create_vm_ioctl(ne_pci_dev, slot_uid);
+		rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+		if (rc)
+			return rc;
+
+		rc = ne_create_vm_ioctl(ne_pci_dev, slot_uid);
 		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
 
-		return enclave_fd;
+		return rc;
 	}
 
 	default:
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index c37777bb95b49..199c3c7f8c42e 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -26,6 +26,32 @@
  */
 #define NE_DEFAULT_TIMEOUT_MSECS	(120000) /* 120 sec */
 
+/**
+ * NE_CMD_RETRY_INITIAL_MSECS - Delay before the first retry of a command the
+ *				NE PCI device asked to be sent again.
+ */
+#define NE_CMD_RETRY_INITIAL_MSECS	(10)
+
+/**
+ * NE_CMD_RETRY_MAX_MSECS - Upper bound on the delay between two retries of a
+ *			    command the NE PCI device asked to be sent again.
+ */
+#define NE_CMD_RETRY_MAX_MSECS		(160)
+
+/**
+ * NE_CMD_RETRY_TOTAL_MSECS - How long after its first refusal a command the
+ *			      NE PCI device asks to be sent again may still go
+ *			      out, before -EAGAIN is reported to the caller.
+ */
+#define NE_CMD_RETRY_TOTAL_MSECS	(40000) /* 40 sec */
+
+/**
+ * NE_FREE_TIMEOUT_MSECS - How long after a first -EAGAIN ENCLAVE_STOP and
+ *			   SLOT_FREE may still go out. Scrubbing a large enclave
+ *			   can take minutes.
+ */
+#define NE_FREE_TIMEOUT_MSECS		(600000) /* 10 min */
+
 static const struct pci_device_id ne_pci_ids[] = {
 	{ PCI_DEVICE(PCI_VENDOR_ID_AMAZON, PCI_DEVICE_ID_NE) },
 	{ 0, }
@@ -96,11 +122,24 @@ static int ne_wait_for_reply(struct pci_dev *pdev)
 	return 0;
 }
 
+/**
+ * ne_cmd_frees_slot() - Whether a command is one of the two that free a slot.
+ * @cmd_type:	Command type of the request.
+ *
+ * Return: true for ENCLAVE_STOP and SLOT_FREE.
+ */
+static bool ne_cmd_frees_slot(enum ne_pci_dev_cmd_type cmd_type)
+{
+	return cmd_type == ENCLAVE_STOP || cmd_type == SLOT_FREE;
+}
+
 int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_type,
 		  void *cmd_request, size_t cmd_request_size,
 		  struct ne_pci_dev_cmd_reply *cmd_reply, size_t cmd_reply_size)
 {
+	unsigned int delay_msecs = NE_CMD_RETRY_INITIAL_MSECS;
 	struct ne_pci_dev *ne_pci_dev = pci_get_drvdata(pdev);
+	unsigned long deadline = 0;
 	int rc = -EINVAL;
 
 	if (cmd_type <= INVALID_CMD || cmd_type >= MAX_CMD) {
@@ -137,12 +176,23 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_type,
 		return -EINVAL;
 	}
 
+retry:
 	/*
 	 * Use this mutex so that the PCI device handles one command request at
 	 * a time.
 	 */
 	mutex_lock(&ne_pci_dev->pci_dev_mutex);
 
+	if (deadline && time_after_eq(jiffies, deadline)) {
+		dev_err_ratelimited(&pdev->dev,
+				    "Device asked to retry cmd type=%u, giving up\n",
+				    cmd_type);
+
+		rc = -EAGAIN;
+
+		goto unlock_mutex;
+	}
+
 	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
 
 	ne_submit_request(pdev, cmd_type, cmd_request, cmd_request_size);
@@ -159,6 +209,27 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_type,
 
 	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
 
+	if (cmd_reply->rc == -EAGAIN) {
+		/*
+		 * The device answered, so nothing is in flight and another
+		 * command may go out while this one waits to be sent again.
+		 */
+		mutex_unlock(&ne_pci_dev->pci_dev_mutex);
+
+		if (!deadline) {
+			unsigned int budget_msecs = ne_cmd_frees_slot(cmd_type) ?
+						    NE_FREE_TIMEOUT_MSECS :
+						    NE_CMD_RETRY_TOTAL_MSECS;
+
+			deadline = jiffies + msecs_to_jiffies(budget_msecs);
+		}
+
+		msleep(delay_msecs);
+		delay_msecs = min(delay_msecs * 2, NE_CMD_RETRY_MAX_MSECS);
+
+		goto retry;
+	}
+
 	if (cmd_reply->rc < 0) {
 		rc = cmd_reply->rc;
 
@@ -221,7 +292,14 @@ static void ne_event_work_handler(struct work_struct *work)
 	int rc = -EINVAL;
 	struct slot_info_req slot_info_req = {};
 
-	mutex_lock(&ne_pci_dev->enclaves_list_mutex);
+	/*
+	 * A release holds these locks for as long as the device takes to free
+	 * the slot, which can be minutes, so wait killable: that is not
+	 * reported as a hung task. The worker gets no signal, so the locks do
+	 * not fail.
+	 */
+	if (mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex))
+		return;
 
 	/*
 	 * Iterate over all enclaves registered for the Nitro Enclaves
@@ -229,7 +307,8 @@ static void ne_event_work_handler(struct work_struct *work)
 	 * is corresponding to.
 	 */
 	list_for_each_entry(ne_enclave, &ne_pci_dev->enclaves_list, enclave_list_entry) {
-		mutex_lock(&ne_enclave->enclave_info_mutex);
+		if (mutex_lock_killable(&ne_enclave->enclave_info_mutex))
+			break;
 
 		/*
 		 * Enclaves that were never started cannot receive out-of-band
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 6e9f28971a4e0..4a81b324d3a00 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -11,6 +11,7 @@
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/pci_ids.h>
+#include <linux/sched.h>
 #include <linux/wait.h>
 
 /**
@@ -304,6 +305,32 @@ struct ne_pci_dev {
 	struct pci_dev		*pdev;
 };
 
+/**
+ * NE_LOCK_IDLE_POLL_MSECS - How often ne_mutex_lock_idle() tries to take
+ *			     the mutex again.
+ */
+#define NE_LOCK_IDLE_POLL_MSECS	(10)
+
+/**
+ * ne_mutex_lock_idle() - Take a mutex that a slot free may hold for minutes.
+ * @lock:	The mutex to take.
+ *
+ * Wait for the mutex in the idle state, so that a wait behind a slot free
+ * is no hung task, and do not give up on a fatal signal: release has to
+ * free the slot of a process that is being killed too. The poll does not
+ * queue behind other waiters, so it is not fair to them, which is fine for
+ * the few callers that free a slot.
+ *
+ * Context: Process context.
+ */
+static inline void ne_mutex_lock_idle(struct mutex *lock)
+{
+	might_lock(lock);
+
+	while (!mutex_trylock(lock))
+		schedule_timeout_idle(msecs_to_jiffies(NE_LOCK_IDLE_POLL_MSECS));
+}
+
 /**
  * ne_do_request() - Submit command request to the PCI device based on the command
  *		     type and retrieve the associated reply.
-- 
2.47.1


