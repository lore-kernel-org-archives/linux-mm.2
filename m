Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06D6C606A320
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lFoKMYuH
Received: by kanga.kvack.org (Postfix)
	id C80266B05F3; Tue,  1 Dec 2026 19:20:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C30936B05F5; Tue,  1 Dec 2026 19:20:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B1FDC6B05F6; Tue,  1 Dec 2026 19:20:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 74D356B05F3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:20:28 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0F1831C15DD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:28 +0000 (UTC)
X-FDA: 85497136536.08.9611826
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by imf24.hostedemail.com (Postfix) with ESMTP id 53749180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:26 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lFoKMYuH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 3SGQPawsKCK0fhfRRaQeNaOTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--suseendranb.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=3SGQPawsKCK0fhfRRaQeNaOTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--suseendranb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170826;
	b=Szd+WJPAozqqdjByCYJEp/P6UPFLz62MY0YIn1axF0cB639sVrbdYqDtoEHsfu7YshnM2y
	eYuCmpKIL8ULf9oYUrp9ScHr+3986T7zSzkgg2ikK/LFv11Gv4mkZVGBhe2zFO6uPOyZxh
	YxwjEJQc5zzYqI2eqEt9zDHmtj6Svys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170826;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
	b=8fUDCp9XbdZ0Ct9x7vxlUuB/6iYHm/I/U9a9ORifADxZ5xQcFbmTtlafRp3CsI6CL7IKo5
	UZfMdGMsMyaUHywZ0DRK+1tw3Ww8erkb2HQZSxevE7AXI0QHg/6EvdE6U+yEzP7odIuJf3
	9WkyYXdpfjgShqmlZmkMNJbYp6tjVdQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lFoKMYuH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 3SGQPawsKCK0fhfRRaQeNaOTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--suseendranb.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=3SGQPawsKCK0fhfRRaQeNaOTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--suseendranb.bounces.google.com
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04004edf1so78527025ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170825; x=1796775625; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
        b=lFoKMYuHL7gcAoQcQvBHHUU/grgD/iNzV9B9KdcGlqnfaqn6/Km3T26Fn44L805lKu
         QgQSxSGxbYIYREEUsb1voab/CungYo9cVBnNrGDTzMttDnhKaQJZna/6ePlCWhgwcND6
         9a4lZ2a+P7tsOL4Apz5zfPQj5MfmpxBk2oJtEMGtoML/ldV+XVES+HgYLeUxB92awN+q
         2N0n/LQF+8jdl1T8T1pr1UuEfX8nvfHf6PhFtjJI+4Km23IVegXPMl7C5dVYpybwC3gI
         yP6Jlq4woLLiDHtIPExeSlhcHy2/4lRyorixkHCwaAH2yPqDqQfu9rPBUzTJqDZmuE8+
         Y/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170825; x=1796775625;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
        b=VrWfsWurFgvppxt5jGJmmRc8EPv5KzPX3ZfLusg2VTibrnQm9lkTrUpTcGEzOfh+Mi
         FV83vBqs4BJT7Yzci5CQciCxbeyehOvAl43kU3DkF+ehZh+BSifJuUKGMvqZIk7rFyUG
         JVpZmrXhGc+yX4OVR/Fw4YQcAHbRllZz8CjIJ9Qx90/n7YghdiwXf3N/RAAjLXC1nriL
         SuzMudDRJ1C9kcwYBuPi8RTrxDKZJoh5kwsYQ3TAZbryol2g6R9+Lf2wU0peoFtqGrAo
         I/8qxWNyB0+NF5bNuCpM4lexrgJVmZDwgQnFs184Ax2p02Rqn7NjD4oi9cEnE86nLorJ
         IVtQ==
X-Forwarded-Encrypted: i=1; AL+hErGWBSL8NYHjwLFZEbu98k8VCY0hZnKlzIZfhgb5f2Cmov8x2zUcIvKUb1L3hkHyms1SvcdC3+Ga/Q==@kvack.org
X-Gm-Message-State: APuU4Z9bQk63rPrF4VgaAPKGnVTBZnc621J5Ogdq+rN0YAsIHN7edZrt
	71bVuprM2wzqnye1PhMIJ7fHUz2D+KfYEIClNaXGTnvDp3sEltlz0SPSm8AeUJiwoY/Z2R0yysJ
	OwdH+4lA+AFDg10X3G3YOQ7iZRA==
X-Received: from pgcjt8-n2.prod.google.com ([2002:a05:6a02:8b08:20b0:cdb:4f65:709a])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:24b:b0:2e9:9bac:2e90 with SMTP id d9443c01a7336-2f03f1aa1d0mr344405095ad.65.1796170824809;
 Tue, 01 Dec 2026 16:20:24 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:44 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-10-suseendranb@google.com>
Subject: [RFC PATCH 09/11] nvdimm/ramdax: support binding extmem platform devices
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: q5tejt9eupfybi48gzedz4noubj4exx8
X-Rspamd-Queue-Id: 53749180005
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796170826-297972
X-HE-Meta: U2FsdGVkX1+6yaZZ4eZqmrASVc2YGrnRL728dLqEgt6C6RGu9V3TbijV3ARA3CBYUtHkTe/eLOwDCkokI1To87snnO74RNNvXkAH5p2mNnjF6BINvi1uTDXulxjKR81uTA7p0uonnBQN5h4DgoHtAV6bbIFzZem0Ak+5l7rQ1x8oWO/QQ0awjh0mYfFnoTxSyEEYr2/XZiNMKu+n5BrBVmfM/ddOx+xqHWTo08NcleutK15kLe9SuXB5TzzA5GmnLq1nNhJ31vTOIlkWFX7mYls+mSqdmPHTYXGz67zCqDMJ6/TCtflCDNY+9GPxPX9mDTJXAZM65kOls1n7/W/bV8HBcEdBPWEDiYe3XDaU14crhfHXaKNSaGEjxYGZ8FIReixYy7e4si5YgHil4hrOER8XD5kn8fnP1cj58TU/69qwrCCpdxvSxdVoI6x5C8Z8fw4iBhSS8/FiDXnP7/BdphjP3XDHeZ6AKHZset5/TYOklYXaZpKdgMLC9GfSiTOjO6jccrOiVeckVMgu+vcdP37NskXtiD2kQX/oY6xKxSvCRA4dOk5yq5lyfPbNv5eBkgVIVmTx0DceWiqEKCAV7V3Xc7hI7rZbrZgoZ0koqW6i6XcoIUdvBDZq+AV0djxuMHedAAywlFW7ctpYU+FAexqr2DhS4POtrYh/PPKUIaC/2m7+qT9Xz3rnbTu0LZs7ZqtfxqMKttKHw+TL0XWIeKHwUv5SRJvCVV7t+FD9TuI5qK8Z+BgYA4ZS64zuBWBfyMNEIz9MoCIlBgf8lZJgPmbMMO3ZINBQGoO7QHFhrnwx9s+yRCftPruDr1D7Ugv9JfOo9QYp38n8I/ntqy2bxLBIsxlvRQoNzvNV4RjOxUL38zbTRqmSr36H1QJVY4JlsooKxFeR0jxEfiQXKzARfNVsImbfFBiAXq56sn7k1ki+slF19AT5Rm0JVdzZH7iiWLN2zRhC3MwqwFJUxJ3
 h8Ok2KNF
 cXi6MkUUeB4sGJkhYCSQMWW30gpheMDjOVKtE8EOb2khS+ghOjyelxMlk8+RcwLYYVGLjwO0i8emmpezD1oiM0qtqXzRA1IzpSdaC2C5bqNUjvN/0LUeBPe+JzELKk6Ah5OwScuC/D3nWMSSUNh+xWstztOSB7WcL8Y524F+wHz4lVmxM+fbP/fDMQ5F+6B1YGAzEE6+5qoHic35/3zi+0vcgYFf19uph/dnCxXUZwtordscqj40Y5okNyZJoOzHt5BaNmhIsaH37rGPrb0W5hz/c303HrIBTkpP69Mdl+2Nntm9h+QyzqkXFMsB1KOhXGHv29rwk6D4tIoiuYbKh0kJ4R0mvKi5mQaPnQEnKYEMGwv2pf8Yd/ef0cNXaxjTgk3oKxLG3bkelEvotzCZZFTzuMMMEzzCMxB2iTDQsurtAMkypNr8FOQxBEskch3C8w+7+22F5fJX9LD1RJacfjUTRGJSaphPPRmMcesvDuDQb1yHBcbZT0A+DAT61gRDNfH9Ya+NKX7Enj6Z6NOcpb2VUlnEPjYYMoYG3PAwDDIPfjafqADmGwTJ1MWIoxzJK68/MPBMiqOOT+Uv9qxgD1vDWJaB2Efwf8gJe2VuQ74UNlczQQwGY6uglA+DN65bKw9NUe1YmZzuo3btYKOU4Nps139zqjJ0qXYsT8SDEnWM+ZCJy1+76DTEMrtRKpzptOEgUuYWG2un5D+f5j2KfQrVkiGENmaR4oiSao93jyWuaXNd/aoUYppAFow4EdnRz+kQIpBBRBlgG36mCpS8MenKrMsCt5USJ72B6GIzG8Sk2mEI7CVsEzt3qqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Block-backed fsdax filesystems (such as XFS or ext4 mounted with -o dax)
need /dev/pmemX block devices on the libnvdimm bus rather than character
drivers/dax devices.

Allow CONFIG_RAMDAX when CONFIG_EXTMEM is enabled (including x86_64
configs without X86_PMEM_LEGACY or OF) and match "extmem" platform
devices via driver_override alongside OF pmem-region and e820_pmem (also
enabling ACPI arm64 hosts), registering each IORESOURCE_MEM range as a
labeled NVDIMM DIMM.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 drivers/nvdimm/Kconfig                          | 14 +++++++-------
 drivers/nvdimm/ramdax.c                         |  7 ++++---
 3 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index e75b35d9a66b..d25265bb0095 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1704,7 +1704,9 @@ Kernel parameters
 			dax_hmem matches "extmem" devices by default, exposing
 			device_dax instances at PUD or PMD alignment (configurable
 			via daxctl, or left idle at boot with
-			dax_hmem.region_idle=1).
+			dax_hmem.region_idle=1). Regions can also be bound to the
+			ramdax driver via driver_override to expose libnvdimm
+			/dev/pmemX block devices for fsdax filesystems.
 			<align> defaults to and must be at least the sparsemem
 			section size (128 MiB on 4K/16K pages, 512 MiB on 64K
 			pages), and <size> must be a multiple of <align>.
diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
index 33d83623bfc0..2a094ed1dba0 100644
--- a/drivers/nvdimm/Kconfig
+++ b/drivers/nvdimm/Kconfig
@@ -99,21 +99,21 @@ config OF_PMEM
 
 config RAMDAX
 	tristate "Support persistent memory interfaces on RAM carveouts"
-	depends on X86_PMEM_LEGACY || OF || COMPILE_TEST
+	depends on X86_PMEM_LEGACY || OF || EXTMEM || COMPILE_TEST
 	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
 	default LIBNVDIMM
 	help
 	  Allows creation of DAX devices on RAM carveouts.
 
 	  Memory ranges that are manually specified by the
-	  'memmap=nn[KMG]!ss[KMG]' kernel command line or defined by dummy
-	  pmem-region device tree nodes would be managed by this driver as DIMM
-	  devices with support for dynamic layout of namespaces.
-	  The driver steals 128K in the end of the memmap range for the
+	  'memmap=nn[KMG]!ss[KMG]' or 'extmem=' kernel command line or defined
+	  by dummy pmem-region device tree nodes would be managed by this driver
+	  as DIMM devices with support for dynamic layout of namespaces.
+	  The driver steals 128K in the end of the range for the
 	  namespace management. This allows supporting up to 509 namespaces
 	  (see 'ndctl create-namespace --help').
-	  The driver should be force bound to e820_pmem or pmem-region platform
-	  devices using 'driver_override' device attribute.
+	  The driver should be force bound to e820_pmem, extmem, or pmem-region
+	  platform devices using 'driver_override' device attribute.
 
 	  Select N if unsure.
 
diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index 4efffc3ee5a0..4fb90e8cc018 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -206,7 +206,8 @@ static int ramdax_probe(struct platform_device *pdev)
 	if (np) {
 		if (!of_match_node(ramdax_of_matches, np))
 			return -ENODEV;
-	} else if (strcmp(pdev->name, "e820_pmem") != 0) {
+	} else if (strcmp(pdev->name, "extmem") != 0 &&
+		   strcmp(pdev->name, "e820_pmem") != 0) {
 		return -ENODEV;
 	}
 
@@ -224,7 +225,7 @@ static int ramdax_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, nvdimm_bus);
 
-	if (np) {
+	if (np || strcmp(pdev->name, "extmem") == 0) {
 		for (unsigned int i = 0; i < pdev->num_resources; i++) {
 			if (resource_type(&pdev->resource[i]) != IORESOURCE_MEM)
 				continue;
@@ -253,6 +254,6 @@ static struct platform_driver ramdax_driver = {
 
 module_platform_driver(ramdax_driver);
 
-MODULE_DESCRIPTION("NVDIMM support for e820 type-12 memory and OF pmem-region");
+MODULE_DESCRIPTION("NVDIMM support for e820 type-12, OF pmem-region, and extmem");
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Microsoft Corporation");

