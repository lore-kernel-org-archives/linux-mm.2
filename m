Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20405606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6Nm9DcU
Received: by kanga.kvack.org (Postfix)
	id AF36A6B064C; Wed,  9 Dec 2026 21:49:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA41C6B064D; Wed,  9 Dec 2026 21:49:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96C676B064E; Wed,  9 Dec 2026 21:49:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0139F6B064C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:49:23 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7F6FAA81AF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:49:23 +0000 (UTC)
X-FDA: 85526542206.13.CBDCB02
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf16.hostedemail.com (Postfix) with ESMTP id D756018000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:49:21 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=V6Nm9DcU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870962;
	b=ymRA0ESqpMTim/bzTSpoFogY4w/z+etxtuCEjApTvYbWMPMZNu5ssOpcOKnuzXLEv/FwQY
	I2PnlaVW3HuMmasOZi3+80WIkpGN6HnYOMgptOJgS+mgnODrBX67xnCgxYy2F6kY/opbf2
	05/NvsPi9CGhR7ytbc8krBeQJllQ8DI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870962;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=8loU8TxR4UpRGyuX4BZVpqWzmtNYe3Pxivp6vEt4m5M=;
	b=H8RVsGMj+z9qm0LD4CdE1IGWxfB8nxsZpR3ZZwPiXpJExuXMoEhz/OwIGOkAeWniKSwdF5
	NzHef19ZzdTerghaEHBMVtFWwdWdrAjNwMdMmvAjgJO9X3up2SYAwYBJUXRp3WOLT7tQoP
	oSSvBfpR8anjJ7uLElmTvDyJrNRVzus=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=V6Nm9DcU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so264075eec.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870961; x=1797475761; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8loU8TxR4UpRGyuX4BZVpqWzmtNYe3Pxivp6vEt4m5M=;
        b=V6Nm9DcUqp0diFdhmEBSO8YHDs40k12aX3FzoEuVPDrNTfLQq0fNy3WoBaEF/USCXk
         ooJl1J1ZJQZS/OoPAVXj8r9ZICrICY8uznqwFDpbHXWO3UHNjS6iaHZTMIQYv6wDBzAl
         SYbbRVwK1ANQV5b6FUyVsnH/CnG0HFhq0247mEuoPFleHYaBXsTJpOcSw7bngYjdbYE9
         x3xjzyyjm4xY+Iu4TBSOi3/YA+tzEGgdRVB1+fXjFPRnWVUBF1fJ0RIFFvH4sccrfTCr
         DUlVnAd7w13fK6WSkEM6DQjVh+LFG/dUSUbHC6uRd32P73lD7jSfTDisLYIY9mx42A+w
         kT0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870961; x=1797475761;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8loU8TxR4UpRGyuX4BZVpqWzmtNYe3Pxivp6vEt4m5M=;
        b=lWxwlTS1NrCi6CWKfFMlUvxFzEVs8uzdMGopBdCrHngdx+IEWi+qins1kjGWD9ofv7
         8kylb1Rq+cHaKCD16bvFQ5j1HKNss78KRmzWfInTTQ2FdrA/R9H2Cwru5G0gxoHoDsQ+
         vtsXtoVEbjlzIZ9p+waVDuwNHBJYZ7pTxhulNZOt9plV0Y/HFKT7oYEVvCS8DDVBBkft
         u/Qtjk2Iw/UFjPtoxN9uFu04D3b0suPxv3hbW+DU7Q9UnzWr/rEH1Y/JA91TyKFpm4hY
         YulGnFqtqjofi/5lnZLD8yv4GbUkSnvQswpEfU9A3+44iRx3QJqby30nxICVIZ5hOK6l
         5mvg==
X-Gm-Message-State: AB4q+uH9rFXrBHNSpYZwYCedHC9/BQtzrK87RzbNx3cEpghFtDBEXFjD
	Ni+LUcL1mSQAeg2f7BkYg/KWnQIwMSthjDhuf+bPARvTTUDcoGU4SyF3veOGxw==
X-Gm-Gg: AZFdTZfHE69SxeF7JrisYaGxXsFLEjWv9p/ZCSLwGAdA/A0+LBbitH37HSBntkLkIrI
	3duzuC02KrnwiaK0qQ+Cz+dJNk56Nvo5ELe+/q412KAshLUiosx9K0ycUSO0fMyoYQu3uylTVBI
	LazmXXTtC5jtKyfR0PS1mE35Hww5YUfAyqgomaDPCZidbp4iNN8ZtZ2eg9wJMuaGnl5yGJr1GwZ
	2rPQk2q2NrLlO6TMwpAHrffo2QSnBB8wz+tw2K+6uXkNCzVnVD008qMwZxxPUZJhdO/7A8Ydjh8
	9eD1eb7FueSPub5PRqCi69v0Ix6FhN0XpS+dI9t4k51+qa+SiX0YS/iTuSboCUi7MjRkcaSBh0j
	mnw1UBTaDwNcmVLOH87kxnxv6KUNAkUk+joLT7/nv9FFmeGO+vcLiplesUt/wXc8DAC+dNdZAJI
	Dl+AbiPScM7iakri/ayclE2T7NCwnXxtLK8yxusVqbXktiN4J07SWc4DiZMG8dEmxqzNyNfhdx7
	xO0Xb6cRJIxMYeO8C7XWO/FnL5HvMMDdrD3BZuSV+qJOy6FRN0msvNC0ArJDVfoEgzVnyDFhWis
	Y7zp3FZ0YQdrYqN41EGWRfWhlwQ=
X-Received: by 2002:a05:7300:e92f:b0:387:428e:611e with SMTP id 5a478bee46e88-389bc3af3f1mr4267812eec.23.1796870960454;
        Wed, 09 Dec 2026 18:49:20 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm14592009eec.5.2026.12.09.18.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:49:19 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Zi Yan <ziy@nvidia.com>, David Hildenbrand <david@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Andrew Donnellan <andrew+kernel@donnellan.id.au>, Rohan McLure <rmclure@linux.ibm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v3 02/10] powerpc/book3s64/mm: don't count invalidated PMDs in page table check
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-2-1f2bc85c5583@nvidia.com>
Date: Thu, 10 Dec 2026 08:08:42 +0530
Message-ID: <8q1xvozx.ritesh.list@gmail.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com> <20261207-anon_vma_uaf_fix-v3-2-1f2bc85c5583@nvidia.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D756018000F
X-Stat-Signature: qoinzye3gztnzqukcfs8ewp6jcb8sewb
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796870961-881411
X-HE-Meta: U2FsdGVkX19CkX/YBM11r/xjl17T7JJX9/KI0yTgzJirPjA0PWDzl8L4tONkWXsRhOoRB3JmCpuy/WWuL+gI80Are7E95Su+/iz/aCgXi1Pdr/C664PVIt3a6D+Jes73BUfFUZ2HMKoidUhTKu92J/AxAxvFBH49lOPC7eg+yOIgc7MlePYvQfbcSRPT5Y5joAzy477BbJjgSDVPeNgrshqyS3SSbPB9Rv5cC3Y9VqvXaUNT4Iw0gArXAiPLyYSBli79uxBqg5JnQK7//k/WvBl+gBq0RHU3M6G9onWi3gkvPz/Hl1sptSaj97IGJB0G015TibZnVC/geERpzHYQnJp0WqFQud441QWkOWXgzCLMQtJbAdgoCh3NA1o5xPjLUIaG7Lm86b7QPluh9gxImEYwEhmmae70VdkS9d1yZQPHfZLwEv/1vcKz76yVrgMBKX073vEpUULRBl80HfkKBRzYOJrWxgzl5Q8pj9vhTaef2wFOcYBmo+YVOTPGlkyhtx+TKd0zPsnR5yZzXhWtS34mkOfpneGGbi5OJo3DqFpABLeF59UnIhAUP9COmfOTEQaIhC3CZ7LFAhVY2dM1sAC2PhikgOAx/OnbG7m8Ja/GWnOYHJxwFV1Kdbbn86o2AWFCIDqmrT5Hib5LBFWkmydslXjd+dcMigSVhxXiMgFb1c/lnzGIzg1qK1DhBMNKOAFcr2l9XGzeDxanj6bpV7eeAyxIVcCVjnGqI+44fUF3TKgWg7k6qrhrfKRsb+xQB9qfgzmEZQuLh0F0DaPAAtI8HQ3cy+ouP7AljaxRYXcEUphMi0dlBEE/RFZV+Z789DsTOMLCEWvjYuVxzuO2/wtAIMgQov1GPfX8nnQxRokfsPvSJ9xd+k7Lw3aRmqztooUxzgJjgjhBWknFle9OcTlKulMSV2AVzizkwZa6dDMxvvU6gJXNjMqxjuYaUFmsOQdPot9+c2GfhIDCwdp
 PsJmko/8
 fbcanu3FwCqRtEGBjrFunqYBXqLlR522CiQ41AeOTWqRGKkdhx+ijQ5ielTtFANj+Q3P1UD+MPqrbz2adflMsjXAEWwiJHC0GpOmTQmb4Pbiez0Q0yJ4VIrsQ0onycdL/2ntpXYr/b720U3mkDBgDsQbzMtQF4E6buhK7x2KO48TtMklap/djMMBqCmyZLKV5kmQP4k7u6wHZU5DekGgRGP0Ii9Q6W5RpQeKrigbV1IJaUKdxaQC6d1/AvAEKmJN0a7agLiCpbHPCANwNHFF4gSzaxBckNsohUFroASXoPS4HcIMPn8DFXMCJm+44WppLCZwtkKsAEre0n7YWHX7nLEwxZgzeSjHY5N4084kk6OFf+SwyaidNC916+am19PtgaCyu0A3HxCuYURllhWBJiSqp8MDo4oP7ZiSreqZb1MsEjK4Odp4oOs/JQPOSkDxCjTLm9cYyqg1xjSmO7xdOAeP8ZNWbJer2A9GP5eFhky/YEv16h2E120WmlXoHmi5rvL9QU57V5pl+AiXIIQxPhU3i/KHO3e6ZZxgQ6cMbZ3BR/CumGCWGbaMicnAqYJc3e4lzHgLrZg4XqsYgws5gZ2L48pqxJss0LLQOlMRu3D9jISywyzf0qyRhYpcS7GFszHDKgmK70GtH3nUYAxbx1V0+wHQh0j6OAEtBqjZYrfZqZPQXD7HwaA6kN/15o58gPiyh9+qm+tBMEuNq7nEMkP/2/mASlhg629/4cyBxONor+XxID5/vnSKppu4Mmk4aZdG6/25ixJCqY6u9LHi68F3hK+R3515SmPHLTu3k9i1pzn0g7mwaKIQwDKRkRz/SFL0ac4g4NeApdXOsBTsnb7+N506SSvgSGcgUr0bAoJIys25ohCWExZ8Q6HoTDARvHVfeHrjyoNZTayb7K7PVd1LDyHrYOqfQ+9klitVDkql9FtWiENzxfDgp2j2C+xol0PjoIggHj3JD6MDj6DWq71VOqSdk
 1r51F9e1
 EWcfwOwr15EXZrYFDY15fvWyaHxyw2VT8HDwDdg040HlXT5fWpKTaA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Zi Yan <ziy@nvidia.com> writes:

> pmdp_invalidate() replaces a huge PMD with an invalidated one
> (_PAGE_PRESENT cleared and _PAGE_INVALID set) and calls
> page_table_check_pmd_clear() on the old entry. This decreases the page
> table check map count. When the invalidated entry is later replaced with
> set_pmd_at(), page_table_check_pmds_set() in set_pmd_at() decreases the map
> count again because pmd_user_accessible_page() still counts it as a live
> user mapping. The same happens when it is cleared with
> pmdp_huge_get_and_clear(). Then the map count underflows and hits BUG_ON()
> in page_table_check_clear().
>
> Found by code inspection and confirmed in QEMU (pseries, POWER9, 64K
> pages, CONFIG_PAGE_TABLE_CHECK_ENFORCED=y): MADV_COLD (before v7.4) or
> mprotect() on an anonymous THP hits the BUG_ON() with both the radix and
> the hash MMU.
>
> Fix it by only counting entries that are hardware valid, so an
> invalidated entry is skipped, as commit bdda2887cbf39 ("riscv: mm: exclude
> invalid THP PMDs from page table check") did for riscv.
>
> While at it, update the comment in pmdp_huge_get_and_clear(): remove the
> migrate_vma_collect_huge_pmd() item, since set_pmd_migration_entry() no
> longer clears device private PMDs, and add move_huge_pmd(), which clears
> a non-present PMD when mremap() moves it.
>
> Fixes: 641d47d4c963 ("powerpc/mm: support page table check")
> Cc: stable@vger.kernel.org
> To: Madhavan Srinivasan <maddy@linux.ibm.com>
> To: Andrew Donnellan <andrew+kernel@donnellan.id.au>
> To: Rohan McLure <rmclure@linux.ibm.com>
> To: Pasha Tatashin <pasha.tatashin@soleen.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
> Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-kernel@vger.kernel.org
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> ---
>  arch/powerpc/include/asm/book3s/64/pgtable.h | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)

Thanks Zi, I too had the same fix in my local branch for fixing this.

The changes looks good to me. Please feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


