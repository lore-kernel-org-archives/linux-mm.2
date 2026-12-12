Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F4B4606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=OOujyQPE
Received: by kanga.kvack.org (Postfix)
	id A2C276B05B1; Sat, 12 Dec 2026 06:23:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A033F6B05BA; Sat, 12 Dec 2026 06:23:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91A3F6B05CD; Sat, 12 Dec 2026 06:23:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6842C6B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:23:28 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id ED72180C84
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:23:24 +0000 (UTC)
X-FDA: 85535095128.27.CD43A0F
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	by imf08.hostedemail.com (Postfix) with ESMTP id C886C160006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:23:22 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=OOujyQPE;
	spf=pass (imf08.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074603;
	b=A97K66Vrlrte/VoZqFMXR2FQzN7+HYbeS3whp8Wkx/Ptbw9YmtPE9KiwsKj3Fny0/8nHNc
	BuoT8HGHIAkL7cxe5osJsAh8fF2PXX+giqD6s1BNV6j26qUKlzGDj1gbqsW/aV02d+SG/Q
	CfgOyh/NRBZR+CoPoZgEb0H6cggOYvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YczgMDeexl0BOnXBYn6Skyh/UjVHq4sJL+YZqP7xU5E=;
	b=bg6orf2GF4wLwo+76TMqYWt/iHYQcxtZgt30vrHvumytmSsFBuM0HH/ggfqvBb3fXPfnoM
	8p4Y92oYk/Y5H6whXh4SSdcHyQkAEZpfjH+BEGBJTrxi+VTLsMT2pjR7OnK427CDmlZPes
	GggPdkeEazB5SXaX3r5311U2Bi0+J6w=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=OOujyQPE;
	spf=pass (imf08.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074602; x=1828610602;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YczgMDeexl0BOnXBYn6Skyh/UjVHq4sJL+YZqP7xU5E=;
  b=OOujyQPE78siJ0/hmSERHG7ds8GAQyyAK25XrHkXmMH5kLnW4d+GDZQe
   8zXCoyiy48sZRgs2TMRKT+1F4ooNDMe9E605w0nCjYd0LzyXaGiq+AxEo
   te7TozjHZzrHdQBFjLxCJYkT+IpBKVmcMpNFWJn+OqXnokB0H8DhTPS7F
   ngVpcwNcSjZMbzPHfPQLL8KcHFEoKzQT+nOoYRtUuu5kOJ7rWR8eWuDqJ
   5rJTkmh2FeFf0nLNm3tJZ4vOB1GhcedW85buroWjGiX9WBXHbufyLMY87
   d36fEqISDA5D+qGMuGGc1JsQy+oW4cphPYvT+Ibg/lNZWA9iuhYlw5nBI
   w==;
X-CSE-ConnectionGUID: QZuwaDeKRkW3dKEK9UD4ZQ==
X-CSE-MsgGUID: iR2MuOd4TMeoCKnS3wYmnA==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36577432"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:23:21 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:24789]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id 695d8de5-b83f-48e2-b425-8fd30b5e5995; Sat, 12 Dec 2026 11:23:21 +0000 (UTC)
X-Farcaster-Flow-ID: 695d8de5-b83f-48e2-b425-8fd30b5e5995
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:23:20 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:23:17 +0000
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
Subject: [PATCH v3 15/23] nitro_enclaves: Put the CPU pool back when the new CPU list is refused
Date: Sat, 12 Dec 2026 11:14:05 +0000
Message-ID: <19a3753fe19bf02bf60edced37cb71a0ac09bfda.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C886C160006
X-Stat-Signature: qwnf75mfz9pqh3i1p7zentqc53p8phwd
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074602-657649
X-HE-Meta: U2FsdGVkX1/ZZyDV7dLofesQi+Z9IgWaQly+Vulsk66LGKttHJLfDhCVXCi4R3mdo132BAftpvY0fMJcbxh99Y/1jYdv24mM3kI3hO5BCogNAqbcURuAtJvpfX4mO3UypHuG3Rfj0RvrUK6FOqhPmgkoTxUIOvklCDpmvo7TMDtcLuEc6Cf2+dZtXhJnYSWQrgIFHwdAQTBsS/1h/EkRHnZ5w/WPl7U3zRh4HwCOwTEQIvm0JSzsXIxCx9fgJqeXqCsWd46jvGruk3MEFpqrZVSTpfJO6GO+YeuPJgLxknjMA1FuWgiI6IQKBqy+FCzvyN/6C1Hn/SR2oTyMEZbAmdyejVjQgCr6yHYLoJGKbj1mc/a6Xns73o/MFikBqvCf167mEa/vW7yKZ5yzlybTOmCTd/l0426z3Y/QFVRR7k1GvcIZrSVPTQgV4bHDcAsF21UfD3EBdIK6utbxKlFexnlPjdJRSq80ubWUVvhe2TK+GdpbFFmuGetFJRg3qV15qXVmZHtDHy4C9yLniIsPtUAOh+Htxc2JnZ9a1f7X0+eNE0C1+qXzVZN4UWpmMZEPQ9udAvrLMRLcNCElxcoIpawGBZXJGH6aLPnqhtGwGIQuhEgTmdfBNobThKroEOkV+zDVuX+Y80Eu2pcsGMMkCtqeO/V5c/zT+Q2alG+AqknyGLEukLwh5DUIJ9aDwmpNhyrla31ukqHEz2S8XeY7DtjF0jxf56i7grJO1xb0k2KSMoZJfWnqxrWXGJC7JSEKJz3sR/q2RJFgU1YJwoRpYaPuUFgA6SQpUypKa2VAXOF+Bj4NngU6MAzeD0e9kOrbmtX24h8o/CeI4dxOlzyNhUWpYjnC2CfuuKWXzqKdDt2OEUu+HIH1ehYDyu4blZj8eo7bSR/u3PfRYmRN5O/YsEUBKoIBrdiCsilCN8W3TZWAuiXe/mAi39G3sWcVXUE9f5SH8wT9czEOrdziqEL
 x8zDp9x8
 y6rHMp+LECuSFrnJ8hgVQuX3JG6AMI2w51yvJiuWV4u6EH91anhh6iE1BgVXjDUZWiAb2YEHeZyxBndFyR7RLUuQVeKpQnFXst0OgPM1ziZtkxy1pxZGv997rR7QZMSPNYAiV7Q+tu0AAlchFJS6aCJ3oPlvucjx2OOALuCrBp0t4bpSiewjUwplq7rAYyQxNVQBBYikGt1xCZE/zqdEkZRR5jst2565/JRraXaINTMcwS2ZmJfGJzY2s+atSlCeEiaEJ2wmU5/j4JJeupn6eL0c63udvYR3aNdNzB+I+cGw2UNbS76DmCwI/19NGG3bPNj0ii+6ss+RYuJjs06j+TVvLpanU/4vtndk7uzZkmI/pF/EMt9IQW2BC70lunRA1Gcr2o0bxf8vA//d84sAOwsz8p5MIann+gOJpGBWrtnZZWigC0tp6IbXlFwc5zAAtr5f5J+2NvpE/ll83aZgu/3uyfHH/ZsEt7eRnmm6XUXhyWPkANJn908ES1P0LwAqCXypaxqyirT8VoTOR2vPVGBPUVVAF9Aat4zGWhMXlbXLlhMgS+gU96TpZJDzfUlrPWUolSdK3qc7YGxSyc8ypQjQT9rz4J8DcuV16Z5lUN/VRedDa4J0d8LLqc9TEqFWF0O/fFQXeyGcD+M393YC67/kt8ARkBFIGX5RMwVs3OQQupAZDjbpkNy//tHaBpr5loAwbCleVELiNnTaBiGqiQX4p1/ZpfaJKmrDnPEGuFe+w3c9DOlbliZZIA4JaAz4Nqun+aOoPezSwRVdwEL5FNHjEbWxeuU7TyhTlFZnqlPg7z1U+OSI2u7SG/h1k48dCcR7Pk3cRUXcvYLXzPboR5l9sJbMAWA66ETiZGqX72eAv4yx/FCRf8qW2kUwUJEsU4dVKQQ5u8BHbfADboaE32XDGM3PlgGFRh4+b38VbcdJNnMJp2UFKADMR8mwBupODh5GPMah75MSCHdY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An admin who writes a CPU list that the driver refuses, for example one
that names CPU 0, leaves out a sibling or spans two NUMA nodes, loses
the pool that was there. The checks need every CPU of the list online
and a CPU the pool holds is offline, so they can only run after the old
pool is torn down.

Snapshot the CPUs of the pool before the teardown, and set the pool up
again from the snapshot when the new list is refused. Where that fails
as well, clear ne_cpus so that it does not name a pool that is gone.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 43 +++++++++++++++++++----
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 703b92e5d0d68..6a5348eca9c60 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -427,6 +427,24 @@ static void ne_teardown_cpu_pool(void)
 	ne_free_core_slots(threads_per_core, nr_cores);
 }
 
+/**
+ * ne_snapshot_cpu_pool() - Copy out the CPUs the NE CPU pool holds.
+ * @cpu_pool:	CPU mask to fill in with the CPUs from the NE CPU pool.
+ *
+ * Context: Process context.
+ */
+static void ne_snapshot_cpu_pool(struct cpumask *cpu_pool)
+{
+	unsigned int i = 0;
+
+	mutex_lock(&ne_cpu_pool.mutex);
+
+	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
+		cpumask_or(cpu_pool, cpu_pool, ne_cpu_pool.avail_threads_per_core[i]);
+
+	mutex_unlock(&ne_cpu_pool.mutex);
+}
+
 /**
  * ne_set_kernel_param() - Set the NE CPU pool value via the NE kernel parameter.
  * @val:	NE CPU pool string value.
@@ -441,6 +459,7 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 {
 	char error_val[] = "";
 	cpumask_var_t cpu_pool;
+	cpumask_var_t old_pool;
 	struct ne_pci_dev *ne_pci_dev = NULL;
 	cpumask_var_t *threads_per_core = NULL;
 	unsigned int nr_cores = 0;
@@ -452,9 +471,15 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	if (!zalloc_cpumask_var(&cpu_pool, GFP_KERNEL))
 		return -ENOMEM;
 
+	if (!zalloc_cpumask_var(&old_pool, GFP_KERNEL)) {
+		free_cpumask_var(cpu_pool);
+
+		return -ENOMEM;
+	}
+
 	rc = down_read_killable(&ne_devs.lock);
 	if (rc)
-		goto free_cpumask;
+		goto free_cpumasks;
 
 	ne_pci_dev = ne_devs.ne_pci_dev;
 
@@ -512,6 +537,8 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	 * device_hotplug_lock, which ACPI hotplug holds around the probe and
 	 * remove callbacks, and those take ne_devs.lock.
 	 */
+	ne_snapshot_cpu_pool(old_pool);
+
 	ne_detach_cpu_pool(&threads_per_core, &nr_cores);
 
 	if (ne_pci_dev)
@@ -529,9 +556,10 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	if (rc < 0) {
 		pr_err("%s: Error in setup CPU pool [rc=%d]\n", ne_misc_dev.name, rc);
 
-		param_set_copystring(error_val, kp);
+		if (cpumask_empty(old_pool) || ne_setup_cpu_pool(old_pool) < 0)
+			param_set_copystring(error_val, kp);
 
-		goto free_cpumask;
+		goto free_cpumasks;
 	}
 
 	rc = param_set_copystring(val, kp);
@@ -540,10 +568,11 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 
 		ne_teardown_cpu_pool();
 
-		param_set_copystring(error_val, kp);
+		if (cpumask_empty(old_pool) || ne_setup_cpu_pool(old_pool) < 0)
+			param_set_copystring(error_val, kp);
 	}
 
-	goto free_cpumask;
+	goto free_cpumasks;
 
 unlock:
 	if (ne_pci_dev)
@@ -552,7 +581,9 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 unlock_devs:
 	up_read(&ne_devs.lock);
 
-free_cpumask:
+free_cpumasks:
+	free_cpumask_var(old_pool);
+
 	free_cpumask_var(cpu_pool);
 
 	return rc;
-- 
2.47.1


