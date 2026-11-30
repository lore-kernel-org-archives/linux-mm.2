Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 933A8606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 04:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jm7aaUqi
Received: by kanga.kvack.org (Postfix)
	id 7751A6B05B5; Sun, 29 Nov 2026 23:19:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74CAD6B05B6; Sun, 29 Nov 2026 23:19:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63C9A6B05B7; Sun, 29 Nov 2026 23:19:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 35E9E6B05B5
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:19:34 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AD9351204B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:19:33 +0000 (UTC)
X-FDA: 85490481426.17.34F8A8F
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf11.hostedemail.com (Postfix) with ESMTP id E063940002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:19:31 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Jm7aaUqi;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796012372;
	b=srjWtKk8Wa0/+h27x9e4pC/TJxhQqbWNfBcQ6yEWi0EhCgCJ1Xe5S9ti2fWh0TAVQg3vtp
	0GgpuF8owpnFow6RGsczOOGUSQKbQ2KPChajqT2c2vcWhngrJbkR1XGTHREz7zWMt3rdNd
	uMC0UJN14E0Z7p34qIZBkm5Arsk2f7k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796012372;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oH+n4oNzQCoXCabZPzPTgo2oqxd+7c8xquc017bAMVM=;
	b=A7ICRbcjl7iCZlv9k98wRlx+MjJHtV6mtX8VBTbMnyd73bGt+V5CPmxm/3PFuOD5gDAhbN
	vrVPhFC3qAABNHTV/CJqHglhp+D2DRJlSq1qHw9Dx1bVilQOJzPGfALdcXiZ0g/C0O+wRw
	iQ7S+fj1ip7yD7jrVvF9amcOhPZLGYg=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Jm7aaUqi;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d5e645d1so59644007b3.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796012371; x=1796617171; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oH+n4oNzQCoXCabZPzPTgo2oqxd+7c8xquc017bAMVM=;
        b=Jm7aaUqi/WJqlKIhCnqLp/YsijRYgD8bRdSh6/MTZ4N487Pt7Aat59zjaL2IQS0niW
         aoUZPy9gbAaaZixbPkGpIMfhhGZ+9F0kUsKHmf58WRDo3CJWzGk7SEnEKLk/44g29scn
         ++i+CaWYvVNy6uK9wjIt6jzdFXCmnI+AA9Ubc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012371; x=1796617171;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oH+n4oNzQCoXCabZPzPTgo2oqxd+7c8xquc017bAMVM=;
        b=HFtyfq5iB1a1ubkWxyEsf7CAUaj7SV1eP0k+fZznVufbi3AmIH2xgDEQ2y8VgdysbM
         qFETvScv10yyobrRs5KViBNNUVpy4hjWfk8xcOVtV0yCnfKrCSVad+Ejpah/8HCDp3n6
         +QIpRgQsX4OuTHjtbl1PCK3uSWPBmV1KVKLzGePfnyZHtD3aoR9/ziGDGJlMqhcSRc7E
         Za907aVY2Ia9NglBw8TKMsdOwxT2J+2iwr0enOdt9Gt+uo3tPiWqE318cj0WE0XHota/
         S6LvSLvYUcUZfJmXk8DbSO9QcA5uY1VYH04cjjgrGeTnwz0aDPFLz/PFxjto/D5AV/du
         Ikwg==
X-Forwarded-Encrypted: i=1; AL+hErHbUqPJY6t/A9/Z1OE8MSA6b1AOK1BgHsgocJba86ZoDywSC1wTtw9c23BTkvIUAR7LGeVTM72uoA==@kvack.org
X-Gm-Message-State: APuU4Z9eypJ96Hu1grQw2aJFpM8fLlHir+ffuUGcKsIEbg2S9f0474nm
	4/QKPRrybAI/QYfwHvIr2NRT5eGCHj2AsCVBdRTSYfmw/G5x5NRFMTMxTLuumtmZd+w=
X-Gm-Gg: AZFdTZep0dyN4DZRXEpuvfFU+nJAMQg0pImo70VGrfYUbqUsEW34yNkbhnG9pIkQMCm
	S+mSihDtHhDaWSWzzVLmcYpIx5jcvpY9mBG+gkh0faBnNFYPQXimmzaKMEKbiivIlJuuT3ALBzK
	UJ+yLwvGe4C3+Rn/B39UOFZ7M39th70glh5RRwGd7EU5h61I+qQpGRf26XCh755kak25qsiHb3K
	k7S6j4D8or79WCKSSwClcasUk6DLWCV+lRbXTBOoH1jlYCVD6CfNp4fSDpRlAd3WOVtLsE8QO/l
	KUwFtQnbn355d2HOOZRICQZnsmhMjnApgPRWcNE0nBnYIgA5HTmyotFq7VZSXBZx85ca1Ml2Hy/
	YPJrnUynPRkx1/OJ35xLatV2/pVO5SxnQhCil+So4FHI/DxH3SSFYDE6OFD1cm+4V2axL1xpNwC
	Nk8hV/elb7EgtQxE83uBfw9Ya1NUgH9bQMlW3wfBSfWRGfG8RDwMCsUFVgquNN0NyaTbcbnsN85
	DtyHTtuCuvLbjbgIZ16LTSU05iXAd8ffCbbTWyPQow2p24OdHH5FL9M47YA6k9U5JxBrhsUeTNh
	v4nzAJtDcfyF/S3R5BvGNmTo5CZ5Vy4BvMs3Sayk3JCKkfoPymRZWF09SIsHdbolp1Zp8scY70J
	oZM37UpS99oemF4WJcIACYzmCEjJ5i+8uvoTWOQU5j+9QtL3SJd7qbINRuCkLCPJ7Do6zJWbe0+
	Ftbl6gsGf0VVsUe2gX7tHNkVqgl0x5k/sDst7Q2RTvzey6stDOSgS/7GFMhJF8Q6tO9dWoHByXP
	3gtYLo2x+KfzqOWNMVoYJA=
X-Received: by 2002:a53:ac90:0:b0:67b:f57b:e83f with SMTP id 956f58d0204a3-67df447f272mr11691302d50.84.1796012370912;
        Sun, 29 Nov 2026 20:19:30 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e7c416511sm2788116d50.6.2026.11.29.20.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:29 -0800 (PST)
Date: Sun, 29 Nov 2026 20:19:27 -0800
Message-ID: <938471ed890adef632dba597bbbfb22f070b85e2.1796006500.git.chris@chrisdown.name>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] kho: count bootmem in CmaTotal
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
X-Rspamd-Queue-Id: E063940002
X-Stat-Signature: u8xy4tkqus5fnnueqj5k6nkmocu6e1ey
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796012371-178633
X-HE-Meta: U2FsdGVkX1+oDuglkWClYYhK8JCvhVKtLuQ8OwdD2nnjr51oTGabhEv+puqgapt5+umjkU1XxWjMUOjCWi+93UrT+9VG/+ZSQm2KGpdqPCwZwmBMJi9Fptb+BVBaeYKR52rINi+qN0tbwVQ9FxOk2R0FmVV1X9F7ESYlUP75XXFsnGemIn8kSzg9YK4P2emThjXvUYJgvbrbDocJZfxY4vKS5MY64XSa7dnDvo+FgelHIi0Zz9+J57c8Tm5fgkZB2YVKS1Wb9ukoeLb+1DlQNT+JnWqmc105SL70xbQ4OJ0KNWHBDkFph5NpyS9XaXtOf4+VUFQvy1buU/qWmCgWt6P/EkzkuTLU1+oEPNry3GTW/0PLMxu9b+rRhztpW2UF6iBqxOBINok7Q88hdoIb08zp5eaZsIbnswuNanHsvWQRFo+DK5L1H8Q2nqz62QP+tYFbE5l+FEym8T0q+EEvdeVF8rEd98sKiKXL/kDwT46hECtbEi3C3XRIqZKocBM4r6lP8UkrAphybomSs66jhADjXMCEUN8CmYdIOwswHFKg4305/qKxyefUV6hIbrMKwTOvc8DC8rz36T6SHJ+qLmqcojhnd9c87HE3TaR+ZT5Yoe+BqnPGfpidiT+uXLjaoV3XAN+Wx8L4MToR26FCx7VXqrv7C6Vcm6FoVfGwa0jY2z5zGbh+SPf14NmFQaP7YMr/GFjWonxGydv+q7i8K1LpehAUwksgr1pY8rWKPQr6BbmNn7RarVqSIlt/hdyuq4ExKTiPZAhJaODXk4Z4dsFgbq/L4FOZel5IK6uQjM4otoIrghLHp9Ks2v15PFTQf+6cY4PhpgqA4XEROWkWZYA5DBRG8vDSS1+kgvHVbxtYCXBWV7ocuuuqqU+AQ3X5KUF43nWHyNJiginJPMxOqnrqKjrNEYg3SzLxwPOre7+HLHwt8OjspI2/3v9Bnf5bveJoXF1ozZHV6PC/PNn
 4gby6ZvE
 L8f0s3AkuCsp3UACeZjVdtGvJxsPe8sgwyh3/d3AszmHP5H8dWb/Y1fO/NMAl9Uk2E1PuCdHLij5SyoUsUIvYD/MV5JIAKEwZAwdKVIzh3LtqUbWpohJwtzKrQW+bm8o3lNdWRAyc5egTX+qC26z3j6hbIHNbl5I8YBze2lu5fuDE/FFdsQ2g93NTK/C+tW8TJYLB8+8lQ+iFvvLvjVP2fqUkWP2FD9HvhwsPTs4GcrOz8I3Heo0UZImD9D5TwpNgnOCu40+7SeL3O2M55UklfJ1/SGrKQ+pPJAJTpuh3yUPUmfkFcHO5kjYn8efBLKqRwcBNI+me2guN951gAlRUHJDmPVvTVZn6zq/jsdZzUjB1wQE3qTNmMHcqariaOmmo5WjJleR8EN1iddm3DxULRE8X+As9rcBIAacy98LMwywzY0vF0Pj5asNBFH3HBRfDe1Jq4gj/tatfl1RbmOKLHurQNcgzwXBHVMvcaBxCnns1JPp3pmSWxkjpv2gKg80yV173+enG8j6szDjrWcYTEcsMzAENeLgtBvpNc5/flJpyW1Y7LhRZO1oxjI7RrxfcfWg6mWTvc3en+UmaFXrGfaM6SraV9u5eQoCA+fT4mDadQEj3pxPTL3hvoKw2A46zsImm53CjBW56CdI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

/proc/meminfo shows totalcma_pages as CmaTotal, but cma_new_area(),
cma_drop_area() and cma_activate_area() only update it for their own
areas. As such, bootmem is never in CmaTotal. Bootmem pageblocks are
MIGRATE_CMA though, so their free pages are in CmaFree, and without any
other CMA areas CmaFree ends up larger than CmaTotal. For example, with
4 GiB over two nodes and kho_bootmem=32M,512M,256M, which is 1056 MiB of
bootmem:

                 cold boot   after KHO kexec
    CmaTotal          0 kB              0 kB
    CmaFree     1070844 kB         998984 kB

Let's add bootmem to totalcma_pages wherever kho_init() adds it to
zone->cma_pages, that is, after init_cma_reserved_pageblock() on a cold
boot, and in kho_account_incoming_bootmem() on a KHO boot. This happens
long after mem_init_print_info(), so the "Memory:" boot line doesn't
change.

With this applied, CmaTotal has bootmem accounted correctly after both
boots:

                 cold boot   after KHO kexec
    CmaTotal    1081344 kB        1081344 kB
    CmaFree     1063116 kB         983884 kB

Fixes: 3dc92c311498 ("kexec: add Kexec HandOver (KHO) generation helpers")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index ac9f101b00b8..15fb892a4412 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1890,6 +1890,7 @@ static void __init kho_account_incoming_bootmem(void)
 				continue;
 
 			page_zone(page)->cma_pages += pageblock_nr_pages;
+			totalcma_pages += pageblock_nr_pages;
 		}
 	}
 }
@@ -1949,6 +1950,7 @@ static __init int kho_init(void)
 		for (pfn = base_pfn; pfn < base_pfn + count;
 		     pfn += pageblock_nr_pages)
 			init_cma_reserved_pageblock(pfn_to_page(pfn));
+		totalcma_pages += count;
 	}
 
 	WARN_ON_ONCE(kho_debugfs_blob_add(&kho_out.dbg, "fdt",
-- 
2.56.1


