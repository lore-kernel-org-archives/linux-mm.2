Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B717E606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=LMC/FbLn
Received: by kanga.kvack.org (Postfix)
	id D19536B05B0; Sun, 29 Nov 2026 13:30:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCA0C6B05B1; Sun, 29 Nov 2026 13:30:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB9CE6B05CB; Sun, 29 Nov 2026 13:30:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 58CBE6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:30:51 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E770CA08CD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:30:50 +0000 (UTC)
X-FDA: 85488997860.08.A1EA1DB
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	by imf19.hostedemail.com (Postfix) with ESMTP id 75D8D1A0013
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:30:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="LMC/FbLn";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf19.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977048;
	b=57QCz2/IqaQy6sMUvKaQuXaObcJgGcr5FA1hoxFAcIgbADuUx+HK7Heb8ZvQJxsEkF4slC
	t9FsRSQ0k/YP4K4usN4hRe1xFXCEd/SYIK8Bl2yHKbyV8L2WC+Je+WfrbSd4n4UW/dtqxR
	cRg2NBGHQmg8cWmuZ3Rw5qZJqNktz0k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=34GqbRKvvWrglokp4MY5ziNNagU9fbplUFx8UTok7UU=;
	b=nyHftS5UoUgVvkVWZDv63+ijw2cEJmV/Hcy68xbQFIv1EdhfutOxkTDlo39lHwMFua57p5
	hslv2gdP7O6F6iAA8Wt+XedDHsKTaCLcUNjsCJNwpVqgdSlK1t82cwDfpMs+lH/kFhrbbQ
	h7WVveKmvB3ryDh8OEoqRsMzGSqNLyY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="LMC/FbLn";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf19.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977048; x=1827513048;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=34GqbRKvvWrglokp4MY5ziNNagU9fbplUFx8UTok7UU=;
  b=LMC/FbLn9bZiTWpaKfLPDT7BWjGBvpt1sSqoL6aNi8AIiDNYf9YXWKSW
   kEK3v3rkJUICCFE4q70EUYIKDmqR9MWpsQ9rZyI+pZNsZV8V9JPhEXydb
   OR8RYvQTmT1kTtcjTEnbU4NL/JrLHunkymHe+7jVRClajpheNSNXt/BT7
   ThQEDp7jz63lXZjFYKcT3Pf0kiLaSZFVWBbjynn5T3ODCjv9m6vMVvu1y
   8dIt6i8wqZ8UCVAI+Xpqn5hEi2CqFi8OML56id+D/zbkMZmSd+9jOWdfU
   ptgeZKvpZnypPvjMe3VOAYopZH3wgqugftgAnKibic8xDZd2qdWaNHn6C
   A==;
X-CSE-ConnectionGUID: xRTER0D5SI65QVED2hFrNQ==
X-CSE-MsgGUID: bvOttq5aSOOoU2ZC50vJnA==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35245748"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:30:44 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:27890]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id adfad67f-2f24-4090-884e-7ddd4cc28bb9; Sun, 29 Nov 2026 18:30:44 +0000 (UTC)
X-Farcaster-Flow-ID: adfad67f-2f24-4090-884e-7ddd4cc28bb9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:30:44 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:30:40 +0000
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
Subject: [PATCH v2 15/23] nitro_enclaves: Put the CPU pool back when the new CPU list is refused
Date: Sun, 29 Nov 2026 18:21:44 +0000
Message-ID: <20e6783e5edd915016f478dcfaef48fafe80c992.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 75D8D1A0013
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 7r3c6zgxt3i954776m9wfkc7gxgzh7ku
X-HE-Tag: 1795977048-950119
X-HE-Meta: U2FsdGVkX18d8xbX52033kisp4M4thP5dEkepELDDkfgY+6q/yO3PIpoNeJgxkiGf1HswlbEu5ktyF83LzCf88YncqqHYYP1JqrJNS6Uuy6yZA8WyQmgoQvYq2Fc4bLJozR2bBR16Ak3whjE1xmq86xh/QULHDDrqLPL7Agvu1Aoxe0GTD023KZPCkAvE5f/4lWGEJ5k5BbIURtl2VzqVQDlIO/wzcxmP0uPgYIefXySVLRJiXVcur0aETP84UXdrIu5BsHkcp7ralBxC1FYNxK3RM553qbyQKFu0dgrrWMl9hPCPXDrMBHQZDZJzEWne2aSznxivw7LwMf14S21KQ4B1Kt1JOrpYEKgTP5U3cR3/lCLx3rxNiChNYQI2cFHzJ1wyjx0T/DLSb3q5nMt9gAD5Szy/6L5Xm0FimdA2uubWZ9SSLNEfX6etVY108JP6OGnSoRgkdafvRrvAWM+cnW+ztPAddajTH+y88wcyfcnFM6/NLRj5AAntmi/akbEXW2Hk6GD4XubD4A33jYMm12Gubag+YK0R3dSpPDApOXS9vdBbbf4yPxljLS4uaE0Hw2uaENgdo3Tv5aLO5z56S8EBGtAqfcnjWbNGfQxh2hNK0TxkUYNROAknxQ9lojsWlCCkLiuMf9Wf9wczHJoGpa8LLnpbTlkVgTtWYK3LE+qxWF9ck1RQTmNPttNw9g95fxAoqSEnxPOPLKAjBRMX2xTMjZUG6twXSwqLLEj8MnHODeYGHYswv2Ea2qxOczY1PKFyF9djy7UceTnJq8eyEUNvDVcdQVzEtaWEVsiJau+0+y9ft6OoMS1PC7bS691G2tdBlTv2YZl7EMvHhYJA0VH0u3AeKp3HlDWGyRlY7AeIarYmv6KUxDCpItbQV/RlTb9aACp8R7xNEguPHerpKpEIBxPG43Ojn4N9zVfBqvkJNzJ10w68Chjswyt43kRQUM0+6bHtSkwZLkhgyz
 dliEaZ9L
 IaLMOEMWG1LqTl2+7PmTUA8Ym5aBBan9dHE+8Lyj1DnKsTJ5hG0YUipCzdrjr56uDD5GD+RdwqmsSWOhpXeloed3SYFC67PFtmmGzIB1m1qEVChTHTMQo1DKE32pmYW0DYJX3HO++M9crFYnjJZeHuSmLw7J+VaSKu28uq8Q080nPrSKfU8pNCGrhkB6pBJzVZKDvos/o7n3dLFfPqWGcR5LEXXApsRfR0UQYgwZoazOfTK45kNxf8JydYHqxawtwE5/Ujq0A3n1LVC0pPg7Wy5Fz+7osrBLzZw1XU1bN0gGvqU9zUYLX2h/s0IRNnGmKgA6zcR7kdxoen1uu8UoGrm4SYFqZhPIXDTcWjBvNUkc44uX5E8u3OhiWFKkyAxrPy3WAkbdraktv8DIm1VDkAcIU+/u0GpuFfRonefpLv2dJphiNzN5Cgdbiax7JrhXuN96n0IZy/JMivMKN0R7tEGY8k5NBlWJwYTE2/6NqsI6KiqIyJPBolAlPVvYpuCC/QAYX6d1hf7nB2TumjmLMNkWvsFso2jSdixHyZ8A6WtKq/vuscj7ZG68o/kX63UNom3v5FU5iycVgkm7+vOsqNfCbC51bFHMzby2o7guRwXmI0eu1mbTXven9K/f8u7hzjP2f1/B2clv7fU8tcanf+mgLdexTCWkAdvOBF1SnxC6atPLQKdpsEKEnxAhW9l4HnERN8lVIwwLy3BLIoJj3nQTjLT14dfoRFt5BVbtu0rq4OIa6VhkVyFN9qhsVReQ7Ft9CBp/v/NemmM+97f2XYAN29X0YGnwreDiBtFrG4BnyTsDL1gkeY+hp6pasvCTwpxHkT+UpgbdE/kZAAfq/zLp7ncxVbbUcSfF9GVplfMofPFrSt29+C7SCmPOQEE4afsbnXK7WcVzh86lTnFtpV/2NVD+HtfVSl3ArI3n5GWkisAwaSAeNLDLAij04z4oQQsm+qf8V3wtOs5KBQDHBrCQbXA==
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
index 6efd55cfb6cb6..f4a531e705917 100644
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


