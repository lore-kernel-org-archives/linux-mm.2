Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A4AB606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=LKym4+Kp
Received: by kanga.kvack.org (Postfix)
	id 322A96B05BA; Sun, 29 Nov 2026 13:25:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F9FD6B05BB; Sun, 29 Nov 2026 13:25:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 20FF06B05BC; Sun, 29 Nov 2026 13:25:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E61BE6B05BA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:25:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6E67CA85EC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:25:32 +0000 (UTC)
X-FDA: 85488984504.14.18BCAB3
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2D19C20002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:25:29 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=LKym4+Kp;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf13.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976730;
	b=eWWODw4RxtPSFpdcPp52ChIOkZTbnlOv2vWfmZTt2vV3Ls4BB9jRr4HL36vLmELoB6Mob5
	uwyx/amgwQpRkQNK2zEH0FDLTlZ8n7sZqWTPuSEnoNXBgiUAkOr13lVLu234IBA19WnUQi
	U+hl/U9hUUpoD2BiOM4ZsKmNheCSQ0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0MW7fvVxI1hdHUojaVWa4bq0Xii6oKuuUyBpJsd/r3Y=;
	b=iQBtLRBdpgn6VisOQJL8bfOiLbBK2xLFjbXfiIlHhfS77hGd1Qb+/fE20ywYjQF25IZBAv
	wE2HSVeSqBm1wj5jBV3OS81XMnZ2E6OELzLvjUNl5H4miV+juZWTiIq34rRP8ALiXbWhX9
	6nTyYfsrmqR4JmzIaaYNEW1V6djnBiY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=LKym4+Kp;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf13.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976730; x=1827512730;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0MW7fvVxI1hdHUojaVWa4bq0Xii6oKuuUyBpJsd/r3Y=;
  b=LKym4+KpZeNdKH430osjaWpOOQbt7WgnnrpFPPVC/+7Va938hAJ9BmGg
   q88+a9+du4Q6DAn8SpBAfBxe7bI5hOyyrUZpli6nFNB7ZaViEuZXZGyiu
   3Bb36FIAKkhd5ci664hfCdWgThTFhAcySuLJY9hNmvQmi5Xc22cK0knVW
   qafcNsJ/F+3kmQ+okNHegWb74JXJ9a9gKi6izq0BpKkhU84nb14k9HWw+
   qGQVKYtMlis+ZXQEo9VnEKJE2e3c3AEPr+cYzEURY6DKp3gm9OjHbGjU2
   SFHoKa/LmTJ+dvLYepmSw42HN+TVIDcaMc0vRg5SBfiLlHcclEO6yHOMG
   Q==;
X-CSE-ConnectionGUID: g7MmWF2NSIG9GqdwGIgACA==
X-CSE-MsgGUID: eOZzavODSymI2U//vwQEvA==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35393362"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:25:29 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.236:26199]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.218:2525] with esmtp (Farcaster)
 id 60eb98a3-84b1-4e1e-ae23-892731ba32d1; Sun, 29 Nov 2026 18:25:28 +0000 (UTC)
X-Farcaster-Flow-ID: 60eb98a3-84b1-4e1e-ae23-892731ba32d1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:25:28 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:25:24 +0000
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
Subject: [PATCH v2 06/23] nitro_enclaves: Retry a command the device asks us to retry
Date: Sun, 29 Nov 2026 18:21:35 +0000
Message-ID: <912dd2023d5151105ccf4629dc7150b28faf166d.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Queue-Id: 2D19C20002
X-Stat-Signature: 847joruodxhqffose4gbja7xh6116t8g
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795976729-366782
X-HE-Meta: U2FsdGVkX1/XsuDnXfGGYNrZoR1piFYZCebffLIaNVZXT72WIEjbTKF8gODwgRrtV6/Tr4NUaei1UfdNtRbMh2PHekwSqp5QYyPk0ziWRXJT9Q3yej5nz78BypKHDkNeDU1JPpaddQU2QK+RVGkMs0ik4HAa1bwkGXstGgvLj6CEZ9zHQLtftH9avglRbiDhOh7lI2s9R2XpXk/gyMMsfk77jYoXLBtv0uHHWbGPnqgAffuH2chfQN/sLoXPJsUMvJqc8oBvXk1jGClfwHTrXoOJ+S4SEFVpOYi0pLXN7Lx610kFYSVjXjPT2zrlmNtA9XTjx2CzmEQokUchuqqpJq1cvqbnYl7zsEcux417y0/JE5n9KZpiv81oj+9WV3KQajzWl9M5lJhs3rNRIwlQ6ZnSgOUFdx70BhTyxropeSxLoeqXNzWDYAIQmkkAqv3h5Sfv24kpGelF2ed/C3MsLKEsZqqA+1olP/gobb8fjhZSrQgdsp/Medo9qLZkBUz3unJTGPPdupiEBoxc1sTU7fFhbDUD4mBCLDHDM1GfP4uZhsO5D047KsqDoAMQtHbDb9gFOJqKgJXnsEVHPyI1BsDQp9sovfQTddlpM385TM8flaEUGJVdBsAI7MNAOeENaz5N2TlvI6oE8ZtkgMlaahcFxON+pFPSjEcg2NdQr/TEQEyGRd75juNwKkMt5dvZeAdKbdUf3R/PkKHATXz5VThf22fmRt7d1kD4JbeI7EJvLOAaaK+piqwm4NG5o0EKd2gwny/k3YSEPKdKCOgB8D7Q6OWvh+M7XxxIt3walBiYDIP/C6/rXe2UtG93SOXv5cOY1iBzEAN3x9JNT2+R/GEdk6kSwgrLLYqDtCVmg9dUP8P2hiHLEGeT8LsfaFHJl40E+rd8P5kZ7kBa6SYU8sRqNSyr1IZ8/lxUTPCqfnEhiX30iMyfccyHi1GUyVFSem52z2q4j2dz++zOiDR
 mDfjnjOb
 pWXyhtJ30b3g8XQ8bsJ6elc/QjNSFiKULZ3UIUifRwgu6kTc1pPY3G7ixQ1+s4HHkVZjWns9n2KPa4eyPUvBMwyU7nR+swwIr3ywu+hJIRvpFp6H+SFRTm6GWZZnLQiQXqn4/ddVkCuCxxXBB8h/2dtmWvfj3E/EKO6Ql49ZMHXRQfNpOLoAGdLrpDpbOyc8dvsAFz+C0nThB5QmYDoLFQbgXPNDGS6CMEocPI+uaNY6uwaK5aIQ52gO/HpJERNji1ChcoO5/vhZG7QPPsvvDCeL8xpUKOOIrBdeWBuSKWtDmAl2dz+16nHlDtgeK7Pbb79I2iu7nhK8j0jwrSDQtJvVep3mlTaUuzZ/pThhasxBlGBt3EV40s1I9RlhU6NEDYL+suJ3qi0Wr4SlfsT1AsMiaD7oy329b3x/7okCzOiyfi0j9BG+RVZ053BjOikfQJZdeco158pYaIStuFhmOLogwVdeyaoCvxC2eucXXRbDsOQt9jVz+Sl7smJRYGYZ4d4zsyimVWc4XdhzuWzxWWredVb45J+wk/KcZtn2sJ+Sevh5Lgn/7C5P08drc49t0NWVHHXc+3KMyStuupORRz7Kp6Zx2H5Mj0c4iwDaqWc3TiBY1LANgDR1Yzipekhk64v89Vpr2TJqSiNe1sqGBQYovPgNh660UycAdNJWxhjM2hsryTQqlulc31NQXp6GQNgljdqlVDN1kZgRHdX7+yQCek8UiWR5Oy/dQVqN27NzxQWKcgRkB4jKXIKQvJmAB0xlZL8RJRCfYx1/8QvD5kplV4laVzWHj/LktPO7tDG8/Dm6J1WM3ZwRTISM2ogBoDbudh0s/uANT3j1diFfA08/0TFvT9WJfNyJ3RLIBnxVz6SuTDGAd65YNYTwm9bVpZJ+gHlsAj61YTTpQDkSlijgztKf9jXrrBlP/Z4g8LUZZQf+KbW58OJSm1w==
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

With this patch applied, a launch or a release that runs into such a
window waits for it to pass. When the device still asks for a retry once
the time is up, the caller gets -EAGAIN.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 28 +++++---
 drivers/virt/nitro_enclaves/ne_pci_dev.c  | 83 ++++++++++++++++++++++-
 2 files changed, 101 insertions(+), 10 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 1dd77134e3ccc..b94c300b92e06 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -1155,7 +1155,9 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 		if (copy_from_user(&vcpu_id, (void __user *)arg, sizeof(vcpu_id)))
 			return -EFAULT;
 
-		mutex_lock(&ne_enclave->enclave_info_mutex);
+		rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+		if (rc)
+			return rc;
 
 		if (ne_enclave->state != NE_STATE_INIT) {
 			dev_err_ratelimited(ne_misc_dev.this_device,
@@ -1219,11 +1221,14 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 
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
@@ -1267,7 +1272,9 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 			return -NE_ERR_INVALID_FLAG_VALUE;
 		}
 
-		mutex_lock(&ne_enclave->enclave_info_mutex);
+		rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+		if (rc)
+			return rc;
 
 		if (ne_enclave->state != NE_STATE_INIT) {
 			dev_err_ratelimited(ne_misc_dev.this_device,
@@ -1347,7 +1354,9 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 			return -NE_ERR_INVALID_ENCLAVE_CID;
 		}
 
-		mutex_lock(&ne_enclave->enclave_info_mutex);
+		rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+		if (rc)
+			return rc;
 
 		if (ne_enclave->state != NE_STATE_INIT) {
 			dev_err_ratelimited(ne_misc_dev.this_device,
@@ -1777,15 +1786,18 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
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
-- 
2.47.1


