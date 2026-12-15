Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1989C606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O93Pw4K1
Received: by kanga.kvack.org (Postfix)
	id 019E46B05B2; Tue, 15 Dec 2026 06:00:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F34496B05B3; Tue, 15 Dec 2026 06:00:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4B5C6B05B6; Tue, 15 Dec 2026 06:00:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7897A6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:00:56 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 106DF140EC5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:00:56 +0000 (UTC)
X-FDA: 85545924912.11.9E9F5D6
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	by imf19.hostedemail.com (Postfix) with ESMTP id 182D71A0019
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:00:53 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O93Pw4K1;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf19.hostedemail.com: domain of glider@google.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797332454;
	b=sDgDEI1zITP+mTl4JtvgKyPjk3RekPOxJLGpklYpkEZ/x3V5k0976QDe1SHmDNDgzStnDs
	vMq+WXxzDJdsoSzRru6oYiVbWsldg0l+JzSvFWen3R7AB+v4peVKySBEqhuVlqLgOJzzfR
	HENNIsJ2kzj5OA/OZII+U1ems6IDV4w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797332454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mec3srOZaL9JncxUlL1mT5GjToRy9j2DPw7LBlMIBc0=;
	b=sI4ghRyXXAsXuR1Z4VTKAFnvFs3ZNNBh3EB3Tl3I6h+Jk6UX0x7hhEdI4n5SwSi7KgGs9P
	kArQgjVA9fsr5cF3S3285fAj77GeZNPCS9SyuwCPWNJmRcaUy4wC/YIA9kUMkuKBZqe4uu
	xroHFf6MXrppkBej27GPF/v8MUOtk8E=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O93Pw4K1;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf19.hostedemail.com: domain of glider@google.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so990163c88.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:00:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332453; cv=none;
        d=google.com; s=arc-20260327;
        b=senGk85mYU6CPqaYEqS1r8gvjh6o+uAJ28xrMnMLguc5u313BLhzNXsW2qp6C40RDJ
         D2SqBtHARWOXFQGcmCH9Kbp3aKP6INnMWlnMCKSB4nxAg3ZnMdHo4O27JESZk5pGzfQx
         8DcI6c5h8o7d6GN4pHZ+nFsK7ChcpZDhYWC14zcpxCamibwsV/mlkPqwCO6X/LtgEsb2
         rZTw8G9iUvgdJmVDiIs01zwqx5G0CLjVhOa2DDtVqPaRYtdv8Odvgq+qBhzaudMNacfF
         MAy7pDFJjIF2bMx+e0LDCewaduug1reVLvQbw5mqFEZfkeqiwoyRUJiNRwX/D4ZvXDdc
         8dyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mec3srOZaL9JncxUlL1mT5GjToRy9j2DPw7LBlMIBc0=;
        fh=kZBQxHKCvHER4p5fmfgc7ooA3nmV7RG+2e8LrZpQZd8=;
        b=C9GdiMzmOvn8UBw0VWUetM//tfZmzhFZL+DGYPjbc8HHVXoF41qOrKSRKOpsLwD3Bh
         BGpMuSQLFCXt+sq1WW5I3+vLoWClgkYWJIxs5oHat1lZ1EY1jDkxlDPTgpa+/NH7lYgw
         VVKl+vSsjrKGAsCBZ9SSc8O+52m/pC9RfPelTkkXDFY6GrMrjldGeB8sD+gs7vu02zJf
         IcbzYBlxlyDQQv3UnQtNw/DGDV17JTbJ6isBiEUz6QyIQPkE0/VtlUAhA0RX4COk8Ey3
         oGCkk2yQ0jXZdisnYYCNM517qbuYKErEvE6bmZwK9bVlY57DzUvwbQoImJ3YHEix3TE5
         M1EQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797332453; x=1797937253; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mec3srOZaL9JncxUlL1mT5GjToRy9j2DPw7LBlMIBc0=;
        b=O93Pw4K1B6qtGhT4X0EhlpUTWJk7Ews+LOH8ewncTsidAp+tImIwLGtXfgDbNoR50d
         KMBMIK183jQLwWcb0usgOM/jGno3uh8xahneenDxQnNl00zHr8qR5bJLEAlg8OMi1/Dz
         Hmsg+hS9lm+OyF9frXKQUNRT2fDyvqGbqwMKr79XxKcxqKqtUHrOOgkJl3QovyV3tTjP
         LexXZKubn10y0VdCxnz/3PeA08bBB4uhioTO7FKb3aJ3+0B9EIY1eI6ADm2Y8mx0U2aQ
         P/RslXImNaivIBGgpz2sRKPadTHYDEQxSHuEw7JLnFnmAk1ZJ0J1FDUCEtx5PxdTsoPW
         ykwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332453; x=1797937253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mec3srOZaL9JncxUlL1mT5GjToRy9j2DPw7LBlMIBc0=;
        b=FJsfZ97ZkcfQ4puR19EgiTZrL8v2O9aUZsa6tilzsg2hPgTHkubHmQan4ZrUo4dae2
         2PRUcdC6QfSBwf0uVKA9OYoCWnoiWekWKiDuXthlclynYi7K9spU5eP6/0CgX6FVA0aa
         FM3Q8dXa4IvMF3uEGPypS8WIyGGW3g7wpnwqtx84Z/MTzzKU82kempCbCftnG/HckEUo
         zZnYJqGmdJoh8/KdzHLlqNTg5ugSvLXz7S5lLwX7/VZ/TObHwoeHLywuVuxPvXBtW6n2
         glkU3zqUfsi3ep6qlYqBVvo+hzwdhifBBfG1rj+4QZ0XQgL6h8A06M/z8q06IhBLSgGm
         phyQ==
X-Forwarded-Encrypted: i=1; AL+hErHBp0qmMaJ/j/CEyFA7IzE/wXNAS06KfR7Z0emrBGjsWLaq842OFnsaqhBIt4gvJCNV3e/9J4DdkQ==@kvack.org
X-Gm-Message-State: APuU4Z+/Hxyz0O1OFV4/smtzUIxpR0OPBx+ACQU+Mm8ubYypV08KR4nZ
	gyO2mOfZF68Lwof4HNdYIEff7kk1NzN86xpJWzPcxD63q4Xox1fB2ZJVDp35D+yOr3zapgXUax9
	A5WbIpUE2j3wBHLyEqSyz4FDoNDEYmSBiU8ReNY4W
X-Gm-Gg: AZFdTZfYwTUVLhjvd/kAemUepBox2964OfDvpzSuPOBW8b9z6g2TkPtDJ2HAiBXftLm
	VWavcPampX7uF5ZFZLKOw1kSWjPuwxrPh6SyKdPz80G9XGH2mdilytp+DRwlYyuCSvya9+7On7k
	pT16seMwGDbKXC7/fxUEszNvxhNsnEt6Jxu7gYtC5ifrsT0PmMSyMsmll2UsyhXeURRYyldwvGq
	J3Wynk2M3UD63Bdaja/Ol5JDELuC5UOZ4TyCUkMag6KyqOEy1bRKGo4HFEfHP1avcFvmrZXW1V3
	13hTm1pV/lw0iuIMbWxCGUPVQ/xQuZ5Md1t6D/9lQ0W8IDoDe7WdudRgwiAP9QF0WGSMJnO2FAm
	ZvsRYbD8JXnMER2FXtUuOxpuSgm5iNuXmAbQESy3N6bBDnVXXgmXPEVDSyyXJBI3oQEmjy5W38c
	n2sHrTVkJi3H0Jsq9xYNbR5FyX/7CE/8aEng==
X-Received: by 2002:a05:7022:b199:10b0:14a:d8fe:3390 with SMTP id
 a92af1059eb24-1b783c0a287mr1536133c88.32.1797332451354; Tue, 15 Dec 2026
 03:00:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213103641.857677-1-songmuchun@bytedance.com>
In-Reply-To: <20261213103641.857677-1-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 12:00:14 +0100
X-Gm-Features: Aa3M54qt4ktS8n6_1itS2bYUf-_Bs2LQ5opLuuRAD2Johxd0wAJMdWBjrk6SxOI
Message-ID: <CAG_fn=W2jvo=bsdmSE5gzvQHHwd0MkQxB9zVrda382uW4mhTiw@mail.gmail.com>
Subject: Re: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, muchun.song@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 182D71A0019
X-Rspamd-Server: rspam03
X-Stat-Signature: 9nfhoyam7f6fbwdxkjgc3zbm4by14quz
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797332453-122613
X-HE-Meta: U2FsdGVkX1+4cNIU88mD7QzQ/ubPKtoMm6FZAkR8yY3Q/64fcZL9wsxTewxzCeFBic+B2PYVvcXhWQpSHYf8P7RrKAM18WOK5kOxT1rKZxquVGFq0mBVAVM8gshVedrhk285H3DrsEuFxG4GOT8raKafPOOwgsYX5v1fXfaLdV88A/OYR5B3Sxd9FVQXR5mrCvDqrDjr9hmrDyqw7072iWLb3RPjoJ+LesKXgMRB31taxP/lWtEPDTKN9uGPqxdLVbDQw05/+P485rCev3BL51Z6L78wVmAsqswFf+EhIUwgRKB39KfN9PxDzmhsAOIrRTRTKGj+U260Kvg/7+9BmjFqdFB2uwh0oVQFNHvJiYUuCav3JontNSQBj4Cn9uhZyQRvDsSvtgf4x7EK/vTJ/DCzES/SmYeSBnx7z92yZ15NcQ95CCgtVMBgysh5lhj7yMXQ+NljVhmvsaCbfhpzN4wZmzFL0+WENgQyT4VFxYQYQUrY1stuQJmRS5tJm6UBzkN/F2P4bNW5Ryx8mVcriiAkc46WVRFXn7deZzHVsIu7t/Ib1NaR033HqiHAy0RlBQB+y/gyN1XAGQuCZHN9trExaPI5BJRJYN7DiKWdAfd3iBh6ZVmphgbehVxxVPtOy+EkFx896R1cKYsQ/WnfPKmutEKeM+iwUAr/J5JJHPoTgJeNPE998BujubhEvzeq/PxuAG16hprBqyGs7zuL91kBMnbPgRL5Loc3VkhaNOusi3pJtNww7G3zLFb2jISbsGsJ1jotO5TQVbqy4JA4eOV+8WFzjMAmlmc5sRpe2EGdLJY06RR/8a48Mu0tgYT79RVTJxk+saPaeRtW27UZOZGQwUEG08kcZJekWNWgcIOtsoDsdW8SN0CUYNAwrSVYAXrsZvsQa/aS+jxzdvDFZez+Ypw2ASN749nFMnwRASq4k/qWZ77JzZ1mA73WiICD02edT+lqSj+QVS6+Dha
 bHif+Zp/
 XKPc/ZEW3+cNN7RuYalszxdN+PuwjWXsIwh1hLFQFmS8s1IGOkjXT17kX5u8/PGUB+tveBoxNLiLLeTLpjK+sAEQKP6rOuobgo4Vk59L5C1qSa69/uyy1EvMNcu4+cZHuNbGTQKY2XVXNggQjaYeQF7eBosqfLHvRK9/FF5G1paMfmsK/Fpe2JukhX0feIiPjoOkF0R8k1aW7BXNtcXghDdUiFlxBFL+rUtxhHDQ+oRrNj4eJGyM8j7NpOX0RhFPOeOaYlg67F0SyCxw4ftxUyuGVS7ZNMHJbVNA/guukNap+f/I/t5A6Zp3Z6fOLQb8HFd8jQrCBhQAy/qioxrMItFb5Z5lNJOswyVE0jfZ6CIJgNvnpZdIvue1V3yG84G36BPGEkWOioaLqp0yxoK4YyjR/aicjxZeFpAB9dJzFzV12ZfJasezbhxS4jRl4HYRNdVhOYyzCPnCbtWWGvqY3e2K5BgSO8BYI3c9ZIFkeIa0cJV5leSf2fsoyG8xkNxBRTYU8Tqkf2KhrnTu5t8ErcCb7YDhtrBtgOEfcdxTFidbIH0U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:36=E2=80=AFAM Muchun Song <songmuchun@bytedance.=
com> wrote:
>
> Boot-time SPARSEMEM page extensions are allocated from memblock before
> kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
> registers each allocation with kmemleak, taking one entry from the static
> mem_pool (16000 entries by default).  One allocation is made per memory
> section, so a machine with about 2 TiB of RAM exhausts the pool and
> disables kmemleak permanently.
>
> Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
> memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
> kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
> only needed for vmalloc-backed sections, because section->page_ext
> stores an offset pointer that kmemleak cannot associate with the
> allocation.
>
> Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPA=
RSEMEM")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Alexander Potapenko <glider@google.com>

