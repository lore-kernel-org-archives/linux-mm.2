Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 459A9606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 04:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Qu0kRMId
Received: by kanga.kvack.org (Postfix)
	id 3F8E16B05B6; Sat,  5 Dec 2026 23:15:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A9E46B05B7; Sat,  5 Dec 2026 23:15:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 271C46B05B8; Sat,  5 Dec 2026 23:15:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E7AD06B05B6
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:15:21 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5C0B91A05E4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:15:20 +0000 (UTC)
X-FDA: 85512243600.22.404871D
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	by imf21.hostedemail.com (Postfix) with ESMTP id 750F21C0004
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:15:18 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Qu0kRMId;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796530518;
	b=TbSeZQcU51oUoxlAueLLmNMGGeFaMvx04mZoRiiVNtSgPYfwITjcYTYfBjjabr9JjTboW5
	QQl049wP7wLV3wpRmNxsc3Kjo10Js1wP32TRNLq7NlqdYoO1UPI664498xqBwK1JTI+5kY
	GHgFd0vIe0dwwFyDaNm++ZuZlrmNqj0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796530518;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oLZywBlN/4GMPqYIMkJRA3dlzzAvNiuLA9UMLYpIH2g=;
	b=FCXI8J3/FsKEn4bhdn1oj2t4pTi1Dqkknfc76rhnek0tPWlfbsmxnkGtr18lgDIfYIFXhP
	h8syRC1YcM5rs5CS3Ey1wBOYxqk3P96EKG0HEO/Zo/AzONspkesyGj3MCL1q/r8R2o34l5
	CZoETotu2oraOP2kZpmAFwkFxbaN9dE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Qu0kRMId;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67583c777abso2404128d50.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 20:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530517; x=1797135317; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oLZywBlN/4GMPqYIMkJRA3dlzzAvNiuLA9UMLYpIH2g=;
        b=Qu0kRMIdT/nzCdQQWGj8AgJLOFyH0bFHfF84bQgUccRFLcMA15SZFlVZ9yXnzFYzwv
         bUEt6KOLtWMgcPB87Hu5OymNThQ42F0BSnsL8UjtoRileRKpppxTZ6/EVHhL9CHE+fiY
         RtHgtkpoGDkykTETOUh4heEXGJV0oGVjKQ6kk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530517; x=1797135317;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLZywBlN/4GMPqYIMkJRA3dlzzAvNiuLA9UMLYpIH2g=;
        b=vmUlSdu5+zlTPryi3CtWzVL2im3rukfltyKue5h239oEhPJ/PK25zIcPB7tDzOUG+6
         02A37wVKoEl/jOAF6Tlybp5uezHgpqyERX8yJl63+B5Vv1ErOUTgCvJDjOUZfVECRs5n
         bQ5il9sMAE7GPktlNPt2cYNlDi2IYTTf/o9jBVJfEB/iFYbz83o2LonAwkUN4VaE4VBr
         omzaZn8Y4bE4miRIbi/R7BQM3o0G0Wq1arCj6yc3iMrlybaOGp7HGqt3IPGtpGyJK9iM
         VNNvsGc/SO6tqpq3+1Zl5ZLy28/icS814tMVyS9A41ju7ER5fZsCBgS9XSelbkGpMQSh
         c+IQ==
X-Forwarded-Encrypted: i=1; AL+hErEm27JOmSQ6h+qLWcvRA74SaoNvfLD7knLk4LOMacIfL2rTDrkoK4Nmv8jMclAE6W06Q2O5GaLd/w==@kvack.org
X-Gm-Message-State: AB4q+uGmRJT7V/AQz1NfvU+O3X/4MZJGxzH/yb0f0DG6rzvuE0eJEwcA
	m1DaH+9vNuc+Klqi/KYvIYbCX+EOp6MT5jhu9D720P1B4gcTFFKadF7z84BY5Wlg0uFp79n4wg2
	7KWUmfdkhichZ7u58wQ==
X-Gm-Gg: AZFdTZekkLwaKM3+3HfIrrXwkJ3H/JNxOy00FDtPo24Y9K/58tFegGKte/HeJGqe2m1
	AHsAlQCcx4eV6KRfk9ouas4Fu4HVlwS2R1ak1zaAtMYl0NjSeQYiWjjR4iIe3D+ze6QOov3rsz9
	99NzVAJM+j04JMMFvXI/UaVfzDevhWu8/PpT1/E9G55AodLyb9UdyW54iC00wjwOBGz+ll4x+4u
	UcPU49UZ/kjAmYqYdks1yu94RmzDc4ewNBZTYWlsyvJxUhsGcKnOQ8ruTXe3xSCmLJZWgXG/0lL
	n39FxEiyR7tu15FpfNjIOuKipuREaYvkJp1/uqjFKmkXrP/sd39QqiqXeNcJPQdJfAyrP/gMQ3s
	wJ6GcFwlRB6FDre/xilbc6f+CewhRbaMmjZYxhiAkPGI0ikIzu+ytpnwYvqXbbL2z7fCWaGtDZT
	ts1eAv68dRLjl0llwD/86R8B5t7gP7EIjNYTdQYIkNkDLiShg/uz8XmZuSM/FXjA5Cb9XfM9srY
	rQlq3HS9nmLdsV8qYtYT1mm8n4+oUkbdy7mrnM23q2YwH8hVySBrKmKkbOZTtuE8XAh4SbVEOaZ
	mnVEHhGsEZYBIGUegwcpAkmdlaJVZ0DIZp904KkILLndufU9beb7vnroem26EaVtSOjQi+7w7Lc
	ftwBLuY1TVwLtEc0mJHURQJWQX7c+52NU553UlRoIGegP505g00L2KtHnz/LhIxcgyX0cemVP2J
	OA/8d/UIadjLIdvfwMR8GYrDofFL9NwwWqPlhoKJnH5msxB2Suv5xbnnkAfs9uukQdfFUsd5p/L
	IH0yab1hRMoWuiFKC96h5E=
X-Received: by 2002:a05:690e:138a:b0:67b:f56b:4a4f with SMTP id 956f58d0204a3-67f6ec43c2fmr3046136d50.26.1796530517566;
        Sat, 05 Dec 2026 20:15:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm3073485d50.8.2026.12.05.20.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:16 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:13 -0800
Message-ID: <f04330ee4f635c5de6eadff66ad88fd8c1018141.1796530230.git.chris@chrisdown.name>
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] kho: drop the handover if preserved memory can't be
 reserved
To: rppt@kernel.org,
    tatashin@kernel.org,
    pratyush@kernel.org
Cc: pasha.tatashin@soleen.com,
    graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 750F21C0004
X-Rspam-User:
X-Stat-Signature: acktaentgqpkpt3uy1gd767tx1yjrf66
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796530518-494446
X-HE-Meta: U2FsdGVkX19myUNVEiT0BOFYn01UDEVQ6IOvKGubC9uNF58Qcf4UBD/P50G1xNa/bkse4NqKAi6N6EfJzKqDsoonMSzoaFrckuBZjscWZPmx30MKZ/sSFSp3mbXOgnEfEl9tsFaAVudS8dFouU3WngPq9UekE6mNyGTHQ4WYysBbXF0fCWsHPsKOXfdhMZ0FJjt7Yxet7jwoFvYrfaJL9gINmiqZd+7G6IbbBdmfgq12QUcS+GY9O5gvgfJOg+dmP5vHV00VR8VV2p/3NSoMwLumFq7pyuU84vWRv8urE8o2PJrCMd5oel2rayFLvuAqBi9FZahuR5p0dVKDqfY8mgr4wWAEq67s14F1NDC2byUzVeMMmcK1cfwnk9C2Ob2zVWG4Cce2kH2qteV7ELQ3G+3s88NMgh7p+1/4PuOkuGFMhI//kG2JGY0T+eSOwYGzfhsHKOQqiHK+fbcF3C/AaqBCMHyseEXQX5w6ONR5kctSz7tGb1yf8CjBp1nVqTQdVr3JCIAvzVyPpYUoylu8WpgNERkF7fQCOvu6CRyxAI/tmYz/zkv+D9WA0xLSQbje35VpxkKdD+DOApnRe86VFLF8oRrLnhFrjseItSojfovVRO4M8mZzo5L6LBZciT8K53UoI8TVbGSaQs38V5E7CefAefxav+scGzP6aE9NuVSKbqYTLKEFBnWFlgobwYznKCepfBtuDkrhVn1eRlAkQC9lWWjCuoPa3ySTVPdlAM0nyolNVmqyY1GYlEC7yhgAxWcF4ITuj8edOgSJ6jEPNmEM9NYJEeISKGtj0qZI3lK6R1w6Z3ssU8k6g937ytDSZfUVc8tcNNNYx7veG5KYE46iWO83Hj3FyX6MspJLd/m3tHGpESa6T/OyJ5RYm2WMU5PPyrLm6tOSYP0LwzVfQgPS3nScl8FDIWWe20Eosesrkz7Mj//ZaaRCyLOg+94Hfly0FO2eLhRcpbyMTja
 +fNmi9Ef
 R+da4R7Qgz+ZdzEqlag+Wt7iX8/R7jPikvv7ICRySlVHj1nhS4MdBTZaU7GagZU4KE03FTQzjjQMmh2seDJfmYTi+9uvUYQGWNI47Jwt+H2NkLPOGvafjYwj/7ltuJ3ckIAiknKaZ19MaB+9MfikeKlScD8G5dlPB6Xz7w5+ZIrepISFvJQxLyDK9YgeEUuBGe4xufPa8IRJsMgEkL7EL86DRo56dPt+YCCkd+amV5PuXeQ/j78FuAWA5G1qPCtmNerQp7xjFonwnvOfyuUaUWrJhNBXfNqDyg+wKC5H7wbELWcZEQdDeYq4XE+W4rlSFNTohK90TybSEcdnrJ+E+bT6Eg2Tcg7zOlPVf+To54DcEBjd4LF6jMgrlMHXXQrTdyc6lWyy8xb+OjnqUTlk/1um4C41YAnFwt/a3XFcEtxGqFS8uqE/FwKHL9H80npWQbzZiXpMFx7k4i85QqrLTWPamdzZLTvo9o8PZir9p+FqcYI4xgfImtFFw6F2vgSBFqOGRwzJCNxgXfRteI2+GyeRjlX6AOPoOMy0E2DiDlPdnuDsWqcDsqeD0oYfRYMBDkjzK7S6T3rNWXw0iXfzFgtidEYMlbUwLhEBgvnoZDY2n2+qqKZjcthP7G3ZEUytsKEfMECWWYflSXw0FEC+POiBFTDuadiTRLeO1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kho_preserved_memory_reserve() reserves each range of preserved memory
in memblock and marks it noinit, but ignores both return values. Either
can fail when memblock has to grow its reserved array and can't find
room for the new one. At this point in boot, memblock only allocates
from the bootmem areas and from blocks with no preserved memory in
them, so for that to happen the bootmem has to be close to full and the
preserved memory badly fragmented and spread over most of memory. It's
unlikely, but possible. When it happens, the boot goes on as if the
range were reserved, and two things can follow:

- If the reservation failed, memblock_free_all() hands the range to the
  page allocator with the previous kernel's data still in it, while its
  KHO user still expects to restore it. A memfd preserved through LUO
  can then get back pages that belong to someone else. Oh dear!
- If only the noinit marking failed, the struct pages can be
  initialised later, wiping the KHO magic, so restoring the range fails.

You might wonder, doesn't this not matter because the boot would fail
anyway? But, in fact, it can go on, because the memory map is already
allocated and nothing else needs memory from memblock between the walk
and memblock_free_all(). For example, if one preserves a memfd with
140000 pages interleaved with another file and then uses reserve_mem=
to fill most of the next kernel's bootmem, one gets this message for
each range that the kernel can't reserve:

    memblock: Failed to double reserved array from 131072 to 262144 entries !

That kernel then boots to userspace as usual, where retrieving the
memfd fails with -EIO:

    WARNING: kernel/liveupdate/kho_core.c:531 at kho_restore_page+0x157/0x170
    memfd_luo: Unable to restore folio at physical address: 7fe62000

Let's return the error instead. The walk then stops, and
kho_mem_retrieve() logs the failure and drops the handover. The boot
carries on without it. Ranges that the walk had already reserved stay
reserved, since freeing them would need the same array growth that
just failed. The rest of the preserved memory is released like any
other free memory.

reserve_mem= revives its regions from the handover before
mm_core_init(), and relies on the walk to reserve them. They have to
stay reserved when the handover is dropped, so make
reserve_mem_kho_revive() reserve its region itself.

Dropping the handover is only safe with the previous two patches
applied. Without them, kho_init() would release the inherited bootmem
areas as CMA while the kernel is still running out of them, or free
them in its error path.

With this applied, the same boot logs the failure once and comes up
without the handover:

    memblock: Failed to double reserved array from 131072 to 262144 entries !
    KHO: failed to reserve preserved memory: -ENOMEM, disabling KHO revival

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Reviewed-by: Pratyush Yadav <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 18 +++++++++++++++---
 mm/memblock.c                | 11 +++++++++++
 2 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 959413599073..055e0fa3e604 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -623,6 +623,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	unsigned int order;
 	phys_addr_t phys;
 	u64 sz;
+	int err;
 
 	phys = kho_decode_radix_key(key, &order);
 
@@ -630,8 +631,14 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	page = kho_get_preserved_page(phys, order);
 
 	/* Reserve the memory preserved in KHO in memblock */
-	memblock_reserve(phys, sz);
-	memblock_reserved_mark_noinit(phys, sz);
+	err = memblock_reserve(phys, sz);
+	if (err)
+		return err;
+
+	err = memblock_reserved_mark_noinit(phys, sz);
+	if (err)
+		return err;
+
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
@@ -1731,13 +1738,18 @@ static void __init kho_mem_retrieve(void)
 	const struct kho_radix_walk_cb cb = {
 		.leaf = kho_preserved_memory_reserve,
 	};
+	int err;
 
-	if (kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL))
+	err = kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL);
+	if (err)
 		goto err;
 
 	return;
 
 err:
+	pr_warn("failed to reserve preserved memory: %pe, disabling KHO revival\n",
+		ERR_PTR(err));
+
 	/*
 	 * Failed to initialize preserved memory. Clear FDT and radix so KHO
 	 * users don't treat it as a KHO boot.
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..3e356299167c 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -2746,6 +2746,17 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
+	/*
+	 * KHO reserves the preserved memory, but that happens later. Handover
+	 * failures can leave it unreserved.
+	 */
+	err = memblock_reserve(*p_start, size);
+	if (err) {
+		pr_warn("KHO reserve-mem '%s' could not be reserved: %pe\n",
+			name, ERR_PTR(err));
+		return false;
+	}
+
 	reserved_mem_add(*p_start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
-- 
2.56.1


