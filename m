Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 773CD606A335
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jrlrun+U
Received: by kanga.kvack.org (Postfix)
	id AAB2E6B05EF; Tue,  1 Dec 2026 19:20:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A347F6B05F2; Tue,  1 Dec 2026 19:20:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9237A6B05F1; Tue,  1 Dec 2026 19:20:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 699BC6B05EE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:20:21 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E619B16013A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:20 +0000 (UTC)
X-FDA: 85497136200.05.AC1EDB8
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by imf17.hostedemail.com (Postfix) with ESMTP id 15A8940007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Jrlrun+U;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3QWQPawsKCKYYaYKKTJXGTHMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--suseendranb.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3QWQPawsKCKYYaYKKTJXGTHMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--suseendranb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170819;
	b=B8g+BHOmzlJvdVllyXSsPHixoBzPvti/vxHFs9ppn1JmorC0wqr0Y4AT6AbBNh5RxRTkmH
	AqzbpLMoo71027aDndFkf2cfxOvbfLR7raq5Ffq+NCmMTvGh4HfRpbw/n6MKZGzaA5xPG0
	B1NmoWmp49T1AXgJ5w2nHcQA0HS8NG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PiPGvDT3quazREgux8awHme0bPbDZFuaTIzx8BLEyzA=;
	b=5N2q1e/6gfp5ndc0cpc6/x6MLa10sZ5Kkb/Eb9tyFD5zj+pNhurFHrhLGixMfHS6YCt+BM
	Jz5/SEfy+0z92KhY4qIudED8qitqESkqOJHebP28SVNSWedpEJ1YsEuhZKlcNL8RK9+OIH
	C4rxCGlf/IyyKZiBGH2iRcJlBIxxs5o=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Jrlrun+U;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3QWQPawsKCKYYaYKKTJXGTHMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--suseendranb.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3QWQPawsKCKYYaYKKTJXGTHMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--suseendranb.bounces.google.com
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b59be340dbso3786738c88.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170818; x=1796775618; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PiPGvDT3quazREgux8awHme0bPbDZFuaTIzx8BLEyzA=;
        b=Jrlrun+UVfNNdng9un/MgsPF+Aur8uA39s97RUvOXgA41LOgQOBs+OWVhPvUtea/cq
         cTxKEXL7OlIAOYs319ogTdeYFYBBjwfgVXShtfHBndoPyIXJtZMKzI9LX+L+mMnjwDjZ
         D2A+z4DkWJOpxgDzLZFJGdkf3EuMiJecqTrura6pKEJ84uezemdO852qdvslmItFLgnn
         YypgKBFRPRY0cwV2kbzdxNjV0oljPhl7BhyBkm0xpCAWyN9ZzncE9/odHkpVzACF23KF
         f80novVRmfTzFz/FFD5ES8X0UEhuv8Zk7tzu7c71mEPSOqOsLzXK3sZLpW4F14AjOO4H
         eo0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170818; x=1796775618;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PiPGvDT3quazREgux8awHme0bPbDZFuaTIzx8BLEyzA=;
        b=r7o0Lb78XmMQ/lEb2O2DE0e9BwtenaCG8z1FivqH4su1p8cv1DKWtk8POACou3C0OB
         ZYhOlFhVcLt3QTTjf1PWjn9fYmNUy1EwTc4vh/p73kBqkzHTO9NPuvUAs+xk91JSvfSQ
         DAqmFO5zeraONN0QUa1SqIliKB4+4hEdWMwfFaxuJ/hgA7Ydij6nkGQxBupEVFHlQeqb
         liM1SxjieBd1J8/bwIATYGXuweXtX48NUozhxg7z6lj1WJCoqUdCMYuvWof0w4+UdhVD
         BsiYfB50gIjEuxsHKYvdTzrm1FfWPtQuVCtXGSXy6yxdPeHh/nqKP8t+jnsaIz+wOGAj
         YpzA==
X-Forwarded-Encrypted: i=1; AL+hErEIKdVpNrHTSS8z2vp3+UOfobe8gYZR2emPBxMDXtV2yF5HBpNFPME8XaQJbtI7w5es0kZW9itr3g==@kvack.org
X-Gm-Message-State: APuU4Z+eM3zwVXb+tXWLbA0xUlnfOBqCyJ3hJjWxoWlOGtMqXK8WCpFk
	oYd6wUiL5NRAnuuVIaW/VW5i4361QXftBUPF7+2fK7uUD1VU87LQXiZMM21ije0kGDhVfEEr74z
	wJH4KQLCejr0TYPo2SpSBiFXlyg==
X-Received: from dly27-n1.prod.google.com ([2002:a05:701b:205b:10b0:1ac:f9af:14c])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:20ce:20b0:1b5:709f:d57a with SMTP id a92af1059eb24-1b5709fd6e6mr29225854c88.31.1796170817520;
 Tue, 01 Dec 2026 16:20:17 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:41 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-7-suseendranb@google.com>
Subject: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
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
X-Stat-Signature: d5sz5o3zj9s7f3zqomwreafc8jh8k6zi
X-Rspamd-Queue-Id: 15A8940007
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796170818-919339
X-HE-Meta: U2FsdGVkX19msj2YvadHAjzT9+I00uNKcbQTlpGHKCSlOK94Hcam/We3H0rldAE0GavIv4jEgGD3dNqK2L1IBFQ/ZZ75D9h9gnS/QyuQ6/to6n7phRY8GTZteXmvg6fem+b1ncM6FT6QucIqVyGLpLBiiVcho49SF/m0cChO4F+7uz77+Nr2UunmID9nOBAtdULt5/Eexz7N9khRfTDbpWNLsav9KoRIqiGD4iDMlWhqpWOirdxTZNUQ3Q+P4+gCX1ngY6bFiBqTqkgM69qD/3y6c/ScnG7J4iddpAc9x8cYihQIHTsTi8IDPeJmRcKClLQmuk+kK+S8M4+/1NN8R5kDMOj/UIpR/O2i3ljgBKRHPR0kIeQYcQaiUXPS26a0+BPNs8ueMbrM3ayqDipeTRTsr8KJy8bVsrY2wUF7NeoGlz5PCGicISJnU/NSMmg1MhP1sTiRzhlR5FnrmxtseCQSRli0wJREOIeelg98ymzkN+R0c54I0jIQP6h7N2I5Aqe0Z8Fd4q5s5hi7c9j8acxKaxhXPQQ4Y3cDBe7ElJSznVCuvzeo7VmoJ9P6c4KdQqM9TB+R3ZYTdGbiMeaIc9hxBB+zKxjeYlVYmE7SrHafnKq4n83poFasuFTc8O4d9ze8QLTAK2wtLgf/1YcwQkkBT98mtrrUCcqfGMWTf/4n9d4zdFZEJqi0fFho80EJjnbWhBAKbbolbNFojLXUp3FbZUkr7bd+yhkUKooZdPB6OarGkqvW+m1EoZl0LEsKrvjXxTPLDU5FStbnUkOf/OAG5jIMV5lvp5QNjbXq+7GNBRbJiiN98IbNWUfDWoYXv0pZqIsxr8vTCJ/WrYFhcfTWwYkOYBk/3VCuE69or6nlCxbaj8i+4sVYKY62cWE6jFqqaOFwrHVxESAeeLZay6JrTrxSkq/HOK9yfdal5Ml9R7CzT57DQwDFaRPio7itDdJt8PnLZEgrFHG0gTJ
 DxxwEP1W
 VJrD2FMNpR/n2OW4iFj8cs/4SLrgGRI/zglO+xbFFCtG1Jx1Jt2oXrJj9MLXQ8EuJgFs5pWixxEM0vJxNXhuw2vHO2XF43XliE1PmfuEYf8qBr7qUf+vDkI/E3NhY0hQIq8PHBptlL2Am1lEdtIiKIET3lG1y91kUCTFZPRzYJifuQPqiQjn61Y2XRYn3+1rK+2tdwpsoZK55BNWnMcdRmnB2G1aBd0Tg6wlZRrtiTkd/EsWW2xppX2v6+jjYodP0sfrRlv934+7mxdc8vfvl3g1sLg72UZc8htqy7+V5V30+4czJhNladnCSMLJbWYWb6h3iPgy6NElCONPFPqJy1PdjhRU0sbFOlMpOaH1LBI2l2dOdcVKYZ3Kuck18rFrCQr/gzLzYcweo6DTrGhsSBlrUDS/ySlIGx3IRaKcsZyCfgrGM8vZg3ogTYBpjMQv/Q8qBamRppKlhOJijvR9SmBJWgA15hlyYBrM8YftbBs101VN4L4I38xvIGA90yTT6uSVkU0eZ12MAUtwgwjZ5SUPApC05ACQTw4QSBSeJycP53F4nWL8b8fOpmkTV9g7qH5UgndvC04ZKsXzPl4wr4wXc4Qd9uJ27wZXahMWU9XtryYMiT/vOlbLENGEgC0OtJggajVGRJtsbmRXev1LgbO8+RLt4PJU1zFdmMu914xTeDhPpeuJFD6uRC9SaS5Tj03avmvOkGfbYSJXiFJAIDs6FrZCX9Y1gRZUCJKi9XzanGD0knkBzIongztle19GlF5phGRhpDK8fNBIlE5QxG4H1guPvywuOBGg/9YMjfZM2wRZTDXpUD8P6hHkCueMlfiZ5Eh8juFOF1b3Jz4v/mYem3g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dax_hmem_probe() only matches "hmem" platform devices, hardcodes PMD_SIZE
alignment, and defaults to IORESOURCE_DAX_KMEM (unless region_idle is
set), without checking device identity or a non-NULL platform_data
pointer.

Boot memory carveouts published as "extmem" platform devices need a
default driver match without hardcoding "hmem" inside mm/, need PUD_SIZE
alignment (1 GiB on x86_64) when carved on PUD boundaries, and must
default to device_dax (flags = 0) instead of routing to dax_kmem (where
onlining into System RAM would overwrite memory preserved across Kexec
HandOver).

Allow CONFIG_DEV_DAX_HMEM with CONFIG_EXTMEM (using set_dev_node() for
!CONFIG_NUMA builds), match both "hmem" and "extmem" via
platform_device_id, honor mri->align in dax_hmem_probe() while keeping
PMD_SIZE and default IORESOURCE_DAX_KMEM (when !region_idle) for EFI Soft
Reserved devices, and reject driver_override binds from unrelated
platform devices.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 .../admin-guide/kernel-parameters.txt         |  6 ++++-
 drivers/dax/Kconfig                           |  2 +-
 drivers/dax/hmem/hmem.c                       | 27 +++++++++++++------
 3 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index c20667240080..e75b35d9a66b 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1700,7 +1700,11 @@ Kernel parameters
 			struct page allocation, unmap them from the kernel
 			direct/linear map, and expose them as "extmem" platform
 			devices (up to 8 contiguous ranges per node and 64
-			regions total).
+			regions total). When CONFIG_DEV_DAX_HMEM is enabled,
+			dax_hmem matches "extmem" devices by default, exposing
+			device_dax instances at PUD or PMD alignment (configurable
+			via daxctl, or left idle at boot with
+			dax_hmem.region_idle=1).
 			<align> defaults to and must be at least the sparsemem
 			section size (128 MiB on 4K/16K pages, 512 MiB on 64K
 			pages), and <size> must be a multiple of <align>.
diff --git a/drivers/dax/Kconfig b/drivers/dax/Kconfig
index 602f9a0839a9..834208398f4f 100644
--- a/drivers/dax/Kconfig
+++ b/drivers/dax/Kconfig
@@ -29,7 +29,7 @@ config DEV_DAX_PMEM
 
 config DEV_DAX_HMEM
 	tristate "HMEM DAX: direct access to 'specific purpose' memory"
-	depends on EFI_SOFT_RESERVE
+	depends on EFI_SOFT_RESERVE || EXTMEM
 	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
 	default DEV_DAX
 	depends on CXL_ACPI || !CXL_ACPI
diff --git a/drivers/dax/hmem/hmem.c b/drivers/dax/hmem/hmem.c
index af21f66bf872..e82ffbadfe20 100644
--- a/drivers/dax/hmem/hmem.c
+++ b/drivers/dax/hmem/hmem.c
@@ -1,7 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/platform_device.h>
+#include <linux/mod_devicetable.h>
 #include <linux/memregion.h>
 #include <linux/module.h>
+#include <linux/string.h>
 #include <linux/dax.h>
 #include "../../cxl/cxl.h"
 #include "../bus.h"
@@ -11,24 +13,25 @@ module_param_named(region_idle, region_idle, bool, 0644);
 
 static int dax_hmem_probe(struct platform_device *pdev)
 {
-	unsigned long flags = IORESOURCE_DAX_KMEM;
 	struct device *dev = &pdev->dev;
+	struct memregion_info *mri = dev->platform_data;
+	bool is_hmem = strcmp(pdev->name, "hmem") == 0;
 	struct dax_region *dax_region;
-	struct memregion_info *mri;
 	struct dev_dax_data data;
 
+	if ((!is_hmem && strcmp(pdev->name, "extmem") != 0) || !mri)
+		return -EINVAL;
+
 	/*
 	 * @region_idle == true indicates that an administrative agent
 	 * wants to manipulate the range partitioning before the devices
 	 * are created, so do not send them to the dax_kmem driver by
 	 * default.
 	 */
-	if (region_idle)
-		flags = 0;
-
-	mri = dev->platform_data;
 	dax_region = alloc_dax_region(dev, pdev->id, &mri->range,
-				      mri->target_node, PMD_SIZE, flags);
+				      mri->target_node, mri->align ?: PMD_SIZE,
+				      is_hmem && !region_idle ?
+				      IORESOURCE_DAX_KMEM : 0);
 	if (!dax_region)
 		return -ENOMEM;
 
@@ -42,8 +45,16 @@ static int dax_hmem_probe(struct platform_device *pdev)
 	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
 }
 
+static const struct platform_device_id dax_hmem_ids[] = {
+	{ "hmem" },
+	{ "extmem" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, dax_hmem_ids);
+
 static struct platform_driver dax_hmem_driver = {
 	.probe = dax_hmem_probe,
+	.id_table = dax_hmem_ids,
 	.driver = {
 		.name = "hmem",
 	},
@@ -97,7 +108,7 @@ static int __hmem_register_device(struct device *host, int target_nid,
 	}
 
 	pdev->dev.parent = host;
-	pdev->dev.numa_node = numa_map_to_online_node(target_nid);
+	set_dev_node(&pdev->dev, numa_map_to_online_node(target_nid));
 	info = (struct memregion_info) {
 		.target_node = target_nid,
 		.range = {

