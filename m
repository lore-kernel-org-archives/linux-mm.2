Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B24D606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=HF5omq0k
Received: by kanga.kvack.org (Postfix)
	id 7BA116B05BF; Sun, 29 Nov 2026 13:27:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7913E6B05C0; Sun, 29 Nov 2026 13:27:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A7E66B05C1; Sun, 29 Nov 2026 13:27:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 404706B05BF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:27:18 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B26361C41E1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:27:17 +0000 (UTC)
X-FDA: 85488988914.05.281D49A
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	by imf24.hostedemail.com (Postfix) with ESMTP id 61BAC18000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:27:15 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=HF5omq0k;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf24.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976835;
	b=TIY1pPv+MMdynZOGfWa+rDIIaZBwPYUmiYs86bsVAfOCz9jNuOmi7Yel/0uuSNY0KdXmqH
	0pWteXSu0Q3mAvBanf3QslQocTEB+SKVyEqZFhgbt4T18hTMJT+B+/lzuRPv6sXYOW961g
	Uxo5an59BNNbcEalzUGEfAHYOQGJC1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s2DPRmtXz7Z6doNg+oU8iXohKznu+QZr9saXZem8E+g=;
	b=63Gdip2UIxLXpRjNywbQVfF5jy6YCJb7xBP8EDqEYTaVnQzUVBPYPfstrqQqUm99httXXh
	qzqs66SiWMuFGWyb+ySvSlGPVY6sQwZWAek4+cSI1kq8ohii0ssOKNgqj1TnlUvm8nu2yP
	bwnQ//X7LJ1apqRiX2Seji8yNTNPpQQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=HF5omq0k;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf24.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976835; x=1827512835;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=s2DPRmtXz7Z6doNg+oU8iXohKznu+QZr9saXZem8E+g=;
  b=HF5omq0kAUuCiW8XOqlIWuR/sctFQijQ5VvdJbJa/tdCakb9pcxJR19L
   +PyuKSoMbwX1nAXZDM6cbs1W8VSosONV7I4LIIWqforKwu87PZcGKhF8A
   /oPMOGSQPp4cJaxy1Es5QLNEZhay864rXQMQESdTkWrj3hIxAFalHzG7T
   atZH8YBucOv/ebI26WyUVagHXEl6Mi5Z/Rx1ARhkENM3+PoXw3qhMuu94
   JzPbzcxZKldL2FSEBgI2oqf4mM/8bruCANAzl5ZwH+vPlWZGS7pxscbRX
   XhObwas9StODWhjuZ55BBzFiEff6ijYHlLNDB0nExhgOYQYUXybekoiC+
   w==;
X-CSE-ConnectionGUID: a+uOwK20RYufJ7Qty/s6Bw==
X-CSE-MsgGUID: +BKjhJKISGGxN3NXRxWSWw==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="34939926"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:27:14 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.178:29322]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id b19bdbd8-5dc0-43c2-aac1-9d8ce6f38c08; Sun, 29 Nov 2026 18:27:14 +0000 (UTC)
X-Farcaster-Flow-ID: b19bdbd8-5dc0-43c2-aac1-9d8ce6f38c08
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:27:13 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:27:10 +0000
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
Subject: [PATCH v2 09/23] nitro_enclaves: Online and offline pool CPUs with no pool lock held
Date: Sun, 29 Nov 2026 18:21:38 +0000
Message-ID: <f9fafd0af3caa71170b19cb857448359d9148f30.1795965038.git.graf@amazon.com>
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
X-Rspamd-Queue-Id: 61BAC18000E
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: dxjke9gyotw1xdzmb893xc5ydordta7f
X-HE-Tag: 1795976835-360712
X-HE-Meta: U2FsdGVkX187Dg+lV0Kpmr+DKNkuKvgE+s5RqYZjAVXiyeLNyqc11HZBrEKrXum6fgpayoTNMntllSXbHcLwBEA1SGCTLvte/Brncz49/7JrmyKyt3WvNTG/PLgcUpSD0h5Sm6nn3Rnhr9VlmeXeQoZyBv4IxwOyWpR1c5nBE+Z/M38h2GlctzK+UJZzbe+Wiv5d4iU8ofDODA4PG6QSe5XYfTv7viFK9i80Jcn3FKvAs/2shWLbD1J2aAKx8Kn33y3q46x811iVmpBRRDxOLh+dRJ4ho/SMPid0vqID1MRZ92Yw6k/YpxhqTdUYiLyJ6bAk7sQ36ZRD6xCi0uVu3zjU3BzzOlASGfIeyVeM60nnBn1gIQHEdgcidC74GYtHDcFuU8hF4ImXSEw4UNiO6dWhGJfBB7xirjpPmVLqGdgDHh82t0gw02zI70GOdGWrXM0GxsAGZknmTjTOql+ZKufKxLKOssl3yhCRhUCoY60aaj2HYAh28yAlmZxaje9yuqbNzcmH9oR/R7lhlJzNOoINV1ntEvTlYPkGe1J/xl0bkcSb8N/orDH9Kuxfw6Hz7FWLPRbSOd2K6VJ9Zl6kXhxx4i4lccJ1YBvF1LcgutDizvhS+pohPKlleKOKCCN6rAIobL7jy1yUSvZvCQ4638YmmVT6fOtmvo/N9d3K8hAIj6LyPWWDXKOOgMd7Q4QGquL2iR4vcn1cKtePdl/apOb8lNkg9x7QsnDn15kqT3fc23SOSDvCnFM4gZJizaoC6zl2CTJJ0NSPIWDf+0/kpCNUbK8wsdDjyM7o0GSOSpV4bx4IG/nJ4rXb7hyX5QUZvZxAu92snTLLjbaNILxfrK1DBiIKuTiU6y4/4xgtDchMcv6VNXAP2n3KaImILrz/3+hJlhayXItP8VjZJeT5LsR91myCu26QzgHpccds6yauvxkbSFFadaNVXvlJTqS3IqJyVHJHY2xEtaJen2L
 oxKWarTY
 WMAjqMqm5Owzq5vfQvpJVlJF02ovBEZl/WKVieuMrgv1ExRhwKSZJOf/Ooyv+rsbAlZwlkyKD8jrs7JJT8uZJnjt51GI30Z7ApVCeB3Iq0PfF8zH58znDKqK0TUBqTMZDeR5Nux5gZmGGdUH2YEOUqL4JvHsUR+v8cVf45gT7V1YYrRR/v8VwTRSBMChBIjEzDO/d/HH6EyiLDS+phZxZAEmyet8sSCBudYDILjC5tabw/DzqLXUAvDUQndwDCpVHath++tPqZSZcmmnRmAHoGVPt36ZEa0+RI5xoKbSkX2380MXIFBdtPMHXtnVmYORhoDcASAIG01sm7mk+WxwBjiVzHj5k3BsemyM2v4+66bfpDfkRErjsMMm6V6g6I7/PHoQbhgTjtJR2zdlFxAfsQqyGcIJ7fUkEZV1Naq7VQkhnbFfArRUHC3nROAcGfQ9O58dPzEuUd3FeUAQuJuPn0s7Q2rA9mEBUgg6viBTC4Iux6lKad93nbUrDuR5n4MiMtsBvWLNrGNAbZ/jeJrVOQK65YPR8tKhOwY0wUcaSHv35zx4f/Dn0yEOPvFrrQ5Ydee1O3nPiWXRsclSnjnKyD3/QKTsm+dVfA1+aUArin8/pB0mI7RXo62rwgJERyoRe1OdQYd8yYnYM2xt2ZyNQ7XLZpKyGIpIn3iVSh1sIwyDnpHUfF2pG7lgOKT3/MHNcWIyEa3dGbqWl6WRAmRGj5iwPlb2HB7lsNKD7tMGK0kkTQNDvtIs6VW2oX2mqT1iPsvYyRnf87VwC1yYiVhbzi61adQsclZTb795tvFwF0G+i1hk4gnCC3hRdkCMeFKQ5nGp3QfhNkHsqpJYXS3mM6qrWwYi9+THpci8xYREPIk/SqdON8dquKHOj8OoBs98INbaS0Zf81qPLnIYXieW1r/+kCGUnRSclVw4Niqd8owZjNJwydKFabGCP3g==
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
index 45ed6c3d89fdb..049ea089d0cb4 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -163,6 +163,75 @@ static bool ne_check_enclaves_created(void)
 	return ret;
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
@@ -171,7 +240,9 @@ static bool ne_check_enclaves_created(void)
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
@@ -183,14 +254,15 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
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
@@ -290,20 +362,19 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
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
@@ -315,16 +386,16 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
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
@@ -349,6 +420,11 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 	free_cpumask_var(cpu_pool);
 
+	mutex_lock(&ne_cpu_pool.mutex);
+
+	ne_cpu_pool.avail_threads_per_core = threads_per_core;
+	ne_cpu_pool.nr_parent_vm_cores = nr_parent_vm_cores;
+	ne_cpu_pool.nr_threads_per_core = nr_threads_per_core;
 	ne_cpu_pool.numa_node = numa_node;
 
 	mutex_unlock(&ne_cpu_pool.mutex);
@@ -358,19 +434,10 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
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
@@ -380,41 +447,22 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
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


