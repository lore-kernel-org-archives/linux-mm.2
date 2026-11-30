Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A97F9606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 04:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dHSTTcsB
Received: by kanga.kvack.org (Postfix)
	id BBAB66B05B3; Sun, 29 Nov 2026 23:19:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B92D36B05B4; Sun, 29 Nov 2026 23:19:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A815D6B05B5; Sun, 29 Nov 2026 23:19:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7B4626B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:19:31 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F2E9FC01EA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:19:30 +0000 (UTC)
X-FDA: 85490481300.11.575856F
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0DCD040009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:19:28 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=dHSTTcsB;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796012369;
	b=UCzHDsh1OUjB34IHNo4agqn/NaKusKJ9G0LYyz6c6UArUNN5CLQdOAbV4FY5LpVV5EzZPE
	2NbHh6j+5b3SG5Aw7JgjdZsKJAe0ZT2bW09jMxHg7fYBrpc45SO7SbU4AleWBJeXZQ95Fh
	qqmnsAnvCpscQIZFJp6vqOgdnOhKdXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796012369;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LmaMKXovTk2TC8Cjqt2p2bH1UWAFcu2jc/CRzw5p0to=;
	b=u7Qk7fnYMtAT475uoYcwYyXX5Qzp3SFqxkT4xE6WArFiAapFUehaKS5VaikKz9sNkr6esh
	DjQ3layC8O83wpOC7kPT5Vixu0ybBien4Jxqv9cyz5HVuSkteYTcwkURn3tqzb6mg0t+UR
	s+Em4dEWP6vvpTBSjOWWuoqgNySW1P8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=dHSTTcsB;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e2fcc300so86066277b3.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796012368; x=1796617168; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LmaMKXovTk2TC8Cjqt2p2bH1UWAFcu2jc/CRzw5p0to=;
        b=dHSTTcsBtm/k7seVCr2mMfpDzR/iOuJ7ot9R0N4ZhQsxd3LBPfrQTkVpHozr2CUBq2
         nZ7+GnNI7zzain2/GggLLLdBPTb2xGa4klDRw63YGM6u9lN9KsDsruLqXwffOyoDkBJ3
         5oHhp7J9+cdBoE51gowRlWOo1S/IQvyyxLuTg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012368; x=1796617168;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmaMKXovTk2TC8Cjqt2p2bH1UWAFcu2jc/CRzw5p0to=;
        b=q7QByYoJmiowZbeImCF1SylZjih67tLeeuxQQQvebcA/CoapsJ9/YxhWo088EVK4nT
         G8kvRD+vzknxl6TXOYHJLKgDS7yq7uY/I3be7NVEqh3t+kypeo5dDOsYEcsAS2mvVMOq
         pJfijVWeFiwYf6JhN7ZgCOtfQSVP5nNXWqOQGzTkS0BrHVGj57ZHH4pPgQYQD0h9bHtu
         cbr/nhwpc5AwB7LUNqXyzEcCE1I1mbqsrOwfDPHjOAWoyNYchFDDPe6WlYO/4kjAB/7x
         xUvVmoTKsyXdSwc7ei4S9AuiPSjmYhfme31nYsokNs9hGg5sfNOOaoU3u7OAJ2qPlemS
         dhKg==
X-Forwarded-Encrypted: i=1; AL+hErFHA7h5wsjzDDwPvs41MHjoKgqSQNWNcrhgVZi0/j2flrtKK9MZVQXi8ZKYGJe60+THqtlY6YWVUw==@kvack.org
X-Gm-Message-State: APuU4Z9lQy5Vbh78RKJo2i1UTdczYSr6KaANHYIKeU8qj6FPI0g3A2ol
	l9KprnxMLRh9NB6Qr/DW9/DWEaKgX+dSXkOfnzHiSkoRsEjKPOivZY+ewZ3EfT9uJZk=
X-Gm-Gg: AZFdTZd25yO8RxYoVfmYJQJmGONhi05NLy1+8N25Jm9FWeYoti2gBsJbDTW6/7yqzEN
	lR4BehUT/buno0GFimHZwuG393pLWs4ktsE9O3fFCoctDY0P5Xz72xoo2RhtsyKhQn4clsqNGis
	0WJA5/A/uftXOIViijlYlHIiZq8x/JpPwF+gfaWa73zo4UozaqnxPC8U+yZmoaV8ajKRjO59TxO
	HlkhngsFVqW/pAfoSx9ITGcpeiozPyyTelqQVgQiKHw4iijBn9WNYKhEsF6f71F4hFhIJzHKorY
	OulfY9EBnYUADZgiY2M5YghOZOnCzkKNgrs//7Kr6tvCjouRAnhmyiKL20dMnkS1N7eD+pMLSDA
	/oAJWlioj8f19sHHpARScYudjome+gDveYK3yQo7iOZ+ctbVZo1z2Y+9f5Wb5bSMc89RStHukJc
	xSDERp6kExxh+3/ff5Zgoe9u2b1a7IEg1Gkf6suidWy9OUzJIf92H1R3EAEk/9XMuhRdMdtGida
	zaNy6qQj8fOt6a9HAjaINVBJJtnn5Vk1ziTCQDVOqRSe94ga4ZNe6v06/X24vQgAC982I3rL/Lv
	rMi1stRVkIZbAtgAM5qyDrAqMuvWODXqUGnH3OciOEpYJOxNvlLD+dJEh31vwvJ5V7M10Y3v5ff
	T5o3aV5CdfFa2bMr6KNGNUUQrYAwL+parm34T3HwbkyclIn11VSzerEXuTqRj6tT95unqZPHsAY
	7SHptIQ33toxdWEkRGUQlQkDHSUJr9utWMUFqDwjtUnzZNqEG8y0AEonKw8U5oqrOsWYKoIEeo9
	Av2i1J6NIove+BveEt7tOUGWUaO+l5y1Gkd6ROaduSl
X-Received: by 2002:a05:690c:c9b:b0:8b5:1085:bb81 with SMTP id 00721157ae682-8b5204981bemr120257707b3.51.1796012368234;
        Sun, 29 Nov 2026 20:19:28 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520ca0cf8sm121411237b3.29.2026.11.29.20.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:27 -0800 (PST)
Date: Sun, 29 Nov 2026 20:19:25 -0800
Message-ID: <a8ad9cbfe08caa2005a25ca50985ec6723e38fc8.1796006500.git.chris@chrisdown.name>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] kho: count bootmem in zoneinfo's cma after a KHO kexec
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 0DCD040009
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: h7rwj3srpy7dx6qym4rqsd95fhocm888
X-HE-Tag: 1796012368-762768
X-HE-Meta: U2FsdGVkX18F1+UZEkCXbrVYEX5wm0DCBcIJGoYA2NTgsy25J4+5/Up+O07LFWsuWX/+MZ3GWz9HyP5Gbd48lJad5Ie0jZHlPfj/cZn/KEw2kXLAIVJZh6xD9X0oKaNLLxf413CpxdgET43c4Rr2Vs9aYHB7qq6SaAioCKt/F6aGUVvCW0YIlyIrz7CQuKsLXwIeHNiJn18MODRLfah+NyxdTw53yqCS1f+uLOe71J/i2nZcF1BdSKUZFI6UKeoEcqFqXf2sEcgKDWo2PHTi6gcMCv00wRkfInInPuqzRqrFSpYKhWQf4rZESFToOma7vccm/yJn5MGMQulrZ7vnIoUR+NatksaZXM5bwhZrOqsapXP8Z8mGHT97QV1RhgwJjIgAr/Q3NCf4IbYxJwTU2kqaIJvw3gVntcirxRRR5Mf7XJROFVRCdTP8E88wPYzcFsYYEiiPKPWvm6Ef+T0PlAF+MsUn1up3jYpcFvrAH97FEfitIH6o/pTd++NvuvXx/6KWpvbgqCI5YzB2FBnlmRT1igagp7bgdxFnf0Wp5I7O6W+oR4DtuV2V6a6kcsEwuEABsm7lg1w9zpfx2Y9YtDo6nitGH9T+CjiGg1dip/TXVAMydu61Ge0MPvJaTQ6J5dddiZCWSLf9Yi1LiMLQ96AGklTvk8kME1Ez5U4LZT2OfNdVjwx/Wi5cQIzbLPE0L8L5tl/MizQ5uCJJzbRC01DosG3+g+8iZGf0JblYM/ybcshyjESyHzG3gI36hAPmMTWQUvmL20mawnUnez4txcelAsHwQLOoXsiRte2eH435J+hLk8wrSpWFDMzi7X5sGIa/WDsM9TiM2MlEUyIzIXJHwszFgqpmHq2JnCuyagWWRN2VyuT3F5Z6uilky5lpSwrP0N/pmDHhq/dOb52ZYNDAi/VvSkBiROwbXmBnBQHty6WLAkNS6SD/5M4ivY08O+2rASmOETCmZhyM4s1
 pBjGXB28
 d+k5pksjhzj2RSDAbdpWSh1iwYPj+GszWHaVwyE6IpjGIdlZCPlAfTJDnvxAdIm4L4k5d58xmBSsrNGIuoYbi+0Bra380DcerIUMHNoIXvhhqcOGdgAM63+woR8PGXe5g0QMQJBqxJlJ1uC8iFRHnvsJVzCHagdSGfFsyviUTPTsKZqJ+UXpnCqxK5Rfpp4fRpIuW3yf6PVZ6FFjV1oqwbR46pkq2PJh1g5h4+JaHlfd1tyTcRxmxtzo5pU2GWnMmZXGakqNer7zbQpp7EHv0JYrwvvuJZTvg5Htb5Yk1Q3Y0Tbrl2PrywLqse84xfSjRol9KiZrdSp/NWuNOoYONvK7+9Em2miTtqqeG40lh4p3tTm/I0GKZgrs/P3OFpgNFuaTisl3+PPu3VrprrPe9+535qraHaAJXEJl0vauH0IaO3AdkAafXdVZ31YC0PWriiF3pWassfl0B9UnRqnzbTohowzzwaltvZB4ss02YhF9GXKp3bDW1pkj1fCrWF/d/PNjrhlKqw/n5yr+e+tbxNOJ13oLyu+Z7P0yee/IgysrhVDRo7SR43jQGelrRYqSwBvmervZWwlrOGHyz2m4P8xnx2fZOcPgz/j2PiGSAhWla4yEh+cyBaP8MDF9is3y6VaJQep+W8N5VQ+M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a cold boot, kho_init() releases bootmem to the buddy allocator with
init_cma_reserved_pageblock(), which adds each pageblock to
zone->cma_pages.

A KHO boot takes a different path, because bootmem isn't reserved in
memblock:

1. kho_bootmem_migratetype() makes its pageblocks MIGRATE_CMA during
   memmap init.
2. memblock_free_all() releases the free pages.
3. kho_init() bypasses bootmem initialisation.

Nothing adds bootmem to zone->cma_pages, so the cma line in
/proc/zoneinfo goes to 0 after a KHO kexec, even though the memory is
still MIGRATE_CMA and its free pages are still counted in CmaFree. For
example, with 4 GiB over two nodes and kho_bootmem=32M,512M,256M, in
pages:

                     cold boot   after KHO kexec
    Node 0, DMA32        65536                 0
    Node 1, DMA32         8192                 0
    Node 1, Normal      196608                 0

zone->cma_pages is also what the auto-movable memory onlining policy
treats as movable memory, so after a KHO kexec it counts bootmem as
kernel memory instead.

Let's count the MIGRATE_CMA pageblocks in bootmem from kho_init() on a
KHO boot. With this applied, the cma line after a KHO kexec matches the
cold boot:

                     cold boot   after KHO kexec
    Node 0, DMA32        65536             65536
    Node 1, DMA32         8192              8192
    Node 1, Normal      196608            196608

You might wonder why we don't count pageblocks as they are made
MIGRATE_CMA in pageblock_migratetype_init_range() and
__init_deferred_page(). The reason is that, with deferred struct page
init, __init_deferred_page() makes bootmem MIGRATE_CMA on a cold boot
too, where init_cma_reserved_pageblock() then counts it again.
deferred_free_pages() also runs in several padata threads at once, which
would race on the counter.

Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 37 ++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index bbc0a0ac682b..ac9f101b00b8 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1860,12 +1860,49 @@ static int __init kho_kexec_metadata_init(const void *fdt)
 	return err;
 }
 
+static int __init kho_cma_area_intersects(struct cma *cma, void *data)
+{
+	phys_addr_t start = *(phys_addr_t *)data;
+
+	return cma_intersects(cma, start,
+			      start + pageblock_nr_pages * PAGE_SIZE - 1);
+}
+
+static void __init kho_account_incoming_bootmem(void)
+{
+	for (int i = 0; i < kho_bootmem_cnt; i++) {
+		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long count = kho_bootmem[i].size >> PAGE_SHIFT;
+		unsigned long pfn;
+
+		for (pfn = base_pfn; pfn < base_pfn + count;
+		     pfn += pageblock_nr_pages) {
+			struct page *page = pfn_to_page(pfn);
+			phys_addr_t start = PFN_PHYS(pfn);
+
+			if (!is_migrate_cma_page(page))
+				continue;
+			/*
+			 * A KHO boot can reserve CMA areas inside bootmem, and
+			 * those are already counted as part of their CMA area.
+			 */
+			if (cma_for_each_area(kho_cma_area_intersects, &start))
+				continue;
+
+			page_zone(page)->cma_pages += pageblock_nr_pages;
+		}
+	}
+}
+
 static __init int kho_init(void)
 {
 	struct kho_radix_tree *tree = &kho_out.radix_tree;
 	const void *fdt = kho_get_fdt();
 	int err = 0;
 
+	if (is_kho_boot())
+		kho_account_incoming_bootmem();
+
 	if (!kho_enable)
 		return 0;
 
-- 
2.56.1


