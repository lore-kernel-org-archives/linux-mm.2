Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4B7F606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=fAtJQDbe
Received: by kanga.kvack.org (Postfix)
	id DB5906B05D4; Sat, 12 Dec 2026 06:26:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8C906B05D5; Sat, 12 Dec 2026 06:26:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA2D86B05D6; Sat, 12 Dec 2026 06:26:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A118C6B05D4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:26:24 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1655B160C29
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:26:24 +0000 (UTC)
X-FDA: 85535102688.24.5D72350
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	by imf18.hostedemail.com (Postfix) with ESMTP id BDF401C000F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:26:20 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=fAtJQDbe;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf18.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074781;
	b=r6XyurP4ncMP92tGjNAQDQFw3thgDxalG4VjJMx1Q820quD5S8aLulmN5eeAu0OVZzvfV/
	iO/mL2QxmF4AuxWPYRcUHBRvLstRC9KqAsE7bAlD9N2Sn7tkgXKSj6WU/JydgAydODKhhb
	aIfOBrjpVuQNOReDJ2dnatwoYNsZG2U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074781;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SKTfu7wsjbxtaKKEzLGbjaTVKb1Hi6QjZdU7PjUvKqc=;
	b=ILCmyiUZH1PspLBY3v45CGYT4GHKmG5+x75CX+9yE1eq4dGf4zqqu2OXfNZOdrDBOcPxoV
	gPK5ZCCSTRZuMmauKxbebGnpkiU/XA05DFs7fB7ysyBg3PfXkELC/w0iqg6/s9dhbd4lhg
	vk565J91+duvVBaE9QDOY3IAEWloHQQ=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=fAtJQDbe;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf18.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074780; x=1828610780;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SKTfu7wsjbxtaKKEzLGbjaTVKb1Hi6QjZdU7PjUvKqc=;
  b=fAtJQDbeJIy+SG0O7UiPnen737vIZkBEnmEdfPUtimRwkefxkMTlFYbS
   YCIugXJcUoMvAyd+WM+z95EOKhHjxvtkYga95sFAodpXAwEx48b5cprwp
   nomfQAb0EJHNUcXQpaSGF3bhcRm0Pre54QA8Kxi17nVFt2gzQgLwctTEd
   ceRdOc+E/WXZSvdhoFQCCYsVwnXAtjn4LO05IN/unHRP9LhgOJLeHB5Jv
   XFjnmcxYoO6b+nVrxaZwmJyLwAS8e+dEjS3R0j1FbH18Arm5kyAhh0DDn
   gYH4af+G1sjQDV230czIgSGsiUkpDAWMNZuWwsAg4WqHI3ywWzjf/RzHK
   w==;
X-CSE-ConnectionGUID: Gv6j4MHsQc6Ko7G98XqKsg==
X-CSE-MsgGUID: Boezd3ajTAeNU/ftQj+U+g==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36655102"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:26:16 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:28472]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id ea42912d-9c59-4cae-b054-479e956fdca9; Sat, 12 Dec 2026 11:26:16 +0000 (UTC)
X-Farcaster-Flow-ID: ea42912d-9c59-4cae-b054-479e956fdca9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:26:15 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:26:12 +0000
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
Subject: [PATCH v3 20/23] nitro_enclaves: Set up the CPU pool under the CPU hotplug read lock
Date: Sat, 12 Dec 2026 11:14:10 +0000
Message-ID: <0a03a4bc024b21ea85e86998ce807dd931035e55.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: uhay13zx78jopxstnywck7qwkz5t8485
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BDF401C000F
X-HE-Tag: 1797074780-156258
X-HE-Meta: U2FsdGVkX19JKiBRIXv9RnH3UndOZDkvMuhHO5tq2Otj353Pik/zrUbFzkyPlB/FSmRuAnhrEBh2KmJotQNy0LxEYLE+IZnl+Ka3U8IIp0P+GkoRPi8lJgxq8DH0o4p/57oG1uJG54ImsZ5Zn1Snx1Qvj2AL1Ru/PwP5cgzI+n0ZDmMYbfhU/InPnZQyat2ZEcS5P4ChI1KG2Qg8kHtP3c3sEuyXEcZd7A79JI+Xt5VNWR+4h2S6GLby+qsrqpzNfZxfFLK+YBZMgrgX86OC45XIwglR5EO2rs2hBfHBMghtCKAkzQpTqTL5kQW7Ub/ise9/fgo9qYlNR3Wr9NkRJpiWo9KZPFNgz+jG9kR5p1SkgE88or9NmdKXOfzbmH14QVIJGqzOXDY95SJ15j3Ly4NOhRH9EALdwmk6SVRxVVTjgx078LhOKmkkkjjsvK9mSwRp+o3x0rLIpFPOC4JwasVKTe55VKzoGgrTq0KDX+llUmB2WrMo1BQZNi+zJZbxtQ+H6zGjlWdVQd2ZHWvhVR+zy5+Xs3iwyAGbX81WjX+OcUSMYThz4BrjYIe/2etEl4ynN2c6Kv2/Xpo1EMWBIWSb3UCVPVpcRIG/7rozQEgQd+oo1FPcZuyDhe6FpUYxRnW1x/VC1ii6jpze3tbE7av19ff5kvLmrIZe3QpsN9zP23kfewTOHC7D+uufS3yoUmMlYd9aPl0Qbrz2tWZ3akS7z8O2mYPlrgLn8dF9siKLauTH1eTwEfU4DgVPo1MJLrlpYUpzV72dfTVew2RTcO8K8yl52dQJrqEZmKRFE1yv/XsqlWgQL2yXDOdLHDC6tLC8dnXqE0wSjETudL1m1wKzuka4hD5M4DltYe0zsl4eepEUr+ytjHAJMWpARFM8W8X1FjHPjGRvhPNOq+Dj2+ONFcr5IxW/9a8jFYgj9JqhPuD5Wl/maDQX07Ew7Mkxv0a/2JDBDuw+Ueuqf9J
 sNH/m/Vj
 KN6SCqrpt5P18BDv3HStnRXa7hKg7Vx4BzILDMjJF8FAO0GuOdIauXmFLJGF0b7Fn0dQ0aEBQPDNvKDepuwwWW/qqMvEASp56AnPKXJmYmRBGtSDhOn0cnA06Mp6i6ltyBSCPIkC/JZjSkkn7iqx7GzDjraSz1FTVKvKO5/1OsGJMWdjEyV1al2ElDC6MVW2nsNj+E5jYgCBg0f9s6fOA5bTsAOVYHoHoyTOFe/6F5/JB3gdU1WoCPH5BHgtRPiOpMCec/9mfiMOZBf/KF+JCgs//w0Hu+epUYyhsOgm5WfeB58dJBqhBpCrj2edFGQQe0h3yEQs2qamCBZ8HX7f/3e1QtSZz3W8S8gEtRrqwjUzjd7AVdLy/7EHidVNH1Xq5WomhkdP0RSfBzrY2dbjLjNrXcu4m0NYb25xJoyKbxuw/3+UuYmnYMIwsoGCGdj01KHrSApOmQU3012j3pBOfkvj3j9VL+bxoYM4t0kqH+0+YqoI6joTAS1uXMBh1jn8tVSJwXceGX8ABDBGVwZxFv7YeotW0tiIUx0xvXpm2kuX41Y5AoQUXbCK2HLpUdZLwYWdKKgnLsLr258I6v/080yAUOIU3QuF+nfU//YmOJwnxcIEkhoQwU24fLg7sJFDWKt0zWpSbyUMv5Y4d7ttDi61sVYxLoLxM62Dq6EJo23doJs2OsewNFqpRUaRd7rAWXB1lshWt0GwuwwoT1XsTgH2QYShj8xYN9FNTyr1ONrnzGDOuC2GQJNspW+nuhIFGFLr3Aemj1y0SPR6xUkRN+/xgbQ9Emt3Dfyzak5j8IJHXSn7z8kbOpYoNV5FMItw/vneR9w0RXWfD6WVm2r+/3BhRItEOCW0bIpJHX0cTYzdWou8MEK3E4rNd7bB/Q/zeNezhlWRfK1o6Kt/yHZqNeFQu7jmbV7hem0g7/1mAjPT4IR+rzCnIQlWQxQ==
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
index b132abda3aaa1..cce72df61955c 100644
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


