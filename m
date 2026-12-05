Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCB7A606A695
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=V1mtDhWU
Received: by kanga.kvack.org (Postfix)
	id 342C76B05C0; Fri,  4 Dec 2026 22:27:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31A016B05C1; Fri,  4 Dec 2026 22:27:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22FBA6B05C2; Fri,  4 Dec 2026 22:27:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E1D986B05C0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:20 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 590BB1A0559
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:20 +0000 (UTC)
X-FDA: 85508493840.27.B4D6457
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2AAED120005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:18 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=V1mtDhWU;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441238;
	b=H28vu35KZsHviQ53TtkX3F3cgWEcbOO1Vm2Uj6dUzJwHvh7QNfH6yP+phmsqsmXkcQrZmm
	PQtmRQy0Bk1si3VizmujpJc7djqMHTwlcBJtS7ywYwf1M36RnUxM1HNytNVPXIvhCcSlry
	hH7r3oYVZRUYQ6cYg56LgCu6Y8HIIUs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441238;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=thm3vt4EXsIpPfusXUDvbgakvzdB6ziu/oVg2E+X84Q=;
	b=alRbmCqqB+jbIbH1nCAG4PYKNKq/ORoWQmzHxWk3tfsf6wyx5skY3S5/6cDRUDjCoANwaN
	zaXbp2Tl5poDSlIp8AuU3Ero2e81257CLBqHDRv0MVf8f4LKSuX4uJPPT+q0Ec3OJ1TcsK
	FfHdbWvzZhofzBZBRG8c8CBBuiT91Ss=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=V1mtDhWU;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso974751a91.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441237; x=1797046037; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thm3vt4EXsIpPfusXUDvbgakvzdB6ziu/oVg2E+X84Q=;
        b=V1mtDhWUaB8hbbJN4CCRBc2Ml7xGZ4PANdq5c+98OV8LPLGlcHN0rffAayPSOiKtsc
         U9D8cXKLyBPmYB1CALPCwn3U5lWmwD2V6HD3qHsiAweal+R9bPbIpwh5AbJXxBC99VFy
         wFCxjLJNGgArFkSlKdcmmvZ8RDpqvzxOfB7SXxsdIkV/n/1MJBkrY6gwphKmZiG3hERm
         QqZjiG5EiCn5crKaBjZCARLapWANYQt/mJRPdeHBvQsVHBAPA/ejFAe9qUDqDmNuxrqa
         u9KnXcSBgmbPF5aVkJZZCuP0S651cn+wKuh+eN0sviC7dN1NyAiTZr3iO9AbtcXNqrKE
         bxHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441237; x=1797046037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thm3vt4EXsIpPfusXUDvbgakvzdB6ziu/oVg2E+X84Q=;
        b=uQ12ryssDgDbM7rSsQx5doxSeGR7LAWz0zt+Bb1aG6Lv06HdyUhXZnHkkELYF4mY5N
         rajkcoM86IYHUFceKKo7vWu/d1T2Ks5JyFm8+xci7MJ+8UahaaNtXS3HXkoBrhvzLPzo
         RaCBG0s0oSaiU98h9JgFjJB6bXrP7xxKlzqvWAbn06bjjkjgK7U1DVWCxWkHguHezCEi
         XMpzI7Fm7wmjHUZA3ADToofEuREXYdvPRXM56ucNzkez/oOJbCSUbEbubtr9i4dKnsz4
         4wGl8mwlZvZV0H/6pyn2ptkYJzwp5muKWCEvz9PH4dQ9kDACj2wAKkul9VubCmn3+H3p
         UIzg==
X-Forwarded-Encrypted: i=1; AL+hErGEOGRv0Z2kSs8q6Q+rOTqSsDz27nQqvV05MLIDkERnvK0zXuaCopiAG+BIp29Nax2Jp7O/r0wJ5g==@kvack.org
X-Gm-Message-State: AB4q+uEtdtg32Xrinr+neSvSVzyXUBFad+pZh3OMlSkeFNvIM6ELkwcA
	ElKjEDjTHSjurW0zCxsaNo7Epq+ISfxFfYKCJpMnqU6y8IiHJ6UIzqpYODK9akocuE0=
X-Gm-Gg: AZFdTZdVNHbVNuVvhvnTdtUAVMpSen7bGY1WxqDTVDpwv5gvSw7k20WIGL9BsLysp+w
	BemfND+t4UVutsDuCjpzoTpPCUfZzU7b1ATgzRPqSsdG0HFzcZJ6F1526h4oM50d6tdXq3KWV30
	y8wWePOfxR2V4KVOe+ueWV+C3Ez/EzbK5YN7gl2utNA+gnipPVedS0/rnCfoLOzm4xzqAuvNrfI
	EjyU3gHjqoWBPM4XFu4/OwBB34BOfhqyH3kPN6aE0c5ydhrFHGsiJBMmFb/TH9CAni6e9HKo2WW
	v8nxK+ag6zm3YPZVPM9hPgY5QpVm5dw/znzo+WJJrTDVxgBBDDyTZ7nYZldgPZtnAKDKuCtcttV
	v5UQ+B6NgQLOBOc/c9WeGZUWjBoVBErE9WoOHzi8sPj+bz+dM34sd44YzJ8euhHzyNmn+1BD0LO
	HGsqo3igaKcoNeQasnFpR+9pEh3nYH2gdJK5RpTwllan6TpahQEIY898UVJfYOEQKaaX2xX64LX
	s540hrYjfh+XLeGS4omXyyZdCwRemQJXz+V3Oz/jr4CLbqHJu7t/TyiiG9ScOnX7fer6mH2HRvO
	eDYMw2Pu91cB4KM8dCssxxDoRiWsmATE6u12YC7NgQlLcXBOUSzfTOM=
X-Received: by 2002:a17:90b:2e0b:b0:3b3:c3b9:7de6 with SMTP id 98e67ed59e1d1-3b621419229mr712718a91.13.1796441237018;
        Fri, 04 Dec 2026 19:27:17 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:16 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 5/7] powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Sat,  5 Dec 2026 11:26:25 +0800
Message-ID: <20261205032627.4745-6-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rgi7zosysee4pbdoucxa3kizo7qykh7z
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2AAED120005
X-HE-Tag: 1796441238-765513
X-HE-Meta: U2FsdGVkX1+UdqOzd6v6Aysv3qURZI7u2/7rJ/EODuIVumPRtmjeVs+5lDRum+J5c3gpfy1XMVTUZsOSa1S1UnMY+I+PuqXiHoujisCJ60+HfX50xp6+LZZ+amv0ZRlkRDMViNOGmQYZ23dYwuvAibSLzws5in1zGh3PqPAeLO3uiXCyvxQIpiEK7zonlGHkOFRL+oSBhAyb976f0tGW9xagP/ZwMkkvMe8NeyWrC94sMUfJ9MxPHbYvDGYztMyEZrkZTVs44Fb2t3CI6MhyGKi0m7Kd17qW+kgXIPiD0mJpMuuzUpnpPxPYh30ewpzvR7Zd+7ZbRgA4s9C83xDrCK6Mid/N9MAm9EcHbTtsoJRoF7QXh7zaXJ9MgBNT7EESIdrra1hQkb06zCEliy0Jq59JGCo1u0pLiKmXdUUka/atpnf9F7/Q7rclxP/+IQafij3H6n5Di8075c8f63KZ+X+9s9F1KaKkqdezadJ2Iz6lmjPVhJF80XWC4oQ2RHzsH+dZQ0i7DgEAKandjh4qwyq62ytR1Y6AivF7452So/vjJV/QnQusnLFdN9nInpCegY8zHEuGmSNbGvbgPg6O2sE58a+XqmoQ1F/b1Y98b2zTo6Y8A6JVf9H2rP+xkM5ik8j/enjsajwJ/eNLqyzXuhZpU5uRUHWqccZ8i+fuCtKTbGYdOE1r1KVqTaeFUTk9exgm1LYolJKeSIwEu5doJc3k6qffo57kC/sKsxt4tNWm4nrJkEuxEWnp1xksHnWdZLl9SLjtYs8QrHToc+qY6fOhZfF0lVSVZs5Q2hTax0eBYpxAQ+HKTDXaI4eMNd4yI5f9Uq/BM7DKLUHP9r8Tgw/J2e1cnH8DvvdWPo66XQjdPOZCr0U1OX/+MetNLEQNrRV2Gbw/7wIKcDcFEuN9yJPgYti7N/UMRErukp4Sd3h/v/Nus8QYEIBQsMj7SxnrWdtdnC358ONIOkvcgoF
 iF3YR8Qs
 vMBiY/uTUwOewoH81cK8rzgvaSBjm7XS/5cwSQW5loInQRyt0aI3xhnRUU1Wd+aM3D9aZRqyF1xrCt4zFav7PgiljMFIVcsZDR+218PI0qkrWZCVkw3JdwG6gOGtUcHCKCred8OWknB5e4MQ50Rs7UqSWyy55kayj94jdBdCMyErIE07LC8b/FPG03ZQ64q8emXCC1bfAKEmbDL3qVYHf5iHsR9Y1Ku3FskhCZGEqjhYNNcp2KqwZymK4c4JWCIcPt/D7Ojl3273PTFokTfpavutQcaGZPJq/kw0UBUVX5GrDBObvj5VGZOEa5FMKTudoE6LWBlYuz7oC182MAwszgZ8qisVLxzeJwhCEtalfYIafhVtLt3prrP39h3fqrTKse9blj2iz6avl3GgfypITCStxdsUTmtvQz6oPa+X/OVrikw6ekXJjTPo+tPDdFVbct9o2JHBCXBd5lL4Pr8H8i/YwHoVIqq8okotmcThSdEwClQrZZvHJX1RyNXcBSN/F0nV6LOucyunzpEbDH0p1HZxWv6EUJzFMsvUTQjn0jIOac3+HvY2VClgEToBkRctG4FqmgAFTn755ZlfMDPHEHA4rgAZUewDxVEmZT9yfVIrSYjqMc9klYMYKsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC radix vmemmap population has private implementations of
vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
helpers in mm/sparse-vmemmap.c.

Remove the radix-specific overrides so the common helpers are used
instead, along with the per-PTE ptesync in
radix__vmemmap_pte_populate(). Since commit 4edd70ee6a7d
("mm/sparse-vmemmap: flush_cache_vmap() after hotplugging vmemmap"),
the generic sparse vmemmap code calls flush_cache_vmap() after vmemmap
population. On PowerPC, that provides the necessary ptesync.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Note the removal of the per-PTE ptesync in the commit message
  (suggested by Lance Yang)
- Collect Reviewed-by from Chris Down and Lance Yang
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 26 ------------------------
 1 file changed, 26 deletions(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 63f369d296b4..f8217de00bff 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -978,31 +978,6 @@ int __meminit radix__vmemmap_create_mapping(unsigned long start,
 	return 0;
 }
 
-int __meminit vmemmap_check_pmd(pmd_t *pmdp, int node,
-				unsigned long addr, unsigned long next)
-{
-	int large = pmd_leaf(*pmdp);
-
-	if (large)
-		vmemmap_verify(pmdp_ptep(pmdp), node, addr, next);
-
-	return large;
-}
-
-void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
-			       unsigned long addr, unsigned long next)
-{
-	pte_t entry;
-	pte_t *ptep = pmdp_ptep(pmdp);
-
-	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
-	entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
-	set_pte_at(&init_mm, addr, ptep, entry);
-	asm volatile("ptesync": : :"memory");
-
-	vmemmap_verify(ptep, node, addr, next);
-}
-
 static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
 						     int node,
 						     struct vmem_altmap *altmap,
@@ -1053,7 +1028,6 @@ static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long
 		if (reuse)
 			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
-		asm volatile("ptesync": : :"memory");
 	}
 	return pte;
 }
-- 
2.54.0


