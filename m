Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9AC9606A680
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=MIkHtVLq
Received: by kanga.kvack.org (Postfix)
	id 0B2E56B05BB; Sun, 29 Nov 2026 13:26:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08B816B05BC; Sun, 29 Nov 2026 13:26:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBBAB6B05BD; Sun, 29 Nov 2026 13:26:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B38146B05BB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:26:10 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EEE594088F
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:26:09 +0000 (UTC)
X-FDA: 85488986058.09.9E4C4A3
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	by imf12.hostedemail.com (Postfix) with ESMTP id B16C940009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:26:07 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=MIkHtVLq;
	spf=pass (imf12.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976768;
	b=ZXF2kmKyw6VVYz29stTP/GSKO7pGQPoJxwJhc2I9obdlbqlu+nJONEFz3aXQ5eG+3U/5t7
	viyhy+Vr9HiqXCOiDo8+NIcorEFH5TEJ8pvy2MuO204AZSAUONRyfc+sHwUDiHHZfIPJhJ
	hlGsKR1qMQD0Ch2XrQhwlJIbXNTSTos=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976768;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xa/Bq6jq9zqEwFicGzHc9DwYx55a+r2GfXTdMQg1ZvY=;
	b=2EjLyZAvAt9f3zuLMLD/aAdOynyFqOP0rt6J3NmrCLrK/ZeGvSZc36hrSS1rkYJDgzhzKV
	w+KG76RXwtwXvhWPfO1SdgmXGq9JRvbBWa0qSFgJz2hgszZ2cyC4/Qlw49fWfX0XcY26U9
	KU9C7RgmAY4SgEefwglDEssBLYG9w7E=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=MIkHtVLq;
	spf=pass (imf12.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976767; x=1827512767;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xa/Bq6jq9zqEwFicGzHc9DwYx55a+r2GfXTdMQg1ZvY=;
  b=MIkHtVLqEXC06xx+z8iOSqiAYoG7/59hTV+6J8GoYmTlWr9aL5mfQisg
   Mg1diKg4rTRAOHmgL6BpfXBu5Y4BioLF6GBePLPoBxlHdH2m/zXAVb+fy
   mpPB8W74m/76Cozv7Gh1WnlfJbNcyKvYMjDCnrxtJTiEd2m20rSoVfYe6
   vBEpFpdb1EB0+HRZwA8/sHKzs/+Ooi4PG41ha0BWR+pxfK7fl2FPGEzGp
   yBi/GRN6QiPh5TXV8tC1ST6xeICRrMhxaD0y0slsOeaWW+9QUlGaLw0m4
   EJjXPLGx2Q4aoH+dvqpW/CoXg2bZxn8l7PgjouT560RkdafpOQa95TT8W
   A==;
X-CSE-ConnectionGUID: QoS62T5fSBCyWK/5l8PDYQ==
X-CSE-MsgGUID: 3SUyUlCeSeSmzkdHZwoDmA==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35371081"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:26:04 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:2346]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id 2c7b6034-d97a-45aa-ae9e-b889b1eb32a7; Sun, 29 Nov 2026 18:26:04 +0000 (UTC)
X-Farcaster-Flow-ID: 2c7b6034-d97a-45aa-ae9e-b889b1eb32a7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:26:03 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:26:00 +0000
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
Subject: [PATCH v2 07/23] nitro_enclaves: Stop sending commands to a broken device
Date: Sun, 29 Nov 2026 18:21:36 +0000
Message-ID: <6a29782085adb4a42be80d861f746d5fa1d14933.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Queue-Id: B16C940009
X-Stat-Signature: sjaous86ycxm85xnnr6o9cyek8whege5
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795976767-277785
X-HE-Meta: U2FsdGVkX1/I13FS5sgbsZHygT/mT2TX521epgr79H6qVhcGr0WUiZ6Svn6ON6vbShtL2yj7c8uBOYbNJGER8co5USKsEXDOFB+CzMPXeJaPC7rBp+qymvb6aQO9mzzjLyYQRJBZSlkCasw5R6/yI27Qkujc6cVp8Qqn7CkYcmYiuoFHe5jxGzjcj4fI1vRf5mGV4HAhLzdSSUAnP3VFYUdXS4Xb0k8nLO0gYelfM6tAyqRC9606ipRvVRdnUWgc8OLoOHkmp2x6s70Pgy62yDtivjbYXbClxW1BGl2VdWySNgYf4DRT1d7dBaMsHF8NOevuIt95U3blh4rqzeIkcfBa7B72A91liEyBe7H9VpdxfqfDh4Vw9vgYFESMZVCYXqpj95PZtGhlE1V+IbId0ZzJJACUUNGwSn6WDkt0IsEVyhedJMgQO2eAIDisRSqbm8qinsdFbggV0KE7m4iJhkPpcc9rOoEAFhZdnbMXoAtZOpuEXy6O935vqSO5UKHM43CwwxAdNuJSYkOAzkLCUGeoe+KJ7XCywKMO55H3fn2QTW2IA2J8/88kiAz+qe/Dp1+Xxjt2dyBJbUyLwd5v8BCLNyLcv4gbeFm/Mn1dfAX+TKKnG7kL13rco3jk5zY675LFGyJvuJ3nhr8uyH70Wx0L9kfcyIkNEmiIA4kJShHMA3kPphj7ChwtKlXSbE9/Gsvj6pXiTFDAFgFfeXwJiRJO96a66f5jl5yuDnsqNM01apvbHQs3/ryYECpu5EQmHNbe5kBB2b/qGyv56vNuL3Z6g6/8rhPLLYIG+3+jSfl6jhxgnvr6BHNXSP/VI+fWMbjyfNrAEie59REsi9inwK6k76GhtRky0Q6drsdP8MlJDsp0L0KNDLBgFxzvr2/JgrWYiLJMk2awaydA9Iz7o/OV7K06A/KB91H6+6Wqc1+LOmIumFPyDfPxRRjc1gvKhyx2Hm6EgWSgG1QwwJF
 BPBhzWKJ
 dnvDM8hpKTJNAlKfTZhg1+5HTZSBILA5B1Q3zzzqVwzG8ps8DnnSMz28j2ScnC7P+N+BAO79D2vkJQma4Xbj9Jxr697y8lb7JWIx3PgxHZgEYiM57ms5yipzvRxGvwODNWP0DjdkYjPNqt6LzNGQedzaiNcvNoEAENdD12Dq1qU0kbAWuJ2n9rkkOwVex+5/SFqWyYU+kkj8XWd8ogkoXv683kHRefpZu+YrVDojcuz2ZRuc8A0vS5l22BsdJlnrqTVM5gvkXp/CVS7LZkh45wg88Y8kLnQfSFc0IknFztVz8Hl61ZPdr89qA/BBN46Fh9gI1o+t1Ko49B5QJ6J9MuLlkfSWjCB4/M+ZbJQIhpoaEWgnKGX3i06ilW5HvzbP7/E0cO60NJTfCIhFzbA+JSMHY47qG5Nnb9c9TUcOBUSebZji3Qy1ygpNwY8NJphQ6HIZtDCuEGFvQssxP8KUVR+6DucFNgkLAyVAS7ABlVFnqPuHcC8bQS3tuLIOG0R27P5X3HysRa0N1w0334V2j5GFcO52lzZ0XcShiviXlAixlXLT/HTcSoL6V603NY+bqqVdhPGbw7xkYKK0Mufiwp3Vnyg+B1PGOWJaUhDxQvNG1ZIKVoHZWQL0dSEWI3/kc5Ll73fE6BVRp8oKEjA0kp7X36zf3vmkd8TBvo9kI/eyKMqTx/RzK5VOqrQ6x1MA97w0kT/cNrxkW9msFYeDlZr2Eo+rsmSkY6CliuhkmyRf0J+RoDIdfZkPqHRNiC2X5Ghdfcln+u19FZzYXv7Lb+hXV+0zBo/8pEFFaoogceqSRXPBTumhXPRoL9PsXN7v4SUiBTqryJOG8Yce/nez3XM5yFx59lZ1Nn7QFxHm0VkEfcuiUAySrw9QXB3iRAtYOIMCIKQzkX3DrO4IVAtyrbqhJw843iWc2nZELY2B5aaydgP0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Nitro Enclaves device always answers quickly to its commands. Consider
it broken if it does not reply to a command within 120s. Except for
STOP/FREE commands which legitimately may take longer because the
hypervisor performs cleanup work that may take some time. For those,
use a 10 minute timeout.

Rework the request handler logic to enforce these limits. But still keep
processes killable during that time. Except for stop commands, which
are used as part of the slot shutdown sequence and have to block.

If a STOP/FREE command failed to respond in time (10 minutes), the
device is clearly broken. Switch to a mode then where it no longer
accepts any new commands.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 20 ++-----
 drivers/virt/nitro_enclaves/ne_pci_dev.c  | 63 ++++++++++++++++++-----
 drivers/virt/nitro_enclaves/ne_pci_dev.h  |  4 ++
 3 files changed, 59 insertions(+), 28 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index b94c300b92e06..45ed6c3d89fdb 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -1500,29 +1500,17 @@ static int ne_enclave_free_slot(struct ne_pci_dev *ne_pci_dev,
 		rc = ne_do_request(pdev, ENCLAVE_STOP,
 				   &enclave_stop_request, sizeof(enclave_stop_request),
 				   &cmd_reply, sizeof(cmd_reply));
-		if (rc < 0) {
-			dev_err_ratelimited(ne_misc_dev.this_device,
-					    "Error in enclave stop [rc=%d]\n", rc);
-
+		if (rc < 0)
 			return rc;
-		}
 
 		memset(&cmd_reply, 0, sizeof(cmd_reply));
 	}
 
 	slot_free_req.slot_uid = ne_enclave->slot_uid;
 
-	rc = ne_do_request(pdev, SLOT_FREE,
-			   &slot_free_req, sizeof(slot_free_req),
-			   &cmd_reply, sizeof(cmd_reply));
-	if (rc < 0) {
-		dev_err_ratelimited(ne_misc_dev.this_device,
-				    "Error in slot free [rc=%d]\n", rc);
-
-		return rc;
-	}
-
-	return 0;
+	return ne_do_request(pdev, SLOT_FREE,
+			     &slot_free_req, sizeof(slot_free_req),
+			     &cmd_reply, sizeof(cmd_reply));
 }
 
 /**
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index 199c3c7f8c42e..70fda4d29891f 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -46,9 +46,10 @@
 #define NE_CMD_RETRY_TOTAL_MSECS	(40000) /* 40 sec */
 
 /**
- * NE_FREE_TIMEOUT_MSECS - How long after a first -EAGAIN ENCLAVE_STOP and
- *			   SLOT_FREE may still go out. Scrubbing a large enclave
- *			   can take minutes.
+ * NE_FREE_TIMEOUT_MSECS - How long the driver waits for the reply to
+ *			   ENCLAVE_STOP or SLOT_FREE, and how long after a first
+ *			   -EAGAIN it sends either again. Scrubbing a large
+ *			   enclave can take minutes.
  */
 #define NE_FREE_TIMEOUT_MSECS		(600000) /* 10 min */
 
@@ -98,13 +99,14 @@ static void ne_retrieve_reply(struct pci_dev *pdev, struct ne_pci_dev_cmd_reply
 /**
  * ne_wait_for_reply() - Wait for a reply of a PCI device command.
  * @pdev:	PCI device for which a reply is waited.
+ * @timeout_msecs:	How long to wait for the reply.
  *
  * Context: Process context. This function is called with the ne_pci_dev mutex held.
  * Return:
  * * 0 on success.
  * * Negative return value on failure.
  */
-static int ne_wait_for_reply(struct pci_dev *pdev)
+static int ne_wait_for_reply(struct pci_dev *pdev, unsigned int timeout_msecs)
 {
 	struct ne_pci_dev *ne_pci_dev = pci_get_drvdata(pdev);
 	int rc = -EINVAL;
@@ -112,10 +114,13 @@ static int ne_wait_for_reply(struct pci_dev *pdev)
 	/*
 	 * TODO: Update to _interruptible and handle interrupted wait event
 	 * e.g. -ERESTARTSYS, incoming signals + update timeout, if needed.
+	 *
+	 * A slot that is being scrubbed holds the reply for minutes, which is
+	 * no hung task, so wait idle.
 	 */
-	rc = wait_event_timeout(ne_pci_dev->cmd_reply_wait_q,
-				atomic_read(&ne_pci_dev->cmd_reply_avail) != 0,
-				msecs_to_jiffies(NE_DEFAULT_TIMEOUT_MSECS));
+	rc = wait_event_idle_timeout(ne_pci_dev->cmd_reply_wait_q,
+				     atomic_read(&ne_pci_dev->cmd_reply_avail) != 0,
+				     msecs_to_jiffies(timeout_msecs));
 	if (!rc)
 		return -ETIMEDOUT;
 
@@ -179,9 +184,23 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_type,
 retry:
 	/*
 	 * Use this mutex so that the PCI device handles one command request at
-	 * a time.
+	 * a time. A slot being freed can hold it for minutes, so let a task
+	 * that waits for it be killed, unless the task frees a slot itself:
+	 * release has to do that for a process that is being killed too.
 	 */
-	mutex_lock(&ne_pci_dev->pci_dev_mutex);
+	if (ne_cmd_frees_slot(cmd_type)) {
+		mutex_lock(&ne_pci_dev->pci_dev_mutex);
+	} else {
+		rc = mutex_lock_killable(&ne_pci_dev->pci_dev_mutex);
+		if (rc)
+			return rc;
+	}
+
+	if (ne_pci_dev->failed) {
+		rc = -ENODEV;
+
+		goto unlock_mutex;
+	}
 
 	if (deadline && time_after_eq(jiffies, deadline)) {
 		dev_err_ratelimited(&pdev->dev,
@@ -197,10 +216,18 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_type,
 
 	ne_submit_request(pdev, cmd_type, cmd_request, cmd_request_size);
 
-	rc = ne_wait_for_reply(pdev);
+	rc = ne_wait_for_reply(pdev, ne_cmd_frees_slot(cmd_type) ?
+				     NE_FREE_TIMEOUT_MSECS :
+				     NE_DEFAULT_TIMEOUT_MSECS);
 	if (rc < 0) {
-		dev_err_ratelimited(&pdev->dev, "Error in wait for reply for cmd type=%u [rc=%d]\n",
-				    cmd_type, rc);
+		/*
+		 * A reply does not name the command it answers, so a reply that
+		 * comes after this would be read as the answer to the next one.
+		 */
+		ne_pci_dev->failed = true;
+
+		dev_err(&pdev->dev, "No reply for cmd type=%u, not sending more cmds\n",
+			cmd_type);
 
 		goto unlock_mutex;
 	}
@@ -242,6 +269,18 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_type,
 	rc = 0;
 
 unlock_mutex:
+	/*
+	 * A device that does not stop or free a slot leaves the driver unable
+	 * to tell what the slot still uses, so treat it like one that did not
+	 * answer.
+	 */
+	if (rc < 0 && !ne_pci_dev->failed && ne_cmd_frees_slot(cmd_type)) {
+		ne_pci_dev->failed = true;
+
+		dev_err(&pdev->dev, "Slot not freed, cmd type=%u [rc=%d], not sending more cmds\n",
+			cmd_type, rc);
+	}
+
 	mutex_unlock(&ne_pci_dev->pci_dev_mutex);
 
 	return rc;
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 6e9f28971a4e0..19e129d14a3a0 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -279,6 +279,9 @@ struct ne_pci_dev_cmd_reply {
  * struct ne_pci_dev - Nitro Enclaves (NE) PCI device.
  * @cmd_reply_avail:		Variable set if a reply has been sent by the
  *				PCI device.
+ * @failed:			A command got no reply in time, or the device did
+ *				not stop or free a slot. No command is sent to
+ *				the device after that.
  * @cmd_reply_wait_q:		Wait queue for handling command reply from the
  *				PCI device.
  * @enclaves_list:		List of the enclaves managed by the PCI device.
@@ -294,6 +297,7 @@ struct ne_pci_dev_cmd_reply {
  */
 struct ne_pci_dev {
 	atomic_t		cmd_reply_avail;
+	bool			failed;
 	wait_queue_head_t	cmd_reply_wait_q;
 	struct list_head	enclaves_list;
 	struct mutex		enclaves_list_mutex;
-- 
2.47.1


