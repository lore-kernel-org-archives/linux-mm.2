Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08A53606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=mOKai+v3
Received: by kanga.kvack.org (Postfix)
	id 124ED6B05B6; Sun, 29 Nov 2026 13:24:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FC4A6B05B7; Sun, 29 Nov 2026 13:24:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 011916B05B8; Sun, 29 Nov 2026 13:24:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CD0F66B05B6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:24:24 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5F8201408AF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:24:24 +0000 (UTC)
X-FDA: 85488981648.17.0D72615
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf17.hostedemail.com (Postfix) with ESMTP id 3837440005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:24:21 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=mOKai+v3;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf17.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976662;
	b=3h4vIyfui/AhNUE7vl8Yk7veAQYXuBw7Y7+yn2AoJp6jW0wh1HexMvGwevrgL8Mtg2zPjq
	GRMuQxdp3gkhSQDIxKX3QUg4fOAOGuaTfvrofSsHkjNAbAhZsBb5nMy685VK7HuGs3I6h0
	l5jYloU0MUkvMENedN4z2e0D6HwRK2o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976662;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XuX/3/giu9LqSwNPdFGYWM4bNT3JHSi+jBgjppe+Rzs=;
	b=iXM90JqkcBbUtBYDRULUp2J7d7X1NN1D8mE2du7hlmO49avBCm1hKkb7SzQyOFs2fIjSCU
	o6TWUKHXO4lh3H1jDkhum2B0W3gARjtl39iP2UF8opCV3WgEkWZx2Z1wXthAEBWBWeJO3U
	km/zOpvPQ30n4D9gBEusr1eFul0X+pI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=mOKai+v3;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf17.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976662; x=1827512662;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XuX/3/giu9LqSwNPdFGYWM4bNT3JHSi+jBgjppe+Rzs=;
  b=mOKai+v3GoSw5EvYCrcIU9tF5n5r7v5fO5uA82a2+jd6U4Fx0eziJCUr
   r924mzeHUoN1V5Sx3tSpVsh/U85VrtMSwEGPRWDq5uyeDdzB8GY8ky7zl
   n2MNHHLSkkxnjFzglkWzjQRibZ7SkT9/C9iYdFQY+AW7LcrfcMJrRN4nA
   obBJe+tlMhcpbJTaRpUBi74s3k4+P0dzYJDem1cDO0btVptMU6L7oqAdi
   VAdTUOux3a6RXUr+ol3elj+nj6shb+xjfR79QFnadfSilQ6sE576kqIiP
   7KSkG7cgAthUyG2743hSRti9YI7psAJAJcKuwiPsniHL4vj/tdFRSFMCm
   w==;
X-CSE-ConnectionGUID: V1gSqQjeSsO84KM+ygSRXg==
X-CSE-MsgGUID: Z9avz9vXT9OPFqldlNA3/g==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35204433"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:24:18 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:7700]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.6.41:2525] with esmtp (Farcaster)
 id 40d382aa-9233-47ec-bc82-dfabf79077d1; Sun, 29 Nov 2026 18:24:18 +0000 (UTC)
X-Farcaster-Flow-ID: 40d382aa-9233-47ec-bc82-dfabf79077d1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:24:18 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:24:14 +0000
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
Subject: [PATCH v2 04/23] nitro_enclaves: Split freeing the slot from freeing the enclave
Date: Sun, 29 Nov 2026 18:21:33 +0000
Message-ID: <dfbf7ed9904d8e4e3d9642ff7ce92663aca4697c.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3837440005
X-Rspam-User:
X-Stat-Signature: czzphbcxfcp4wcbb4ya15p31h34iwidc
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795976661-765758
X-HE-Meta: U2FsdGVkX19O7B/khXmpZrr6UrnMvUG8S1i981InkeD8nNvWUuKK4sqknH0KehsAG0gf3YvnOTSajgKJnGKn+eDOQ1rNthQ0NhMkPGSBhL8l4YFD7/+YuK0pLpk3FV0+34bih8GL7Scj5DbrQ4vbV03RsSm4TfHAf2cNx8d9VzPWEkERhA22ttPQGtBTrNdkjQZdOONvLJlTzTkmKV4wmM5605RoTEL3Pym1+voUe2GLTyqJGLcJA3etuCAAdlmbx95vkxYpalhYbIQWxg+KUuXpGPVPs7OLSbjgrJi9kA5W7eH+pP/HXSjphQVOg2AZo0Dks54fpBt2W6W9I1CGynQDHq5yCFHvutXnMRWiqh9ur9o0J+0QYsP0OFIrBiIFC5Jyirch5gWiQbn8ajurfprWOWZEYvWGS2b0Hu29z8FNOlbHBMS+pjs2fjt1nxOzcIaSRG3pOb/KU+LwiUjfxbttuntJNAw7rBgaQIe53AjhH1qaeOroCjNqlKkIW3QuXmwZnejNllCuyH6B57CuAa2VWvubnqBk1ZlknTUff18Zy1lwA89XmdoOwXzLNCVvCSxndYJLy3BNdqjUNjuoiygEGEjwwt3XmRwlXbOJGDFzJquEyJ7cKtK3tlYYX4ZqZ8BmyprcO+r8FHgn7DllmJZXkGMAwzWKmGsg4Dt24fNu7pJ17/Ej5MIPEmG8CzP0S9hOpanlgoTCDU/jLO6YfH9lAubZPqbIyJbfB2ngKAiDE2qmiYO8CWK2PwvrfrcTlUmnKLBY4nnqSRoXZ9Fg6HjdkDquL7BA81QjsFQVv8tzMZgCgkJeC06d3VJD7TeoyjBmbbSIRcMbN6+QCX4jW4sf8b9V7Fvq1D/kfOc3h6FydX6GSj6ceKvjT+8jbfoPGEjiOWQHMeoGlqx+2Dhog6E8uCHybVaUik5llKOtIq/mGHnHl37yGLkks3mhL8DDTWmOX6J/E5BpPmk925m
 0OBesEMp
 Et35e3CjQSJ18vPsdZVio/6r/drFZoR83A8KdMww1gDmvaWo/RS7sAmryc8STSwH2wdZ/H+afqfJ0tAk/K7Dped6gxQYmmBF1BN5ErznYAGdZRZgbSulKDGpf5diNfAgpJ0Hc6GKYyS6VbnwmUlCn8Oj+wXZuqK+2kX/P4hiPNP6bqe3Hoo1mtMYPtquAD4ue14cXT7+pezS6PGrVE3KAVSXMUVz0z4FFL/aRPU8Y3ogODPAWADNtluYlz4Sgh0a1ru6J2RcSm6oKN6rg0n2jT3qd4BOp0CSeCryZ4EVro8Mo+dmeSq/mSCd6ysLzhgugIiWU+AMfEnCI5dO0qb638Mcf2qlgr5bnLCo2CVO5uDWaAWkjFpDI71C/aWwQ+Vn9QOPyDxW7rkpOV98Prh+chOsWCC6Yh1FRGuhMjptNWPa1XeGNY3xShNAdPpDfomyDEjraM9Jzeo9AoKWteycVfUOxPEA/xzgAKkzA/AE6/kbLKRYuo6vPMAFAPSMbtlD/mPtBvyFmAs4zaDwoUihpElY4fOkI7jQxzN78BlaZ0qjK2qPjASCiJx64S5t4kwgUVPaiMSY4uzFfjQ1boEtmn4I73MCYZVsqOKOp0bEYEMVWIoLB/ipuSIdts7DyryJayNVWfsBV0BFAK+f0vPfkkSeFP2iHgXivHPExxk5GnVZen7gneYmCKfpcWRwMpERWbM+PFFEWSZrNSHf0Ts5hRaQuUVRaO7n3SCgHfUT7pgZ2dH5FrfBwkWXxuTfpRJWfG2bgkHvKJZ46bOL3PutKMuID/sO0v33SnEi5wK8j5VfiJ9XqHWiAEVHVC/nwFUdsSoKk2hhrMW9AMtoGKmB3EXps+FYHNq0lJge7ttDFDIgWZEs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under rare circumstances, the nitro_enclaves device may turn down an
ENCLAVE_STOP or SLOT_FREE command. In preparation to handle that case,
split ne_enclave_release() into ne_enclave_free_slot() and
ne_enclave_free().

ne_enclave_free_slot() asks the device to stop the enclave and to free
its slot. ne_enclave_free() drops the references on the memory region
pages, puts the enclave's threads back into the NE CPU pool and frees
the enclave. It only runs once the device has confirmed that it no
longer owns what the enclave was given, which is the default behavior
today.

With the two apart, all donated Enclave resources like memory and CPUs
can stay tracked as in-use when the device turns a command down, for as
long as the device may still use them.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 111 ++++++++++++++--------
 1 file changed, 74 insertions(+), 37 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index bb16a35f82fc0..1dd77134e3ccc 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -1386,7 +1386,8 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
  *						from the enclave data structure.
  * @ne_enclave :	Private data associated with the current enclave.
  *
- * Context: Process context. This function is called with the ne_enclave mutex held.
+ * Context: Process context. This function is called on an enclave that is on
+ *	    no list and has no file left.
  */
 static void ne_enclave_remove_all_mem_region_entries(struct ne_enclave *ne_enclave)
 {
@@ -1413,7 +1414,8 @@ static void ne_enclave_remove_all_mem_region_entries(struct ne_enclave *ne_encla
  *					     the enclave data structure.
  * @ne_enclave :	Private data associated with the current enclave.
  *
- * Context: Process context. This function is called with the ne_enclave mutex held.
+ * Context: Process context. This function is called on an enclave that is on
+ *	    no list and has no file left.
  */
 static void ne_enclave_remove_all_vcpu_id_entries(struct ne_enclave *ne_enclave)
 {
@@ -1464,41 +1466,24 @@ static void ne_pci_dev_remove_enclave_entry(struct ne_enclave *ne_enclave,
 }
 
 /**
- * ne_enclave_release() - Release function provided by the enclave file.
- * @inode:	Inode associated with this file release function.
- * @file:	File associated with this release function.
+ * ne_enclave_free_slot() - Stop an enclave and free its slot in the device.
+ * @ne_pci_dev :	Private data associated with the PCI device.
+ * @ne_enclave :	Private data associated with the current enclave.
  *
- * Context: Process context.
+ * Context: Process context. This function is called with the ne_pci_dev enclave
+ *	    mutex and the ne_enclave mutex held.
  * Return:
- * * 0 on success.
+ * * 0 once the device has freed the slot.
  * * Negative return value on failure.
  */
-static int ne_enclave_release(struct inode *inode, struct file *file)
+static int ne_enclave_free_slot(struct ne_pci_dev *ne_pci_dev,
+				struct ne_enclave *ne_enclave)
 {
 	struct ne_pci_dev_cmd_reply cmd_reply = {};
 	struct enclave_stop_req enclave_stop_request = {};
-	struct ne_enclave *ne_enclave = file->private_data;
-	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
-	struct pci_dev *pdev = ne_pci_dev->pdev;
-	int rc = -EINVAL;
 	struct slot_free_req slot_free_req = {};
-
-	if (!ne_enclave)
-		return 0;
-
-	/*
-	 * Early exit in case there is an error in the enclave creation logic
-	 * and fput() is called on the cleanup path.
-	 */
-	if (!ne_enclave->slot_uid)
-		return 0;
-
-	/*
-	 * Acquire the enclave list mutex before the enclave mutex
-	 * in order to avoid deadlocks with @ref ne_event_work_handler.
-	 */
-	mutex_lock(&ne_pci_dev->enclaves_list_mutex);
-	mutex_lock(&ne_enclave->enclave_info_mutex);
+	struct pci_dev *pdev = ne_pci_dev->pdev;
+	int rc;
 
 	if (ne_enclave->state != NE_STATE_INIT && ne_enclave->state != NE_STATE_STOPPED) {
 		enclave_stop_request.slot_uid = ne_enclave->slot_uid;
@@ -1510,7 +1495,7 @@ static int ne_enclave_release(struct inode *inode, struct file *file)
 			dev_err_ratelimited(ne_misc_dev.this_device,
 					    "Error in enclave stop [rc=%d]\n", rc);
 
-			goto unlock_mutex;
+			return rc;
 		}
 
 		memset(&cmd_reply, 0, sizeof(cmd_reply));
@@ -1525,22 +1510,74 @@ static int ne_enclave_release(struct inode *inode, struct file *file)
 		dev_err_ratelimited(ne_misc_dev.this_device,
 				    "Error in slot free [rc=%d]\n", rc);
 
-		goto unlock_mutex;
+		return rc;
 	}
 
-	ne_pci_dev_remove_enclave_entry(ne_enclave, ne_pci_dev);
+	return 0;
+}
+
+/**
+ * ne_enclave_free() - Give back what an enclave was given and free it.
+ * @ne_enclave :	Private data associated with the current enclave.
+ *
+ * Context: Process context. This function is called once the device has freed
+ *	    the slot of the enclave, on an enclave that is on no list and has no
+ *	    file left.
+ */
+static void ne_enclave_free(struct ne_enclave *ne_enclave)
+{
 	ne_enclave_remove_all_mem_region_entries(ne_enclave);
 	ne_enclave_remove_all_vcpu_id_entries(ne_enclave);
 
-	mutex_unlock(&ne_enclave->enclave_info_mutex);
-	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
-
 	kfree(ne_enclave);
+}
 
-	return 0;
+/**
+ * ne_enclave_release() - Release function provided by the enclave file.
+ * @inode:	Inode associated with this file release function.
+ * @file:	File associated with this release function.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+static int ne_enclave_release(struct inode *inode, struct file *file)
+{
+	struct ne_enclave *ne_enclave = file->private_data;
+	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
+	int rc;
+
+	if (!ne_enclave)
+		return 0;
+
+	/*
+	 * Early exit in case there is an error in the enclave creation logic
+	 * and fput() is called on the cleanup path.
+	 */
+	if (!ne_enclave->slot_uid)
+		return 0;
+
+	/*
+	 * Acquire the enclave list mutex before the enclave mutex
+	 * in order to avoid deadlocks with @ref ne_event_work_handler.
+	 */
+	mutex_lock(&ne_pci_dev->enclaves_list_mutex);
+	mutex_lock(&ne_enclave->enclave_info_mutex);
+
+	/*
+	 * A slot the device did not free may still run on the memory and the
+	 * CPUs of the enclave, so the enclave keeps them.
+	 */
+	rc = ne_enclave_free_slot(ne_pci_dev, ne_enclave);
+	if (!rc)
+		ne_pci_dev_remove_enclave_entry(ne_enclave, ne_pci_dev);
 
-unlock_mutex:
 	mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+	if (!rc)
+		ne_enclave_free(ne_enclave);
+
 	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
 
 	return rc;
-- 
2.47.1


