Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97EBF606A693
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpeVZwJ3
Received: by kanga.kvack.org (Postfix)
	id 881786B05C3; Mon,  7 Dec 2026 21:50:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 859AF6B05C4; Mon,  7 Dec 2026 21:50:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7707E6B05C5; Mon,  7 Dec 2026 21:50:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4D2646B05C3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:50:33 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4E13EC0B6F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:32 +0000 (UTC)
X-FDA: 85519287504.15.41FB982
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	by imf05.hostedemail.com (Postfix) with ESMTP id 6EA49100009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:30 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vpeVZwJ3;
	spf=pass (imf05.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698230;
	b=luLxxW7o+NdEdT+kkj2Sor8AVozcl7OKDlsycId/znB25Ao12n0gfnf9+oPRn7AZaP2HVs
	wg8JO8FAGON3nawtTTdvo1dmoerOMVle4DFWZ7mBi8NkDgM1YyJq6BhIBZeYNnV2TaFIOd
	SiJOEfyhPUR3WpIjHQIl62eyZ5Nn+p0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698230;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
	b=z2wajLQkZ29PEMgLxTYSmjSqP3Iqf8pxel/sZylMO2t6ElVVYL4gJwUwQnZu7iiso3jv+P
	bQV59k0ar1KQoZTcUTP/kxX2yVwy+zwC6e96VDTe6yniEh4ey8w2ICKqtDRpeIS6GzMGbL
	VtSWeS3XW5kkdNc/zP+O6lkNVSu559I=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vpeVZwJ3;
	spf=pass (imf05.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so77023a91.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698229; x=1797303029; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=vpeVZwJ32no/J41bVNQGYb5oOxHJ6Lxa5B/DiKcl/GYJX3D5SgsZBXbQtzijVZG0z1
         tnjP1jr/bdFFb9qgPMNsd6PwDWMR0+dh+0jMxFHWZbHvlc7oh51Tq3spiaFp/1wTcG//
         GCNRLO4ub799rjCksuQrKTzWbYui5AsF7w+vZm09VxVhxqtaci7yFBpbdxZzaxuojYjj
         UUx/n4vxxAitc87u7W/6AIPgwpYNPOnyf2Ctk+0SGW384/QNd+YMtArVDlQE3bk/PyCs
         jWJnn69+SJFPk40uPm7sYRYC5L8jpXrf5JtWHbXD9XdaG67IWNHz0JL+RBHz9hpgu0Q4
         5kaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698229; x=1797303029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=rL/QjxFKlkTFJj7DwkgMI8U+PlUWoN1vLllcic8eUpWU3ZK81/noFUTEyTOS64CSXJ
         PEE4244Idl2oMfhk3dfyNEZC4PYcIRY2fjjzJ+6Oj9mraUSsBg9Jta413xdphB6Zq/L8
         N0bjy6Rh9vnChQmxsSWy1ZHGyMslhibYjcLbygO9CmUwF+ZHS1IAla9MFd9BUO6i8FKa
         j9Lx7/P2qXEnoyeS8AWaCtB2+KmDOO6h7nBY5aTlygHEv6hnOcavYY3/dSjytrNMLTRp
         dCucaUZQjhlGt2YD7UYLc8uDJXOLVMBTF+VdEU5iygsF4TxmcBdeSqqV5+3foNZMejgt
         /k6A==
X-Forwarded-Encrypted: i=1; AL+hErFa92NbFYqlQXVZ9ycXQUt15JscxsOcKygcLZQ5ul88r7q+urQuIxKiqyNzPLRQ14rkOFnR90nLjQ==@kvack.org
X-Gm-Message-State: AB4q+uEbAqQ2eIRDq8cm9bcTrZNRllmpWY9AnZzvLRKdUkPe3DVs7K6q
	CEIW3e7iVrb9CC2/r64wKI44B9LXDaLyl6d5AMxLcAQEJfPd9RFWp0rl
X-Gm-Gg: AZFdTZf11NbleJ4A4bkqlF+SaOluHbY8nWj5sAq2pt323Br7PlPRFER+pHXCdnUbxBF
	tA3eJuziLErpk76lHHjtGWPJ7P6p07KLsNrbbAe7RSfFa0+lq933yr2C/01Ue6pdBTaI5tzbziU
	HeTbg5LwzTa3S4oEOaRd0l3ExCks4LMBH8AlSxdoRdd4dHpX98zKz23jsVG1V5xBlzcy/8dACXD
	KwqxJRLG5so+QvJ4GWFawkZenWq2u7Q5n0Tt81vQirxyfsvMgFjmyTY+/jt10jfQxhD+vHqFlQx
	I22CaB7RqJMfbyiwL5YDexW2EfhCXBmQkw+qs++lY9zoyJlSFf1YVFO3eeFLwP55/dvLbhuEjMT
	YWMnZPB+g9jb3YzzWG/jfNTLBTqCsDFPd6Em74ZB9CiR9xrUr/h+NZuTojhPs4A4aV3/fu84I1y
	DK8sVWmAFeZqB8OyULyB6N5Zb+Rgc2wbkaAbvaNMv+pDW5O8gBAXzzCAi+pDWlxZQlwinBBdBIp
	kgWEjvahwZZtuz3xa7Njnvi3XQNBBQJg6cRMrf5h5WdqmyJUZG90bVFTVzR0lU02vefXTfvTfZD
	Sjf7mBCWHj4CubUuzd9J63SpsZp2IffPE2BHB4QAkg==
X-Received: by 2002:a17:90b:57eb:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b5e056759amr10729177a91.7.1796698229283;
        Mon, 07 Dec 2026 18:50:29 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:28 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 3/8] crash_core: serialize crash header preparation against hotplug
Date: Tue,  8 Dec 2026 10:49:27 +0800
Message-ID: <20261208024932.2843062-4-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wji769kfc6g5weixdhizeo9otfp9k6o1
X-Rspam-User:
X-Rspamd-Queue-Id: 6EA49100009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796698230-628363
X-HE-Meta: U2FsdGVkX19joeiOz0f0za3c981skIInWFlKAgZnHiPCdBjMS7JeWBK3jjUWN3fLgZgoDBBQTPpDfbqPiZvoO2YEZ74I+IhFgaOHXg4HNIVu6OlNn0b2D8ZmigougQFIq7JEvCFKTwc6DmzbV0vfKMuoJeyt08XxWU6QwBq2+Zqr0RCVNPcfmMnXH+XGdVWvdVC2V5mbsD0q+Z95q3AnAmSYAx+XHhvGKTJkhJff2qOldVvQ0ygsv5CAU1p741e87W/5DW0YkkkGKmsOh8PeafY9MCUUzKuXm0ktV/wpRsTQdeXMbOCNaGw+IO1ys/PNXagzXZU4wBLNr9YBtt8TlFFZgrzj0pRMlFB+kaxVRe53yYJq6OmkJH5S7Alanz6wBhV9LxM3shyxKHItj6TBxTWUUJ/+VDONQb05mko/cTg1UKHE6BGyrkSyJKLI22I+E2XlFrwNtvmZ3PGjq4DvfbgtGI7ImLtSnyXFjSHB3yCpvSysSeLvcCRNAZDPnWAYnuA3aL1Tm6W7fhHYOeOu4CdH4tuKbgUxrspcWD3FUtT9g3Cdg6iOuK5QT9g03FxRFy0YzXIfgMaLTMsa4XBd5dDBNnB4nuZxtim3d0B0/9R/CAqwj+DgtmHMw1DpxH6sIpqWmr8yiH2GLJYB3oH5JxRilxdqfo5a1wyZY8tJtb1GUogZkTUXLEeOO4hawknQhzvc/IEUmjVkGZfuW26ON6aPwz534IrJjXlqpOUniAwOoy35KxIFGCe3L1Cuu+ForI3R8IVpohSDiP3wp4Bi+CiyVpz8jbI/p8vaSIqJFDMgDpn3ISSEaA/SXslxd67IKJTdaXszdYoSnNdOGxf0GJdq7ywtjQj3I1aHWH/bU7SctcvhrmdVp64EukMTsoXMqOQlmA7g+l057WKkmGUAsOI8zC81MpXgO0YX7AYttXF8KP39cfCDnsMwKIMD0c0SYawSWASkuXnsIq5E2jn
 4lvIXzbk
 zXR/aW9RVZXz1XOcr17mQXCmM8+PXuMu85D5trVkmh+igz+xXVWqrENM9bB/L6NZ88JW9lPhMkIf3Iv7dE0vEyfeym1QyQG7xoIY3RP//Nw+uWELeY6D2uQcsWHZsJ3vvLmPD5htzGcPZ+Fg2Y671kX4ADUyqTuHBdwcTtg9I6OSarBSDcyP4wLKs77adUAr034TKHa4YxR8B0NMqZT2AZEKxmKQOZVQWq+9SDODGs2rVJ5RtqxdYcZHTz6gqXyT9KFlQtmp2ozN2VIPywr/a4/lL5MAktZ1lGsWsI9h/aQUl3hnR89pjQjt+HVZc3HoJ5R9aYbYNt6rLip8ZwbHx97bVP6WHUcDzw9dtIysiBLjFBH2DcLQg7DUlyBmd0BLFYfwNjo6lVZtzYIMU25Qta5ColjGG81j2s3t4uWK/7WMoXQ2pEueMtdhChjOyMUiwFicpU0z0hWIYX0tYWcOkcfjADl5LBse5WSDNAir9m/tTXhS/L/84DdzeRrhxn37/fmdHS2s33vseww0XnN26n7x/IwCU2SKHo/fSZ520/Xccc1FGH2Yun2Mi20nYuDZ/CkoaOuR8PUQhaep+8u4owNttOLlaG+/Wh6eJhpNHD0V9gKwArA3XlvnJv7XJX2uInMv0i7xQyBA5fxAdRpzlyvCD6lPa00zQ8RTDXsNQCktHZVdgTrEDSjRHH5zCm9/l4EnbhnuRmUoxTvucSn3DoDW3YbGyrt2XzBPTt3BlO8VNneRmpj07eWBk6pcGMcJdVem1DIJ1okeqOqFI+EmLrH+8vljRUShG/K0Re90eM/1zEd6zVqnTHfKmOTQdHaj7zPkU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

crash_prepare_headers() counts memory ranges before populating the
allocated crash_mem array. The weak implementation used by ARM64,
RISC-V and LoongArch walks memblock.memory, while x86 performs the
same two-pass operation over system RAM resources. Concurrent memory
hotplug can change range source between the two walks and make the
populate pass overflow cmem->ranges.

Take device_hotplug_lock when preparing crash headers during
kexec_file_load(). The x86/riscv memory hotplug path already takes
device_hotplug_lock, so call __crash_prepare_headers() directly
to avoid recursive locking.

Sashiko reported this issue in [1].

Fixes: 3751e728cef2 ("arm64: kexec_file: add crash dump support")
Fixes: 1bcca8620a91 ("LoongArch: Add crash dump support for kexec_file")
Fixes: 8acea455fafa ("RISC-V: Support for kexec_file on panic")
Fixes: dd5f726076cc ("kexec: support for kexec on panic using new system call")
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel.org [1]
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/kernel/crash.c  |  2 +-
 arch/x86/kernel/crash.c    |  2 +-
 include/linux/crash_core.h |  2 ++
 kernel/crash_core.c        | 17 +++++++++++++++--
 4 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kernel/crash.c b/arch/riscv/kernel/crash.c
index fe5a4b306aae..ac8df2edf2a7 100644
--- a/arch/riscv/kernel/crash.c
+++ b/arch/riscv/kernel/crash.c
@@ -70,7 +70,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
index e6f23933a6df..bef008a0cb22 100644
--- a/arch/x86/kernel/crash.c
+++ b/arch/x86/kernel/crash.c
@@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
index bc087124cd78..28e7a81cf263 100644
--- a/include/linux/crash_core.h
+++ b/include/linux/crash_core.h
@@ -61,6 +61,8 @@ extern int crash_prepare_elf64_headers(struct crash_mem *mem, int need_kernel_ma
 				       void **addr, unsigned long *sz);
 extern int crash_prepare_headers(int need_kernel_map, void **addr,
 				 unsigned long *sz, unsigned long *nr_mem_ranges);
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges);
 extern int crash_exclude_core_ranges(struct crash_mem **cmem);
 
 struct kimage;
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index faa0f22dbb41..43c0bb0ddc8f 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -15,6 +15,7 @@
 #include <linux/memory.h>
 #include <linux/mm.h>
 #include <linux/cpuhotplug.h>
+#include <linux/device.h>
 #include <linux/memblock.h>
 #include <linux/kmemleak.h>
 #include <linux/crash_core.h>
@@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
 	return 0;
 }
 
-int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
-			  unsigned long *nr_mem_ranges)
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges)
 {
 	unsigned int max_nr_ranges;
 	struct crash_mem *cmem;
@@ -382,6 +383,18 @@ int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
 	return ret;
 }
 
+int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			  unsigned long *nr_mem_ranges)
+{
+	int ret;
+
+	lock_device_hotplug();
+	ret = __crash_prepare_headers(need_kernel_map, addr, sz, nr_mem_ranges);
+	unlock_device_hotplug();
+
+	return ret;
+}
+
 /**
  * crash_exclude_mem_range - exclude a mem range for existing ranges
  * @mem: mem->range contains an array of ranges sorted in ascending order
-- 
2.43.0


