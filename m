Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B0FB606A327
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=oeuMP2jH
Received: by kanga.kvack.org (Postfix)
	id F2AFD6B05C2; Sat, 12 Dec 2026 06:18:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F03096B05C3; Sat, 12 Dec 2026 06:18:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E19956B05C4; Sat, 12 Dec 2026 06:18:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B942E6B05C2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:18:44 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4A7E2C0C36
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:18:44 +0000 (UTC)
X-FDA: 85535083368.25.8714D95
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1BF5F20011
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:18:41 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=oeuMP2jH;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf03.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074322;
	b=nlm8+AyIqY1az7SE0kAM+ypyKQaPo7pCRIcfcnK+SHDzal2qcZc2f9zF2c+zHiOpLXt+Dm
	3jHj2/Yb2C7PNZMA0gOj/OgPsOloSWl61PAXQ1/XXPHzK32s3MGU4MeAes76NVsraggWs7
	2uiYU8zGCQRI4ybt3bmDNlJLcdmYfeA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074322;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f8LKGp0/PtbfQu/FEZIT51i3X9yajE11pbiSu39Q4ps=;
	b=EVtPDQijMV+V0CBlJx8/h3go3i4mrCr+y0n4TpBn9oFisHVS0fjjKdfIYJFlfJqrHbCVG3
	e5uJ+5O6ld/6zfMJexcBpxzOUiBxIBMHQvzu/abcxn8ohZJtAHJWmKu02FSUB98TthlToG
	3kNtgwZD3ubZmBb6U4AKhYKAkTcyM6c=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=oeuMP2jH;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf03.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074322; x=1828610322;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=f8LKGp0/PtbfQu/FEZIT51i3X9yajE11pbiSu39Q4ps=;
  b=oeuMP2jHOGhvRzKu8gOrT8iI3eMfm9tjAAZGIfU0UkBSuw/DaldCrTgX
   41l6uwn6+NYhd5ICHGBCREfJNlNRqTUb2vIOR6cGOSq1np22xvknIQ9nJ
   Vd7EoHBV6kUyqlAkJP9Ze7qiQbrevt/+84IKDwG3jBR8H9hKum3dgU8EK
   7kHr3RTmxzaw9DJ7ckAxcFrK11LDYIp18anLAkW1Is1GzsJ16vRMPAC6F
   2rlv05l2jBvxfIDsAktEqe8av1ehPSAyjD3BGw/sGfLiNTGnDA9Ms3DDq
   tvzqUIYSENd8VSNebiRV7/FKQfev21ryB6avrGS45vt3n1RC+rFWEw8dC
   w==;
X-CSE-ConnectionGUID: F86G7XmyTZCqLCOAcVGccg==
X-CSE-MsgGUID: 4d7gIS+uTjGrQP3g+f/GAg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36774899"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:18:40 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:19372]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id c015b6a7-5bcb-49f0-aedf-109f5426642d; Sat, 12 Dec 2026 11:18:40 +0000 (UTC)
X-Farcaster-Flow-ID: c015b6a7-5bcb-49f0-aedf-109f5426642d
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:18:40 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:18:36 +0000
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
Subject: [PATCH v3 07/23] nitro_enclaves: Stop sending commands to a broken device
Date: Sat, 12 Dec 2026 11:13:57 +0000
Message-ID: <101cacf874915c6eeaa87b10bbfc8e8d17a285f4.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: 541dxp4d3ntooppzibcj9qawk7zpnnam
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1BF5F20011
X-HE-Tag: 1797074321-720785
X-HE-Meta: U2FsdGVkX19DHLSIpmqacOeSkHFMB54c0RfsRjaOExlioK59Xze5rXXtAKEr17FLcebt6bGcBn4ZFdqaEcpje9ymlSEuiq6V7btmE+q7+aDnjF/S5fs6z7Y4HZP7C29lV2rRQS3wTolGy80Vn2XZ/dJ4JDgMh6gkkuBtn9BhWHZpXShdIR51DZf5usNY1ZdGWcyr6N56/VSqkDZHRk+ncRy0MJrpLdyS9RYxjILC1oBhUCJKjT6rx68WO3+K57GQbMefaL3MQ/2iKSekJF5t9/rMNg80N0kaSvguZOWqaftADweKBDHhmKXla3dxxCp/mVfMc4KRN82pA8MX0Tg8pWFSNE8oTB56ABLV80FfzfVFnw1qh5I9c+XePnMrjq9wzZ0LtpnKZRpxQJZ9QG/IZDnyt22Ps1Aujcz/XGaKGZpGp8QOMDK3bn1fvoaAApncesRFasKj209XMeaV3M2U+dPhRLlF+jA1pOyKR5tGt2/9vLYQcfVES+fkF8pL9iF47/U2SAWkYjdWagC6xZvjJ8EH216IAzP9jr0hEZm7MO6jfw9lnuQcuVZcKDXfUklqXiJptkhScMfA1VZjo1xrtGIdH/HgOMzowkYCAXPR35cJFITVx2OWBybGe8bfsYGTJ9flzJhROFUiI8ityPztcGgYzeXp3EpR57CLc3HOLKBnjG/VAxH70kJvVbbTGFW34lCI2XOySFQUxt48vQy2FrCVR6jw49dt8/k64ab7YbMU1XDHEHxc4EDCWf8yJU3/5rYqs4AyfR0cJ1JZb/34mvsZ53uAONRyuzQVNZC0/M9JuEPu2hovGxjMBhkE7Fbj4LuWZyr04oVLorvZlpKxvOAKNlPDamnr5fFroSWi51SU/tGYZv2NrkhxyTt7naFQzvJFT4zP1Z8brsTzMTtj3b+dvb+TWeaKYUYJ16d3MZY9f3dCBpP/DLgX1snZmbDTq7gmOHwI77HXElAKaX4
 1SSK3Z9s
 NDyXCBwiMXsare4NOI8aLFDv8477O8K7LwUG806qai+5M3t1o6s/TDo7te7fljlszeF3sAgywnrLGa9MEVFJR2q0tSXDbRtnycHhXSyLciOPKL7MsFKt+QXNz3mqNVBYAmuBSK+G2EbTzv/Whyob2O+UjBf4MP72teJuUbS3p3R262w9CiBvAiHt1KPn9GXKTOMDsdc0Zw8AAS5GNEs989X0dMKZ6th9acBWOMvcp9SDYaWrr7mK2Jnl1C7xbqP+53qvX6ToOSg5duAqBo6ohItNJaft6PdaTmbREZYq71B4Qz7DKAxymiP45YBBDKEFifyehqxNSZEbjBZeDKcziMhhSAb5XfagrGcM5/GbUWkwqxCF6Dpyk8Zdm8F9IS4DOEk6HoGWagZys3bPxaWTabFe6VKF/eJFseudu/MbYE5VUNqG6g4xTG7Rf1Dh9afgOQJRc0WS3zmjn83wE3Po1sP6AQI3MKdTyXHTkWDgeZCK47QvNXRWmmxh7DGF1QzTb6Yz+3yQ1/fQPDL5yEqK6Au5TPh2oHDidj5y+Bt66B8cpZciT6bz4b2skOZqt9CWTC2iBB4apEzwztnHtuNF+R8+KbKNX4DzqYTI5tesZwHPu3bU6FSW7B/GSGeQLWL0st96uzZ87uHjCthmw/P2x8EazAFUmI5zGW2wA19tBJLIYRbEiyBVC3YqKaa+DP7aRC658Z/ASeWIlhBGYbI2SWHTliMU9uyAgbfRNqKdKvWieslfaK2IiWdHbDBrn+nlIx+vzyNgv9bhG6YiauqNu3z5keLOmM2tJ1jVQKrsSogtw++anx6J8gmPqGzEPAiwKAWpPq/DhpfICEHPXivcp87zH6CsZAbTlcwMjWzkA/uFZigo=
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
are used as part of the slot shutdown sequence and have to block. Those
wait idle, so a long free is no hung task.

If a STOP/FREE command failed to respond in time (10 minutes), the
device is clearly broken. Switch to a mode then where it no longer
accepts any new commands.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v2 -> v3:

  - Wait idle for the command mutex in the commands that free a slot (Sashiko)

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 20 ++-----
 drivers/virt/nitro_enclaves/ne_pci_dev.c  | 63 ++++++++++++++++++-----
 drivers/virt/nitro_enclaves/ne_pci_dev.h  |  4 ++
 3 files changed, 59 insertions(+), 28 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 04eeea57d3d42..3aaa90eb7c035 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -1507,29 +1507,17 @@ static int ne_enclave_free_slot(struct ne_pci_dev *ne_pci_dev,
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
index 199c3c7f8c42e..af70c9140dfe6 100644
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
+		ne_mutex_lock_idle(&ne_pci_dev->pci_dev_mutex);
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
index 4a81b324d3a00..c38f0bf370bca 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -280,6 +280,9 @@ struct ne_pci_dev_cmd_reply {
  * struct ne_pci_dev - Nitro Enclaves (NE) PCI device.
  * @cmd_reply_avail:		Variable set if a reply has been sent by the
  *				PCI device.
+ * @failed:			A command got no reply in time, or the device did
+ *				not stop or free a slot. No command is sent to
+ *				the device after that.
  * @cmd_reply_wait_q:		Wait queue for handling command reply from the
  *				PCI device.
  * @enclaves_list:		List of the enclaves managed by the PCI device.
@@ -295,6 +298,7 @@ struct ne_pci_dev_cmd_reply {
  */
 struct ne_pci_dev {
 	atomic_t		cmd_reply_avail;
+	bool			failed;
 	wait_queue_head_t	cmd_reply_wait_q;
 	struct list_head	enclaves_list;
 	struct mutex		enclaves_list_mutex;
-- 
2.47.1


