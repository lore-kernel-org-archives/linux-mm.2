Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFFBB606A332
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g1yX/zWK
Received: by kanga.kvack.org (Postfix)
	id 61D5C6B05B1; Sun, 29 Nov 2026 00:01:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F5726B05B2; Sun, 29 Nov 2026 00:01:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50B266B05B3; Sun, 29 Nov 2026 00:01:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EA1A66B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:01:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DC5C480819
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:01:55 +0000 (UTC)
X-FDA: 85486959390.12.8082BB8
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	by imf18.hostedemail.com (Postfix) with ESMTP id DD9CA1C0007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:01:53 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="g1yX/zWK";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795928514;
	b=VFGM+N9Pv/MuNm3h0U8tavKSZ8N2hLT9YsgrpdUwOm7Ohxr8u1+4qMYPltW78LHTL/81q0
	7MmMIcv5hWV6WkxU8ZjzUp6Mxs/WwxV10atVIDr1o4WV6W2EAOf9OYZtawVz7GkH7yYN7O
	E3tWnJEEQjItv0NCvibOncCHICYaVMU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795928514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z9Ys2AJzkV9jdJvTkCF9uONLsemers68zWPXzBvS7nA=;
	b=5PSqFYAsXUEb2MDH1UJPI72G+okQEiR97x8ABgkXMZBjvRF5nJNwegGSIQPf3Kma59DsMB
	ASOuxK1zs0NzjlJh++dhDzBnWuzc6e5qxbfosSd/lobDNE0oleLlybXZUAq1R5r/LkyZpZ
	ATUkggMnUKzPXOi58WpDOaQq87hCTvA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="g1yX/zWK";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db89857abso9628157d50.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795928513; x=1796533313; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z9Ys2AJzkV9jdJvTkCF9uONLsemers68zWPXzBvS7nA=;
        b=g1yX/zWKcNBm5v6/tJYmLrbgkm7qzqmnh0IxpK2Tyir9PZFnN/PIFDUJP30duh7x0r
         C6Y3xd/jtBNj1uImyorah0WkNpZH+i09tSDhU6qmn2c3WqDs630tK6rT+CcM26eGLpIO
         KHVZjURTMj2jQ28xH5el5gFdxubb3ZHNFQ4jw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795928513; x=1796533313;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z9Ys2AJzkV9jdJvTkCF9uONLsemers68zWPXzBvS7nA=;
        b=mgnLnQ4GuBhnei5kwU1QQlyBCezqqveSfn5hVbvq3HPqBF3XSdH+p7u9rAl0jdRL2C
         JwV0PaYJNqCrIPYFVMQZqHl5ycIt/WEVasm/OEK92yR6zMu+toB9QiPFtUuQlBDB/q6X
         VdK4fUJGYGio+lOqJmHHLcrrepjLbxsYxEy/ZwwjWodOnRou1jEtqHbeNFHMTAcNxahI
         W7rqoBayor983C/TSnwfkzgUqpAzbo65SZFzHsl98LchImNkx3+44Tvzn/e8VT4reMRo
         ATY154xmx2TiCGOT9IonKJsz/w9u80lEIPW2pjkmUeGAcwh1ppB11GhNUJv8LjcTL8ap
         TPcg==
X-Forwarded-Encrypted: i=1; AL+hErE/uSceD1grWyOK6KOdctqXVf7HspN9ut02TBMRnNJKDaENl0JdGfVn9ifRUa2GVH7M9TUSXL8KaA==@kvack.org
X-Gm-Message-State: APuU4Z9V/ADpBMkI77BeIVMrKU5NsgAfGHs3q24u43O0Nqq9Zm0Dm9vG
	FebVO+VrFseB4tIr/E6bGaCygPpDuSwo3Oqat3mjXj2cyHsKZK1rD7QIEkjHzRmm374=
X-Gm-Gg: AZFdTZfhfy+PceX1Lm2D2V3r4sVaulgk2cItM7x2gOrykEQedM0eYZzccO4taMKlSTM
	5c3dPh2Nr7P+13iWhLMpSTb2S842ILQrDXKGZVWu2R2PYMr1YwCRUe0Q/Eg7sf+BFa+n0Ou9NnU
	hYqdoYAb7Dw7hkSb0iFLX/zhdix/97F3bpsj7oKchpw8KlXxxvOegyGeUVw9BdrZ56fp4Hk+gIF
	56h3VRwZM397YazlpKUetCN9unk7SwtkxjfV5yVQOz0LxVXN43HePty++cVsR02FZ9FRualZoF0
	dim9ULDMRaIdnODrQpgDsnFnauB3QruxbS+l1af9iuXmH3CT4dZfen6svNdCQANrpZuWlxZ9tRF
	TjjYt35RS10N69mPfSLX+epiWVUihpKj3h/bCvz7Q65lTzApP6Ll5VVn09ghRexqNrbt/D0mkN2
	G8XXsrGPBW+4jiR0/A3B4bF0UQrx/x4Vi/q2dQd1yR4KoTr7hxfIgIIKvyIFUWBh9GxxxgxDc0+
	EY1XU31D0oVwggJos6G2Z3ehkyqvcUKHki2Z7vmHSlkDdoTRCsJIFOVqyLhHkO9Uo2CvEvCDhQm
	ta9lz4Nq0h+KV30NxqCEMKefYLR8kg56ZnWOueieS4jVZCLUK/1ynx1srJGKIM3+iBmvEryt8gb
	UHxQUKGlyqaD86GdCAokceC2l/8je6whhWA5Tam53BeQ/LF84yJo45eYmWu4DKmPLs1HDLKcoFm
	rB+M7SAhpuxGxIikid/ZRsai3juQRPUYFk+z+X15WXosL1zfA9pIXgLH3JwFd6XtmN0241/yj9o
	qcCiMvGkxf1mSHT8/ueC6M=
X-Received: by 2002:a05:690e:419a:b0:67d:c1a6:1d25 with SMTP id 956f58d0204a3-67df44dad7amr7734979d50.116.1795928512995;
        Sat, 28 Nov 2026 21:01:52 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm113989937b3.37.2026.11.28.21.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:01:51 -0800 (PST)
Date: Sat, 28 Nov 2026 21:01:48 -0800
Message-ID: <435620830fafd0b7458b583485967cdbbb848d3f.1795928397.git.chris@chrisdown.name>
In-Reply-To: <cover.1795928397.git.chris@chrisdown.name>
References: <cover.1795928397.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] kho: count bootmem in zoneinfo's cma after a KHO kexec
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: DD9CA1C0007
X-Stat-Signature: is9y1umat9t6su49exyjwjngati5t7gs
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795928513-476911
X-HE-Meta: U2FsdGVkX1/tiaAuDMJZ6+DgcJYKCsJjVs2L6MEsjpY2SQ8QzJ0LSpQ/xgCsoIoizZDvnNCpEAjP1ImHbjZrOn11spiOeusWVmNrvqLS1ZNvWsdIvD/onwdtvntBk7hoeoqoN1cprqBKyiNGk1PaSoCOcS9R0MnNoa/VBZJUzg6Wjh7ZZHN4MujhSoAe8GNQqjz4uSAHjNfsKVK2i0R3eJTZfm/TBlpuaa54+M5BX1cZmfxFgNYRTtihwDjtD5710LyAeuixpDzoUbohfHjcjsCb4vTIjPPDENSDnPNC848g4zaEz8J3/E9CsTe4Ni8NRbntPu/L+b8OvKUSZxIak/zi2dPIYr7Q3nJE02T87/BngVfT9MoGBESuN1Jwqv8rBtspGFtxk8BjKcmjaJlmtLRA4hcKFRBgSoj4vhLcspige5o1IG+JyYj89OtaD8VhlwnmLlHw6rvCqn8a4CfpNEBDbQkZs6mwG2/aDnk2cNjQOeUCKuH7F53Wb0zQKzULNdKGEY3qeRRRX8+PQer13BGOTCi/lT6qDLgQ2hjFoyWcqltOQDI25X3l0lqUVCb1vQp/giLqa+IFDqghhIBIg31O8KstlCa3wRlGieOs5TZZK7ePUExRhBSdPjt+y1ZYZE6y0erFSKqvaH57etcnfpy/pZf/i8GdrlGyq96olI9zbm35c23DRPorX5towCgdhjuuqaWqrcCP4yYz/0vR24SXUwP2GALlPxZWMPKmPApF0IUA3iSTEhBEOTIR9Rc4pZNeXkim2rWjdzJy5UywuF4sGFLLmOWAdIkdVqVlEknqE18l/wzoIWxmXsyJLpToFyk3rqVZmdo9Hme5E9p9mma7moMC4glVLhIb4rbJkxmc1rDYm2c5Rn6aBog9us7AKPMGzbp4LztHy5t3xsPJWvmPMKtrwqfVuOmVqOfCSurrQkLnC8xYfQ98mP9ta8NgsMf34g83BFgtJ3Fujmg
 4SZng5QC
 O03v4Ix+B1P7QRLnGDTGDoqUZnY+uHz06Ygb4puNGDqUyp4a5Joq79l8dRgwH88Y4+htPPwFnJ0gIBaOuQ1pdFaBm6R7xCMZGoSTuP44gQeLGR6dtvQDsSJdUMkUUpV8D+R9mHHC81a1umABVLcktP1MbtMaxdofc8OR7i9LE+g+zSy0Uwl05CIcKJP/ISNRATjNwNMzdZ0W401D3zSe8lzo23UC6xfmTftRGEMnSXIfpjnw35zTr20cWVWsUGeufeR/8Eq/h0tUq0SjUla2327BJaqAuyIhrW1JsTzdGjmlQVpvr1ljEXFdbermxXibR1yc19S6Wl7jZYCqY+mVz1qkOuQZYTKC1KYAMaorvTZgomxkNgAA1X+XH3TjAm22dIgI4DnbjeRL4VRml4XtP0hYDBDSd+q4W5/HQ9xGBPBox9O/tx1f91uEj9+Mmi9sKcg/1sbUYg0yVYCClbdqAamrTPQZkNSIXrQElLn0PSh8pylX0obhNJTNqc4PGqwNZjoN2/TGrIPVVpokJzsJXGkBhQbL9nZLDXZWWdvx0xvSwVVMNVhDLQoyB320QLpQ4Qm+gf3v1CT9cjiQeI8heEBoNbgiARolm5V93v/GyeuEekfvQBDKb+sWx8yg8qkBqH1HVblc6BPXfDGM=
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
3. kho_init() returns before it gets to the bootmem loop.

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
KHO boot.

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
 kernel/liveupdate/kexec_handover.c | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 38e65d210cb9..7cc87338df24 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1860,12 +1860,45 @@ static int __init kho_kexec_metadata_init(const void *fdt)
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


