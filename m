Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 871FD606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YfdayDJR
Received: by kanga.kvack.org (Postfix)
	id 4AA2E6B05C8; Sat, 12 Dec 2026 06:21:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45B6F6B05C9; Sat, 12 Dec 2026 06:21:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3723E6B05CA; Sat, 12 Dec 2026 06:21:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 08A426B05C8
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:21:41 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 87644C0C23
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:21:39 +0000 (UTC)
X-FDA: 85535090718.19.799E2E3
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5B93FA000E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:21:37 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=YfdayDJR;
	spf=pass (imf25.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074497;
	b=1n0n0d5zvZL4K5JF5GtFiQJ0eULLZf0Dz428A5S6IdFx1EgBIGDXBHVSUb13yGqPOCQmh2
	Gl+ICR7qWvebGP8XptsrUr2bQLntj79c7uxQa3CBDC1Fl28k+CWbu2eLFszOS4LxGugGsK
	LhbrOA4CZ4qRh08OrPeOA/8W/fjRl58=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EBuCpx4qi0Rp99fwB79xEwqOZ1ApPoH48llexup3Oro=;
	b=Acwud3D3NGX2y8UlamFigZ6YTWxq7Pw817LF2ihwuoRLTikFiDKFyBfE4NVIZfz5PxIRie
	jO8fCHrUsrI84bxhlUkje/PuceywyetpVqq3+KYpXtqLDTto5lmCJUEac1HimlkFKEJlry
	OFQyxivWoTCc86y1N0+FIeKM2kzvU7s=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=YfdayDJR;
	spf=pass (imf25.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074497; x=1828610497;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=EBuCpx4qi0Rp99fwB79xEwqOZ1ApPoH48llexup3Oro=;
  b=YfdayDJRCMHWtHpxXMPlc1PjxQQgzEqYzefvQDKRZbDftQ4Fy7eub+K2
   zuYOT4efD9djjCOYJE+q+17BkKb6+s+DSLk8z3AlxPdj+Zl4rXQ5/LyoA
   V08SFEMqNi60jYDa0xkIY+/lHDCkFC2RIycngj/q6VrSKZ79SCtNONY/a
   EXBbh3RZJK6fhDdYwzAqionz5CCSGwcggoetXmgfx4MjFYmCj/n44u2aU
   iqvwsK12GkSKmHkzlxXPhkjMAVscfNlVyRjX7VEdRzd5uE1qxrP6hEeYN
   JR/7GjI1hL+NJp4yHNqqzWmAEoja6fmHFzE4vtBDoEKG4M+r/Fv+2SYMd
   A==;
X-CSE-ConnectionGUID: qS/KwwaUTNyDbi4smF3hxg==
X-CSE-MsgGUID: xYk5YQzvSWS1zhnMcbfaeg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36539029"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:21:36 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:18713]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id e617c713-e177-4d17-a670-75acad1e7040; Sat, 12 Dec 2026 11:21:36 +0000 (UTC)
X-Farcaster-Flow-ID: e617c713-e177-4d17-a670-75acad1e7040
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:21:35 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:21:32 +0000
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
Subject: [PATCH v3 12/23] nitro_enclaves: Do not return enclave threads to a replaced CPU pool
Date: Sat, 12 Dec 2026 11:14:02 +0000
Message-ID: <a919fc6f8427b391c65b57d51ea5c761a75b0d26.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Queue-Id: 5B93FA000E
X-Rspamd-Server: rspam03
X-Stat-Signature: sia79md69owrtrczp3iewhcbyb446oij
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074497-802297
X-HE-Meta: U2FsdGVkX19MjzTCekxwzcgy8ntORk7qVMbCQmiXzv8LDDTjdAekZU2bTuu0QxJVJ0OQrv1Fp6QBvkqhWZMsS9BM1Sapy6Y6+nKSHv5mM+CUqXwxrBUPRKelRStucN8N8vj5XQtJ0JMJRwr/WUpVTIWEidDRBFkqI/uSv3hDUiGuACqrEh7JesDBr+ZxSyeCU9632Ehwtme/o8IPrXRX6frm0NpX6ELKTZv2dpJZLW8tGP8T4kkPbA3xuODYBsYI9ir3szid60Um8x04/A8eRVtlwWD2p8fMw801VZpVCrzNy/IG3fV8Segt5SUVhSFYLuDRDbpOGRCvCqw5W5kk5K93n3vV/duYenZmHEq7Q5jwExVdjEVXDvwABEkWYWDAlYWytCNytTDOjIlyl6KGCiQNvAD25uwX9n3baDZ6CUKSBaaT91Ov4xYpLsBVLa/EPi1xChEB12uuKAE4IymNt1JTL90LN9LVEEHtUCp73sBykJ3tycjeddej5/1K/IQfmdds/GYUcGwg19zBa+c5DOvwiDcM58uHURgXg0oc1QOiz13qW350iuYRrCQzOybzG0wcxU7q/YV4VxucO6tWz17ZyVCItKITwMh/1iqplBrqdHwmbQ5k2T14yTUNA10hdhQp6UdkkJo2sRtP6oCRWDpsWG/aIoZNhAZCvXo2idWoWRgf38vttpVRsBse81rbEdRkUUz4F8gTVYUALl/kFbM8L1rFM2c7PGq/49G2jXfFpRGuA8jq0Gs3xWtl6MGiDkEbP2i/g6qLdy70LDUrHQIA7LKC3WWmsmiA9ERZrfgiYzv/3R8MPXXR8ulIOdk8yQX/4No5rFD0JCQHSWBtcw+QaB0aWi8c6KtsTiLHNWjCThJVYCcwJWlZ+i/EFpD54TeUm/oboQof+XbZq47FV9JFZ2TvPkZvBoFoad5SuesdnYiuRWDv7Ni7niYlU5IDpxlABMxF5hieJcEIkLt
 v29/hJqD
 QLGQ+TQQYwzlL5uhp+nETyT7fVH77DW+ht2NsG3ElFVKdmglMkRt5vq9CSiNyXPAsZcRqmJFhzkfKX3kB8yHS4l2+m3C33ffpVpb3pvr/ZubNKy8YTooITuBYve5YqguM5p9hH/PH9NDNb7JWYGexinLxYHjJvrRF8HauzPu2hNeaypKZ78XzTnBVIjvQbHDzikAiSgzhWThwRghbaMSmt1uyp5KnvyFmNMT/s9uMlu6SvGymICDvvL+xlgECjWFSXL6tiyx365dFl5UZ9lR2b1OFyRt1CXKTpK/sVVI9Ftbjn6jV1/Tw2+YSluxUv5iimysbkXOL2SbmyHbHA0jSm6KBP43kIJ5PrqD8u9nPWcOXPNdMDp7ORvykpbWCO9auOQZgFIAbJbv1QV1T4suGOf1reaGu6sFK4ruFdKRJLxD67uDufdrRqBU6rvRfnFz/YB+rw5kTV3MiAQzIPaL4PgaN9Wk58uUvP+KIDEUdr2RYaNDuhD4EW1BwA/M8yKZrLWzA98QzW2ISkMafoxTCRZn8OwYzIHaW+CvyI9r2V4UBbwlsM1IZDG2nUF7rtH4cATiZrRPS543pyxTrrATVaTFWdzVjTxuuZ340/QOLKnD3E+Z94lTc2YpNW+pM9LSrA/j5lgpDLWLmd3TH0HK8pMKWe0GbinvRz5pQ0Xz19AbxrmfBxEpB+BnIh1Z1Yj953VxfzY2VdOmiB+qFi9IAMtWr4GIPNlSJLFS9nRnuTXgeo5Dd4Z8fBrPDUM3XyLw+DHniQLJ5+0s1oHmS1V00/Ld2Mbyc7k5UKmjV50RNkTb1mWJjpvSOOZ8x6K/6f2hGeKO5OYCW2+it/9e83CV39NJjSfy+7fDOlooHwnN+ZEtU+Wg6Hi73i873ovcvQ5EximXo/TgYUZXDqGuGq3Krv3+Y8zOx9Qzm5IaDra7rB0Ac+bXXbHD4bFil9w==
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

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 93 +++++++++++++----------
 1 file changed, 53 insertions(+), 40 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 9582ebdd1e351..f25e69ef3479f 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -137,41 +137,6 @@ struct ne_phys_contig_mem_regions {
 	struct range  *regions;
 };
 
-/**
- * ne_check_enclaves_created() - Verify if at least one enclave has been created.
- * @void:	No parameters provided.
- *
- * Context: Process context.
- * Return:
- * * 1 if at least one enclave is created.
- * * 0 otherwise.
- * * Negative return value if a fatal signal interrupted the wait.
- */
-static int ne_check_enclaves_created(void)
-{
-	struct ne_pci_dev *ne_pci_dev = NULL;
-	int rc;
-
-	rc = down_read_killable(&ne_devs.lock);
-	if (rc)
-		return rc;
-
-	ne_pci_dev = ne_devs.ne_pci_dev;
-	if (ne_pci_dev) {
-		/* A release can hold the list mutex for as long as a slot free takes. */
-		rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
-		if (!rc) {
-			rc = !list_empty(&ne_pci_dev->enclaves_list);
-
-			mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
-		}
-	}
-
-	up_read(&ne_devs.lock);
-
-	return rc;
-}
-
 /**
  * ne_free_core_slots() - Free an array of cpumasks that holds the threads of
  *			  full CPU cores.
@@ -487,22 +452,61 @@ static void ne_teardown_cpu_pool(void)
 static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 {
 	char error_val[] = "";
+	struct ne_pci_dev *ne_pci_dev = NULL;
+	cpumask_var_t *threads_per_core = NULL;
+	unsigned int nr_cores = 0;
 	int rc = -EINVAL;
 
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
-	rc = ne_check_enclaves_created();
-	if (rc < 0)
+	rc = down_read_killable(&ne_devs.lock);
+	if (rc)
 		return rc;
 
-	if (rc) {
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
@@ -525,6 +529,15 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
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


