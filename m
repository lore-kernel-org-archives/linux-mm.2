Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F5D7606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AqBr+SqJ
Received: by kanga.kvack.org (Postfix)
	id 26A456B05C9; Sun, 29 Nov 2026 13:30:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 240FD6B05CA; Sun, 29 Nov 2026 13:30:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 109366B05CB; Sun, 29 Nov 2026 13:30:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D9EEB6B05C9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:30:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1EF591608CE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:30:13 +0000 (UTC)
X-FDA: 85488996306.20.9AB2A9B
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf25.hostedemail.com (Postfix) with ESMTP id CCD32A000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:30:10 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=AqBr+SqJ;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf25.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977011;
	b=oA5F1flKSGopX0He7wFfS+xz+NpnbmgjhAootM02XGdb+0ha3Gt5E+zosDlGfw+ZWZcp9m
	+Jw58yeM6yC+FvrOUi8RQpmqef53udQteCoPRZh9nTdb44/miLUTiMLxtbIDasFHuclY7m
	e3ldYna/78oh5E6Acd8fT6ZoJde09f4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QZKrFhiNp+wB/st/cCmB5Ri+7MS6FGl7ZeDRGALBK9c=;
	b=vxNfdFEeOc+F9szxcP3RFv1qgIqieBTbiez4G1vty2BUsjKTqBgvmVIneqOEYrHNyS+WO3
	xU+p4qnfARlIIA+1EfHiXqxt+xuz+dTyptc2e8ZmMhBXZ2mdM7My/gYr8/Ud62pnBWqZXk
	PLPf12MgSYdI7dsg3Tszlcoy0H2+tbQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=AqBr+SqJ;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf25.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977010; x=1827513010;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QZKrFhiNp+wB/st/cCmB5Ri+7MS6FGl7ZeDRGALBK9c=;
  b=AqBr+SqJ4PztmKooVLrUGhRO1PnCACBWI/6RqvWsFXvnIqz939YpzK6P
   b+tDAwJozZKtJe2SEBwH3p9J80rUrcFNBbZi1KclHpQLMfXVavtTSv3K/
   FnVNjaw+VB08EkxS7UweYpHR8MB65cVnasVYFr2EjcB5jwncJBdtNM+lM
   mw5Jnc26pU9mtMy7KPJuLsUFlMGxoUncf76/R4tgeIiYf0kaegg/8S4BZ
   seJk8Mg/qalyhUkqqjHuQOnXP7ZTP5i5MLgrBoCkv2AX6eczXsTc3ph/q
   +CsNTEipyLDF3ZqTLmpSgbqAhOxOuOd2rpQL63iex1WbCU7bpRx//XJAY
   A==;
X-CSE-ConnectionGUID: EM5Cvh5cQG2T7/3TwUYjuw==
X-CSE-MsgGUID: 6mPssrV4TTGkg+zobhwmXQ==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35204611"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:30:09 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.236:16675]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.218:2525] with esmtp (Farcaster)
 id 5b4d94ef-4108-4123-97b9-03f6c1bd52d8; Sun, 29 Nov 2026 18:30:09 +0000 (UTC)
X-Farcaster-Flow-ID: 5b4d94ef-4108-4123-97b9-03f6c1bd52d8
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:30:09 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:30:05 +0000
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
Subject: [PATCH v2 14/23] nitro_enclaves: Keep the CPU pool when the new CPU list does not parse
Date: Sun, 29 Nov 2026 18:21:43 +0000
Message-ID: <63a2d0304a163cc1ba4bae5f23d10f4c5a36af40.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Queue-Id: CCD32A000E
X-Stat-Signature: oex5kc6x14ep99htagz94zxdiuh4qr6h
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795977010-255078
X-HE-Meta: U2FsdGVkX1+U5e5D9VY0k85wjWQbwW+92FlhScC8IILxrM91Xe7HeuyVbLsON31wov6LG4R7NyA7F9lmtzcOd37uLFrj3jllNHGoDqB73wu5DTbO8fAdDv/22kTHdj6k+a0sQuJVpmWcfxu+J22krYlCayMSxGejlYuwPsOLT8NeZoGCiTzOlxSIRILhRZ6vpBJLuYJraJcmmih8pwBsK35hXkE1bNg/YBYjbVnYsS66Zjbpt7ddJ3ekakyrd+iOMYh14kiNhK+SDgZfNm9lGvl/eBb8ej7ZHDaQuMWo089nWrwJQxuw+lzMOmh8ZR7hlFwgfRrlB/a1XecaM3CDphed28CrufwMYxuZvQrEln5ILS626ODDHS+qjT3q77hQQHYeq/2fZkDzPLwQJU3vHDypx9dhpRGVxDhHdqCyfFMOOpWWqTRRVSXo98En2McS1aiURvi05QjJQNA/OJYePLFk/5zrH6F/88Zv4PViAp8f+xPEDhlAgmxRGeHqsHR2C0i4XYGIavMWfwvFB1L/tmXpAPtGKeuA1W23GZzMAuOlSdI8rCw+uw/uRMpTqRga3ABN6UV4GwgUFU7amTtyzebFnTkUELHq7g63yhwBTdFJRCy7eel/d2l5lADPfdsLi8EJyH8nw8KyM2LwMOmx2drDYKlcRGX3/J+3Hj7SCSwO5xg/EwnfN50VK9DY0FejkIY232VKmdoX+s7w8Zo3NEU04OnIGZ43uhPTjmSJQ4YLtCMbjYFxIoalHePkRyOEg3Sw+92ZjYy4B6Q7LIH5h410vrC1Fz0U6UB7ONmnJ1jTeKM6jdIdaqJ1l6yfzTKGbcTFRqqE5j4hK/zXC4sCOzNSf/dljgfWi5hccyFFUfwtJiNNV3Xmmbo0p7EAr8yYUJE++QGbCFFPokMN9AwsWGy2NhkdGiU4gvNTE24AxEWNjNYugskqmzKsSR5mN81I8DeWaZCun9gM0V/SS+V
 /+xYlD8B
 NwFxvVwZAYuVB6z6C3tcFHX+3Qp8lf+8zzsSn7IPYgI9uI46UQBEO/rlTX1MeI/2auzBixMmPXlhpVdnMAc7ZrRGOjTifdq/P5lYzFpvjYCVAq56ni5EaZ6EqzdlpD0zjrO5ujvI0TNoD7wKG6dpv1tHZj4rUgsHTtyuCNG/0L4HHOIGMhwWaoMqxKaesCx1N3ExM/aYQvsLTL9lv/JeljQsY2CFavQDekpj3E3OHIYNPKMb1RTTY/Bwyv1x7aDyCvRqBj0R4f0gkUSVMX5s+4k21k4bMW1Voqpcredx0e2pCdyqj105459ARve77s+limwAFmTlg3Xnqvt5BjPOG/GikgptAym3tALmS0LMgjYHM3rC6rtUSdXRwWEXHrhOYcwCPKH2i/fIEO7lB8pjCyXKfoo0xjIAPuDDPova+QpMDZSxo47dssajA1cSKxhsS/4ZqVQsRrGoFKys7YBrX4r1Bt3eyDqnobLSBthg1jbxmk5bUemwXbCCT0Ure+gL8lzHjNKVgOkmcrLY4fgqQtRKZd1pgynOyr5mQ9OpupOUiNTMPHhwKZucuSwctXiqJzViGlJa+E5U6gOso5Ur6vZxG+8M3cEXcPbkirPh73dO+54ElmJtdyOy8i4RBhHKmhLrjN5C6PtSmVyNKUxU/wIQOnw8AD2JWUMfi8xBvk9Cy/CwR9j55g0NSAozPd4Q4IoPO+HEEwno4EVTDgMjJ+9FtxLvaIMoL6M9RuXwfYJsUC4rR9IgM4gpLy3YcICwTOSdpNtdy/R3Dikv4dCNqel/jBYUXlEbnBlb6c+JSbCXZhO3/3S7PZfe4uG1RtErk0JcsCSiEP/jzLcA8D2SwPY0NrvjjInQkDVTFx4asmAhMuzfVBa6JeGnDjG0oDUxnEQwllD6NfIMM92Q=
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
index 6db8cf5c80257..6efd55cfb6cb6 100644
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


