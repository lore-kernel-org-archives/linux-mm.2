Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DAAD606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=S6mwF7da
Received: by kanga.kvack.org (Postfix)
	id 5EC586B05D3; Sat, 12 Dec 2026 06:25:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C31F6B05D4; Sat, 12 Dec 2026 06:25:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D9266B05D5; Sat, 12 Dec 2026 06:25:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2AE746B05D3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:25:47 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BE53AA0CAD
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:25:46 +0000 (UTC)
X-FDA: 85535101092.30.9467D8D
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	by imf02.hostedemail.com (Postfix) with ESMTP id 834B58000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:25:44 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=S6mwF7da;
	spf=pass (imf02.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074744;
	b=79jwgdKrfqJY5H5Qn06KXwO7FneN36VO/mXghWRdE+0BHXcOk1zzqN5Fpiyqezq/78ZWp4
	l5s5K2J5/X8998HWQR4IN4jd0Y20QihCgyXgxognwKps69nDFzciY0gug+ihmeKdDexiE7
	XGHYoJOofr3xOxs7qYNLvfWKqdU5opY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074744;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+W+AyEjtvpHfR/nv5KUEpskogpZe6V2daXARQ/ErkP0=;
	b=cZuvzFgguuLgAGQeg4830SdP5ktY6Vt94AhTxfXzyYDi2CFwXodUVtrVOeAmjvqGLu/BRh
	upafQR+X/v7YokATT3zq1fXmoc2KiRK4IQ74FCVnouIW4f0WctYjBrwDXh4ITWuyU8P9PJ
	AyvlMKk0vWTcyuWieA8raqO8sDUKZsw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=S6mwF7da;
	spf=pass (imf02.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074744; x=1828610744;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+W+AyEjtvpHfR/nv5KUEpskogpZe6V2daXARQ/ErkP0=;
  b=S6mwF7daGJ3qmBajdgIDizo0SiFNS2vSbzGNoUUz40Tf97VHNLJMlkc7
   3E8BoupuZg6ILkNz4jIazMLpJC99jOVNY0SNAh9uflamuzTQFFD9vok+j
   xQritEKK5OyY4mcjHzrIuX1zNZmXfZiNgrLiBQ0YjXG1W+M4JWC2f2KhX
   GPDR/v60S1uA5/IiIpaWQNKVqdsOcOYI9IODoiYV5MHEWyF178HBBXigC
   X8Teqdk/D2LbiftqG4Lof07mkmAOaEb+T5wl7rYyTygVp9Tu1FkFmuUaa
   wtS4QH+vqRACb+J3aN8QS9xHcatTEyaWOD85HV2l0pvweAlB7TuP0mk6J
   g==;
X-CSE-ConnectionGUID: XoBy/235QFqB7Vn/ii+YJQ==
X-CSE-MsgGUID: ghf3ODKIQ+G9nx95t2hgEg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36706143"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:25:41 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:16792]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 88424cae-16fc-4dd3-bf41-5cec163b703f; Sat, 12 Dec 2026 11:25:41 +0000 (UTC)
X-Farcaster-Flow-ID: 88424cae-16fc-4dd3-bf41-5cec163b703f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:25:41 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:25:37 +0000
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
Subject: [PATCH v3 19/23] nitro_enclaves: Build the boot-time CPU pool once the CPUs are online
Date: Sat, 12 Dec 2026 11:14:09 +0000
Message-ID: <a1ec35a8542a56ada49384016db5904b20323973.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 834B58000C
X-Rspam-User:
X-Stat-Signature: 93fwufairemsd3k85u7qi9ytbqkwaah5
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074744-155704
X-HE-Meta: U2FsdGVkX19hZt/zmONj0pX4iKqhzyTCnb2hVjktOqIjr4ODj2FTREZUfR2Z/bz8v0a/p3ntDjeOwmDXoyHecW5WzPEit08rlpUuItQPC4wLgyd84nRQ8zZa4FYpK75MCrmbJWrLydhNMunZpDWOmqA2OOe0v9ye6sglddqe+RGh98meARJJxchYu5Lm1ikfNcN3fz1lwg5aWb6ilkvU2hkgRiajPmtoauDEPSmydalnlhUWcGIcV2hBlpqpELz2nAp91eln7loOi66fVfivm6aUDojmhi+q55MbTzUUH1T1qqmyGVXgC9rEO8rZCAI05fhMBw6cBQPHvAdon5vNkAV0OPsQMS6dP4hrJK3ratr0YMKh7rk11YTUvE19hx6jL7OuIGroqaP8miE/aMJnnTV2I+K/TP/SM2rIIuKl0OWRGBSeePEALeNWi0rY5O1GM5lFrIbttQrMU2t+Z1orKctJSke6ltQmLtN0BhmvKIX3z/NkwTvHv+wgUWm8YGPNZGt6+1sUMowk6e+Ro1S2q3zTOr30MB2V4iYdzJIbNerp7+Ba+lKgVU7L5bUpBsQbYR4wqQvYvyBluN/SNhViT1LYZCDmk/euAEoU/dYtpDK8mf9JRYn3E44vFlBt+IJxu6w2fNq1M6kfHBuv6uQbKleCrAL2O5LFvLp95zBYLWM22+THUn0/IpFwtIrlYkGuuEQgCuNhNN/PTZddXIv0Tlt37hr9NNr86SEOkmWUT64Db5+sOVc9VFLuJDf0kGsrQLFZgOb3oOXtGQVDrO5iRp/RDeFF+bOeMtJdAQXp/wkMd9Y36hF3OCgLCtDHf6IY0evOiGSO8aCE4oeWnn/L+7j3M0V3vvknpc8HnlQz6dM6twWFXXQqWxueG3/R2iXtryDJ5rWXDY9XdomGqyeHUVeSwKLCzOwH6pXmLAnCpHm+8T0FeHAiGyD1xLK0PhrC4GZEpEyYmr1PIwr+1Lw
 XDI4zO5V
 oWNZGRVRJuw8Ox3erpMaCpkUlemJfo7aDH9KcyXapxUjQHWzo7jCz2Zs9MQZQJzmqz4hi6t76vePmuMIiH9G4UU/17rzTBeCGO/j30SFbs5HJLT9rDefqUVzcJR/nRixS7TjvLXOVOx0Hs8Zv6tIYb+B3Tx6ciGfLwiNiVLNKOkrrj7ysFoFjKd6zsV6rhGMsxTPhFmKvMsPTxdoKyjEeMUdLKVDM5twoszzl7gEZlnFrzIEN0LxdigLrOtWKhqB+jv3nDxO8ChNoaPKUZ9c9ratJ2otfcTqR46L+3eIysbldHgmUBmuGPJSqzKH6X5wqtZtGBlhuJ1H6KbjtGxvz10qaTxYvAjVXXpUWkSJbiy9/E7T8zhlaG/PJN1+HkmBwQ/QbEKvt6pqWCpE8su02N/GPvg4azbzqK6xEMAIw03xg+zGkEabBDJMtEhzk6vvXZG3s4klCDcvlqU3c1ZXDjPck/FVdJwgKUcgvgAQTC9zVyu98KyBBdpS0gdKAbewnTiu1a2TiWuUuAOIBkcua8vvqX1rrtiPGVmhCcVExqIC1WUTgM20EfJrYLJU6lvNVr0VfpydKXqroId5T+3I5EcQE6lfgnfqfmrzBCE990bVnGdBqPa0/wjX0IzE5ZcbyQ0ympt4t/f4Z81n+muhoN7O0vOkr5E3R81E9UCz8NrvQG2H3p9q6BT7ZZtz1TKFcUXGDsMHDOotksLiMClgDLTXiM5i5sM/RhcNG15Zntsu8E/bvBAjAW3GT56ojdFxZXDl/FjJdRTkjjgfiWQrIbXeK0WnASK5mVzqorqbW/p9vYKNFSptTgjeFTjP0WaPL5pzRDcthykQh8QLjb9WYLB9PEwnp2nJ4x4BPDgKczaV65vNtAoAOYsA72aR+iARrL5uXl9rBj3/QL/HRrBMtNyMD/vjAzOi4mdTTNo3hx6d8CyJ4pAX1tfGo6A==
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
index 1c701fd859402..b132abda3aaa1 100644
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
@@ -2020,8 +2058,27 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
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


