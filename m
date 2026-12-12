Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 689ED606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=o2OOx6Th
Received: by kanga.kvack.org (Postfix)
	id 6D64F6B05C4; Sat, 12 Dec 2026 06:25:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6AE0F6B05D2; Sat, 12 Dec 2026 06:25:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C4566B05D3; Sat, 12 Dec 2026 06:25:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 310D16B05C4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:25:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AC09A40C8C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:25:11 +0000 (UTC)
X-FDA: 85535099622.26.DF9D848
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6A16E2000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:25:09 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=o2OOx6Th;
	spf=pass (imf03.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.34.181.151 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074709;
	b=pXQu4ssavTI8U2+KYWj7dacWl+gyuPXC+E6f10u6hSK8TMnUdJPQUVugVZgs9VioG1bbb/
	FnL//BvFT1IhFzqL2wsbRQcZOkvt7wNy6xBl1Vn1r5pk9103LKeqwdzHYiqIVLENZDcyUy
	mYBFY4NNG7GUmdMrA4vmRaivImqeb0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074709;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1x5PZUdlgnyztVHDnWrJ5FCBbLNmnK0GXQKiAtfrp1E=;
	b=Ac/1DCscnnyxnsgkY262F5Yr0povwZzoguAiqKflliS7gWjvZUGML/XpETP8JGB6Nj0kRV
	cy8hoM45sbbqPV5KsJEMfVeQr8i/d95vXy7vQLp8rQLBFrigwfsWXKl0FjpFL2jO15cfTy
	GKcF7PXIGu65Pbpa6EHtXC1JlinjYKI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=o2OOx6Th;
	spf=pass (imf03.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.34.181.151 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074709; x=1828610709;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1x5PZUdlgnyztVHDnWrJ5FCBbLNmnK0GXQKiAtfrp1E=;
  b=o2OOx6ThS+g2lYroXzlwcqx47BWuFtSFEZIIKLc7WCfHCtvvV/b8I2Me
   S4ki6naRmuAz5FTW1XnUrBIbMAhYQhaklKMfeAeFRzj7Bf20I8D0ZF4AB
   Ud5vY/mg6hWG3LPqVcYVsYhnN9bH18zppiJJ033F805oqF1atkQAB4d9r
   UkkWFw7MFqf0TQ6dWXidrk1d8Ygps50rOowg42A+17ovsKRU/Fxc5U/yf
   TUP7CVbR/qLAGDmQZWsbSs4uCbLDhuHvUSaxlAsQTVsYN+D8Kv8Z1wo/h
   WcRNE3PpkBAew6tbsmoIOdu4Cxv+R8MaKNbEJwC1UkeEW8yXT+5mCY0g6
   A==;
X-CSE-ConnectionGUID: QcZ7pfJmTzmqqQDtiYnimA==
X-CSE-MsgGUID: FVL4GzjeTnaxep7kgmjKPw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36738491"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:25:06 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:18298]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id c1600af5-f92c-4bff-b04a-6d46f1f37a60; Sat, 12 Dec 2026 11:25:06 +0000 (UTC)
X-Farcaster-Flow-ID: c1600af5-f92c-4bff-b04a-6d46f1f37a60
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:25:05 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:25:02 +0000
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
Subject: [PATCH v3 18/23] nitro_enclaves: Free the CPU pool that ne_exit() does not see
Date: Sat, 12 Dec 2026 11:14:08 +0000
Message-ID: <96d1f6fe5c3d3760483cf3f189fff07c0241f96c.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6A16E2000C
X-Stat-Signature: r1q8fdqwot8njzn89cswadzq96oshrp1
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074709-467293
X-HE-Meta: U2FsdGVkX1+b9BKg/ON4ZsgEH4wQYO9jvoenOhTjaoCGlmvaetlPZ9Cwoyf1qsczih62RFVxVzWKxl1YdMceWT6xc9OrBDr2W+GPbDUHu3EhzduRzCdJEqKUBMofG6eshpnsXLt8qH1+hEBEIh/lbHGYTvv6Ts3FxA6dUyiYIvbzQ/dBD8diS5U4N5iVk3i9IYN0I57JDpQySiKoUkiP456tn3oAzNejbvotz4dRKMUWo05gagX58OQ0bHKyrRWO7BATA7OIGZZd0DsguJxqeCLfjJMVSIa8WysHNTgwqYoi0IfuPXoejpK6R6jA9iyLdE5/8nNy7v1GcZaUTQ1H5UxmUDhOQuQV9/TVo7Ub/L8Kqs/jrnLCNv78jsidG0o8CHDSG2oABDBuNbgw/sDPFCUgU9pWWo9qt0NzEvYTQWwvdnZnA4469X2a6wYCwAlF+Npm+yRZH2q+nEo8leP9Drl3FKm0jCh/gRGOIRsGiD9J91+frk3v81SfooTqEgB5g+pWkH7dyAHj69W1rJpPHTMgMHjyK1NNVCEU2ziacvsY7+da5PVy/X6KNMAXC+sFjhMfdY777vANbNlRgYit55jrNkbC0xgqsiPj/TEnn/N7DF/8xK8/GtNidAUbv5AAOPpM/lpoqn4jsz7FXNDNtLEWzvx7fdmcM1d/kaAsrIVd8Q43z/KyCesyERHo/2cOGihxEoCZRYzZbWvI1G9vbbOc1MnvJ0uwjQoQ+oYY4RvAozqgiSr6C7Flf8jYj2R5xKzkJ+tB5730/hyDw9BvdoH6kEOQBUHjaF5kUJg//D6Keknn3EDuP7mBtyUcCBp1yj0IZXg9GnNg1C5aJsdi56CKV02GtWR+axKxIWtK34QdLWhtt2KTebf/PMkNIEQRlw+4uYgv7Ix/LSJzAvUkiARcXUveOuom4hN8HVPS37WfmRCtX88zn3KJ2YagHknlDeCSvEtC9H1VurOU8e8
 gVTDJjwy
 LYo6/X4fQdEyxBZhgulIzjJwEgyEnOkmDFJ4pKOOkoj+mrTZmc0ilWWUHT+rp7YrPdXDugK3NKs+zXQXjCI20i79fLRFKqbF1kt7/92jjNr64WDiO82SHOzl9dH55RhmKqAaURNmNvDX+POSxDWHkm53bAzcSwGI0E5lskZvsPTDe5Mlh+EaNxdNi/jVi2gCVucZt8L9gPuMLGrhsFolxGFOi/NZHE68L9+zM7LRtevfYTNASu1Nc3qVRsV0nZxEysWg0LVXunPchIN1a9SFtB7wgkDfBklNJos+WvuINpGQ+CzJvO1LEeTb/YUSVs6RgY40/eZ7xhok7ugoRJlE8HZl6J2uXqGzQr//wQJDXJ2kDM0nqHvBdp/v4gpDraguwJtxeNsRdtnk0NRQHmSkrgalNg08+e5zWZv8ypwe3mYIhzYZdGeIcFbvCpQEK54f5fVM998cICK/RQhchicqoREBWf5LuZItSAY2IPQrJnLho7qOJ49SIi58PT5YkoiZPFUoOsP92OlMO+bGoygO4WDWQyZcOAZI9ZJOqCxQs15Zt76dffp2ESbtNksf83KsBfHVaO6oAIa3ursYC9DMksseS8WunVhF29QGb/VBvEr0ALACk+sz5hBizGNqd8KM7ldA3Bh2PCYRpx9rKnCCDkKnoQyApofk158B0mni1DxUK/pnHnB5BNswKauF1xLAFPs//+TwcaFo/KGSJ7kEGDuuQ58XRWEDJEo7l7URxPp15ZkZbu9WG3vBNC1qCcinF3mrigem3Wb4OpUYSAOH9AFwdF8ovbvUKCnTzef1PUTyY9iYH1IdZJgWwiALeyBe6QA3dze6s9+JH+JTidFoK/ZmypkyeSdSVeMOZ6btG6t2XGJpwE6yUA0QFwPAc0tBCbHvw6T1Dx/xpvYa9ZPoYRYC+z1TUC4QehALD/8LTT9m1CtRJpHdNOmkiDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the kernel command line carries nitro_enclaves.ne_cpus=, modprobe
passes that value to the module ahead of its own arguments. A
"modprobe nitro_enclaves ne_cpus=banana" then builds the pool from the
command line value and offlines its CPUs. The second value fails to
parse, which keeps that pool and aborts the load. ne_exit() does not run
for a failed load, so the pool stays allocated with its CPUs offline.
Every later modprobe fails with "CPU 2 is offline, has to be online to
get its metadata" until someone onlines the CPUs by hand. Any other load
failure after a pool was built ends the same way.

rmmod can leave a pool behind too. A write to the ne_cpus parameter
takes no reference on the module, so ne_exit() can tear down the pool
while the write is still offlining the CPUs of a new one. The write then
publishes its pool after the module tore down the old one.

The module loader calls the free callback of every parameter when a load
fails at or after the point where it parses the arguments. It also calls
it on unload, after removing the parameter files, which waits for any
write in progress and refuses new ones. Tear down the pool there.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 46d7e912bd7b8..1c701fd859402 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -86,10 +86,12 @@ struct ne_devs ne_devs = {
  * a kernel parameter e.g. if multiple sysfs files needed.
  */
 static int ne_set_kernel_param(const char *val, const struct kernel_param *kp);
+static void ne_free_kernel_param(void *arg);
 
 static const struct kernel_param_ops ne_cpu_pool_ops = {
 	.get	= param_get_string,
 	.set	= ne_set_kernel_param,
+	.free	= ne_free_kernel_param,
 };
 
 static char ne_cpus[NE_CPUS_SIZE];
@@ -591,6 +593,23 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	return rc;
 }
 
+/**
+ * ne_free_kernel_param() - Tear down the NE CPU pool when the module goes away.
+ * @arg:	The NE kernel parameter argument, unused.
+ *
+ * The module loader calls this when a load fails at or after argument
+ * parsing, and on unload once the parameter files are gone, so no write to
+ * the parameter can still be running. ne_exit() does not run for a failed
+ * load and can run while a write is still building a pool, so tear the pool
+ * down here too.
+ *
+ * Context: Process context. No driver lock may be held.
+ */
+static void ne_free_kernel_param(void *arg)
+{
+	ne_teardown_cpu_pool();
+}
+
 /**
  * ne_donated_cpu() - Check if the provided CPU is already used by the enclave.
  * @ne_enclave :	Private data associated with the current enclave.
-- 
2.47.1


