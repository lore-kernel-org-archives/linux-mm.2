Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76327606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Plyk9xxa
Received: by kanga.kvack.org (Postfix)
	id 78D616B05B8; Sat, 12 Dec 2026 06:19:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 764A66B05C5; Sat, 12 Dec 2026 06:19:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67AC26B05C6; Sat, 12 Dec 2026 06:19:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C35416B05B8
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:19:56 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0DF7C120C13
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:19:56 +0000 (UTC)
X-FDA: 85535086392.01.1977E8E
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf07.hostedemail.com (Postfix) with ESMTP id C60AC4000E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:19:53 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=Plyk9xxa;
	spf=pass (imf07.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074394;
	b=TbGcmbnmV79UfrWKwKSriuVRtL68J5X280YM7zwuNvTrspTQGJnQClYXqXM1ddaK2A0+bi
	hf+/OFOaXAXyz3mgnjjPIPR8F4XvPE9pohFDrGPZayW6fIhtpmMJ3EYIUl5bvMt7w5x3T4
	mVNvnLRBN6xsVPqfgrEdHDbjs3YTCLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074394;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5mLiJ+kggVnN11/1QfTP6pkmCH2N969mLQoF4F8J8t8=;
	b=6r1a5dtaRCTBwjXv+e4/SqukUJ+y+lN1qa6vjKEEwwKhO2PYgYZ/5V5hweAgbuZsWmNPT9
	PJf8WPzwIYo/EU72oniE0UNXIocCvldA0lX6l7eu4mjMnTZ9aEa0snvKHuRl/tK0TUaJxq
	sG5n4Vif/96EbligIjSVPBJbhLOtRmw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=Plyk9xxa;
	spf=pass (imf07.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074393; x=1828610393;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5mLiJ+kggVnN11/1QfTP6pkmCH2N969mLQoF4F8J8t8=;
  b=Plyk9xxaz/ZC6VyjAJnaQ7VpoHHH38ooUKMXC4wAxKNxnWUN0mWIITYI
   4rnQwvG/lVgDMA8tfYpYKScsaWho31uaRXcuqcqmmEs/1qRavHwSaVu72
   RkgpIWoYND9x5owlgz7S87t/TlpeddZIIa3yEa/9Sp2krEeKoRTKPrDrL
   kWnWtqx7rJY9vIYY85n/JjYhnioTc3o2er3JizfxY/yhgWheCOJXaYO3Y
   zteew32XtxF7i8LcAGWa8ZSyPFQ3h4cFyPgz0574zr7QYAmdxQxLtkejs
   0GRmdt+IqZy9N8M7jMMZl7eOdpkUZ+hMUEX14jXr4GbJeFU4MKxigL8Hf
   w==;
X-CSE-ConnectionGUID: zE5tm+GeTnC8+GbGdf5Cbg==
X-CSE-MsgGUID: yIsXCvwERjiEXPubDKoAAg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36538969"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:19:51 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:23358]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.61.172:2525] with esmtp (Farcaster)
 id c8a79da5-e9d4-4f48-8e9d-751d3621329b; Sat, 12 Dec 2026 11:19:50 +0000 (UTC)
X-Farcaster-Flow-ID: c8a79da5-e9d4-4f48-8e9d-751d3621329b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:19:50 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:19:46 +0000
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
Subject: [PATCH v3 09/23] nitro_enclaves: Online and offline pool CPUs with no pool lock held
Date: Sat, 12 Dec 2026 11:13:59 +0000
Message-ID: <690d94516557a3d32995ecd0b5bc6474e6fdb497.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: shh1on39mtbbt5qc33s3g58wpnd6kp9q
X-Rspam-User:
X-Rspamd-Queue-Id: C60AC4000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074393-950631
X-HE-Meta: U2FsdGVkX1+KFwwGpDXjZEsn4xV745dPJKpgus/QzOHvZ/j9ZeEz8PEnM4Z00pJqK9G7BkjarZ/wZwWlb7uCMnw31f+ftgdcFIASg4z3/QGdE4gEdAuok/P5TTJXeKWvTjXLmwSVxcZ4Vlk2K4pWZWl00hph++kD13dmjeuEHMYwfQy9exs8/UrdPaXVwK8AMJo5MGZhqyElBoi0ehDf0/4T/CQAvmBaBkmXsaFGvq7+DcPRcGMtdGDyHPXf9JtLH21hUSE5O+9nPMKmejC+03MITpulgEqbs6r1dHnDeGvPEf2oPKGDH2OtGxw7LVqQPaItrDh+k0BqoXHCqCXpGGvagdSZ5jaXAPJKxLipd7FHIdOw2ufEboW/0e8nkoMe6FDKv4p+yfyb1h3GxV6cbkiGVtCUjjld0YbahnSvke30uWAkjPl7HV+bqCpzCun6ClsRA7qB3ExHLN5GwibPJm3LnrPze1RIJn9W/nD3mnZDTep9qwQpBwStIQJD6U6PnpgRhJAlyf6sTprNtcr8PYrune5s3Eqe4USmu3mDFD2ScWgC0wvhJUzR+mGSv03AEKMMlbgSk+eOslNohvyf4OB3nBjhiaBfXV9eUJvjNN5CnTM8ME1CkIXZ+BSjogJ1PxCSCC5o9es6FIY8QvnOpzzCu6fmuUrLgsTOFHmjl6mRii/lxSlJt+/pVw2KZh6PW2n78mWYwXGVkQxItvWF5wwhJUREba6h6djnjJuEqv3Lyyw7uX9M5FIHsp+91ME/ofFjQcFLcB9Du/kJlxKX7Zbt5F19D8rNXoWlnIyBWx+qtU7gsRkoWqrXD5Twgib9dQtYGkncT0ipRj19+OK1PTii7tJ3NEq/YHNxdIJRw0GXzpkbaQDN0hqUJ3p7iWK/qI9VpexyO3e0u0R/xYJ6ANEKA3O/CcSfn7Z9nceJU5o0pOjUBI4PDV4VUe1rUzLqtxeUdRkZoxMqe8HWCLD
 zIGWdChv
 ebjMPTuU+99NVKMtZ/N/J6gxHFiN6evb2KAOulwYlSw8TR1m5hhho9qzeUbLM9tvtZ1VyOt5+Z0FShwhoeu0A80alBZix8h17ORM99OW88rh9gIo5OAQvaufJBAW0xQLPBl2J6vdEDEGi1Cfw0yf2wYoYYgmB8adCmxVDYkln+QBjMAnOFMUKd0CCUoa2tjvZXJO/b3cHwTv/tO3AMZiTFINMb5HSMxFc8z5Kd3WAKJU8vG+EnnF/HytYvwBb5yNBuTkLIoZWFvNWqgqyCJxdjB9gjwxIHSpAPcfBomQdGP/Juaia2iUfJRWjby+2YjrRSFlsq7LwOKReDa5Lgz8n+wctgVJQXiih9JEEztD54ScLRx0iJ4/4DsRdbuUhhteA/XDzcH0ikyCvUiyETasyfKKj3BtHyKEEyuFrq7tEyGVoyYHQPNBwBCCSuwcTgsxXSVfwUJJc/7pBgeEM+ueajd1SOJynk34kSaex7xyjn9aV/3dPyjuKDRDYZBUnQOWftcndC6fnKccDPLNBgcqxvyGbsj5ibUJgLSsX+x01sOHTJLQ3atwU2Eq/mTAsCFMgTDsDcrH+Fu72WbZ0AHTBdnRkbNopgkTBUkRRZMTlHTVR6S3pHdmnQN4BR8v4+dYczScu6CgCuCfA7uQtKR2GIwL56Ml74AuczRleiUlW+b4/dueH94BlSnXnewny06JI2TcPY2xTBx+YClPlDQhLZm+RfMEZnZUpOqu6y0M46hC9iIi1bN7ZRwosktp1BSkdbTLPUh6pLwRQBq/Fn/W+5gyvGyUs6VBN0bhcIenqUyqImtLdUMV2sOYikKVLKYIxVHZTrm047XlD6aFzNpNgX6lRQ/7rqJ+T5rie+yJKaOMpo8EtX/YXanqEoXFztFtl42K9nmt6vyDJvijaHhaVKK3uMkvRKs1lG2ZO5JoPlhr7JnFG8Rf1MTvUpw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

remove_cpu() and add_cpu() take device_hotplug_lock, and the driver
calls both with the CPU pool mutex held. ACPI hotplug holds
device_hotplug_lock around a device's probe and remove callbacks, and
enclave creation takes the pool mutex with the enclave list mutex held.
In preparation to make remove wait for the driver's file operations,
rework pool setup and teardown so that no CPU changes state under the
pool mutex: a remove that waits on a lock an ioctl holds, while the
ioctl waits for the pool mutex and a pool change waits for
device_hotplug_lock, would deadlock.

Build a new pool in local memory, offline its CPUs with no locks held,
and publish the finished pool as the last step. Tear a pool down by
taking it out of the driver's view first, and online its CPUs once no
reader can see them. The pool mutex then only guards the switch of the
pool fields, so a reader sees the whole pool or none of it. Two pool
changes cannot interleave: the kernel holds the parameter lock across
the ne_cpus setter.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 148 ++++++++++++++--------
 1 file changed, 98 insertions(+), 50 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 3aaa90eb7c035..93200ad6bf8c9 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -166,6 +166,75 @@ static int ne_check_enclaves_created(void)
 	return rc;
 }
 
+/**
+ * ne_free_core_slots() - Free an array of cpumasks that holds the threads of
+ *			  full CPU cores.
+ * @threads_per_core:	The array with one cpumask per full CPU core.
+ * @nr_cores:		The size of the array.
+ *
+ * Context: Process context.
+ */
+static void ne_free_core_slots(cpumask_var_t *threads_per_core, unsigned int nr_cores)
+{
+	unsigned int i = 0;
+
+	if (!threads_per_core)
+		return;
+
+	for (i = 0; i < nr_cores; i++)
+		free_cpumask_var(threads_per_core[i]);
+
+	kfree(threads_per_core);
+}
+
+/**
+ * ne_online_core_slots() - Online the CPUs of an array of full CPU cores.
+ * @threads_per_core:	The array with one cpumask per full CPU core.
+ * @nr_cores:		The size of the array.
+ *
+ * Context: Process context. No driver lock may be held: add_cpu() takes
+ *	    device_hotplug_lock.
+ */
+static void ne_online_core_slots(cpumask_var_t *threads_per_core, unsigned int nr_cores)
+{
+	unsigned int cpu = 0;
+	unsigned int i = 0;
+	int rc = -EINVAL;
+
+	for (i = 0; i < nr_cores; i++)
+		for_each_cpu(cpu, threads_per_core[i]) {
+			rc = add_cpu(cpu);
+			if (rc != 0)
+				pr_err("%s: CPU %d is not onlined [rc=%d]\n",
+				       ne_misc_dev.name, cpu, rc);
+		}
+}
+
+/**
+ * ne_detach_cpu_pool() - Take the CPU pool out of the driver's view.
+ * @threads_per_core:	Returns the array with one cpumask per core of the pool.
+ * @nr_cores:		Returns the size of the array.
+ *
+ * The caller owns the returned array: it onlines the CPUs and frees the array
+ * once no reader can see the pool anymore.
+ *
+ * Context: Process context.
+ */
+static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *nr_cores)
+{
+	mutex_lock(&ne_cpu_pool.mutex);
+
+	*threads_per_core = ne_cpu_pool.avail_threads_per_core;
+	*nr_cores = ne_cpu_pool.nr_parent_vm_cores;
+
+	ne_cpu_pool.avail_threads_per_core = NULL;
+	ne_cpu_pool.nr_parent_vm_cores = 0;
+	ne_cpu_pool.nr_threads_per_core = 0;
+	ne_cpu_pool.numa_node = -1;
+
+	mutex_unlock(&ne_cpu_pool.mutex);
+}
+
 /**
  * ne_setup_cpu_pool() - Set the NE CPU pool after handling sanity checks such
  *			 as not sharing CPU cores with the primary / parent VM
@@ -174,7 +243,9 @@ static int ne_check_enclaves_created(void)
  *			 pool after the checks passed.
  * @ne_cpu_list:	The CPU list used for setting NE CPU pool.
  *
- * Context: Process context.
+ * Context: Process context. No driver lock may be held: remove_cpu() and
+ *	    add_cpu() take device_hotplug_lock. The pool mutex only guards the
+ *	    publish of the finished pool.
  * Return:
  * * 0 on success.
  * * Negative return value on failure.
@@ -186,14 +257,15 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 	cpumask_var_t cpu_pool;
 	unsigned int cpu_sibling = 0;
 	unsigned int i = 0;
+	unsigned int nr_parent_vm_cores = 0;
+	unsigned int nr_threads_per_core = 0;
 	int numa_node = -1;
 	int rc = -EINVAL;
+	cpumask_var_t *threads_per_core = NULL;
 
 	if (!zalloc_cpumask_var(&cpu_pool, GFP_KERNEL))
 		return -ENOMEM;
 
-	mutex_lock(&ne_cpu_pool.mutex);
-
 	rc = cpulist_parse(ne_cpu_list, cpu_pool);
 	if (rc < 0) {
 		pr_err("%s: Error in cpulist parse [rc=%d]\n", ne_misc_dev.name, rc);
@@ -293,20 +365,19 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 	/* Calculate the number of threads from a full CPU core. */
 	cpu = cpumask_any(cpu_pool);
 	for_each_cpu(cpu_sibling, topology_sibling_cpumask(cpu))
-		ne_cpu_pool.nr_threads_per_core++;
+		nr_threads_per_core++;
 
-	ne_cpu_pool.nr_parent_vm_cores = nr_cpu_ids / ne_cpu_pool.nr_threads_per_core;
+	nr_parent_vm_cores = nr_cpu_ids / nr_threads_per_core;
 
-	ne_cpu_pool.avail_threads_per_core = kzalloc_objs(*ne_cpu_pool.avail_threads_per_core,
-							  ne_cpu_pool.nr_parent_vm_cores);
-	if (!ne_cpu_pool.avail_threads_per_core) {
+	threads_per_core = kzalloc_objs(*threads_per_core, nr_parent_vm_cores);
+	if (!threads_per_core) {
 		rc = -ENOMEM;
 
 		goto free_pool_cpumask;
 	}
 
-	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
-		if (!zalloc_cpumask_var(&ne_cpu_pool.avail_threads_per_core[i], GFP_KERNEL)) {
+	for (i = 0; i < nr_parent_vm_cores; i++)
+		if (!zalloc_cpumask_var(&threads_per_core[i], GFP_KERNEL)) {
 			rc = -ENOMEM;
 
 			goto free_cores_cpumask;
@@ -318,16 +389,16 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 	 */
 	for_each_cpu(cpu, cpu_pool) {
 		core_id = topology_core_id(cpu);
-		if (core_id < 0 || core_id >= ne_cpu_pool.nr_parent_vm_cores) {
+		if (core_id < 0 || core_id >= nr_parent_vm_cores) {
 			pr_err("%s: Invalid core id  %d for CPU %d\n",
 			       ne_misc_dev.name, core_id, cpu);
 
 			rc = -EINVAL;
 
-			goto clear_cpumask;
+			goto free_cores_cpumask;
 		}
 
-		cpumask_set_cpu(cpu, ne_cpu_pool.avail_threads_per_core[core_id]);
+		cpumask_set_cpu(cpu, threads_per_core[core_id]);
 	}
 
 	/*
@@ -352,6 +423,11 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 	free_cpumask_var(cpu_pool);
 
+	mutex_lock(&ne_cpu_pool.mutex);
+
+	ne_cpu_pool.avail_threads_per_core = threads_per_core;
+	ne_cpu_pool.nr_parent_vm_cores = nr_parent_vm_cores;
+	ne_cpu_pool.nr_threads_per_core = nr_threads_per_core;
 	ne_cpu_pool.numa_node = numa_node;
 
 	mutex_unlock(&ne_cpu_pool.mutex);
@@ -361,19 +437,10 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 online_cpus:
 	for_each_cpu(cpu, cpu_pool)
 		add_cpu(cpu);
-clear_cpumask:
-	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
-		cpumask_clear(ne_cpu_pool.avail_threads_per_core[i]);
 free_cores_cpumask:
-	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
-		free_cpumask_var(ne_cpu_pool.avail_threads_per_core[i]);
-	kfree(ne_cpu_pool.avail_threads_per_core);
+	ne_free_core_slots(threads_per_core, nr_parent_vm_cores);
 free_pool_cpumask:
 	free_cpumask_var(cpu_pool);
-	ne_cpu_pool.nr_parent_vm_cores = 0;
-	ne_cpu_pool.nr_threads_per_core = 0;
-	ne_cpu_pool.numa_node = -1;
-	mutex_unlock(&ne_cpu_pool.mutex);
 
 	return rc;
 }
@@ -383,41 +450,22 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
  *			    CPU pool.
  * @void:	No parameters provided.
  *
- * Context: Process context.
+ * Context: Process context. No driver lock may be held: add_cpu() takes
+ *	    device_hotplug_lock.
  */
 static void ne_teardown_cpu_pool(void)
 {
-	unsigned int cpu = 0;
-	unsigned int i = 0;
-	int rc = -EINVAL;
+	cpumask_var_t *threads_per_core = NULL;
+	unsigned int nr_cores = 0;
 
-	mutex_lock(&ne_cpu_pool.mutex);
-
-	if (!ne_cpu_pool.nr_parent_vm_cores) {
-		mutex_unlock(&ne_cpu_pool.mutex);
+	ne_detach_cpu_pool(&threads_per_core, &nr_cores);
 
+	if (!threads_per_core)
 		return;
-	}
 
-	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++) {
-		for_each_cpu(cpu, ne_cpu_pool.avail_threads_per_core[i]) {
-			rc = add_cpu(cpu);
-			if (rc != 0)
-				pr_err("%s: CPU %d is not onlined [rc=%d]\n",
-				       ne_misc_dev.name, cpu, rc);
-		}
-
-		cpumask_clear(ne_cpu_pool.avail_threads_per_core[i]);
+	ne_online_core_slots(threads_per_core, nr_cores);
 
-		free_cpumask_var(ne_cpu_pool.avail_threads_per_core[i]);
-	}
-
-	kfree(ne_cpu_pool.avail_threads_per_core);
-	ne_cpu_pool.nr_parent_vm_cores = 0;
-	ne_cpu_pool.nr_threads_per_core = 0;
-	ne_cpu_pool.numa_node = -1;
-
-	mutex_unlock(&ne_cpu_pool.mutex);
+	ne_free_core_slots(threads_per_core, nr_cores);
 }
 
 /**
-- 
2.47.1


