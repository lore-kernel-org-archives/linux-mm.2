Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E097C606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhItJZzH
Received: by kanga.kvack.org (Postfix)
	id 01C0A6B05B8; Sun, 13 Dec 2026 18:17:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F32126B05BE; Sun, 13 Dec 2026 18:17:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E74166B05BF; Sun, 13 Dec 2026 18:17:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C81706B05B8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:17:02 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4F1351201D4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:17:02 +0000 (UTC)
X-FDA: 85540522284.26.C071E19
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 998C240007
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:17:00 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QhItJZzH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797203820;
	b=C6T69k6HMVVmHzIwEXP14vgRoMZNDS/UyqeaFDaXjq84785K1Jb8KD0/k5mRLi6MsExXfL
	28ZFRErKvbMwi/KOAxCrlRJCboEhimOrS6N7iavfqo3DH+76kYVX4VsYjWUYEJxr8T/Qfh
	XKTHBseG0hLB/J3irOvTaQ8HtX9WDfg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797203820;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Veu4iMJciHRfMY7aU+cjvsi+68QBFCLbrMLAM2NlkQ=;
	b=nkWXHJxI2zkStBQPXJ3veXPM7e5iy8FHCOT1xOPwj6lORp9fU7E10bATkLQP58GX35Y7+C
	xggScscKau3cBaDiKvPU5wZaZCarL2mmafCDT+twPOsGNZR6DfJ9QUZj4FaJLJDaFor1bj
	dhOCdR5BI/LiqGUx3WOcr8g4U6Z/+TY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QhItJZzH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFE824057C;
	Sun, 13 Dec 2026 23:16:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D79D1F00936;
	Sun, 13 Dec 2026 23:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203819;
	bh=6Veu4iMJciHRfMY7aU+cjvsi+68QBFCLbrMLAM2NlkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QhItJZzHqG8OIrDZIRfY1Vm6Simh2+w7Lz1ec0lLk3b2/vRHHEP/vdf7AQnEwBq25
	 oO+NIUZYyZW4vSmFc2EVLa9q5ip4+/WZYjsi+uUKEuctF15vflIWl5J8TCNdBqS1rz
	 DEQyLhEaVNEkipwDX8xNtopWd3DPzDpnCmfthtBtH5PJM0HiilooSxpu4rLm8gdPQQ
	 TG73KW3jycAxk7rlDLIYsMnoYxHzEjxhQJpjl0nUhxKEeWo2XOQg75WhCFwdYuGeMG
	 f/VnDzgyNQg9POFxzZNuhL2g3HVx94PXbyNzDuXN5EKULbHxDRrOjMgYvfCNkxb9Ms
	 myHG61rdcZ2vw==
Message-ID: <sashiko-outbox-267426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] kasan: support shared vmalloc shadow pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enzo Venturi" <rx@enzoventuri.com>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Alexander
 Potapenko" <glider@google.com>, "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Vincenzo Frascino" <vincenzo.frascino@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jonathan Corbet" <corbet@lwn.net>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261213-kasan-sparse-shadow-v1-1-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
 <20261213-kasan-sparse-shadow-v1-1-9d0de5194925@enzoventuri.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:16:57 +0000
X-Rspamd-Queue-Id: 998C240007
X-Stat-Signature: uq5cr66rxf8keubza6iykid46qee9cku
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797203820-600065
X-HE-Meta: U2FsdGVkX1+TeUvBbzKJkVNVCQcufSWnERVpG+1QobimYpBVI55r65ng5A6CuS2w/2u5kkRlkqlrW0azsZCWtags6YvVuoch5dnQomrPV7hw2DvS6uSyq5FNoygfj3Tu9ZUa0ZxOfei+6NOAXHZN3l8pGt+7m84/kaUp4FI4GPrx1WxTA8hlSCdkHS5E2pF/1470V0anEGHv5y+d+Th2A+97gZeq3oJtHY8e38Myv8HTMe0pRGdTKix6B24zDz+Inbm4JRS0XBtLWjb10D3ab58T/UqBPZ+wHH6A87ycz13KwvmR/CvC5IUVKszCOyvdTTeGTOYSLKHY9uaDB0gqvmyu/xSZrMCubRZSb/fnhw+tCEHpmiHMJKx0NeTP7hjEy4qNTsahJyMpF/Jz8urDeAp2mIBxZ6sT0DBKNQslOmLHPbDiASpkH7EhfqD8jxNmsVKR2IawcnTNzCET3+PICGaC45VNGfiLp6xVQ9DyYc7urDSmEhHRW9nWocjVbhEdkwviQlrn6IpJ90JuxZ7hkruuV8cN8io2vI1XFUfc2oynwzxVcABBgBlefsEmQ00ZPzV3NvB2RQVujguXSTdwOvoydByZau8PEN5Mevl16PyznoJRbUBJ1SX9SuQ8rfZ59Glec3peQ0xg4CYG8IZZHZ9aSJP/9aMTlZj72S2Jy9vpJZr1LxLY3rIDe+U/4cUYKnUITdsS4B0uxHju9hM1QWh6gXaDoawWLqKqf/zJdbeciIzdWPdxhELvRH0aFBHt8UycdonH/Jxts4r48RzPyl0ktrfzMty3VWA/xSfEDAAyH4sJ+4KkSFp1cemM4scRadt1A/xyJGRFbC83Xqjc3wzIxModhgClKeiS5A+2KvchI0ttiNoCSgIYOiZ0XYvIEdgTdPe4uaRafxaZF59s2mOCqYUpiGU52SaxlMQy5gLfJd6Nqi55A1ISuV68dKso9TchpOTQGY1b4q/I/3F
 MnLyNBCn
 mXmF0N9HhKL8yppLkTGyCc8XOwJUuCiVbQK05EX5XNFpggnUhNyaFOBpWGKZCk8EUYWzYiXT/g+sAtJ4zRom9GD0PtiUxzaxuQ7zgfQJ1Vr7EOjc/fohiv3JwiJaOOTbLLwqTUEHJJ5eKfEyyH1znpVH5Ub1MKAJohWENn7JfQMLMcGM+dM0UvIOD2iXrh/6IOmsmu23MLeRipKx+p4WfTVi+DCMKmjGrN7ihLqCdZB/HDzK4H8HPhdmqT5PDsR15xbsqlFStgNsm4sQUQwZUyO2Gz4zwBe2oldcSy9YBFuZlRg9awe61Y30KKn54OT3VWeiHl3A5495jsS6dhuitz5IffkIVdRFPpqM7jsXdvYoYYs8O/N7WfI1Jwe8bViKdlJG4BtFD/FyWdIo3rI3oWAVGr+rfSXyHGYMsE+KhFrvG4/GLURk8a8lR0yRa2/eOvhThi419X9h3BmNPFT3cl+bIoYtdu/sUE2vWbBFBiLUZkEUPDbI7UEPfK3bIMmV6UiDlK594I0NFlaOTMae+KaeWUCv7A954kb/HL2KTGsr/RU7TM3/hcxIYzAc9d85PQHa+hNG5kTxTLjnQ5rwDHOCsUnahowiuz8XCELSsbb+/ZXwbJ+v+jPQrYTFj4l2VUAxNF7FFH0XeGxvmuhpk3RMv8us2cfWLehY8BIskna0gUstZR3XdKAgUgx49OSWCpJYaGGyN37fIplt3BTqvM2iut7ji7S36pOt52E2hESimuIgrHUp/DiEe4ts/IgH3dYJpQO5lF/elgdrJaeUHXHtiNuYZUlb6IR7UdXSlB65Wv4w/ARSBx3Juf2B2jKs8pGmeudYWb5/doTqfelrBxRfTNdPXOjdpDumbL9jyXpcLNxhMyUeAaeJwC3RGp9E5WgM8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kasan: over-broad TLB flush in
  kasan_reap_stale_vmalloc_shadow()
- [Medium] kasan: unchunked PTE walks without cond_resched() in shared
  vmalloc shadow
--

commit 808c276c4f565b54caa2c5bb6a212ae0aa3608ec
Author: Enzo Venturi <rx@enzoventuri.com>

kasan: support shared vmalloc shadow pages

This commit adds Generic KASAN helpers to back the shadow-page-aligned
interior of a sparse vmalloc reservation with a single reference-counted
shadow page mapped read-only across its interior shadow PTEs.

> diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
> index d286e0a045437..d2781e5405913 100644
> --- a/mm/kasan/shadow.c
> +++ b/mm/kasan/shadow.c

[ ... ]

> +static void kasan_reap_stale_vmalloc_shadow(unsigned long shadow_start,
> +					    unsigned long shadow_end)
> +{
> +	struct vmalloc_reap_data reap =3D {
> +		.pages =3D LIST_HEAD_INIT(reap.pages),
> +	};
> +	struct page *page, *next;
> +
> +	apply_to_existing_page_range(&init_mm, shadow_start,
> +				     shadow_end - shadow_start,
> +				     kasan_depopulate_vmalloc_pte, &reap);
> +	if (!reap.cleared)
> +		return;
> +
> +	flush_tlb_kernel_range(shadow_start, shadow_end);

[Severity: Medium]
Should this flush only the reaped shadow PTEs rather than the entire
[shadow_start, shadow_end) range?

When a large sparse reservation such as a 4 GiB BPF arena reuses vmalloc
space from an unaligned allocation, kasan_release_vmalloc_node() leaves
boundary shadow PTEs mapped.

Reaping even one stale PTE then passes the full interior to
flush_tlb_kernel_range(), exceeding the single-page flush ceiling on x86
(33 pages) and arm64 and escalating to a full-system TLB flush.

Tracking the cleared bounds, or flushing individual reaped pages when few
PTEs are cleared, would avoid the shootdown.

[ ... ]

> +	kasan_reap_stale_vmalloc_shadow(sh_shared_start, sh_shared_end);
> +
> +	data.page =3D page;
> +	data.pte =3D pte_wrprotect(pfn_pte(page_to_pfn(page), PAGE_KERNEL));
> +	data.mapped_end =3D sh_shared_start;
> +
> +	flags =3D memalloc_apply_gfp_scope(gfp_mask);
> +	ret =3D apply_to_page_range(&init_mm, sh_shared_start,
> +				  sh_shared_end - sh_shared_start,
> +				  kasan_populate_vmalloc_shared_pte, &data);

[Severity: Medium]
Can these unchunked walks over [sh_shared_start, sh_shared_end) cause
scheduling latency spikes or softlockups under PREEMPT_NONE and
PREEMPT_VOLUNTARY?

Unlike __kasan_populate_vmalloc_do(), which processes 512-page batches with
might_alloc() between them, kasan_reap_stale_vmalloc_shadow(), this
apply_to_page_range() call, and the error rollback walk the full interior
without a cond_resched().

When PTE tables already exist in init_mm from earlier vmalloc ranges,
pte_alloc_kernel_track() skips __pte_alloc_kernel(), removing even
incidental might_alloc() preemption points.

For a 4 GiB BPF arena in arena_map_alloc(), the CPU runs 131,072 PTE checks
and then 131,072 try_get_page() and init_mm.page_table_lock acquisitions
without yielding, risking RCU stalls or softlockups.

Chunking these walks and calling cond_resched() between chunks when
gfpflags_allow_blocking(gfp_mask) is true would bound the non-preemptible
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-kasan-spar=
se-shadow-v1-0-9d0de5194925@enzoventuri.com?part=3D1

