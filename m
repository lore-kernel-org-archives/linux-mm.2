Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37EE5606A32E
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=lFgdqqMy
Received: by kanga.kvack.org (Postfix)
	id 4859F6B05CB; Sat, 12 Dec 2026 06:22:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 436B36B05CC; Sat, 12 Dec 2026 06:22:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34D446B05CD; Sat, 12 Dec 2026 06:22:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1008A6B05CB
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:22:53 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4E8A8A8A7D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:22:52 +0000 (UTC)
X-FDA: 85535093784.08.BB560BE
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1710A1A000D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:22:49 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=lFgdqqMy;
	spf=pass (imf19.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 34.218.115.239 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074570;
	b=huLRUxU1c/njk9H+GE0s3QHhEjT5P7exWtBXfysK6Di/d7jDFdb5AoUvn9BBl7x5LxfcF5
	YLiGeMcagIc2g2Q04+HYxVvs4CaSk5rXHf0euSqx6bVclQJdYzvu5lkn+wNjWjKNx5zn++
	o9A0iEYBJFJerUTBWIGJI0CjCl6H2UI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074570;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KE7zR7QRf6KvGwnkfN0iNBNSEgj8PxRqyd4p7bVDq/4=;
	b=RSqTxaorjAhijodlQy3uq2/6RqNmPUjdt3kjMe9Nnbg7RQIjrY+0IezGxyCi2Uz8BXDG1u
	UL24uXTCRr1l65RTxNdkHMq36WkeSn2ZMoP+cbEme83h61Booe7d7UbH0IkxZbBbFKU6wH
	YC4IN9xLE7dBlDeWKbfZ3dRY1SMp7d8=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=lFgdqqMy;
	spf=pass (imf19.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 34.218.115.239 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074570; x=1828610570;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KE7zR7QRf6KvGwnkfN0iNBNSEgj8PxRqyd4p7bVDq/4=;
  b=lFgdqqMyyzY93fBQgbvqvB283X3In/TcV1MNQZkPRfSJx+/GNss/BbZZ
   JRBfLF4WcD/tdN1VYlVBssBGYvD+oCGTGT/cuRk/eDAs1IlHC+y5sJ4yL
   G5IkmjNI6GbO00LBOZs+HJLbCCY8Nqu817C18U12onpvtwGQMtRtF55yr
   R6NCdJCNYv4xUU6vyUmAjj+lzeBELeEEtNP9axqiYv6bmBZ/B/VDqIUae
   0oNNfLM4+GmLHaJsujtp9t9P3xL9ZOikoruzkobA6KL5ZpFsYDBa3dGXv
   uxMfkYLHJYpwoKuuc4YVRwRsn8m7VZV8JqvYyglqO//dRs1wpZc/sYTbc
   g==;
X-CSE-ConnectionGUID: WW/SWgvXSKOjTuGKZN1PNw==
X-CSE-MsgGUID: opVfJG5SSQWtjjJvpwhxwQ==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36560476"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:22:46 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:5476]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 0eaf5760-8605-4726-bc37-a7e73b86f438; Sat, 12 Dec 2026 11:22:46 +0000 (UTC)
X-Farcaster-Flow-ID: 0eaf5760-8605-4726-bc37-a7e73b86f438
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:45 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:42 +0000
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
Subject: [PATCH v3 14/23] nitro_enclaves: Keep the CPU pool when the new CPU list does not parse
Date: Sat, 12 Dec 2026 11:14:04 +0000
Message-ID: <81e609b83ba66c8f5084c1241cad20a3c966d29a.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: z3hi31y1atxmwc4xuba4xeefmyjw9qka
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1710A1A000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797074569-670234
X-HE-Meta: U2FsdGVkX19r6l/k4PI+9kjUgDo2T/B0ctkVhuK8DWsNujU9KvJJLgQbCCzeDlQlOdFI5f0on5zRtOvcoqBDjXmhsGu1xIsI9VO5z3P5My1Ax7GgZU1ZXar+CccDx4Ch7a9FxvXz3g5wbBtY/l3IuaTDSI0E4oevS8fNCa/qUA5W90EPfXHpz6QpArkzhnPMqhj9UYi1QtrHM7MHWm82n9RaAOnn3cDM6d+g3QcEaFSChDdkaL6g4bUQnS348hz1PvpBa0JGdfr6Qiv8xzmU9KIhc9qoDhkqBX7EwPDc4N9yMtw/646YIYlJzL2XzaVTeTvzWrdgpgrHXEki4yVZRc0rc0rFbd78vFNUw/K/qp+N/FbDrod/Uhcb7sqhzsFUKqJYF2KuxbP549i/rAMQOzcMz1C70QFa7TYqQQgu6X9AWNEwTknbCPTeTAiuDE4Ba3xruatd48/VYqpCFJuCKw60di9qE51nQtw/ccMkKTrgv69LEwKpG/d+aWvqXuwaStOE0JPPt9kV3+UxkDXaUBbfHnP0Y9CSp4h+wRh//w5PuFxzCPG5rNAvZJIeITjPT514VwqMyNHHYC4FFp03nLWXP1OvVNhZ9jnjNsdU6tAA7xu0nE1txjOV8TAy/WySzv8qtOke2nSGxcwqGDn8SeL/b+GCK/GNnTH/Xhc4w7FVKVQ+Ykihn5kVSp8FlU4qHD5MYzZt70RXHDHARWavYoOLJOEfrG9gkeEgJxKlQZkkreqhOhl+7Ugt+efPLJ9OrICjjJg1MfxJiWlDBkzvYhPkM4hTtn+/1kQQSgVoyo/FGGSEGI5OZux+uH8tJtCjp1RC0sG59oPKMMuime2hzRiiz4xFNZeKKe+9I2HeIRWWJmliCjZC04nQ+NDkj30JX8tDXDV3NaA7XqRVt8yUyElQS0LWDTxqECz+nqCek4CJszwRw6MREmPHVggtBBYBFjD+P7ZV/M/oua4EIUM
 WXKxXhuA
 BFyQILUI/8Q5nqMarh0/S2Apbv8Ivm5TD5nD20w2/nLuLNGUK6Ev8xyxXYkSOiG3lcpGcZpQe0Ox5eDD+QFoUPG07bRsebOWVfYed9YQNFzJqSCRaJqr4ZP8dk4tnubuv7gwg2RCKjB1rXTGbapqH+5LfNMNj7SYNqp06QhrZsswXb1zIIrltyyuyfz2NH4bII8R6t4BF1u3K+cyBV8nHKLAk6SBbLDO7bPC79Tb+E2oxtfn0nYIrDHUSAzQi1Fk1O4h9T6fiaPnGIn7X1oy5oEv2+L1rbj3WMAuD+vREiV2GgvG26qRfG4NoujwdGzUuYF7ByRweyoI320A2u9pQ2wc/IdkRb+4TDv2GD515B97tC49n7lYQldi+1r2QKuPCI/5qLCq3xNLpYc5HBDnM3A5tbwfqoARRblxBD4IghyUWtoUOfOTIr5M2FUZHOqx92poCEDO98v7JUmBmb5F6PWbYnNh6WdmX32XAxo/x2ejqmpyscP0vc1r1p6Zfn7qRuJ2dyMImRinzBumUcaA+AHYGHbaZcFnb4Hltf16eUxJfpV47fnR8Oa8smIjLZ1V32QiA9Fj5CrGcQMwhWY1SCn4Oi2uyBJ1ZVocIPeRiWEp5T7wqahq30Kl8iOdbTF67QaHx2kEfDsPJvQJVkUHzkMN3lAAtESvwryWd2IXLybsnsXvXeZp+vy19/3OwPL3oeeIjyW+SW5i0EjguEcGk1o9q5LDapAcYZH8AA26gHHr1BNKYBiypy/Av6crvsQHBoqowEVrYsP/cXTh4npQfZWLYoBJyLRZ/Jr80GuyCadmtabKnM/1sCfb3n8FAmG+EfsbL89hJ6bqiA2F6mFzf9K4Kr15CrH6HjlizsHqVPlLR49DMdjG4veDC7PhVsu0+Y6WJ/xEfdacrfKg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An admin who mistypes a CPU list into ne_cpus loses the pool that was
there, because ne_set_kernel_param() tears the pool down before
ne_setup_cpu_pool() parses the new value. The write fails, but the
pool's CPUs come back online and ne_cpus reads empty.

A list that parses but does not fit the 512 byte ne_cpus buffer fails
the same way, only later: param_set_copystring() refuses it at the end
of the replace, after the new pool is already in place, and the
teardown that follows destroys a pool a new enclave may already have
drawn threads from. A sysfs write takes a page, and a list of
single-CPU entries for 128 CPUs is over 600 bytes, so a valid list can
reach this.

Parse the list and check its length before the teardown and pass the
mask down. The other checks stay after the teardown, because they want
every CPU of the list online, and a list that extends the current pool
names offline CPUs.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Refuse a list that does not fit ne_cpus before replacing the pool

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 77 ++++++++++++++---------
 1 file changed, 46 insertions(+), 31 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 03a1d066e366f..703b92e5d0d68 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -212,7 +212,7 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  *			 or not using CPU 0, which should remain available for
  *			 the primary / parent VM. Offline the CPUs from the
  *			 pool after the checks passed.
- * @ne_cpu_list:	The CPU list used for setting NE CPU pool.
+ * @cpu_pool:	The CPU mask used for setting NE CPU pool.
  *
  * Context: Process context. No driver lock may be held: remove_cpu() and
  *	    add_cpu() take device_hotplug_lock. The pool mutex only guards the
@@ -221,11 +221,10 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  * * 0 on success.
  * * Negative return value on failure.
  */
-static int ne_setup_cpu_pool(const char *ne_cpu_list)
+static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 {
 	int core_id = -1;
 	unsigned int cpu = 0;
-	cpumask_var_t cpu_pool;
 	unsigned int cpu_sibling = 0;
 	unsigned int i = 0;
 	unsigned int nr_parent_vm_cores = 0;
@@ -234,23 +233,13 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 	int rc = -EINVAL;
 	cpumask_var_t *threads_per_core = NULL;
 
-	if (!zalloc_cpumask_var(&cpu_pool, GFP_KERNEL))
-		return -ENOMEM;
-
-	rc = cpulist_parse(ne_cpu_list, cpu_pool);
-	if (rc < 0) {
-		pr_err("%s: Error in cpulist parse [rc=%d]\n", ne_misc_dev.name, rc);
-
-		goto free_pool_cpumask;
-	}
-
 	cpu = cpumask_any(cpu_pool);
 	if (cpu >= nr_cpu_ids) {
 		pr_err("%s: No CPUs available in CPU pool\n", ne_misc_dev.name);
 
 		rc = -EINVAL;
 
-		goto free_pool_cpumask;
+		goto free_cores_cpumask;
 	}
 
 	/*
@@ -264,7 +253,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 			rc = -EINVAL;
 
-			goto free_pool_cpumask;
+			goto free_cores_cpumask;
 		}
 
 	/*
@@ -279,7 +268,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 				rc = -EINVAL;
 
-				goto free_pool_cpumask;
+				goto free_cores_cpumask;
 			}
 		} else {
 			if (numa_node != cpu_to_node(cpu)) {
@@ -288,7 +277,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 				rc = -EINVAL;
 
-				goto free_pool_cpumask;
+				goto free_cores_cpumask;
 			}
 		}
 
@@ -301,7 +290,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 		rc = -EINVAL;
 
-		goto free_pool_cpumask;
+		goto free_cores_cpumask;
 	}
 
 	for_each_cpu(cpu_sibling, topology_sibling_cpumask(0)) {
@@ -311,7 +300,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 			rc = -EINVAL;
 
-			goto free_pool_cpumask;
+			goto free_cores_cpumask;
 		}
 	}
 
@@ -328,7 +317,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 				rc = -EINVAL;
 
-				goto free_pool_cpumask;
+				goto free_cores_cpumask;
 			}
 		}
 	}
@@ -344,7 +333,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 	if (!threads_per_core) {
 		rc = -ENOMEM;
 
-		goto free_pool_cpumask;
+		goto free_cores_cpumask;
 	}
 
 	for (i = 0; i < nr_parent_vm_cores; i++)
@@ -395,8 +384,6 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 		}
 	}
 
-	free_cpumask_var(cpu_pool);
-
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	ne_cpu_pool.avail_threads_per_core = threads_per_core;
@@ -413,8 +400,6 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 		add_cpu(cpu);
 free_cores_cpumask:
 	ne_free_core_slots(threads_per_core, nr_parent_vm_cores);
-free_pool_cpumask:
-	free_cpumask_var(cpu_pool);
 
 	return rc;
 }
@@ -455,6 +440,7 @@ static void ne_teardown_cpu_pool(void)
 static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 {
 	char error_val[] = "";
+	cpumask_var_t cpu_pool;
 	struct ne_pci_dev *ne_pci_dev = NULL;
 	cpumask_var_t *threads_per_core = NULL;
 	unsigned int nr_cores = 0;
@@ -463,9 +449,12 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
+	if (!zalloc_cpumask_var(&cpu_pool, GFP_KERNEL))
+		return -ENOMEM;
+
 	rc = down_read_killable(&ne_devs.lock);
 	if (rc)
-		return rc;
+		goto free_cpumask;
 
 	ne_pci_dev = ne_devs.ne_pci_dev;
 
@@ -490,6 +479,31 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 		goto unlock;
 	}
 
+	/*
+	 * Refuse a list the parameter buffer cannot hold before the detach
+	 * below, so that the copy at the end of the replace cannot fail
+	 * once the new pool is in place.
+	 */
+	if (strlen(val) >= NE_CPUS_SIZE) {
+		pr_err("%s: The CPU list does not fit ne_cpus\n", ne_misc_dev.name);
+
+		rc = -ENOSPC;
+
+		goto unlock;
+	}
+
+	/*
+	 * Parse the list before the detach below takes the pool out of the
+	 * driver's view, so that a value that does not parse leaves it in
+	 * place.
+	 */
+	rc = cpulist_parse(val, cpu_pool);
+	if (rc < 0) {
+		pr_err("%s: Error in cpulist parse [rc=%d]\n", ne_misc_dev.name, rc);
+
+		goto unlock;
+	}
+
 	/*
 	 * Take the pool out of the driver's view while the enclave list is
 	 * still locked, so an enclave created once the locks drop sees no pool
@@ -511,13 +525,13 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 		ne_free_core_slots(threads_per_core, nr_cores);
 	}
 
-	rc = ne_setup_cpu_pool(val);
+	rc = ne_setup_cpu_pool(cpu_pool);
 	if (rc < 0) {
 		pr_err("%s: Error in setup CPU pool [rc=%d]\n", ne_misc_dev.name, rc);
 
 		param_set_copystring(error_val, kp);
 
-		return rc;
+		goto free_cpumask;
 	}
 
 	rc = param_set_copystring(val, kp);
@@ -527,11 +541,9 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 		ne_teardown_cpu_pool();
 
 		param_set_copystring(error_val, kp);
-
-		return rc;
 	}
 
-	return 0;
+	goto free_cpumask;
 
 unlock:
 	if (ne_pci_dev)
@@ -540,6 +552,9 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 unlock_devs:
 	up_read(&ne_devs.lock);
 
+free_cpumask:
+	free_cpumask_var(cpu_pool);
+
 	return rc;
 }
 
-- 
2.47.1


