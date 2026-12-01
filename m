Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE641606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Kkw5gOxn
Received: by kanga.kvack.org (Postfix)
	id D27786B05BC; Tue,  1 Dec 2026 04:59:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD74A6B05BD; Tue,  1 Dec 2026 04:59:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC6C56B05BE; Tue,  1 Dec 2026 04:59:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8143B6B05BC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:59:05 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0A3F61A0956
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:59:05 +0000 (UTC)
X-FDA: 85494965850.10.3375F5D
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	by imf07.hostedemail.com (Postfix) with ESMTP id 22C4F4000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:59:02 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Kkw5gOxn;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf07.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119143;
	b=IsTD8R5c441NIt9aI5x7fLPi73Dr+NP+zKl3RU6CPt/CpIGIbpY3q8/Fa/NS0sdv9M/gBC
	IOUMU6W+B9Dkf4Lxm1cLegdBEV8LtMOtBXSvsvr909CCO8QO/YDUTtcCgOI7QOver1x/El
	SYTAp/K/2mfgQgESV5DJeZN6YprqEts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119143;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RGr7N26baPuRKrpNagkYdbT8tfAIgN2/ANWaGUneKYA=;
	b=vy5YEcVpNqzsAgoX1XOZi8tJOu62xb3BzgAVPF6cH7lcRjSQeBhLgVThyq4QIrcv0M+s6o
	+2tRLd1gkLtRxdY6WCV+X/HxZdd83I7UKQlr8H+tY3ZXRrnBlT2qhhyVROruZ4Ccadp5Hm
	m2TIIlPmfnw53A04RZhjNyfyuMvzGOM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Kkw5gOxn;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf07.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f046b0adc0so66914395ad.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796119142; x=1796723942; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGr7N26baPuRKrpNagkYdbT8tfAIgN2/ANWaGUneKYA=;
        b=Kkw5gOxnC8oylkUDbuIuZz5fjRk6Uo+qyCFcoAr0P5cFj+xW0yBPzElY0zpejEMCS+
         3ozgoD4kQNguuyz7HYu81WISNOogunpLOOO5AwCZVuOauVQl5N/JndeX+wLSc+H1DOY5
         x7mWenIj4Vnm4WxvOD+/E9qZjWvpAGlTY4mB7IJZDDQ/0Aig9hpsKjXOFzBZPuCUhIbn
         gsQd/IlKIWvYKf0LmUGYRwH4us+t08GIlFiWnX6wfjHOT/mM8FykvvVQ2GxVZhngHTEy
         oeQm7iPiuvg9trd2WOruA3Gp+oQyMXUYoarIyqHML0xnMchzdZY71U59E8SkBIrb41sE
         HNKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119142; x=1796723942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RGr7N26baPuRKrpNagkYdbT8tfAIgN2/ANWaGUneKYA=;
        b=xXSrqr8rzYwcyQKrQ14/bnKZwgQHpEoLqVwGTqLC1WO+/ClVIruYXjRDu/BlFVgR6y
         H3d4IC+W6IBQmIpAKk8g0WL84vz+8rPA7teiAoQp2ZSGHg1n11HuaVPsmVoEhcZlpirE
         5kw7YzPRz3fhTgSvP0I2Gh6CpbjpUufViQiVztNbGchGyPSMuROsE444arj5K3vpsKAh
         Y49c0Lh9zvcNVxgvdPGC+Zrw+HN/p/xfGoonG99EN0QzIvAO9vVgGYckUVZCgeH+2XkD
         dCwEbfHEnLbqqdNIhXkNkx3sEWtilmS0mwzGkECh5NqNvQ2nidSs9d+qE1CHctVcmbGX
         7D1A==
X-Forwarded-Encrypted: i=1; AL+hErFPdqW+YAexdXsOqzdIe7PrCKCGN6IPIbXMcVD7JReeKvzjp3Cft5zyGyhPqC63mczFGy+5E7D8hw==@kvack.org
X-Gm-Message-State: APuU4Z97cg45GFKkYyMNRMrW4Awk/Wgo98xbpEn6uHpn7KI0QNfDMQ1P
	kHUU/5yDw8aqsRaJ5WcHOUirAXzIf6fUD2PMlN4Sp9rCVPSlFHZi3i+yvkqH2wOkkAzl8L0M4zT
	ADk0U3Uo=
X-Gm-Gg: AZFdTZdsUNXXA2rciARs3yr2+I/ZgXZTfrnjxNUPvCYmgOKVEyZBkvmP6sGzukCcN5/
	YFDsitXwjQ3XzMhecZAo71NKeexX82KRdMkjgvAeAGskgBsF91NwthZTFMeQH0VrGYeiV7czgr/
	5F3bDFtfSnjs0aJQpy1eg5BWFGn2LHIXFnfZ5nEsmVIsCVJgm7ezBVi5zcwE5fN4Opyk7M6lZNH
	u12D9HTPc/IU7/Mgd07+f662P243+xgq2W5trTP6DVb0Y2Y2PawR8YPTLpdaZASF2uJjCz0PUr5
	iZnU6pTexQx9FX8aZl6BYI+rvdOy3ld1yB3feeM61J4MrNd/UDaTEjGYF4MWOomhScN4GkKGGKB
	yQ0g4FeKfKavWidzyo3ZUBloaIZwOfRTAY1RFj95w+/29nF4CQCoYG+XXcL6TdBQcGVT4ygbQgV
	YK5oM78ZRpc3fDLGLP6aW8eQMHZKlnRXGzwJUnDvn5lzq63YuZYC/RUzunPDK0Md9bII+1rl03p
	jiMZCrWeBQF1APxUoJ3i7NUPSa1wsM+nQRRzhFf6htPi1ymiXC/pB2nfgsR7g4Jie6jPeRnvoyA
	MRwZ+XwEUx5R3xcn+ogCa4J9eRTiv3ZQA9cDyYiioyArwJYJTGhV3GK6/wE5WeTIah38c1Y=
X-Received: by 2002:a17:902:dac6:b0:2e3:1bb4:6121 with SMTP id d9443c01a7336-2f03f177052mr335483745ad.49.1796119141797;
        Tue, 01 Dec 2026 01:59:01 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm181481135ad.58.2026.12.01.01.58.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:59:01 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 4/6] mm/hugetlb_vmemmap: open-code free_vmemmap_page()
Date: Tue,  1 Dec 2026 17:58:38 +0800
Message-ID: <20261201095840.3034368-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201095840.3034368-1-songmuchun@bytedance.com>
References: <20261201095840.3034368-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 22C4F4000A
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9nupx176fia6n59ruywy4i8gh3f6antm
X-HE-Tag: 1796119142-695936
X-HE-Meta: U2FsdGVkX18IHar/WdO1i6UVbkm8T48nZCJEcyFOFm95YEsDt7haUmzNAImcYcmzIafRDSBt9aURZRFPzu5vAdruRlYiHkW5591ed0Wfs/NyoMgQJJMDFKbxSlqlRGTD3gT1Ym6vOqrAHwRBQSt9JdNMfXjyg8V++jXVQ/tnRfwU+x5FKh3KHuFo9eB4po3WaEKmTel3uPMudYthFBKqwZe4Ga/wkbRXssOQASZiYbIj++M0ojH4b82hRKrpO7Jyc/V+PhMSi1T5ozskLll1ChHEko9+hLpdabucT7k2W6T2/58GlPWH/4HrXxU8LQ+loX2mb/hPj5xVyU32e9ph/gjy3e3WTi0pV4L4xmGW0LLX9hqmd1a3YDlqfmffS/GGwKYY+HwRFJJpW64brA4BsiDpeTBI3A+r7dH5qD2y6K9pkiB14ixue0fmOP1Sk5z2FY8eIoAkbKRy2ULarqX5ME4d/ZpUO93/qL1UG5LUcUZoIomedCtEiydWjbv8IHyh0NU0KKjfRuFy1VyaUJn7WhSexwE5e+rx8QUOlydOQSNy0FMzyL3ULmoDalJ+mpvL2G/DmspGiDwtW95AOSG7iJTGbMvM3qVaCCQlkeYCQmSiH74EEUCz+yO1YFeIJYy1WYOrmuEHJqvBzwK2lJTvUuORpnODu6Yc/r2H3xI5N0h6vNRZNE2DW4Bu9h4HaM9Frf9edg7XK9JsOu0MyPmL7xWAvXjFfkGlHKapHEd6GVW1FjXzIoYETMesdMvZdJ4kWcjQyJrZWAvDPvCuuXc/EWsaJI/6NnkiVHxRM3wt4TnCyOnISCddfNUNIflF/DFRH7CHNsKecJimckuFy8U/WxjIGufytgn0IFJa6a6EMSMgN9ItZr4GQIhNnxRblAwtfJuYegHT8GTy7nGN/AnUzdE51oak6YtR3nycWziXH7UQD52i2PM7sqiaq8Str8Tdml+VXMC5Rvc3sGjTeXV
 sQ3DI6ep
 FCc6geVskb8gIgjG4KEy3OFL5k9B9Q5w9x8/U+hqSHO7S+fDZDsz2wP9NMC5GKkxrUjzl0AmEc+4hg8aUiecl0h2O1igkhKYVpJkvXphnwzUpyHF7sVrELn8c8OqZhJ3vHeP5COq9AEuxh4kZzN0PfXaOeO87Vnw+kmcX5N8viAnd68oB2farDAVEUgsXzmuaiBK8fNwqnB3eNCgcA68Ym74Tq0AbWJ3f9V+3tHQjdp4WmQDeb3wWMeHlzk+ZcAf1d+h4VWLO9WnsA2lob36J0KEDKBRt8erveum5Vk6Ye6Z9YBecdjm+sj4d3o2WDHgX6QcmG2bZchuBEUcdlRjwb9k8iwUKvq5IWv4tfCknAPVCVA2TUWTtKNDCiy9V7JiWjt9FKwYduQNbc8R+SvRmo2l4Sc0KGyGrz7q/UqeU/6TyuJhVTn9UoxqNGfLtFcsHTZ31aW0IaU4pj99QyIkADE8MCQw37PqCSRafzjjRXvTM/KTmye1Pmhtns3PeM6xZbia+d35d/xps5CpSG2f7AhS85wx6PoGPCjqHIStwvYfpazAII2xn/Txh6MqGMs7szl6tiS1cFc0mVeM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

free_vmemmap_page() has a single caller. Open-code it in
free_vmemmap_page_list() and remove the helper.

No functional change.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Collect Reviewed-by from Lance Yang
---
 mm/hugetlb_vmemmap.c | 29 +++++++++--------------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 4ed2db189f59..7ede6b6fb4eb 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -172,30 +172,19 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
 	return 0;
 }
 
-/*
- * Free a vmemmap page. A vmemmap page can be allocated from the memblock
- * allocator or buddy allocator. If the PG_reserved flag is set, it means
- * that it allocated from the memblock allocator, just free it via the
- * free_reserved_page(). Otherwise, use __free_page().
- */
-static inline void free_vmemmap_page(struct page *page)
-{
-	if (PageReserved(page)) {
-		memmap_boot_pages_add(-1);
-		free_reserved_page(page);
-	} else {
-		memmap_pages_add(-1);
-		__free_page(page);
-	}
-}
-
-/* Free a list of the vmemmap pages */
 static void free_vmemmap_page_list(struct list_head *list)
 {
 	struct page *page, *next;
 
-	list_for_each_entry_safe(page, next, list, lru)
-		free_vmemmap_page(page);
+	list_for_each_entry_safe(page, next, list, lru) {
+		if (PageReserved(page)) {
+			memmap_boot_pages_add(-1);
+			free_reserved_page(page);
+		} else {
+			memmap_pages_add(-1);
+			__free_page(page);
+		}
+	}
 }
 
 static int alloc_vmemmap_page_list(struct list_head *head,
-- 
2.54.0


