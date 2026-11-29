Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E86E606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aQ+ji6FP
Received: by kanga.kvack.org (Postfix)
	id 1F1CA6B05C6; Sun, 29 Nov 2026 13:29:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C94E6B05C7; Sun, 29 Nov 2026 13:29:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DFF96B05C8; Sun, 29 Nov 2026 13:29:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D930D6B05C6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:29:05 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 62EC1A85C4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:29:05 +0000 (UTC)
X-FDA: 85488993450.16.E00D754
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2CBB080007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:29:02 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=aQ+ji6FP;
	spf=pass (imf02.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.155.198.111 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976943;
	b=al6RuWeo7PBmn50+06mmOJb7hbBVpRTaMMNQzRkjVDQg5o7uIAetJjONYozslQ5Y97Buna
	yrf7ODzQkDoTd9GatVRvbqT48YD+jLXYq2b8xBLGeEt6OyIw8/nW0gtMzVpEW5eIyuQYYB
	2K7Okpm4v3pJxNwo2uIXJOWmkHk4Qn4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976943;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3h7u79xX+G1qiw6bMM9rb079bll7MQ8tqiYwSXj3KJA=;
	b=Y6b2CUiJYVdoq+IGZasGsFiHDnadYr3a49LuuRRq7XsUf8lrpJXJZ1w+o9dw0xN0nY1wxQ
	MW3Cc3gn6JIY68vp5hbg8sW6D5/RA0QtR0cyKnLiL4vNMzHA0FPZuwsjR5EYO3yeLPyUxv
	nVifO1tG866rieETogjn/dXdbjlpnnc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=aQ+ji6FP;
	spf=pass (imf02.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.155.198.111 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976943; x=1827512943;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3h7u79xX+G1qiw6bMM9rb079bll7MQ8tqiYwSXj3KJA=;
  b=aQ+ji6FPjoRlep20RCaY4/XBMceWE38KQ+Iz0OSC6+JOcbvPECOfaaP8
   zJVxG9SfXJO8tSaqSRaFI6ZXYiYLYhpqxVIwxXvIvr1sQ4n5qK8rIm6dF
   8NgluHiQ+4OEJxOwwcQXIHb1kT0fq2SVKsD1i+3NWX4B1lIgu3QCRf/3Z
   M4RYZSlsd7OK/L/bVBADT8wRS9NYTfMLSpzRPFgkGIYnY3fX3pBr2bpOs
   lBO9ciM7hLZLVYPMK/rECfUsg+3f0BPmV7w8pBQ0qr6eCHAonEFJLLDlh
   38w8BD7H6LX5pXZ3zU0T1haktI/XEJb3J2oB8rtt0QDzCEEVbdmOk2mEo
   Q==;
X-CSE-ConnectionGUID: L1abw1YgQgCuW0Fh6JSEpQ==
X-CSE-MsgGUID: QnYjnD02SnSy/oNS1INGng==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35329001"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:28:59 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:27385]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.30.201:2525] with esmtp (Farcaster)
 id 8529ab13-8acb-4295-b672-b011bae5fd75; Sun, 29 Nov 2026 18:28:59 +0000 (UTC)
X-Farcaster-Flow-ID: 8529ab13-8acb-4295-b672-b011bae5fd75
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:28:58 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:28:55 +0000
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
Subject: [PATCH v2 12/23] nitro_enclaves: Do not return enclave threads to a replaced CPU pool
Date: Sun, 29 Nov 2026 18:21:41 +0000
Message-ID: <abb7d710c1531069e632e09d556f0ef220434a4d.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 2CBB080007
X-Rspam-User:
X-Stat-Signature: 5yc1sbxhndkrtsthaigstyxihqotitdo
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795976942-327641
X-HE-Meta: U2FsdGVkX1/5tYufi6WSry4MU6JxwkwS4ag9E/EXeiHn/oAxWhClEi+58Rx+3UtxcGQ2TJm0+nR9slID8mpxop+xg6vPDhsiACiWprJn1JCS9qVV/WlPMLSxAr6WF1AkovnGpd2VAFcf3HEIfBgzTxb99a4ftBKwJWi4eNY67I5ZMXNfmnHQL1VOJCpKrGcXwkDp03xGQVgBiA9Ejtw/2+lKxBK6wZEyLyTofBwjmQNjGL7Es/3nSgTs7Sp4pND4f5Tz3qyBcxE2L14w3zrgqJRX4w20RVU9LuFZqJqGy3K7kWrdhd09PHsNFUMczWqt0PCtEssREa4JFim4w/h9Wp9SDLytPdQc0rr36vAi/f3RDuO92jZ07TCK358Hr42rAWzfVbr6uCxtYufVKi22bdu0rozKNVoMrlG2CzSSmP7M9Xws113HnSU+mQH4FA79Ei0d8P6AIFcGyBUP1OJPBqbsLf8Sm0ZZ0kBAILjdrxVs6n/kI11xq2dQ0zjH66t7xagYeci6aYFnE8o9A0+u5hzo9UenpvdRWUPHk4BC6faLutsdwpBc9tcksE9NGWR6/Hh1OAMclfcxlVcRZlgVgxkC4RCC2TfuZiMkF1SD3jmfttmWKiVgC+51hS/rt3vLtxPoC8axyGKKrrmvt5LztJqLAFVRxTY6W77ezYFlJSPOPnmZlcgXXNiYp4h74xnso+AAWoUbyhnyvlZReSzv93TxnuySjhL/29gWMO/ZmLMy/5cKnLzc+2CCVL+ottJ2zCR04CtmJGn5PnlaCUY6UJDIC48bxws3oIUkZVi2WUynNsoldme5VTA0oVTAUJBQvZ7U58T7OqIGWiZ2FnKKC4bDB/Y/rNnLNf3Ogo9jmlqHTWAeQ3KzpwZgMXL732coMC19wA0cj99fgPA1M4fpCBbk3zFNPk4o+Hj4K6ZS0IjRjgd5aJPziqoffzsjbEXLThWoKPojQ23muTeOYkB
 sSZrbvus
 7aJUcQ23j7nWeSkH1dDeokzgzXj43V6CYcW+1k6PzKqjW2io4GrK++62aGsloM4Fj6TJl0DJLnUJB0DxAxbaEZphsW0hskVfZdHNVlifahWTRy8r6N+osOuk3RnBs46+4QOQE42jwHrWpG17QsaevZI0q6Q4PhDBX+pHa/WGfDeQi2o2DYQYuDLUNnlLGfu77oCm40aTH6+S+ywtAeMU5Hi3HGtLyl/XzvikTxI/2I/DPhY8XRG87/Pv7lvv9HxkjNM515f2WFENYgR3BtWLl0yRYU0oOdXwNFrjidNy9/+jKk91h5i0G4ohAIbQUZVOemrOpdBhHtaL8PhwMEgLjmLWJ8bTRxmq95uCpPMTZOczOJ1fnRMfzLfnWUU0/D1x/396qkQOpJZnhLpdmLJ1XoqsG/sjo3p/W+Cd8Br3zuWpec716VYU0mqQ++wUssqtjxxgUzjPkSO5eizHEHDNyLs+FPEt2w3j6dxxEQ8sYRaq5CtA3UjrmiYCyNn1ZOvR1ww+bOF39nW9POn250kOv0CuOA/k/1RH25ddvC35Xp1Qn/MFnVGPvvT/QLe1UrM0DDrZPfxaJ3QUNS9He+M00iWWCW/1hha1J2m6Qbws1O21WaZpT3JMK7L7Wqv+pwd5IELz5bOPp4CABkbBaqQXkV4XBuiddCVDTRZ/9E4HUTHcKhc7l3A9Lh6xY6DeYcQO4ZdEzsCniT2AWQV8OXU97vcikn6EU/wo80PqKAy+lmOWYVqkvfz0EOwM2zA837BU/ihHGx00Zz9r0xRqUS0qhnPEzr4S/OZhwXhdlT92Xy+xBJponikrvLi/9LWICdNfxJX+jkcxSHqXCOMFj8roNiJzTbfbwf+XRxj6xk84Bn0UBThw0LowFevhdekgu5yckp4gb2Hfuxa9jQ0mWqw9jwYUu5ZYYqIZ2OvqFGUdM/MLcmRNLuxtZC4kaiYODjwc74c34
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write to ne_cpus checks that no enclave exists, drops
enclaves_list_mutex and then replaces the CPU pool, so an NE_CREATE_VM
in between gets an enclave whose release writes into the freed pool.
Hold the mutex across the check and take the pool out of the driver's
view before dropping it, and take it and ne_devs.lock killable, as the
ioctls do. An NE_CREATE_VM that runs while the pool is being replaced
then sees no pool and is refused, instead of caching the one that is
going away. The CPUs of the old and the new pool change state only once
the locks drop: remove_cpu() and add_cpu() take device_hotplug_lock,
which ACPI hotplug holds around the probe and remove callbacks that
take ne_devs.lock for writing.

Fixes: 9c8eb50fe9e2 ("nitro_enclaves: Add logic for terminating an enclave")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Drop the driver locks before onlining or offlining CPUs (Sashiko)
  - Refuse an NE_CREATE_VM that races a replace instead of blocking it

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 89 ++++++++++++++---------
 1 file changed, 55 insertions(+), 34 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 3d2817455ee25..38fbc09cf6076 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -137,37 +137,6 @@ struct ne_phys_contig_mem_regions {
 	struct range  *regions;
 };
 
-/**
- * ne_check_enclaves_created() - Verify if at least one enclave has been created.
- * @void:	No parameters provided.
- *
- * Context: Process context.
- * Return:
- * * True if at least one enclave is created.
- * * False otherwise.
- */
-static bool ne_check_enclaves_created(void)
-{
-	struct ne_pci_dev *ne_pci_dev = NULL;
-	bool ret = false;
-
-	down_read(&ne_devs.lock);
-
-	ne_pci_dev = ne_devs.ne_pci_dev;
-	if (ne_pci_dev) {
-		mutex_lock(&ne_pci_dev->enclaves_list_mutex);
-
-		if (!list_empty(&ne_pci_dev->enclaves_list))
-			ret = true;
-
-		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
-	}
-
-	up_read(&ne_devs.lock);
-
-	return ret;
-}
-
 /**
  * ne_free_core_slots() - Free an array of cpumasks that holds the threads of
  *			  full CPU cores.
@@ -483,18 +452,61 @@ static void ne_teardown_cpu_pool(void)
 static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 {
 	char error_val[] = "";
+	struct ne_pci_dev *ne_pci_dev = NULL;
+	cpumask_var_t *threads_per_core = NULL;
+	unsigned int nr_cores = 0;
 	int rc = -EINVAL;
 
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
-	if (ne_check_enclaves_created()) {
+	rc = down_read_killable(&ne_devs.lock);
+	if (rc)
+		return rc;
+
+	ne_pci_dev = ne_devs.ne_pci_dev;
+
+	/*
+	 * Keep the enclave list from gaining an entry while the pool is being
+	 * replaced, so that no enclave ends up holding a core count that
+	 * describes a pool that is already gone. The list lives in the PCI
+	 * device, which is not bound yet when this runs for a value given on
+	 * the kernel command line; nothing can create an enclave then either.
+	 */
+	if (ne_pci_dev) {
+		rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+		if (rc)
+			goto unlock_devs;
+	}
+
+	if (ne_pci_dev && !list_empty(&ne_pci_dev->enclaves_list)) {
 		pr_err("%s: The CPU pool is used by enclave(s)\n", ne_misc_dev.name);
 
-		return -EPERM;
+		rc = -EPERM;
+
+		goto unlock;
 	}
 
-	ne_teardown_cpu_pool();
+	/*
+	 * Take the pool out of the driver's view while the enclave list is
+	 * still locked, so an enclave created once the locks drop sees no pool
+	 * instead of the one that is going away. The CPUs change state only
+	 * after the locks drop: remove_cpu() and add_cpu() take
+	 * device_hotplug_lock, which ACPI hotplug holds around the probe and
+	 * remove callbacks, and those take ne_devs.lock.
+	 */
+	ne_detach_cpu_pool(&threads_per_core, &nr_cores);
+
+	if (ne_pci_dev)
+		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+
+	up_read(&ne_devs.lock);
+
+	if (threads_per_core) {
+		ne_online_core_slots(threads_per_core, nr_cores);
+
+		ne_free_core_slots(threads_per_core, nr_cores);
+	}
 
 	rc = ne_setup_cpu_pool(val);
 	if (rc < 0) {
@@ -517,6 +529,15 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	}
 
 	return 0;
+
+unlock:
+	if (ne_pci_dev)
+		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+
+unlock_devs:
+	up_read(&ne_devs.lock);
+
+	return rc;
 }
 
 /**
-- 
2.47.1


