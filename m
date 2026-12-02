Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79D63606A320
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UC92drYa
Received: by kanga.kvack.org (Postfix)
	id 57AC16B05B8; Tue,  1 Dec 2026 19:20:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 505A56B05DC; Tue,  1 Dec 2026 19:20:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CBD86B05F3; Tue,  1 Dec 2026 19:20:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0CD5C6B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:20:26 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 74E1540149
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:25 +0000 (UTC)
X-FDA: 85497136410.19.F766536
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by imf31.hostedemail.com (Postfix) with ESMTP id A1A7320004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:23 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UC92drYa;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 3RmQPawsKCKsdfdPPYOcLYMRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--suseendranb.bounces.google.com designates 209.85.215.197 as permitted sender) smtp.mailfrom=3RmQPawsKCKsdfdPPYOcLYMRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--suseendranb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170823;
	b=sm1WmFwRq1oA/NWrenrODL9vhSZrdBRMutehE0lf2cXM5rV1iJDacqzawcD3jio3+VBnu9
	0epMpPno9RN9Ad+XA1043pGasEQZMNcs7G/sIIEOc6oSKlk9N/0+Ew5kk7hYjwMfHcyJ7o
	7RvNtTHypOVKIRPX0/97rKPRVyGnhRY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170823;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9W+SqybSEz5csQYL5AEi/XR8+5MCVvcJkRnYJKuR5sQ=;
	b=sIlADfbAxOiV1wI1liO8BQc/o4uSBvj56dHyT7Gse9KuLjIGf/i4GKUA89IsvRA1kAb2W2
	EftqvdUwQN06EES6fwc1JfS9qBB+hWGnx9WxHGTdZNAJUgZ4fZe8ayn/gANlTUj1xsf8kY
	Q+UVPW1voFHYjt9ctjFv/rWK9Ph5+0k=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UC92drYa;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 3RmQPawsKCKsdfdPPYOcLYMRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--suseendranb.bounces.google.com designates 209.85.215.197 as permitted sender) smtp.mailfrom=3RmQPawsKCKsdfdPPYOcLYMRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--suseendranb.bounces.google.com
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb96533adfso7576300a12.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170822; x=1796775622; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W+SqybSEz5csQYL5AEi/XR8+5MCVvcJkRnYJKuR5sQ=;
        b=UC92drYa9GjMfYRuNQZrwnayvJOWDhz0O0IT7y3UUXvv9DpbdydZdKedJ5719pkLR5
         9rk5Yego+A4GCsktdltvmJQry9vzDBA6eVh0NLtAs1Re4Bk+Yqi+da4aVS40TSI4YybO
         BpvUSXQvROxpPbfV9bM6yXcdyfLfRLALGvsYYaHPYzCIrOuLgQj13/EFbXuTGA0b5U2R
         p+HCovwBUrqsM/nDZwPZPHjssBgUKUE3J7mPUriLIlH2//xS1ArrPYXlWVLrt5cYbYfe
         rn8ai6vQwl+mv0RdOSkkcjrWq77+xEmF3N60xwACeufg3W/cMzlKS+UjVuyznohV0f0C
         MBig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170822; x=1796775622;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9W+SqybSEz5csQYL5AEi/XR8+5MCVvcJkRnYJKuR5sQ=;
        b=wyoT9qyRmSVxVIGvLEYtVwV7NvEzkfeAVOMdqG2qYFsWs4+nSllDpEup+X6AQszesD
         mrQJDA+hCBQwmwoN9G2nYZQBZeQjzTS4BXRelk3O3bGmaQqkEDPBmr5KKv7E5YRQiVyI
         D8wD2uwrelhqyd5XDvq60X9KMLGnRLxl4fnV0iya21CuOy7IofEcvNzrZo0o+ipT2GnC
         yfrjQf5xDIcyoT1w10IsWHSNkI81+m6+yjFS7ybUuCbA5tYawXlG702wcWQQe+IkA3jG
         pftxznhX9pQS1H0wAThz7ruiJWHYuronoOJ8dom6fcV7Eeaw6J4W6mmdscY6C6s32NE9
         VZvA==
X-Forwarded-Encrypted: i=1; AL+hErHN1TrtpQVvH3ton6TBhiXcZBybWnliXBwruwH7WYw/VkLZ0KLITM3IEyEifuOQ9Dr5MJK8PIZo9A==@kvack.org
X-Gm-Message-State: APuU4Z/+m90Wekny+bPy9EfulV5E/q3JR0jmRxj2CkI4RTAWwpmS3Ut7
	vFVuqU6k68JHbE+prSDjdnDM+HLNOQ9S/b6VHATyVpumFWysjDFROe6RjXfkWLCJrkwephTowuu
	Ac6Y3pj0dmjK0RJrmn2o2NXV+fw==
X-Received: from pgby15-n2.prod.google.com ([2002:a05:6a02:650f:20b0:cca:5338:9514])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:3d24:b0:40f:65dd:a24c with SMTP id adf61e73a8af0-40f65dda2e3mr9116193637.50.1796170822183;
 Tue, 01 Dec 2026 16:20:22 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:43 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-9-suseendranb@google.com>
Subject: [RFC PATCH 08/11] nvdimm/ramdax: harden probe checks and select NUMA_KEEP_MEMINFO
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
X-Stat-Signature: yw8bm3inakfau74cbwm6bhs4ru4zuy3g
X-Rspam-User:
X-Rspamd-Queue-Id: A1A7320004
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796170823-394111
X-HE-Meta: U2FsdGVkX18fsUB0B1CJYVf9FJm+D8HqhVhUybbuIb8xYhbxKh5PV0HSb6Uf8DhKIc1JumWivV5NSLOMcDLu8I9N5qGmdf8l4qS2iTjY2tyMqjJX2VRdzKLJEQSVI+Y00bRedL1lBLMu+80A5MEHxaeDd1rhcdVOEYB9nPD3kMqQvEVwL6afboks1u5Zaw7cWBFHPjMKQeaY7OiG8sssInJnn5a0LZSbyGhmtMvDR6AvQhXnDutXNIlhwdtnZIZGiDImH306+AJN0TI5DnEr08DcPq8YDEYjQ/LTXJO2w0GiPJi/P0XS2rfqY9sUEpBIOKsaBNg1waBaahz6PhSiEGNr+G0ywnN6YUim2pI6BTon9Gmagu74xlMdq77nZKMcUEaOf+XGkVc5lWLvhx+3eaXAJVOwzBjm01UqIcUOV7uMdJxrh43rPEo/iVLFjT9vVIt+NHo78BBGQiLKc17t0RDCk/mtq3vxJONunVDt0VjQz+4tMPQkINFjv5VicEAo/0f+F/DtiT8QQ0M9ETHFkFkXXoce+yB/EyKtUIRn1AvUHAc5qRJj3bRZqMMILRJpD3neSNau311qjomP3q7aYEhFYUY+BtHuQXzmdR9Fl73+fO8mw6UGpHZUUvIUgtA8cBEMWZcckA+4+P/jui3awbn5UkFL12U1K+ThiyExAlytOLWV0G9WQb/TkEIOipKNBqXUkPV+ne8+FMrJY+TWUtYwF+hiKeT2ZTd90S6fWm2Lmr90DBOaljH/WLmwjwNco62pxXyed50BqSlmLJncrgYCsMgcAmG9mnTJkybK2Uh6Wn9Aits1b50gKBbRpvs1n+ZQGJwwsKaW1yiGt88TNroz7L1Xffj9s6D62MzH7NKEDpxVK7bf6DR3Tdon199cqp2DmfM9Plkb1XYjNPxXyKMR0Xad/IvOxaqf/5olOMcUzwESL6wMgdrzEHzHuETJJCgjtvEYyWjrubW/7UB
 RTH/RWNC
 KnMPI8smj7YStduUnpkGQ+8upOn89YBjkA3oSKbE+TsIX08+ncyjk6RtUJ3eLGLaN41vYUDh2qzNO2S1efglb32/iwNxUxgvUyw4JsbZk6PA+DI9baWJcygfAuVZxkIwp4cLDw16smybOH6HDYOfgbdvIgMfYONaGlKnpxLSMnkbpAWynjX5CnVd2Khvfiv/nMz8EumcCugSZy8asn5UqdFvuS3wvLM69j4agByY3HeUiZZN8u4xTTI3uk7i4wekuZJrwBVlSBefyvWaQGNfYGkylxX6WZoBBxf5Vxt602r5wUYt3tjAmEd3jcokzXSzpeMViE5tjWSJRqcHwYccNESJXtWuXD0Zl8etxDxxDIN+EcutF0QR8axZhzVHd8Ths7R3teoSsAXpklmIVrgnMr/xpaK1kXOSlXqLj6U0FuRgpZ5lQkayb5NRSQk0l86fjHZOG3nqstiJvxcGbJ0G8K8kJ+KDyhloX9aApCO+3E/GrrI3/+BrzNJ5rY+WDDQ59CEuGHlesn3fSCaDXQaysZXDclX8sQfxp63SVLcYgs3Dg98+0ITHfgnj/ElXR807poFVXqJ1bTHZWgmad6Kd5Sbfh39PsiTCWHlC8H6Kazo6ULIRNXGzCBaEDztREM3VDa1Wd4apuS08UTBvku62fo2k4f6PcZ9Z1wNjHEflZLIEThrvELuTgmvcnwoajCbqymf5sqe+OxcxvcSONDF7+KHSUqHj+cME0geIddfX3CuSbWBfb20oC4f2mJMiv0c7DDm+RmwN6/6iqgEGIMXCItS6rDDNeA6ADmzekhmampSwBVxSvlWyBqItGEhXk83RfQzLmqPJsM1X+bUrFilhbbZbLclEEkvtHzy+U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix three probe and NUMA lookup issues in ramdax:

 - Select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS in Kconfig so
   phys_to_target_node() resolves the target NUMA node instead of
   falling back to the stub in mm/numa.c that assumes node 0 (matching
   DEV_DAX_HMEM and CXL_BUS).
 - Reject resources with size <= LABEL_AREA_SIZE (128 KiB) before
   subtracting LABEL_AREA_SIZE, and skip non-IORESOURCE_MEM platform
   resources.
 - Reject driver_override binds from non-OF platform devices other than
   "e820_pmem" with -ENODEV instead of registering a bus and walking
   legacy e820 PMEM ranges.

Fixes: 43bc0aa19a21 ("nvdimm: allow exposing RAM carveouts as NVDIMM DIMM devices")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 drivers/nvdimm/Kconfig  |  1 +
 drivers/nvdimm/ramdax.c | 13 ++++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
index 44ab929a1ad5..33d83623bfc0 100644
--- a/drivers/nvdimm/Kconfig
+++ b/drivers/nvdimm/Kconfig
@@ -100,6 +100,7 @@ config OF_PMEM
 config RAMDAX
 	tristate "Support persistent memory interfaces on RAM carveouts"
 	depends on X86_PMEM_LEGACY || OF || COMPILE_TEST
+	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
 	default LIBNVDIMM
 	help
 	  Allows creation of DAX devices on RAM carveouts.
diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index cca470d071eb..4efffc3ee5a0 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -9,7 +9,9 @@
 #include <linux/platform_device.h>
 #include <linux/memory_hotplug.h>
 #include <linux/libnvdimm.h>
+#include <linux/ioport.h>
 #include <linux/module.h>
+#include <linux/string.h>
 #include <linux/numa.h>
 #include <linux/err.h>
 #include <linux/io.h>
@@ -76,6 +78,9 @@ static int ramdax_register_dimm(struct resource *res, void *data)
 	unsigned long flags = 0, cmd_mask = 0;
 	struct ramdax_dimm *dimm;
 
+	if (size <= LABEL_AREA_SIZE)
+		return -EINVAL;
+
 	dimm = devm_kzalloc_obj(dev, *dimm);
 	if (!dimm)
 		return -ENOMEM;
@@ -198,8 +203,12 @@ static int ramdax_probe(struct platform_device *pdev)
 	struct nvdimm_bus *nvdimm_bus;
 	int rc = -ENODEV;
 
-	if (np && !of_match_node(ramdax_of_matches, np))
+	if (np) {
+		if (!of_match_node(ramdax_of_matches, np))
+			return -ENODEV;
+	} else if (strcmp(pdev->name, "e820_pmem") != 0) {
 		return -ENODEV;
+	}
 
 	nd_desc = devm_kzalloc_obj(dev, *nd_desc);
 	if (!nd_desc)
@@ -217,6 +226,8 @@ static int ramdax_probe(struct platform_device *pdev)
 
 	if (np) {
 		for (unsigned int i = 0; i < pdev->num_resources; i++) {
+			if (resource_type(&pdev->resource[i]) != IORESOURCE_MEM)
+				continue;
 			rc = ramdax_register_dimm(&pdev->resource[i], dev);
 			if (rc)
 				break;

