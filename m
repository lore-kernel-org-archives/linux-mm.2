Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E274A606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=PD1Ko/cZ
Received: by kanga.kvack.org (Postfix)
	id E80C16B05D1; Sun, 29 Nov 2026 13:33:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E310D6B05D2; Sun, 29 Nov 2026 13:33:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D20346B05D3; Sun, 29 Nov 2026 13:33:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9E6F36B05D1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:33:43 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2DF5DC08D2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:33:43 +0000 (UTC)
X-FDA: 85489005126.19.597E3DD
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	by imf28.hostedemail.com (Postfix) with ESMTP id 006A0C0009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:33:40 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="PD1Ko/cZ";
	spf=pass (imf28.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977221;
	b=pxKsbNndA3G2LdRpbwu9NVfBtwiwgfNJdW3aV/RtTAcRxY4/5hPSUaqGo95QP2jeSxXpOc
	Iy+kxJkndNTf2oDhQqkmY4PhguLFfpvvZqaeqjFSLFIGwO3pAZamilPGpMpafyXDV14Qq6
	sdtueBzG+UQNvQ4Rf8zc+w0Nk+ZHPV4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977221;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q/Un5OmS6aGksv4+r/rman+S8m4hdjQEFvVvVvSQMj0=;
	b=YC9q40tmFQr1+U0V/RU7qV38whggTKlcbMJbsszrcjZWl2KavmuKdtzLNy26GfDJuQDwSF
	i44sHoKNyddumXzX3VUKzG9teqVURLrr5PJ4NKIFYUukAc50rlMv6/QgyZ3HReWzkU5fv7
	69/+fkRkZJAqgV2zBC21HW0ZkvB86WM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="PD1Ko/cZ";
	spf=pass (imf28.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977221; x=1827513221;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=q/Un5OmS6aGksv4+r/rman+S8m4hdjQEFvVvVvSQMj0=;
  b=PD1Ko/cZK02Nu3+1g5YQYjTt5U+SHPh3e/aI5skT6fpQa4yQFwlLLD4z
   9JZjmw6PFK73oo3ngBZhRPPm69YrMsB/0zpQ6s+82VFmJ1BwtpPjFLTyq
   NuH1n5RjsQR52BwUZa9iHkbl3ohyw1VGMMlgAxT9awNlUHLrN5qRzORir
   5lDy4ym+tyon58Pc40KzC87z1s4Ah5BSFSJhqXKs+aw/s9dT8fGZsmm2X
   uV5IrYfnhnGr/b5atExJjYHlwwZ6rBs8FzTmobelSgUikb7QjtIJtkUAS
   1sY1mdAX2nNt3umC7Yrz45+emFg7f2HHqGI3pXPYruY1zND8Jb4XhEJgE
   w==;
X-CSE-ConnectionGUID: RZyKFvIjTH28goFml/Elvw==
X-CSE-MsgGUID: Mg7bgYi4T56Mzpbh2K/zow==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35140373"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:33:39 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.236:21055]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.230:2525] with esmtp (Farcaster)
 id 59f93640-e2e9-42c2-8ef2-229cad06dcd9; Sun, 29 Nov 2026 18:33:39 +0000 (UTC)
X-Farcaster-Flow-ID: 59f93640-e2e9-42c2-8ef2-229cad06dcd9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:33:38 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:33:35 +0000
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
Subject: [PATCH v2 20/23] nitro_enclaves: Set up the CPU pool under the CPU hotplug read lock
Date: Sun, 29 Nov 2026 18:21:49 +0000
Message-ID: <d10c56aea437f18e430a9d36cdbd74ae81a112cc.1795965039.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 006A0C0009
X-Stat-Signature: w5nyw9yh7fm85wcmcxi1y6a5b9q4fe1q
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795977220-526989
X-HE-Meta: U2FsdGVkX1/bQ2Mq1xhnp2hNs0bczfSYEZtayGc4+GiKD1+24DrgnfqVbbXr7csZT3Wv3Sf+GtV5bUo/jnwiXEQcb1UGVU7ssdvVufm3qs89yruqMjmDk1Lj1EyF5m12hmXKWq0kozt2GeAZnf53bgOmDUlA09wGsMLF6kdp6r01BiMMD0eBxfXsU1YLGfefQCwm4Og5eqFFi7jqDpAjXOdQHvPbtrGhG4X5CF0YfffCGWQUXp74uoIKGo1AiY8xc/rMa+5Wv9Y5OeHBd3x1fAUXFibeg8gwALkBymc0K+06N1sdTVXY/dJ+4n2z6/EOq51sFOrxCaoPG0P0FGE0o/dpDsYKLIAV/Xt6nQfaVIZ0cxMj3ZWu6D2iYdO+p+hhTgzukVKfpBbZF6WDJpki0avHbGaa7/mOTjPJczTabVuX2t68SXzATJYaRI+0+bFNS07SmJ5Li7i44QpgunY8X78pIRtNTJf380EVrcXCWvM3M+my2glPDQVWTOZUMTwHxC4Lrw0qvOh6owoSlj99GlKvvDR708GDw+ukeKWDsMZkjeyRuXtizY5VvsuiFK967PcbQ5usrwcuX22gSiE4PtOU/kPCuQ9FTKy3lY6EdstDI07xK6298Dl54QsyZfBO6uhA6HRS5yXmE3wnmjw+ylLTd4K2kkOSQnlTrzjpy7W/BpYPsuseLVWQyDZ7G7ynWG+Zrektf0xJGREbim0KsF79x0PyRrF9dadO1QnyP21nDAk1WzEtvN9985URsBtSwfuGQWL/3O+tqX2ZMJrVolSqUfjZERTdi8lTghWagfOHqz93qfSWCPnq9+iMwPlIz/TMfp0tT/Im74xnL0wyMRZzmqn/edM+hcbkVMbD2ZxERjfd7Ae5BDQVpjKrKZEBWqoj70yPyiA3ZbJY7Vd+Wsuir1NH0p4bZuGysCv1Ye6XUl4JVC9B4d7eEiFUqbkVN6svIDrXslTnq2w831R
 tHSVA3Ij
 RrQAyBM0nIYxKf2kAwf1pWMGfMJ/b1X7DlxlpP3xMh2Yo2W++wUy4y+yMIHu2RXgmpbIZpX/gGoUyXdg7kUs3DZs8nXYStWdjz+szXUJknMSn8LaZ1Q4hf90nI5IpDFfXVGT5KLyOvP3JeKC8JF6AYQR/BnHVEG7FesJqIsGyRdxVs+ENkRSRksb1JP8U0JXvQZRjruOzreAC60Osw3Z4cMGu25mQkEMRelcvimfu8tA+ZP6AcaUvmsDucqqE4JY3DHDu5ysDjVN8gzLZ0copRfRDDXwTaeL7v/rtKa6lMgnfBpUrqUNvSj7LhwDjxR3vYceYhA1uB1ax+9OAFuLMvoHeg0il1oUQ1qWrhJkyQH91CPBoXUI03JQG7hGDxRj1tP7gjTWRaNauYxzfVYDHQUxswwDYJvqTwWwGxGkeYfPvJRLbZE5sbny6a4c5YX37CMEEAvgJpSdUpDAb3ZD5p4yeYfIbDJj7tDuXniGr7f/lzQLd10/oA1p7itioeNhlJx/r4pJvzJWKZ3osRokvRXDCnpoOlt1tTAf9BKB7EG38dQjKBkCG1ANCz+nfgO+92Gddzn44U38VK348E3tCfCiV/q67V1WPHqF7SuPPyiVXhf4R6dQcEXWx03exGSnsi2ZboV8eDGByZJpbcWWD95Iav51AsJc5XAxOl0emg5/5XlWh4xUXphNHX2G0rmDrkRi6NsGDSYU0nh0OoYUPe3FAul8IJEoCIFsGpxuPpZDMUZpIHuu/mOndKzJnzxHTLSrTEcUj2sV5lcilYRKJ8n0IhZYxXHzfHDxDSqQIG/WHMBXdoJfAow/+wvcASX9DcYpKcAh+HMN2ZqfmWHkO1Fq55jD+RQYwjJNGVcyTpf2z6ZYhKrF2EVPFNpmpBVY/fAbTfeS3pGlMQMPUbUZiTNDvUpVS9RzKg/y4H0J1Pfvg8FYzN+1BAyHpIA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An admin who writes a CPU list to ne_cpus while a CPU goes offline can
get a pool built from the topology before and after that CPU went.
ne_setup_cpu_pool() reads cpu_is_offline(), cpu_to_node() and
topology_sibling_cpumask() for the list without the CPU hotplug lock.

Take cpus_read_lock() over those reads, and drop it before the CPUs are
offlined, because remove_cpu() takes the write side. The failure paths
before the drop share one cpus_read_unlock().

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Adapt to the pool setup that offlines the CPUs with no lock held
  - Unwind failures before the lock drop with one cpus_read_unlock()

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 31 +++++++++++++++++------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index ed7af30f69afa..7fc6b0bb5dbc6 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -226,6 +226,11 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  *			 pool after the checks passed.
  * @cpu_pool:	The CPU mask used for setting NE CPU pool.
  *
+ * The topology of the pool - online state, sibling masks, core ids - is read
+ * under the CPU hotplug read lock. The lock is dropped before the pool CPUs are
+ * offlined, because remove_cpu() takes the write side of the same percpu-rwsem.
+ * Nothing reads topology after the drop.
+ *
  * Context: Process context. No driver lock may be held: remove_cpu() and
  *	    add_cpu() take device_hotplug_lock. The pool mutex only guards the
  *	    publish of the finished pool.
@@ -245,13 +250,15 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	int rc = -EINVAL;
 	cpumask_var_t *threads_per_core = NULL;
 
+	cpus_read_lock();
+
 	cpu = cpumask_any(cpu_pool);
 	if (cpu >= nr_cpu_ids) {
 		pr_err("%s: No CPUs available in CPU pool\n", ne_misc_dev.name);
 
 		rc = -EINVAL;
 
-		goto free_cores_cpumask;
+		goto unlock_hotplug;
 	}
 
 	/*
@@ -265,7 +272,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 			rc = -EINVAL;
 
-			goto free_cores_cpumask;
+			goto unlock_hotplug;
 		}
 
 	/*
@@ -280,7 +287,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 				rc = -EINVAL;
 
-				goto free_cores_cpumask;
+				goto unlock_hotplug;
 			}
 		} else {
 			if (numa_node != cpu_to_node(cpu)) {
@@ -289,7 +296,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 				rc = -EINVAL;
 
-				goto free_cores_cpumask;
+				goto unlock_hotplug;
 			}
 		}
 
@@ -302,7 +309,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 		rc = -EINVAL;
 
-		goto free_cores_cpumask;
+		goto unlock_hotplug;
 	}
 
 	for_each_cpu(cpu_sibling, topology_sibling_cpumask(0)) {
@@ -312,7 +319,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 			rc = -EINVAL;
 
-			goto free_cores_cpumask;
+			goto unlock_hotplug;
 		}
 	}
 
@@ -329,7 +336,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 				rc = -EINVAL;
 
-				goto free_cores_cpumask;
+				goto unlock_hotplug;
 			}
 		}
 	}
@@ -345,7 +352,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	if (!threads_per_core) {
 		rc = -ENOMEM;
 
-		goto free_cores_cpumask;
+		goto unlock_hotplug;
 	}
 
 	for (i = 0; i < nr_parent_vm_cores; i++)
@@ -373,6 +380,8 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 		cpumask_set_cpu(cpu, threads_per_core[core_id]);
 	}
 
+	cpus_read_unlock();
+
 	/*
 	 * CPUs that are given to enclave(s) should not be considered online
 	 * by Linux anymore, as the hypervisor will degrade them to floating.
@@ -410,8 +419,14 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 online_cpus:
 	for_each_cpu(cpu, cpu_pool)
 		add_cpu(cpu);
+	ne_free_core_slots(threads_per_core, nr_parent_vm_cores);
+
+	return rc;
+
 free_cores_cpumask:
 	ne_free_core_slots(threads_per_core, nr_parent_vm_cores);
+unlock_hotplug:
+	cpus_read_unlock();
 
 	return rc;
 }
-- 
2.47.1


