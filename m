Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83A2C606A32C
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cjTZg3Qt
Received: by kanga.kvack.org (Postfix)
	id 3DC766B05B6; Sat, 12 Dec 2026 06:17:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38DC46B05BF; Sat, 12 Dec 2026 06:17:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27C906B05C0; Sat, 12 Dec 2026 06:17:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D3CB06B05B6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:17:01 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BBE68C0C23
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:17:00 +0000 (UTC)
X-FDA: 85535079000.19.CD06CA5
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7EA71180005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:16:58 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=cjTZg3Qt;
	spf=pass (imf16.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 35.155.198.111 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074218;
	b=4jiiEbgPNCUHlLvC957QtdhZikbUBXy4rYF3u1ea5D9LTNyX1Ws9PyXsmyPgqypX2dIHag
	dAHvGTya/OzIjfofSliemqQf6B0hHAfyStCVoBrCKhRqzSfRJqHVW0Oclv5Zk+/Hh7RCTC
	bBD3w+/HEIiKR3oUyWs94pPP+TY+dOM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074218;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XuX/3/giu9LqSwNPdFGYWM4bNT3JHSi+jBgjppe+Rzs=;
	b=cDllTte0yleJAZ0fK8V6D/ftZY0RTUVTokq8RHY3YxgJ1lVof5VUMfEgslrQd92ZkL64b3
	yc3jF/fNTx3s63T9mHbvSynSL6iJSi4PAp+ZJzlgJyc9l/Mulq+oFAe6DZlHG1GphXbFff
	8Ab6z+bzrZXPNSJD02JGZDM9hb7DIyw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=cjTZg3Qt;
	spf=pass (imf16.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 35.155.198.111 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074218; x=1828610218;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XuX/3/giu9LqSwNPdFGYWM4bNT3JHSi+jBgjppe+Rzs=;
  b=cjTZg3QtKdlhkiVYC2dC8KMIo6x+0CPC6hTxIepr2f6YXA8wY/4tkaS4
   UF9TxYNLkxjYLiRAWHrsVQu6WbI1wGITHxKSOjVRxyfDRC+wq3VyfvSX6
   k9MgN3vpNuccRGszufPhmWO5OME2CE+DV/t2kqF/5UAAIGYfV1zK5PpIt
   WaZNUcC/kTkXYS7Ol7GRmm4lgVMxQUIDoXl8Qqy1+sfCblNBYnV2tUpJq
   ojLtVyMKEkAz2xXEBDLpFjYQuA4LrX7adSi42SlCiA3swokw6X+rW4Pia
   8jc9Jpe+GwurBxAYHnHYXUN4D48buAk/xoRwJPgL+Z1U4zoIOK7R7Q26R
   Q==;
X-CSE-ConnectionGUID: QjOWO4yMQmSlIANSmJ53OA==
X-CSE-MsgGUID: dqHgG0egQqqWdceg/SsLyg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36664907"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:16:55 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:31467]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 85756632-d53b-4b95-8c44-14f88a006875; Sat, 12 Dec 2026 11:16:55 +0000 (UTC)
X-Farcaster-Flow-ID: 85756632-d53b-4b95-8c44-14f88a006875
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:16:55 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:16:50 +0000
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
Subject: [PATCH v3 04/23] nitro_enclaves: Split freeing the slot from freeing the enclave
Date: Sat, 12 Dec 2026 11:13:54 +0000
Message-ID: <1eec7eacebd67b9d91250dedfef16b033caa38da.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: bfuiqinca1x6gjyfe4t8cxf8ygtsfeuk
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7EA71180005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797074218-743098
X-HE-Meta: U2FsdGVkX1+WR7V9ZnuYde5J9w33uiqccUlSdVXiS2/aGW22C72xzAI13eoX+OlixnUMKu5PdmMit5EEXbnwonpuJ+MdnCR8Dq0sIyOsvdYmEBCMfhHI9LXQdr2LVzS1XXpJ+gly7IfEANkr7FXvvy0D54DM2vr4EHCz7PSh9zyiuf8RCvAitYmuafAbnIBa2f/V4m+pbb0wtgYK9VlmM/3FDe9k7koTN9qM8Cz2XzsmoUK6naEak2vrWb1hvPDoGdxStCmi1l2rcOYVVQGpHP2CSiE3jdlP4KHB9d1XSu+L45slmypDaM9sd+9WAyM6AbwDsKB89TXN2+uhj41rychn4EjYVHtt63omx8s22E+6k9aZnlgN2NcYX9npbiEOJ6hRG3SK27G/xlkYphC8rwGDx3Ui6+xZbYcWg+Owrym2+YoX9cX3d6fsvxs9cJTQseqR+NIFUIz2t5A8Q4E1g8wn961K8c+pEMfyHBnQvIBB3/d1aipnOWwwi6sqEy6yyDjll8Bs9KNc/1u8cx9RyYvICXf/QA3q20BKEsT61FT5Ak9XMVqkHnWWCRG/uEaeAfBRBSkemVH8+EYk5xev+2KqC/I02OJqb1UtyZR8ovG7e/aImAOrr7jzUFGPKSUEcLWnvrsdarr0uu1Jx4vT4lgR6omXsNftClfoCaxviZj2RicXBAZF7THD/XuqtWN6Bd6nUHvNnE3TxFwzYajE+rWlQuur2CsYf8KHwE82sOr3/xPE1elyK49vvSazF65iUeDtUd+qlhbnrJQScuqdPApzq9jSwdw9aGEAJxb8iWNswdo+QyN8kjqiD1sS/DD2x6Ql2jqes3c+h/+4ol6boVrSLonhZR8uWwONpNnnR+yYfskH33nRzaj6ocnPV9E4UmH8MHdA10ud8CXTjk9eEZyx14HSpbwsgSD/JAd9gRLOrcRLoiRCa1OY7dTfY7Md/3EUrsFDNs+EdK0FXv+
 PmjyRVkZ
 dF3ahIB+9J7HAmrlnBP1ErAOi46XmhTuCu17CPEOduEi0AvGEeHdg62EMJH6MccdlzXN0Wh/u2pG08VLytzU0LpP6l+4TsBlOQjEe67pA/2T6f+I799IipFYZwQPpHVJJPaAs/HRyUEBjIT8VYhk90zqfe/O2sR+DB5HekeCXUKnS4+mOo09d0B0sAq4OBCtkHyphRRYKd9FuLNjFZ8CRNIYIfKfpgnm/e6Gz+orfgb8Dr4uGfAOf/FHxckEcLXiQQmmoLSpAOYhfGIvFtNfR7fgraAVJ3DxEybQ3uoi/8sA2/bNXwy/vtV3fWaX1KUXj+/t4edzhgUhlGUj8ukyKZ3oR7Zp8qVLEes/cZiKdNpgn62zlBrZHwkM1uav2CsPkdwsoknThjAz72AZNoyg3O9A2Dki7qW1+z4V32Cs4isMvIH+efOtbeAOzkGAE9qEbQt9O4sLiELE6cVT9c/LccNo9REG+FJwbvhZjCZOLpX2eizW8TGWewjZpoxFD6dHAVx2gDCGqsjjw4IcBecDU7JtxVg7vfvQmu6TIHtXWg2W/KLfGuhO+QIp1kNZVgjeHEuEa9SupzIwXQ5NyJijOQv6bhifucYugEf4vfAn0gLzNLp0Y43As9g4gjUX2OPoJ4tXnPSVBsc9HPtrbEv3jKvsQ7btrs0CUfiIs0Khl6RGOtDiLVmKY4v+isuHGfg7NACJEIrKdvYIJEKsglPlMhXr9xSoKZC1KShV6saKMQhH2EXaBUVCrzCmph5rgoiMucwA8OB44ooa/xMs/MkrE/6+ho1nwkA+9Sw/To5qb0Cv0UvcGtbJVFQJ0O3BlwI3hbmdBG8t8eDcqSLVb/XKtIxJYDdEYwZkNdG0tPq4w/bOJ41o=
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


