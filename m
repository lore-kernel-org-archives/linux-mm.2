Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79694606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZW2HcGFv
Received: by kanga.kvack.org (Postfix)
	id 30FE86B05B8; Wed,  9 Dec 2026 06:30:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 249956B05BA; Wed,  9 Dec 2026 06:30:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1465A6B05B8; Wed,  9 Dec 2026 06:30:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DEA396B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:30:47 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5957B80375
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:39 +0000 (UTC)
X-FDA: 85524226998.19.6664642
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7FA0C140016
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:35 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZW2HcGFv;
	spf=pass (imf26.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796815837;
	b=N3VwXvAuKG5iNt4q3CKeNwSVHwwZ63cxXpxGvfxj1eswtwTM+ENnrr1zSZONSBjgnxuxej
	R1atNED61j7JqBCiFjGlGwEcan6TbVNSssFVScnpkqGwlnmCteYNKvy374naP9/eH5Wcwx
	I8OJOVNDsfvyAfjscTDSdAzPU+gD6yc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796815837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oYZFHHSM3NwXQxmtzqFUVCSUHnwEQozgfL8AxJ0IyZ8=;
	b=Xsnz+k1G2I7jHyUPA6SoiM8gyWGyiVx4MB+S/FetcqrEtRi/jMaUlx/WzdbQyNjxXuFVQP
	RNIiKt+oep1TATQBCA93w9u/2ons7HG7oZ+bQfbF3WiBrdR/D0pidcfi4DYqr9JMRypGYo
	V5bQpDMM47obVFgxjIvdWvpQqL0Vye4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZW2HcGFv;
	spf=pass (imf26.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so1666493eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796815834; x=1797420634; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYZFHHSM3NwXQxmtzqFUVCSUHnwEQozgfL8AxJ0IyZ8=;
        b=ZW2HcGFvEiwgAWbIxm9ZY4pyXa2EO5J9aK7P+Hl47LWqxz6kSCoZE16nZZUvbDZsLY
         936DHAWmPpDIefjqKLB0BM8/dQjToug3qTLpu6LjBsZu4lwECEJ3DmLyndV0MCrmqR+C
         Oe72x2sjDuQH/bQW/1+PPs7M6CZbb3q7wz4/FCFdqN7aDctjTDRHqk3FLJnAFke2gtip
         Z9wyakq7j6ELnObIk8djPHGI/kfeJ/Tr+eIrafV8n3IoLxW3bvvJwml9Cmzm5Uh6OY6i
         oC+vD34cEQ2b1DUkajod6EGCuU9YY6n0eNLKNfjFsZ3r9DPQwMk+rFTjL4CBVLuF97d6
         C5GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815834; x=1797420634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYZFHHSM3NwXQxmtzqFUVCSUHnwEQozgfL8AxJ0IyZ8=;
        b=N3rqKRuy9C/5mNyoLswAhCb2PmthHTy9nSePuLQuOa8ebLWhR0oHXp5N25BgS0Tl80
         V250AOT8zqV8xl1R7QX8aJCPsUbosGis1wc4N89NjskFP9iS3dCpFlv44zEnpv/JFP3r
         iSbLbBIRnF2XquJCNbGjSaCeuENMt+nCwzfDsQV9iWnYACESy+kM9Ph3Qr3X06mM3cLe
         vJ9nC/S0oGSqT7Wd6+x0UUgTehhSUvJHs7Q4l7oRx7rdvibnM3W5hb1zQsd1tVwmwFYW
         5cnKE7blAeIJcCig7vU803PVnkbWMiOsMsSlC3y6/rel5WugcfHUhwAqwPKkbQU4+8rX
         vExg==
X-Forwarded-Encrypted: i=1; AL+hErEfEN87N2m6ZAM3W/4x0uurZFTesb/fQxu0ugbq7rat9G4muDu1pekwxGp8xvUyhDrQuNpxNO4Imw==@kvack.org
X-Gm-Message-State: AB4q+uGZu7zgpC+NVOh2HuDs8WrO61POtYNWGAP8lsbNKb5WTwdjfNgs
	++sh78fDBErZH5DO6C7c8sAFBCOBbQjlcolU0fK4ieWozBAvIi8UWKXZk1WKfW6y//0=
X-Gm-Gg: AZFdTZdZ8q7zSsA32ndPmZiLR+D33XA/3Psk7bVL1/NFl9d0ZofeuwtLgU3BJUf3GkT
	EH228ZAA8qdoakEhPEFbx6VhUhJZWEEb8izxdM2/Xbi+w/6LmLgeNzNg32lVUR6L1p5QyhyqnoQ
	noFnpZHXlCAm84qlVhNDTs2q84jooEjEpYBXHsI8jvxr+DhqBq3sSpxwa2pp6uuQ2FpWMV7rsuO
	dpGM75UnlfveADP+zt1hEcqFBJLeisZrHGthtka/OhhvFCzq0iRqgYg6Tx/0U0CgpRF2UW2/FYQ
	0l9phouZIOqYwd2astEkuBbLqTbrjAqPzvpmogTQ7gQjr83+khO4WcOf+LKYtMq3w21tTiHc5He
	nncX47dswRyk+cbdMs0XnIfJHq4zIP9oYmgpsRUDXHqWBrDMdR15YXPuQKbaAeHBMPJONaDTLdr
	DUftwcSTrCE2N9UmMtt4ASX5JBaH0Cxrj+FYuzuKIVVoM38zoDdYqztd5b4/Dc1C99De6WJbGgZ
	4mbEp4kP4t0GhUqt5/iIuoyQRtD6Ap1CGtSailpb3+3vp+SboF+vSnLG4bHztVwdmf73a4Cdgt7
	+efziTrhSSptLAIWIdlXeTLEMVVQmntL3epuIdJIKCZ2ZHXNLuFZjpYwzFd2G4Q=
X-Received: by 2002:a05:693c:87da:20b0:386:c850:1f25 with SMTP id 5a478bee46e88-389bc522ed0mr2438496eec.21.1796815833636;
        Wed, 09 Dec 2026 03:30:33 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm8545380eec.17.2026.12.09.03.30.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 03:30:33 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 1/7] mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
Date: Wed,  9 Dec 2026 19:30:03 +0800
Message-ID: <20261209113010.86993-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209113010.86993-1-songmuchun@bytedance.com>
References: <20261209113010.86993-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7FA0C140016
X-Rspam-User:
X-Stat-Signature: emjqpc74nowew7i5ch3bkdde6aiohd5t
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796815835-600909
X-HE-Meta: U2FsdGVkX19ug98p7xJ9sa2CnbODKyu31wpB5BBviB9abaq/wsnCe0UoTmU38QF/BqLUJB35f2vF379Cm9iL+2htIfpfocxthDbjpSlOhCJYZqUgK2MIQlpIy/goBk7JP+9FwQqEvyEBCt28JqmLxdz2Injitl8xihjMNWhpAuAqRtCmVTTQZoG+6jOO9brj3EhelCZN131W8j1dCCVDBvqbohMU3jnVCQLOdWBkX2b/kBzrHGxr3I5HUOn/26Z6k995nJtvGzN9HA4Zctfc1JikENZ/o3QfdzvQuQ+KMDgVxHYveTavXheKf7rAlxIIhOEywwbXWYKOprjsiGV9L3zf6WjCM+rmW5D73rJFBHjT3gFBrW7vljFj6OLlqw6URj/86An9ERddJtzu3FXYAPHmioJFzALiSArOM5g/tjB2/iEh5Y0HkzthvDR+jl7uYw07J/RPQNAwDP69fd3LBgL9EvUG+3/uojjOexa5AHkNC/z3ipFh/eo6QuMGH9Jr97QH2K4bDYynWdTCWci2A08je2R5lzDj6ocnKEW+0UylrFk3+tV2hb55J4W69GdKmhPun8G35oZrwddt5Jd7pqZw6KoWjnWT9PCcycBrcAYhpg24pc4SB3LPcHAyBbZSn81idrgyaQ+CY7mGfMUo2+nfyHE+R8FydtU1NE42d/UutkC1ppdLyWemNdINT3+d3K/d71p/vVcxyTocGSLWrUnexCAKK5CmNYi+wr2OYdO4KsTKnCf5tcz4B3+awfWP3IbTrLgLd+JnoLbSm7ozRc2FYiSeopJQXVU/C8M+1HbwdMmCzRhebhQDmJDS0RmHwbkIRH7M8TE2u2qmcc3m0yTB75tBFFVgvZr+g9tg08ZrF+rpYEtbovvy2PPBV2jcWN2GhAFSbv/Je0FO/1qGE0CQgq2sSGq0JmKE60LqmX1XdQHbmSlZ8324TSkiKh7FsA1sIzBTj/XUwTxFwoc
 fuLRZwaV
 lanAkbf6p+cSipNxxlQi9eMaGd0E1EQGOnVxdPYfwhdHhvZVasbo2H2sWlfsAWHl8leki1Pe6z5Lxib3IEWR9AALrIjX80Q4EcGDElGMGewM5lzKhRkzFQDf1Hz14CTlmBbqF1qVFCY579eFWWXOweTaIq7hh9lYiSHuQfVZBEJ+Q2pmTFrB7EjzXxssYzvV8fiVHhDxo/cUqLvG0+7OK9lkS/iuomBwTJUdJaLmGft5UBf38nfcgtlMLVvgSHx2NE8ZcLtSiX9V8KPOparJV8LET0t0bGPTeFALPhaWV7OLMm6QOIaZuU8oU+9HEMSzPIxxK0DmgjPnCT452HUZPIlR+7tXANio40IHXMMlLCv7qqMjsjGOMIqRx1lStq4c7AtZb7O3eL+LFkDrxn1BYVZEfB7Lkk7QzqT47/lajP3ZTlf8NeFIDQUJWrfJ8c1hrI/DwCy5/UJ3s2FwQ2//rF50BCBz+ihYUYBU97IQAYAWA5+3yQkv6awu+MWYYb5dMRlqzVTqEgpiPgS+VA3slR8EdwdqHK151lUVpJfeO4EO7ykx3+l/SFnRFTNVYcGq+Eyfl1r4D6JMJdtA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The self-hosted vmemmap check is based on the natural alignment of a
large folio and the placement of vmemmap pages at the start of a
memmap-on-memory region. Neither property is specific to HugeTLB.

Update the comment to describe the alignment requirement in terms of
large folios.

No functional change.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/hugetlb_vmemmap.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index b3d0a5c0127a..9eda9d8f91af 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -109,11 +109,11 @@ static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
 	spin_lock(&init_mm.page_table_lock);
 	head = pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
 	/*
-	 * Due to HugeTLB alignment requirements and the vmemmap
-	 * pages being at the start of the hotplugged memory
-	 * region in memory_hotplug.memmap_on_memory case. Checking
-	 * the vmemmap page associated with the first vmemmap page
-	 * if it is self-hosted is sufficient.
+	 * Due to the natural alignment requirements of large folios and the
+	 * vmemmap pages being at the start of the hotplugged memory region
+	 * in memory_hotplug.memmap_on_memory case. Checking the vmemmap page
+	 * associated with the first vmemmap page if it is self-hosted is
+	 * sufficient.
 	 *
 	 * [                  hotplugged memory                  ]
 	 * [        section        ][...][        section        ]
-- 
2.54.0


