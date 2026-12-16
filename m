Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCFB4606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=FI7KYlyF
Received: by kanga.kvack.org (Postfix)
	id EE0AB6B05BC; Wed, 16 Dec 2026 05:18:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB8FF6B05BF; Wed, 16 Dec 2026 05:18:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCE896B05C1; Wed, 16 Dec 2026 05:18:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 67D9A6B05BF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:18:49 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 031C1160E38
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:18:48 +0000 (UTC)
X-FDA: 85549447578.28.81FDCFE
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9929110000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:18:46 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=FI7KYlyF;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf05.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416327;
	b=gMHzisrqT4DlSCHp2AyYlZ4RUOjBMRhn0zYokTAg99pcTl/GXOCt43oSvlJDLZ2SQ+mxlx
	yhu2zlDnWHbliGSuUFF7A9uB26HGmwfNBJEnrDrrAjscqmcKt2v0g1H8Z3iS+IqiZNJfq+
	Lh18ba6n7fOaEqrLtUrbioExtyfXySI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h7RlhFMVmVIIOys5x1m/1TQ4Ez6n+z7JAnST9q3qjok=;
	b=1f3p7VHfIrBPL1v+xkeWW4RxdQSNnDkUi0GSZ/a8ngt1XsVClHTKsKeIYpEKETbJSjfqa+
	oGjQybejaldbFad1maD/AhBbRPKftFuCDPrEHzMgIroQzND+MbsZfvJjTylDe/NJFxfFvl
	76LT00+PGCkM0aoz62ugQ179kX5MDqY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=FI7KYlyF;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf05.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416326; x=1828952326;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=h7RlhFMVmVIIOys5x1m/1TQ4Ez6n+z7JAnST9q3qjok=;
  b=FI7KYlyFrYU6VOSctFd1rrqnBbVxaqeTmgjuKMvabV/Sag6ziNiB716m
   RVY8ZeQhGC5AGXw5hjeT0Wn7r0iZHiI6SQpaOIVDhRO6legfUhXvy1vGw
   fhFmD35c44jTbY5W6OrmUk7k/ZkMbWrHK9SdjT/6FjjbvuV7pHNAvY556
   rwRTHDn4rbsKnbEIP+s9nuaF1nWx1LISA562YXnt7XO8VkuXCspYzh849
   jdPN+hyLeEMVU0nzJSFAt7ANMUOXaSq2rMYdHzewtJPCosMy5EOx1P58u
   PJEisccAFs53tmr0LiCS6kwSKhJdyGoBJqSWnexsQSIiej49W7Ofz5Mro
   Q==;
X-CSE-ConnectionGUID: Mg0KNmBjRsSo2tLNbc2neg==
X-CSE-MsgGUID: EX7JXsIsTxGfvW6vFYR9dw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37094720"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:18:45 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:4895]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id 15c8b391-293f-4d73-9612-6d9eae58d850; Wed, 16 Dec 2026 10:18:45 +0000 (UTC)
X-Farcaster-Flow-ID: 15c8b391-293f-4d73-9612-6d9eae58d850
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:18:44 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:18:40 +0000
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
Subject: [PATCH v2 39/40] nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG
Date: Wed, 16 Dec 2026 09:55:15 +0000
Message-ID: <3af757f1a9cbf82eabd265201456f1205b771314.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Queue-Id: 9929110000C
X-Stat-Signature: iwcwsm7gxsjf3n73bmjy5bnyy8pwrj61
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797416326-648738
X-HE-Meta: U2FsdGVkX1+aVcf8+FqQLFrLLXBEnDMEH2+IWsYkb6EZZxeHwYVRoQdWvymc3lBOENw/CQ5TYfzl3UuQ8pjS8UNXJrLHsyizkbVxh89X5w7i4/KBD+hppTt0i9JbnFCVeKWvHlgJOZ3Xu0qRNOwYyZNeAcPqHH3pkDgZdFaCVKC1dtz/ml2tjoY/si0lHabR8nEa4QmkbdZPizIXp0KJkpQA92X/OjggBnX2rUN+8RohAcbQY8+2PzI81K+dYZm49MqokduHznd8aObHHWOttBeUzwgPuZC87A6+TXRwFs1Yl73PeGRAILONMeUFsh5/yFrkLAK0D/3SXPQnneAqbK+DYQRflai58DJWp1OJU8V7Cf788YJaXZ7RT4miNkdwwAsSXv0a3EwqEACJz8f3TPfOZ3PxUauInvVuoV7vJ6ud41+Bz3xBT0kzI/IcG9XQRzetEAkXx5sYk15gr2TLBbPB5RAdPSilMg2Sq5EAHgYd3z87hGGskxSzxil+qeY5WDGj0sy97rwlKl5IC8mqHz0qSoeWQyFJoe4Mh06TScDVzhzduKS1yAf8S6Y6cy079PcWS2tMoxKTBqkgLV73SoGugHIrv/eAyXr/16ikPYO0RFcutAF1pCC5SjFNXnMpwECLPjkVX07tPcxj5SdE1s0+n2o1ZX2tZZXi1vlPuePQ0VMWrBNP9jlHo1LyqJBHGnCkA3pZJp+oSYY7kcbkn1c3JrRbM3J0LLZqISj9zaMqpG55e+UbUMZxPIH5u43N4jVbjSMCIAGUIe41bhwWkpPOerzEUMUZLyKIf+b6GREkDxUfivhzRRR9d9e08iqB4xRkZk16WpJr0pOg9NKc3C/ofcbHW5Gol4HhJuvAZzMFNd5lvqisya8+A1sWyL3gY6ZQV8AnnsIA8/mai60c3ywNycTeqeGczBkGQORqalwhRgakGRdiH7hmDZG0deZybBpGgpOYu3VsD7sGtZj
 DzOrVKgx
 fsTMHCZJBBN39mySM6pjmZ+DWXSu9y4C1XvGvCLf63vwQovAA7rk5oGBgEeUXb/5FFgEvx9ZkdswA5oOLrT7DJIY5cBRWvcpiCY4HI5BSqxFxqRxBfG+RuECDynwZbU5Psmti37+rxY279FOfkPHhvFxHa0ENGfFxyfivis34LKNqL7i6l5Y1oQKa2RZhXJyuM2k0FfER6r020fqWqd8cjZ+DCFjq3xRY3FV2iiEDLbp3udEcgqwzmanIEmKERToGsdd5UbLunf8p8MzAiUcpTdztacLQ9Kws3z5I9y4KVSAWCkxRLM7sO9hYSPWWED5ehSvNSU9vTQVrdTwAhMmhsLmVmjpaWLxFGzY6Ohk86FKSfM3ujKOkPLor9DRhkIpB0R8u+NauSiDtVjbkwuC6qZZe0rmM/fgTZFbJfqeiHhobxu/HkP3ppz+wM2vfAhh97fdxK6isBqy6vhMctjJ/ekmrbl4j2omiBLlBMXwFy87ecuP9+yIYwzBzfCtHMSaBJoSciKM3H9WEAMzRuJFTTqDHhjit6Qtz1fWLAx9toSOh8cmDgi5O0Qh7lV94/41wcuqodz1RJbYfy4+rD19rirtHyyyFn2n1yF9h99gsJ5EJeeAWY/UxyWqpbb0R6irPnS1IhYOLNIqyEmcbpSR6BjnZOxUlfRp+1B63kxZRPw7JvsDkHe5jA7CdW54i8c/VAfZdChMeE8bBzgCfcMyhsL0RdS5weA3nX9h46uLzJakMXYBFGsE0L8VOmFIprEouYqPn1hHKp5EocRpgolKAoapBnWhsO8IELgGkxhMcHXw/0nC82ezAPgVhFEtqZPHS+HRpH8tzonzDmksemKKNFmJmt9GPdL5RXgLnYUCHsCcjV2YvtgwncBI9FCbLIBWGfMfQXBw51MVqeUy2BjEr61qAp4VXz80h8amsoxbHrPWk662M7sH+ijxe4iuahRB0QcYfgCxmDLn9siEhL6Udchamo/sn
 71+vvDm6
 poeV/w9gads=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A virtio device reports state that changes while the guest runs, such as
a network link going down, through its configuration space. Nitro
Sandboxes let the device backend in the parent write that space while
the sandbox runs through an explicit full-config-update call, which also
raises the virtio configuration-change notification inside the sandbox.

Add the NE_UPDATE_DEVICE_CONFIG ioctl on the enclave fd to give user
space an API to call with the updated config space.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Refuse the ioctl on a slot without NE_ENCLAVE_PCIE_MODE
  - Copy the bytes before taking the enclave mutex

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 120 +++++++++++++++++++++-
 drivers/virt/nitro_enclaves/ne_pci_dev.h  |  24 +++++
 include/uapi/linux/nitro_enclaves.h       | 102 +++++++++++++++++-
 3 files changed, 240 insertions(+), 6 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 17d9e2adde702..e131502560683 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -122,6 +122,12 @@ static_assert(offsetof(struct ne_vring_call, fd) == 0);
 static_assert(offsetof(struct ne_vring_call, doorbell_offset) == 4);
 static_assert(offsetof(struct ne_vring_call, reserved) == 6);
 
+static_assert(sizeof(struct ne_update_device_config) == 24);
+static_assert(offsetof(struct ne_update_device_config, device_uid) == 0);
+static_assert(offsetof(struct ne_update_device_config, config_addr) == 8);
+static_assert(offsetof(struct ne_update_device_config, config_size) == 16);
+static_assert(offsetof(struct ne_update_device_config, config_offset) == 20);
+
 static_assert(sizeof(struct ne_create_vm_args) == 16);
 static_assert(offsetof(struct ne_create_vm_args, flags) == 0);
 static_assert(offsetof(struct ne_create_vm_args, slot_uid) == 8);
@@ -164,7 +170,7 @@ static_assert(offsetof(struct ne_caps, supported_matched_flags) == 16);
 static_assert(offsetof(struct ne_caps, max_devices) == 24);
 static_assert(offsetof(struct ne_caps, max_vqs_per_device) == 28);
 static_assert(offsetof(struct ne_caps, max_config_size) == 32);
-static_assert(offsetof(struct ne_caps, reserved) == 36);
+static_assert(offsetof(struct ne_caps, max_config_update_size) == 36);
 static_assert(offsetof(struct ne_caps, info_page_size) == 40);
 static_assert(offsetof(struct ne_caps, info_page_align) == 48);
 static_assert(offsetof(struct ne_caps, hypervisor_matched_flags) == 56);
@@ -220,6 +226,8 @@ static int ne_set_info_page_ioctl(struct ne_enclave *ne_enclave,
 static int ne_add_device_ioctl(struct ne_enclave *ne_enclave,
 			       struct ne_add_device_args *args,
 			       const struct ne_shm_region *shm_regions);
+static int ne_update_device_config_ioctl(struct ne_enclave *ne_enclave,
+					 struct ne_update_device_config *args);
 static const struct file_operations ne_fops = {
 	.owner		= THIS_MODULE,
 	.llseek		= noop_llseek,
@@ -3389,6 +3397,22 @@ static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned lo
 		return ne_set_vring_call(ne_enclave, &args);
 	}
 
+	case NE_EA_IOCTL(NE_UPDATE_DEVICE_CONFIG): {
+		struct ne_update_device_config __user *uargs = (void __user *)arg;
+		unsigned int usize = _IOC_SIZE(cmd);
+		struct ne_update_device_config args;
+		int rc;
+
+		if (usize < offsetofend(struct ne_update_device_config, config_offset))
+			return -EINVAL;
+
+		rc = copy_struct_from_user(&args, sizeof(args), uargs, usize);
+		if (rc)
+			return rc;
+
+		return ne_update_device_config_ioctl(ne_enclave, &args);
+	}
+
 	default:
 		return -ENOTTY;
 	}
@@ -4024,6 +4048,9 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		caps.max_vqs_per_device = NE_MAX_VQS;
 		caps.max_config_size = sizeof_field(struct ne_add_device_args,
 						    device_config);
+		caps.max_config_update_size =
+			sizeof_field(struct slot_update_device_config_req,
+				     config_data);
 		caps.info_page_size = NE_INFO_PAGE_SIZE;
 		caps.info_page_align = NE_INFO_PAGE_ALIGN;
 
@@ -5897,6 +5924,97 @@ static int ne_add_device_ioctl(struct ne_enclave *ne_enclave,
 	return rc;
 }
 
+/**
+ * ne_update_device_config_ioctl() - Write part of the configuration space of a
+ *				     device the enclave is driving.
+ * @ne_enclave:	Private data associated with the current enclave.
+ * @args:	Where the bytes to write are, how many of them there are and
+ *		where in the device's configuration space they go.
+ *
+ * The bytes are copied out of the caller before the request is built, so what
+ * the caller does with its buffer afterwards does not reach the device, and a
+ * call that is refused here sends the device nothing.
+ *
+ * Context: Process context. This function takes the ne_enclave mutex once the
+ *	    bytes are copied from user space.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+static int ne_update_device_config_ioctl(struct ne_enclave *ne_enclave,
+					 struct ne_update_device_config *args)
+{
+	struct slot_update_device_config_req req = {};
+	struct ne_pci_dev_cmd_reply cmd_reply = {};
+	int rc;
+
+	/* Devices live on the PCIe bus that NE_ENCLAVE_PCIE_MODE asks for. */
+	if (!(ne_enclave->launch_flags & NE_ENCLAVE_PCIE_MODE))
+		return -EOPNOTSUPP;
+
+	if (!args->config_size) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "The configuration write is empty\n");
+
+		return -EINVAL;
+	}
+
+	/*
+	 * The request carries the bytes in a fixed array and tells the device
+	 * separately where in its configuration space to put them, so what the
+	 * request bounds is how many bytes one call moves. How far into the
+	 * space a write may reach is the device's to bound, out of the
+	 * configuration space it was given for that device.
+	 */
+	if (args->config_size > sizeof(req.config_data)) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "The configuration write is longer than %zu bytes\n",
+				    sizeof(req.config_data));
+
+		return -EINVAL;
+	}
+
+	/*
+	 * Copy the bytes before taking the enclave mutex, so that a source that
+	 * is slow to fault in does not hold up the event worker, which takes the
+	 * mutex of every running enclave.
+	 */
+	if (copy_from_user(req.config_data, u64_to_user_ptr(args->config_addr),
+			   args->config_size))
+		return -EFAULT;
+
+	req.device_uid = args->device_uid;
+	req.config_size = args->config_size;
+	req.config_offset = args->config_offset;
+
+	rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+	if (rc)
+		return rc;
+
+	if (ne_enclave->state != NE_STATE_RUNNING) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "Enclave is not in running state\n");
+
+		rc = -NE_ERR_NOT_IN_RUNNING_STATE;
+
+		goto unlock;
+	}
+
+	req.slot_uid = ne_enclave->slot_uid;
+
+	rc = ne_do_request(ne_devs.ne_pci_dev->pdev, SLOT_UPDATE_DEVICE_CONFIG,
+			   &req, sizeof(req), &cmd_reply, sizeof(cmd_reply));
+	if (rc < 0)
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "Error in slot update device config [rc=%d]\n",
+				    rc);
+
+unlock:
+	mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+	return rc;
+}
+
 #if defined(CONFIG_NITRO_ENCLAVES_MISC_DEV_TEST)
 #include "ne_misc_dev_test.c"
 #endif
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 92b0ad972c3b0..adef844138c19 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -258,6 +258,8 @@ static_assert(NE_MUX_MAX_BITS / BITS_PER_TYPE(u64) * sizeof(u64) <= PAGE_SIZE,
  *				device runs a slot out of.
  * @SLOT_POOL_GET_LIMITS:	Report how many slots each half of the pool has
  *				room for.
+ * @SLOT_UPDATE_DEVICE_CONFIG:	Write part of the configuration space of a
+ *				device a slot is driving.
  * @SLOT_POOL_BASE_DONATE:	Donate the base run of the slot pool.
  * @MAX_CMD:			A gatekeeper for max possible command type.
  */
@@ -279,6 +281,7 @@ enum ne_pci_dev_cmd_type {
 	SLOT_ADD_DEVICE		= 14,
 	SLOT_POOL_DONATE	= 16,
 	SLOT_POOL_SHUTDOWN	= 17,
+	SLOT_UPDATE_DEVICE_CONFIG = 24,
 	SLOT_POOL_BASE_DONATE	= 25,
 	SLOT_POOL_MEM_DONATE	= 26,
 	SLOT_POOL_GET_LIMITS	= 27,
@@ -504,6 +507,27 @@ struct slot_add_device_req {
 } __packed;
 static_assert(sizeof(struct slot_add_device_req) <= NE_SEND_DATA_SIZE);
 
+/**
+ * struct slot_update_device_config_req - SLOT_UPDATE_DEVICE_CONFIG request.
+ * @slot_uid:			Slot unique id mapped to the slot driving the
+ *				device.
+ * @device_uid:			Device to write the configuration of.
+ * @config_size:		Number of bytes of @config_data the device
+ *				reads.
+ * @config_offset:		Byte offset within the device's configuration
+ *				space the device is to place @config_data at.
+ * @config_data:		Configuration to write into the device's
+ *				configuration space.
+ */
+struct slot_update_device_config_req {
+	u64	slot_uid;
+	u64	device_uid;
+	u32	config_size;
+	u32	config_offset;
+	u8	config_data[64];
+} __packed;
+static_assert(sizeof(struct slot_update_device_config_req) <= NE_SEND_DATA_SIZE);
+
 /**
  * struct slot_pool_donate_req - SLOT_POOL_DONATE and SLOT_POOL_BASE_DONATE
  *				 request.
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index 708b62eed9e52..939a776647bcb 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -204,8 +204,8 @@ struct ne_create_vm_args {
 
 /**
  * NE_CAP_DEVICES - This kernel implements %NE_SET_INFO_PAGE,
- *			 %NE_ADD_DEVICE, %NE_SET_NOTIFY_EVENTFD and
- *			 %NE_SET_VRING_CALL.
+ *			 %NE_ADD_DEVICE, %NE_SET_NOTIFY_EVENTFD,
+ *			 %NE_SET_VRING_CALL and %NE_UPDATE_DEVICE_CONFIG.
  */
 #define NE_CAP_DEVICES			(1ULL << 1)
 
@@ -240,7 +240,15 @@ struct ne_create_vm_args {
  *			request and %NE_ADD_DEVICE is what answers.
  * @max_vqs_per_device:	Largest @num_vqs %NE_ADD_DEVICE takes (out).
  * @max_config_size:	Largest @config_size %NE_ADD_DEVICE takes (out).
- * @reserved:		Zero (out).
+ * @max_config_update_size:	Largest @config_size one %NE_UPDATE_DEVICE_CONFIG
+ *			call takes (out). It bounds how many bytes a call moves,
+ *			not how far into the configuration space they go: a write
+ *			carries its own offset, and how far a device lets one
+ *			reach is bounded by the configuration space that device
+ *			was given in @device_config. It is reported apart from
+ *			@max_config_size because the size of @device_config is
+ *			part of the ABI while this one is not, so this value can
+ *			grow without a new argument structure.
  * @info_page_size:	Size the %NE_SET_INFO_PAGE allocation has to have (out).
  * @info_page_align:	Alignment it has to have (out).
  * @hypervisor_matched_flags: The launch flags inside
@@ -264,7 +272,7 @@ struct ne_caps {
 	__u32	max_devices;
 	__u32	max_vqs_per_device;
 	__u32	max_config_size;
-	__u32	reserved;
+	__u32	max_config_update_size;
 	__u64	info_page_size;
 	__u64	info_page_align;
 	__u64	hypervisor_matched_flags;
@@ -807,7 +815,11 @@ struct ne_shm_region {
  * @padding:		Must be zero.
  * @device_features:	Feature bits the parent offers the enclave for the
  *			device.
- * @device_config:	Type-specific configuration of the device.
+ * @device_config:	The opening bytes of the device's configuration space, as
+ *			the enclave first sees it. It is the device-specific
+ *			configuration space a virtio driver reads, not PCI
+ *			configuration space, and @max_config_size bounds how much
+ *			of it may be handed over here.
  * @shm_regions_ptr:	Address of @num_shm_regions struct ne_shm_region.
  * @device_uid:		Id the device gave the new device (out).
  * @vq_info:		How the enclave reaches the device's first @num_vqs
@@ -1200,6 +1212,13 @@ struct ne_add_device_args {
  * NE_ERR_ZERO_REGION - The enclave's memory layout has a region of size zero.
  */
 #define NE_ERR_ZERO_REGION			(302)
+/**
+ * NE_ERR_NOT_IN_RUNNING_STATE - The enclave has not been started yet, or has
+ *				 already exited, when writing the configuration
+ *				 of one of its devices. The first code of the
+ *				 driver-only range.
+ */
+#define NE_ERR_NOT_IN_RUNNING_STATE		(1024)
 
 /**
  * DOC: Image load info flags
@@ -1426,4 +1445,77 @@ struct ne_vring_call {
 	__u16	reserved;
 };
 
+/**
+ * NE_UPDATE_DEVICE_CONFIG - The command is used to write part of the
+ *			     configuration space of a device an enclave is
+ *			     already driving, so that the device backend in the
+ *			     parent tells the driver in the enclave about state
+ *			     that moved after the device was attached. The
+ *			     hypervisor raises a configuration-change
+ *			     notification inside the enclave for the write.
+ *			     The parent holds the only copy of the space: no
+ *			     command reads a device's configuration back, so a
+ *			     caller that changes fields which do not sit next to
+ *			     each other either writes each of them on its own or
+ *			     writes the whole range out of the copy it already
+ *			     has.
+ *			     The ioctl waits for the reply of the device. When
+ *			     none comes, the outcome of the write is unknown and
+ *			     the driver sends that device no further command.
+ *			     The driver reads the
+ *			     bytes at @config_addr before it builds the request,
+ *			     so writing to the buffer afterwards changes nothing,
+ *			     and it serialises the calls of one enclave against
+ *			     each other and
+ *			     every call against the other commands it sends the
+ *			     NE PCI device. A call the driver refuses sends nothing, so
+ *			     the device keeps the configuration the last accepted
+ *			     write left it.
+ *			     What the enclave sees while a write is applied is
+ *			     not specified: whether the driver inside it can read
+ *			     part of a range, whether every accepted write raises
+ *			     a notification of its own, and what a write leaves
+ *			     the bytes outside it holding, are the hypervisor's
+ *			     to answer.
+ *			     The ioctl can be invoked on the enclave fd, after an
+ *			     enclave is started.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0					- Logic successfully completed.
+ * * -1					- There was a failure in the ioctl logic.
+ * On failure, errno is set to:
+ * * ENODEV				- The NE PCI device is not available.
+ * * EFAULT				- Argument or @config_addr read failure.
+ * * EINVAL				- The argument does not reach through
+ *					  @config_offset, @config_size is zero, or
+ *					  @config_size is larger than
+ *					  @max_config_update_size.
+ * * EOPNOTSUPP			- The slot was not allocated with
+ *					  %NE_ENCLAVE_PCIE_MODE.
+ * * E2BIG				- The argument is longer than this kernel knows
+ *					  about and the excess is not all zero.
+ * * NE_ERR_NOT_IN_RUNNING_STATE	- The enclave is not running.
+ * * Error codes from the NE PCI device request.
+ */
+#define NE_UPDATE_DEVICE_CONFIG		_IOW(0xAE, 0x2C, struct ne_update_device_config)
+
+/**
+ * struct ne_update_device_config - Configuration to write to a device an
+ *				    enclave is already driving (in).
+ * @device_uid:		The device to write the configuration of, as
+ *			%NE_ADD_DEVICE reported it.
+ * @config_addr:	User space address of the @config_size bytes to write.
+ * @config_size:	Number of bytes to write, at least one and at most the
+ *			@max_config_update_size %NE_GET_CAPS reports.
+ * @config_offset:	Byte offset within the device's configuration space to
+ *			write them at.
+ */
+struct ne_update_device_config {
+	__u64	device_uid;
+	__u64	config_addr;
+	__u32	config_size;
+	__u32	config_offset;
+};
+
 #endif /* _UAPI_LINUX_NITRO_ENCLAVES_H_ */
-- 
2.47.1


