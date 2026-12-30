Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85532606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 05:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gsu3wicW
Received: by kanga.kvack.org (Postfix)
	id 54BB06B05B0; Wed, 30 Dec 2026 00:41:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FE096B05B1; Wed, 30 Dec 2026 00:41:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 413336B05B2; Wed, 30 Dec 2026 00:41:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 00CA66B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:41:49 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 538161603B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:41:49 +0000 (UTC)
X-FDA: 85599552738.17.CAE80BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9C63A140005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:41:47 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gsu3wicW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798609307;
	b=X/U7dkdh9LxNBDF9p7uyifs+qdxysOcwZQwa2xTGa+fUlbSnK0U0tB2Yoq1B957zD1eZ33
	aOiqzmG9DGmFtT08bDXdw/LNjNGGpRQ+mxfWriMdY43o31CKu8qFE4dwNxgTEbPgukckSp
	7b/uzB+u6jufZFKn+JXIJsyAkTkS71k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798609307;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mCaJnlbXWup7LNHWBN2gWTo953meeMXNJxZuuJnRtV8=;
	b=UzqvG3+3SniguqmsmZnQVhh59eV9ofDXcixPFvCgKxjZ4yKSgS8rAScpFO197gPXqTGMdU
	DAd1tnVf20xNdmZEO59uip9V6QBPUv2hMflIAwsm76fPF4bcCTSLeqIpWgyORxYLUltujz
	YBKyQhlauoiORzaeV4tBL1ek3FHg0n4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gsu3wicW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7771941387;
	Wed, 30 Dec 2026 05:41:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50311F000D9;
	Wed, 30 Dec 2026 05:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798609306;
	bh=mCaJnlbXWup7LNHWBN2gWTo953meeMXNJxZuuJnRtV8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gsu3wicWN8Nwpa9iuDcDaM8kORWq6Rf4GuRHFDLWGDdF+Zlbv6ikHmeUeDLF2en4D
	 L+4WyeouMBoHWM6pJE6+2krLScrgjnIIo2ZMaB/8PzJX5zTuupFVBJNwmlBVKqPic9
	 lSzQIVannfUUWmZLH3A8o30wT/IYUARG13KGkiThMpBnaCpjWPvLwyub8EAA1K8Qmx
	 DaxPM8fPFAoeuFHTAOQzDhcI/wEAYm/Du7uzOf0HA+7briZAF27VEoi0/9ebIepxaJ
	 TJwV4Y4P0RrlKQt59Q+g+0dj/xyVk+6nVQ4CP0De89TAyuUwCK4k1d3gRBX1ctQUVH
	 7vfK4XggIYq1A==
Message-ID: <sashiko-outbox-292318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm/mremap: mark the VMA soft-dirty when moving
 whole page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Zhuang" <i@dz.ax>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Pedro Falcato" <pfalcato@suse.de>, "Shuah
 Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261228-mremap-softdirty-v1-1-3c73d5dfbedc@dz.ax>
References: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
 <20261228-mremap-softdirty-v1-1-3c73d5dfbedc@dz.ax>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 05:41:45 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: iokykw5pxomyor8a13hthm6hjr8jxoyp
X-Rspamd-Queue-Id: 9C63A140005
X-HE-Tag: 1798609307-433160
X-HE-Meta: U2FsdGVkX1+jTogWZcNUOddbjxoOpgSNUC+yR78h+ky99DEsfmL7ibSs4vPQYLvKJWfVvgjqqRg/kVc6Rj+1Q2yS1wyVRI7G25JFwHMVxkJUPfUge4lGol18uSCQkq41rFOBrDNCri/BBYggy8Dql3I5ItnvJDZUm/mmXG8os0t9hM1d70njBPrGpovw8vz3JtdiVyfwaAyoVhN2X6i57Pkz7zw9lUwpgd6Ix7ktxTbN6tGVebhpibfgMZABU7NJk9wahv1nzWAl+MJHskZPJvZf9BNEAlNzEi9XnRTA9SneG8DT8KONtDDds43F3BGj/4nvlXVWuVW4kJSUnPa/HqzvIFmPj2ZImxx6X+3U6IEuNWW26t6V2stOyJbyKccSF2Y/xkwBuqLkXBSMGmeYYbo9FEYhpMwe4RpVMItn5yEtMq6SaI3rTELtVqe/vxTIIMNcYPNmtNFk1FXylBK6WZdkr6GcNzwbLBGE0JilQbrHi2VvYZsjMH7/kIZND6xGu2dKs1H/wjsp0aKy40OjrVf13RpeShnojdpUqU7pEeofTnDIvF5lR+W07nzOVli7oLlyvPoEIHGxDcnnrJXNgDmEML+MuvhkszAiGHDRVZTPbH6pjnAElJY7CbxSZaxG94oivc1l0Zsy5pHaqMyL3YIT3pMinrZ5jxPUsQDY5s1VF+mzyVXCjzcs44GIri5bns/M5eYclhwDqNLpIehsNGQ47f533DCehtwVtpaZ4LEPp53FMwyV/TMqvcEeeARafMh9EVB3j64DSsv9qwxU0ufsvQBu30cndcOwlDFD0bgURD7u5YlwhAyJbXYqCATgGM979I9KA5xOt9jgjvulj9FVIsFln1ejIwZEHT3FHxOAKDhy9fGHz/BS5gaR3igpMIeNk/hagl0ufa4A/8VHL8uz8jF9VHpA/XKx9dgvSdrCc2yaE1rUG/eXOaAgA/WJZZ8rvEiupTmHsNj9rwF
 rE/598IA
 8pVhroKNwTsitVIRJ30kZ56CS6YScIutgzQZ5RuKIaFX+KRMCTpYEqnvrDyl7pN9X+1rF5rIk8PB+J1tAHxN6SHDjl8atpBs/dZzQcTCLpFhP/ETz8miHmDUtU2zk1zGpMLKVDChguYC6KlyVHm3Q55g9SgQ7lSp1pQdXeOvX04hTMtOrEhLEkhJzJxOuRalg3Aek1gMLjjtXlPzHRJnD28V8FARvh5KXEKW2TpRifnqbXZyAb78qC05PNxjVzVGBKQbgpbpWr+IA70WP7wbBaHT+5/A4APE/Z/Myqi65ZSPCQB8UujH7+0/agQjiKpH9NbdoEfksOtR6gZv7icyyN2PPHG6a68Qvg7JqLQ5Yy7mfV4b2J8wSvYuVCT7z8ad95RFzwGyDVwuLoJw0F+EALUla7tLlva5tNfplbIeHmZytFpRYlO0Iagdtp0S6wPQghv8TISCyGHK4dVyWzmgNHS6pifuATLt7WSTsbjSrubi+q49VyCiCzmJWipV8o8fWZINrovcnde21JzASDSW5rWhne9S3rhPcXnPVaVHd5IslS4OfWaRpMv+V2KQ95gPaqZdDfiQBEqlKoZZx4qh4uvX/oTbk5Pgx7b44kYL3KijPvkV3FoksKRQnMNwn4X+J2mV4K+ZaK/V4SdRQM/ato78ztYRJFJFp6hhGdU4wBP/QIID3OGu6KDoMNvZTPJ5QcKo0J1MjnEk4xav4rRcpus1TThCdf3zh9qxBH4VhD8inRe+TlzfoLlVSEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: missing vma_set_page_prot() in copy_vma_and_data()
--

commit da170c99d58978ca2028bef9d068eaeadb6510f0
Author: David Zhuang <i@dz.ax>

mm/mremap: mark the VMA soft-dirty when moving whole page tables

This patch tracks when move_normal_pmd() or move_normal_pud() relinks a who=
le
page table during mremap() and sets VMA_SOFTDIRTY_BIT on the destination VMA
in copy_vma_and_data() once the move succeeds.

> diff --git a/mm/mremap.c b/mm/mremap.c
> index a06cbf63c1bad..5ab2e48bfe4c1 100644
> --- a/mm/mremap.c
> +++ b/mm/mremap.c

[ ... ]

> @@ -1305,6 +1307,15 @@ static int copy_vma_and_data(struct vma_remap_stru=
ct *vrm,
>  		vrm->old_len =3D vrm->new_len;
>  		vrm->addr =3D vrm->new_addr;
>  	} else {
> +		/*
> +		 * Moving a whole page table leaves its leaf entries untouched.
> +		 * Mark the destination VMA soft-dirty only after success so
> +		 * rollback leaves any merged neighbour clean.  The flag covers
> +		 * the entire VMA and survives subsequent merges.  See
> +		 * commit 6707915e030a ("mm: propagate VM_SOFTDIRTY on merge").
> +		 */
> +		if (pmc.moved_pgtable && pgtable_supports_soft_dirty())
> +			vma_set_flags(new_vma, VMA_SOFTDIRTY_BIT);

[Severity: Medium]
Should this also call vma_set_page_prot(new_vma) after setting
VMA_SOFTDIRTY_BIT?

On a shared writable mapping without writeback or page_mkwrite (such as
MAP_SHARED shmem), clear_refs_write() clears VMA_SOFTDIRTY_BIT and calls
vma_set_page_prot(), downgrading vm_page_prot to read-only because
vma_wants_writenotify() returns true while VMA_SOFTDIRTY_BIT is clear.

After a PMD- or PUD-aligned mremap(), new_vma inherits that read-only
vm_page_prot.  Setting VMA_SOFTDIRTY_BIT without vma_set_page_prot() leaves
vm_page_prot out of sync with new_vma->flags, unlike __mmap_complete() and
clear_refs_write().

As a result, subsequent read faults install read-only PTEs and trigger
unnecessary write-protect faults, and do_numa_page() downgrades writable PT=
Es
to read-only because vma_wants_manual_pte_write_upgrade() now returns false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mremap-sof=
tdirty-v1-0-3c73d5dfbedc@dz.ax?part=3D1

