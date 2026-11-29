Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 739A2606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Mnt+h82s
Received: by kanga.kvack.org (Postfix)
	id 863ED6B05B3; Sun, 29 Nov 2026 13:33:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 815366B05C8; Sun, 29 Nov 2026 13:33:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 704126B05D1; Sun, 29 Nov 2026 13:33:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 421F26B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:33:11 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BCDA540862
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:33:10 +0000 (UTC)
X-FDA: 85489003740.12.02DF479
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7D41420004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:33:08 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=Mnt+h82s;
	spf=pass (imf13.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977188;
	b=tQ6WoG/0Bhbwsy1YQVgNP1bPS2jteHLIxt8qybr6jibAoLwAothq99O40KggzErkdq/xA9
	lRwEZxlW3UMr9TiHq9b/SVYn2Dbp+GtMA48RJ17thyQmm5dm60xydQAZA7gmFI3kOYMsyS
	z/W5Yi4JCdp8jbyMkYAG9DsKeeoWZFo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UVjGlFjUY6ZQIbzE4AWGQ0rW1+s+FAnF3V5bb/c2kz8=;
	b=rYAB2fjj3TxRLZ8ydUOgR9gea4mUQOAnuhgKzrZIi5q+bApxTidzhgRxqPL3iHhE3rtQFl
	cWrYKYXtEAVdgWsp7phrH3Om8PZ22IqJpsSQZ5TvtEfFm1CdI8ZcEDdff6bxBKEuXQeztT
	E5/wrLiQLcIY8wmUUqz+ATi1HuNCZGU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=Mnt+h82s;
	spf=pass (imf13.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977188; x=1827513188;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UVjGlFjUY6ZQIbzE4AWGQ0rW1+s+FAnF3V5bb/c2kz8=;
  b=Mnt+h82s5DeKZGriJ9QXarflEKGOU8paxIR+pIhUDMJswUmmw1iJa3R6
   /9JXy0Ae0zkj2AUHkdV7HBIgX1pUOQjdeavtsSyElT1gcYSoX0ciYnahb
   xBgQMqGfibbivbUWk1QFDZlsUIo6QqwXfdDFr3JG4hPg0D045p2KS7WcE
   8artsvh7pMpFRKoce9BaYBTGbynAxuk95a4sxYfCmj2TmdXUTiPZNg1RP
   ASPjhgrqVVDzd7+HS3PMsO6Oa5qnC/2uqJ5hpYYfPIXxJm+su5b/8KKyX
   dBed4NO8qHNsHHXGzexDi2ilA4lNgy0av61VApx7/mOYMZ+LgOrI6VxfH
   A==;
X-CSE-ConnectionGUID: ylu3/mAAR6+7vBrdw2obMQ==
X-CSE-MsgGUID: O3675knIQlGWqsp8dgMDEg==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35441298"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:33:04 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.111:28600]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id fff8b27d-3970-43d0-891d-ef7de2fbc42b; Sun, 29 Nov 2026 18:33:04 +0000 (UTC)
X-Farcaster-Flow-ID: fff8b27d-3970-43d0-891d-ef7de2fbc42b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:33:03 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:33:00 +0000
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
Subject: [PATCH v2 19/23] nitro_enclaves: Build the boot-time CPU pool once the CPUs are online
Date: Sun, 29 Nov 2026 18:21:48 +0000
Message-ID: <d770219a7418f734c5e5d091b8a33cedc3e14f19.1795965039.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 7D41420004
X-Stat-Signature: yjao7rnr7c9ui5g64zyhgetjsigsqqn1
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795977188-606698
X-HE-Meta: U2FsdGVkX18PAQ9mNH86jixFVKVF0V3wrWlTFYEEHvuntWnjBJZqta55ztcMxUGQ2e42Omkm+tz9hupQzkNxDiMg1Sf7mXZrU1N17EDy9qGkPzzvZLJXLOT9pP4jshb8fGSDvcE2TUtkOqJfio/qa/zGV6zFVEmv3mp1HAs1j4pW7e0HP7amM0GW+WDVYfH+5B1gWtEJHtGMf35l6IMVAHFfUWZ06V+DwfG7mFuKtXWN4bmBqqnFDYw2oBQjMgmxGwFtDcMShIEfBJSM8RQG6Ceat2escWx6IO2gpdam6FiR6YhC71TQXhBvlKiuU5ieQZRPz7nGGKMCtJqu0rrjMX1MtyV2HoOnP4WDNDwW79zXS6a3b1StnrZrw0YDl0DiRAUZ2oV2D4Z+2D1tUHyu69x6JMDhQlMY/5pJrDTFqrMeyI31Drl0J7IURq3LEfQJNq6KdSZJ3sOechprr0W2INezZtYqflYi6FzkBn7DpTcxNa3t7WDZv7JurKQi7R0zsoEybdQQNDfs/+ZinF4pssyrxWqRQWIsKBx9Sr/NIDU9tGSWOp11wMw1trh9hqyz0mPnxi6FV3ISFEKijW23OeN3fcTHn6u0cOCntnT82qHPPmPK8IgFR8b8qPa9W2hyQoaCeYiBvaftHd2qXEvViqg7NdVKP31taguPYmMrJO8zgYFOUAuizhclLMs71c1oyOp5kNCEXym4L75QcKzpoQEjn84bb6FdOP74FXaIimwAF+mLR8qfuqWZAWsaaXdKvV42h2juImouXPSDT5WYaSkOS83iOdsiCt34+BFV/RbsHDcL+o3H7uFQxGCCwRl5XF87iYhfJPbHIwynlgM7ihbU/4JhUdL9Zz2SFa2fJ/q7VU4gmamytT24QtJl77GApvj3HcjT6UwDrEbkd43AxfJ93emlB/eLNDL4p3uuTkjbcah5o+QVN52EqiauS29uxet7vi/8OnwjpekTMpa
 jnPzWE6p
 RDC7bTL9+IuCEYOgWMxneTiXX8yhyLlU7J10gZOJ0rze3a5w7Zvp1ZDxKmeHf6P1CD/sjSTWjT0Gv0ywvLodspLh6Weth/0E+2NOBSHbIogYrESSYaDAwDRuDR70ycqwQVyuk9r2DA3bRM1lZ2kve0qieo/Y9yGkXCd5rdKNus7WdI8klw2V0vBSBzRE4yKUu2pSiqJMVhp+dnnowkTz7xz9ZH3IExSmTRS11aATmYGdNgCxHm1QDZBEh6PXzdKx/3x2nPVaLAtLjm2xyvIVjedaAXlnNGT1Jg0MbSjbWHTUy/oDSuvTNP0Ty4rtEUi5aribJv9HENK0+1HxZwfPV6EkQoVN2ExXcGTkQdwi9bdVKEPrPHiXcDpR1Alez/6swJhFF6EXQei4hcJO7+uX2DLuinC2O7TjwnibXkIS2vCLHDAGLCFAiGhyGOzwe8lgqLrC4WgpYk8kPWdWcjuv67xiZ12caZlcwtU9FYXPg0m4IldjY4CNTYgFQjb+nZNFhVqSLpkH6di5HKq/Wv0z4jgcv0Wgh8cN3KwQM8JZNMidfJo2MrrXO5lwxIJodjVAQDQuDJtC+WDBgZheRUPfL4e+YRtt6hQV+QhRcmRlsgLm7eB6IKg207r/3rq4dscu3pohipP3FXmALa9sDVBzUJn5z9XBDculVL2McXP6Ob0xCajtM5RTiAnbTeJwlAAaf6Qld1VEE8q9oYc+x5QJWhTrvEB2A7YW0jUNlr/s8os8LvTN30VvMiUzJQH6wiH1GFQXGjsww34Fyx1rWJZ97pS/M0H77IkiMox19fOyu+h02cv1mWY8zNw3+hunyBKQUtR6gnKhkHB+l3Zxx0O9xK1+rMwMTi4xy3r9hx0wrN7wUjxIsUYmIRlrefOwjf19UV6fx6GkG2v1sFzO6JcVFX96UYBZ1NxATQHzeio037YTpWmxitaZwVHJMqlORT+usyZHjRWzNlooxpkLae11RAUspze/0
 Iz6MbzsS
 soCm7bIXbG6fyBM3MubULpPZq4lFAV2L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An admin who passes nitro_enclaves.ne_cpus= to a kernel with the driver
built in gets no CPU pool, and this not very informative error message:

  Booting kernel: `2-5' invalid for parameter `nitro_enclaves.ne_cpus'

The parameter setter runs from parse_args() in start_kernel(), before
the page allocator and the secondary CPUs are up. Building a pool needs
both.

Keep a value that arrives while system_state is SYSTEM_BOOTING in
ne_cpus, note its parameter in ne_cpus_kp, and build the pool from it in
ne_init(), which runs once both are up. The pool building moves into
ne_replace_cpu_pool() for that. That way a valid list on the command
line gets its pool, and an invalid one reports why. A list that ne_init()
rejects is cleared out of ne_cpus, so the parameter does not keep naming
a pool that was never built.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Clear ne_cpus when ne_init() rejects the boot-time list (Sashiko)

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 67 +++++++++++++++++++++--
 1 file changed, 62 insertions(+), 5 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 232bdc651f833..ed7af30f69afa 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -14,6 +14,7 @@
 #include <linux/device.h>
 #include <linux/file.h>
 #include <linux/hugetlb.h>
+#include <linux/kernel.h>
 #include <linux/limits.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
@@ -104,6 +105,13 @@ module_param_cb(ne_cpus, &ne_cpu_pool_ops, &ne_cpus_arg, 0644);
 /* https://www.kernel.org/doc/html/latest/admin-guide/kernel-parameters.html#cpu-lists */
 MODULE_PARM_DESC(ne_cpus, "<cpu-list> - CPU pool used for Nitro Enclaves");
 
+/*
+ * The parameter a value from the kernel command line is kept in until ne_init()
+ * builds its pool. Nothing else writes ne_cpus, so it is set whenever ne_cpus
+ * holds a value, and no sysfs write can reach the setter before ne_init() runs.
+ */
+static const struct kernel_param *ne_cpus_kp;
+
 /**
  * struct ne_cpu_pool - CPU pool used for Nitro Enclaves.
  * @avail_threads_per_core:	Available full CPU cores to be dedicated to
@@ -450,7 +458,7 @@ static void ne_snapshot_cpu_pool(struct cpumask *cpu_pool)
 }
 
 /**
- * ne_set_kernel_param() - Set the NE CPU pool value via the NE kernel parameter.
+ * ne_replace_cpu_pool() - Replace the NE CPU pool with the one a CPU list names.
  * @val:	NE CPU pool string value.
  * @kp :	NE kernel parameter associated with the NE CPU pool.
  *
@@ -459,7 +467,7 @@ static void ne_snapshot_cpu_pool(struct cpumask *cpu_pool)
  * * 0 on success.
  * * Negative return value on failure.
  */
-static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
+static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 {
 	char error_val[] = "";
 	cpumask_var_t cpu_pool;
@@ -469,9 +477,6 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	unsigned int nr_cores = 0;
 	int rc = -EINVAL;
 
-	if (!capable(CAP_SYS_ADMIN))
-		return -EPERM;
-
 	if (!zalloc_cpumask_var(&cpu_pool, GFP_KERNEL))
 		return -ENOMEM;
 
@@ -593,6 +598,39 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	return rc;
 }
 
+/**
+ * ne_set_kernel_param() - Set the NE CPU pool value via the NE kernel parameter.
+ * @val:	NE CPU pool string value.
+ * @kp :	NE kernel parameter associated with the NE CPU pool.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
+{
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	/*
+	 * A value on the kernel command line reaches this from the parse_args()
+	 * call in start_kernel(), which runs before mm_core_init() has brought
+	 * up the allocator a cpumask comes from and long before smp_init() has
+	 * brought online the CPUs a pool is built out of. Keep the value and
+	 * leave the pool to ne_init(), which runs from do_basic_setup() with
+	 * both of those behind it. A value from modprobe or from sysfs arrives
+	 * with the system already up and is applied here.
+	 */
+	if (system_state == SYSTEM_BOOTING) {
+		ne_cpus_kp = kp;
+
+		return param_set_copystring(val, kp);
+	}
+
+	return ne_replace_cpu_pool(val, kp);
+}
+
 /**
  * ne_free_kernel_param() - Tear down the NE CPU pool when the module goes away.
  * @arg:	The NE kernel parameter argument, unused.
@@ -2005,8 +2043,27 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 static int __init ne_init(void)
 {
+	static char cpu_list[NE_CPUS_SIZE] __initdata;
 	int rc;
 
+	/*
+	 * Build the pool of a CPU list that came from the kernel command line,
+	 * which the setter only kept. The value is taken out of the parameter
+	 * string first, because building the pool writes that string. A list
+	 * the build rejects is taken out of the parameter too, so ne_cpus does
+	 * not name a pool that was never built.
+	 */
+	if (ne_cpus_kp && ne_cpus[0]) {
+		memcpy(cpu_list, ne_cpus, sizeof(cpu_list));
+
+		if (ne_replace_cpu_pool(cpu_list, ne_cpus_kp) < 0) {
+			param_set_copystring("", ne_cpus_kp);
+
+			pr_err("%s: No CPU pool from nitro_enclaves.ne_cpus=%s\n",
+			       ne_misc_dev.name, cpu_list);
+		}
+	}
+
 	rc = pci_register_driver(&ne_pci_driver);
 	if (rc < 0)
 		ne_teardown_cpu_pool();
-- 
2.47.1


