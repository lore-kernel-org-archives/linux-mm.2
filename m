Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FA8F606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KdrUdOEf
Received: by kanga.kvack.org (Postfix)
	id E2E346B05F1; Tue,  1 Dec 2026 19:20:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDDE16B05F2; Tue,  1 Dec 2026 19:20:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7FD16B05F3; Tue,  1 Dec 2026 19:20:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9F1396B05F1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:20:23 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 33E7F160140
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:23 +0000 (UTC)
X-FDA: 85497136326.27.79E1719
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by imf13.hostedemail.com (Postfix) with ESMTP id 6734420002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KdrUdOEf;
	spf=pass (imf13.hostedemail.com: domain of 3Q2QPawsKCKgacaMMVLZIVJOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--suseendranb.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3Q2QPawsKCKgacaMMVLZIVJOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--suseendranb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170821;
	b=5vgnUQ2tFLrKmkFrghhxv+RT93tzJkYvYaaBhYGts+CCYe//nKCLXSp9qdcU0ipHFkTy25
	ctyYXCzjRfHyOynO3hwG4PqIB2BKeYLGbqVK5rt/3SMcjEr0TCsj6D5hyXqHg3BUg9yS6G
	Og728HKiYYRyg9Y94Qf5ZvLTqFSJ21U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170821;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p64afgbZutNjZh9pHqxrzChtE0+hd5MB94z/UWj6xBU=;
	b=D/4JHnU5sjZgoGq7gz1Yrksl5OTQBP7Nyns3UoBkliNPMk0kboqEgSDOIVBnP7/D+vlfuY
	BThOFcFAMtEKPLbRu7yeewD941l24BC/g9DOtuZf3GfluAnEJ9cs/s2aphOFsDvKfBXN3Q
	1DK+KyKU6L+8+BmVA/v+BtxrV0xqzs0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KdrUdOEf;
	spf=pass (imf13.hostedemail.com: domain of 3Q2QPawsKCKgacaMMVLZIVJOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--suseendranb.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3Q2QPawsKCKgacaMMVLZIVJOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--suseendranb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8b260bb4so7096144a12.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170820; x=1796775620; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p64afgbZutNjZh9pHqxrzChtE0+hd5MB94z/UWj6xBU=;
        b=KdrUdOEfWA/pfrjAxXN4cUdURSS9ad0sptyWxtuuSxpWQ1LVB95jOo87m4D5ECFAcP
         dTIE1zn8NlqC1yTuxSfuaE0jvAq/SXXZ27pNclsNA2FbMOcClhyWkI+u42+tjOPuq4C5
         7rMgd3aU/1wR9isrsLSIjCxMrzwsgEuJC5pR6festi+uO5Jvy25zbpDHVZhvrTR6D/lc
         FGU10eYbgJk9YDAr1ZRQPPn/NEoW9qH9iha1+VWlgfGnpuS3NhyYk9g4kNE7qGJzt22a
         ryWERG0iWb8kWSEqYb37Tg7RsIgOaZw4Kk/g15Q7wSuz3abEzZr+7u/RpYec+dZGAerD
         UrQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170820; x=1796775620;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p64afgbZutNjZh9pHqxrzChtE0+hd5MB94z/UWj6xBU=;
        b=nqsl+XQ1DOwToQWu60KYUTDnl3mNLR6xC2a4pduAg+v0rU1TmkK3dI/1IlxxA81f6J
         1qLgLruJOWUUeyM9KmYLK66288GQ+EQtj5XoOBHTApDoNC/+2b00cI7Erf1MZbmAls7a
         SWkOasCWUKCv5OdbV9NyiRBH6LEJZo8AYemeIqaQBlTl5OxkVla1NroTBf+T/qm6p5E7
         0Dg6LutR8J1SWASeAC1QqqDcYkEGM7ALxKtuyoPpQGLpdD1wNcFy+ek880e4HQNZjy+S
         Uh8caQjTg8hPmlNCHYjiuDJQ476GfZalMdYpw1eRe5F7VLdEUqXDVrO0UUG7jIGhbalZ
         G6iw==
X-Forwarded-Encrypted: i=1; AL+hErE1Rfnv2AN7LwB8DU4s2OvjhpMIySYPgOCD3itfPS8Rfe+QILO3qgWEtRuGh08Koda5HBCdBFQ5TQ==@kvack.org
X-Gm-Message-State: APuU4Z/iqrUNQbjrvlpX3gO9AVQG1GHo7j6YaEuyFY7oW6YBoqZ/rg5f
	gwz+Y9hH1zDj9xVfFnc/kXh3NTg1BXVpnzHrD0gEpwn6+u7Zzh4ZyFZS+VyRrgPum/aRPsaIRWo
	pC1iaA4tIandsIBRPgJvwtD2QVg==
X-Received: from pjbft5.prod.google.com ([2002:a17:90b:f85:b0:3b5:125e:8331])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3d4d:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b41c95b149mr38583146a91.40.1796170819987;
 Tue, 01 Dec 2026 16:20:19 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:42 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-8-suseendranb@google.com>
Subject: [RFC PATCH 07/11] nvdimm/ramdax: manage bus and DIMM allocations with devres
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
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6734420002
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ntnczkfb36ojpmfnzpxouof153utbew9
X-HE-Tag: 1796170821-293694
X-HE-Meta: U2FsdGVkX18oqY5196JiXb+l1Bvm551hA1IPfK4+t6sxYmxSk22a3/4yJln3oGo6IGVEsRQZta9L9LzBmN7JUm8oT4lAnCvSlRqmUN+3QWNw95McGCft+wd6XniieapnJKx0TJY0p0gEh1WohtZoc2I6BHO2JWFzIM0wHhrpyS7FnXF4A0iN01bDXsk9UG7ipx6VF6XI8YyT+QurzX9psUg5aBDjFh+SfcF8f6rVtTYnOo7HBXybW9Kf5KcS3dfb9O0f+nSc0Xe5zfH4+iAbR7cC/YuXxxO4Erg+Zh4WjEOSjyPmKka0L8ETbcCAGIG6JtWZrtA+w8ZwXylcx3eElbHNq0ywh2Oue4ylmxi4mWOK87PNgY13NSX8EWR69GdqC4JaulbFcnv9JUYmzGo4pwh3eF+nDEMsyvvOrl710UpbAGzMVNMCAQJY4dZ35kn7GKZ+CbEMESFRtsxjDTJL2JhUuWsJFXx/p4td/tNbgTV4CLMroIFODjwQii+eDZ05fDjsTYgXcWan+iNTPVgBoQVXG7vQksfQZx/XpZnyqGm6E4PBK5rQkWFtYZAs6Q+C0fNS3qtDtcwueHygm5X2TctnNMdHw+Q28//qkZgK7uVMhU0FaAbg361b0YOmIVDPssduoj2wsJokB7HdUf7Phbsnixt3cPoY7l6pvHMQcVeyBZ1l9cR6llRtyWahrBxhxdKJyVvsBUdkfQXTNIWaKTJUeVi+Z1+Txfcv/eRjnrS/j4mO9ADtSCN5IgjYfUlGC5H65MSqnQdlreRaBxR+Kr4HfkObRIHTqOYh8UEEVbEgG22LFAyLXObgdJQA94XXnc3nXA4f1jrhiN6ILAAHiKlraYiklR+J2iBfJ1vVen3X5VCYC8tMvTlrI0jnur3BQyNnAFggkE3li+cOfXxXLddokSdvxAv2RfdMr3KYCPorKYZ5ijn93VGWFqHI19lzRkpgYlyNCCHuD+zYEWe
 QQ0GunqW
 Of+32sZRoy621m7jSMvtd0i1CoAb2U/0qi10fACT8jBPodNCGgbeiKCt2MK53N2hG8e3spl4jHTicb83XpJEVMDadc5WE7zGr78R39XrBb9/kH5snyOmH+B4vQo+M9Gz+QpZpVBOEQTswNNOXxmqeTJgC7rLBhJph9cEox6Omq6x41Ksn2odNXqssHySFOQ5DHyrGQNNJnSbucnIVDbMaS+lXJozn72mbDyL3OOz1r9E9wBq1pLK5IWU+Hp0HqwdS9/aanMCiRe3OwvklWHj54TvNGR01rYoueBi5YlXztqUspwo1hq3+jkNmtukzuPSAgQrCvrVt3D7XF4+1UdAfnV1kaY3XdeRQEw7YL2DubNBc2nXSmDE01HR9jbS5QOY7PiFLH6g3vSVvknS4s6m2Ej5Od+KebIn8ichYzb6KUgMAK4Q2KmCCCZvdYyw6IeYSC+CCq4bykU9vJxlPea9Yt62jD2til7ICRRQerpHpReFmK7TQUdgpsG4M3RZygKtbjRgKh5qEA+3ZTnXotN+oAcSPeAOu7wUnFTqMmgsvvdEM/6+Y9kM6lIg31u3Raof0UDdzmRbqTJ/AJwiks+uTQ9p1XeGj6udFDX9yhoRgXFY2dHzIZlRQTntMMjoDZYxxPnpYczeoBUMBFf++wmkXdflJ5Eiq4u5SZbafnr6ooUh05Y0t9PZXJ3hS18Rn6kVHlbSOcPSMRfzIS91szrAhclN85WgdnRtosPrJmSeE4gyfOCYkIGgONWQtsMk8RIHaXZuprMfeaxlQR6dp4/XbHeMM5kvfJjltGxqAJfqDijn2AxtG/GZ6oYmOSHHHXpUgtOdpdUfvTfRkEEn7WaWRiG6PnQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ramdax_probe() inherited a static nvdimm_bus_descriptor from e820_pmem,
sharing a single descriptor across all probed pmem-region platform
devices (and omitting nd_desc->of_node). In addition,
ramdax_register_dimm() allocates dimm, nd_set, and the memremap()'d
label area without freeing or unmapping them in ramdax_remove() or when
a multi-resource probe fails partway through.

Allocate nd_desc, dimm, and nd_set with devm_kzalloc_obj() and map
dimm->label_area with devm_memremap() so each device owns its bus
descriptor and devres releases DIMM and region state after
nvdimm_bus_unregister() on unbind or failed probe.

Fixes: 43bc0aa19a21 ("nvdimm: allow exposing RAM carveouts as NVDIMM DIMM devices")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 drivers/nvdimm/ramdax.c | 123 ++++++++++++++--------------------------
 1 file changed, 44 insertions(+), 79 deletions(-)

diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index e76fca736d76..cca470d071eb 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -11,7 +11,7 @@
 #include <linux/libnvdimm.h>
 #include <linux/module.h>
 #include <linux/numa.h>
-#include <linux/slab.h>
+#include <linux/err.h>
 #include <linux/io.h>
 #include <linux/of.h>
 
@@ -31,16 +31,16 @@ static void ramdax_remove(struct platform_device *pdev)
 	nvdimm_bus_unregister(nvdimm_bus);
 }
 
-static int ramdax_register_region(struct resource *res,
-		struct nvdimm *nvdimm,
-		struct nvdimm_bus *nvdimm_bus)
+static int ramdax_register_region(struct device *dev, struct resource *res,
+				  struct nvdimm *nvdimm,
+				  struct nvdimm_bus *nvdimm_bus)
 {
 	struct nd_mapping_desc mapping;
 	struct nd_region_desc ndr_desc;
 	struct nd_interleave_set *nd_set;
 	int nid = phys_to_target_node(res->start);
 
-	nd_set = kzalloc_obj(*nd_set);
+	nd_set = devm_kzalloc_obj(dev, *nd_set);
 	if (!nd_set)
 		return -ENOMEM;
 
@@ -62,34 +62,28 @@ static int ramdax_register_region(struct resource *res,
 	ndr_desc.nd_set = nd_set;
 
 	if (!nvdimm_pmem_region_create(nvdimm_bus, &ndr_desc))
-		goto err_free_nd_set;
+		return -ENXIO;
 
 	return 0;
-
-err_free_nd_set:
-	kfree(nd_set);
-	return -ENXIO;
 }
 
 static int ramdax_register_dimm(struct resource *res, void *data)
 {
+	struct device *dev = data;
+	struct nvdimm_bus *nvdimm_bus = dev_get_drvdata(dev);
 	resource_size_t start = res->start;
 	resource_size_t size = resource_size(res);
 	unsigned long flags = 0, cmd_mask = 0;
-	struct nvdimm_bus *nvdimm_bus = data;
 	struct ramdax_dimm *dimm;
-	int err;
 
-	dimm = kzalloc_obj(*dimm);
+	dimm = devm_kzalloc_obj(dev, *dimm);
 	if (!dimm)
 		return -ENOMEM;
 
-	dimm->label_area = memremap(start + size - LABEL_AREA_SIZE,
-				    LABEL_AREA_SIZE, MEMREMAP_WB);
-	if (!dimm->label_area) {
-		err = -ENOMEM;
-		goto err_free_dimm;
-	}
+	dimm->label_area = devm_memremap(dev, start + size - LABEL_AREA_SIZE,
+					 LABEL_AREA_SIZE, MEMREMAP_WB);
+	if (IS_ERR(dimm->label_area))
+		return PTR_ERR(dimm->label_area);
 
 	set_bit(NDD_LABELING, &flags);
 	set_bit(NDD_REGISTER_SYNC, &flags);
@@ -99,24 +93,10 @@ static int ramdax_register_dimm(struct resource *res, void *data)
 	dimm->nvdimm = nvdimm_create(nvdimm_bus, dimm,
 				     /* dimm_attribute_groups */ NULL,
 				     flags, cmd_mask, 0, NULL);
-	if (!dimm->nvdimm) {
-		err = -ENOMEM;
-		goto err_unmap_label;
-	}
-
-	err = ramdax_register_region(res, dimm->nvdimm, nvdimm_bus);
-	if (err)
-		goto err_remove_nvdimm;
-
-	return 0;
+	if (!dimm->nvdimm)
+		return -ENOMEM;
 
-err_remove_nvdimm:
-	nvdimm_delete(dimm->nvdimm);
-err_unmap_label:
-	memunmap(dimm->label_area);
-err_free_dimm:
-	kfree(dimm);
-	return err;
+	return ramdax_register_region(dev, res, dimm->nvdimm, nvdimm_bus);
 }
 
 static int ramdax_get_config_size(struct nvdimm *nvdimm, int buf_len,
@@ -210,60 +190,45 @@ static const struct of_device_id ramdax_of_matches[] = {
 };
 #endif
 
-static int ramdax_probe_of(struct platform_device *pdev,
-		struct nvdimm_bus *bus, struct device_node *np)
-{
-	int err;
-
-	if (!of_match_node(ramdax_of_matches, np))
-		return -ENODEV;
-
-	for (int i = 0; i < pdev->num_resources; i++) {
-		err = ramdax_register_dimm(&pdev->resource[i], bus);
-		if (err)
-			goto err_unregister;
-	}
-
-	return 0;
-
-err_unregister:
-	/*
-	 * FIXME: should we unregister the dimms that were registered
-	 * successfully
-	 */
-	return err;
-}
-
 static int ramdax_probe(struct platform_device *pdev)
 {
-	static struct nvdimm_bus_descriptor nd_desc;
 	struct device *dev = &pdev->dev;
+	struct device_node *np = dev_of_node(dev);
+	struct nvdimm_bus_descriptor *nd_desc;
 	struct nvdimm_bus *nvdimm_bus;
-	struct device_node *np;
-	int rc = -ENXIO;
+	int rc = -ENODEV;
+
+	if (np && !of_match_node(ramdax_of_matches, np))
+		return -ENODEV;
+
+	nd_desc = devm_kzalloc_obj(dev, *nd_desc);
+	if (!nd_desc)
+		return -ENOMEM;
 
-	nd_desc.provider_name = "ramdax";
-	nd_desc.module = THIS_MODULE;
-	nd_desc.ndctl = ramdax_ctl;
-	nvdimm_bus = nvdimm_bus_register(dev, &nd_desc);
+	nd_desc->provider_name = "ramdax";
+	nd_desc->module = THIS_MODULE;
+	nd_desc->of_node = np;
+	nd_desc->ndctl = ramdax_ctl;
+	nvdimm_bus = nvdimm_bus_register(dev, nd_desc);
 	if (!nvdimm_bus)
-		goto err;
+		return -ENXIO;
 
-	np = dev_of_node(&pdev->dev);
-	if (np)
-		rc = ramdax_probe_of(pdev, nvdimm_bus, np);
-	else
+	platform_set_drvdata(pdev, nvdimm_bus);
+
+	if (np) {
+		for (unsigned int i = 0; i < pdev->num_resources; i++) {
+			rc = ramdax_register_dimm(&pdev->resource[i], dev);
+			if (rc)
+				break;
+		}
+	} else {
 		rc = walk_iomem_res_desc(IORES_DESC_PERSISTENT_MEMORY_LEGACY,
-					 IORESOURCE_MEM, 0, -1, nvdimm_bus,
+					 IORESOURCE_MEM, 0, -1, dev,
 					 ramdax_register_dimm);
+	}
 	if (rc)
-		goto err;
+		nvdimm_bus_unregister(nvdimm_bus);
 
-	platform_set_drvdata(pdev, nvdimm_bus);
-
-	return 0;
-err:
-	nvdimm_bus_unregister(nvdimm_bus);
 	return rc;
 }
 

