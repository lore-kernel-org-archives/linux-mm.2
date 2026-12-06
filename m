Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84455606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsHO8wTU
Received: by kanga.kvack.org (Postfix)
	id A09246B05B7; Sun,  6 Dec 2026 10:44:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B9BC6B05B8; Sun,  6 Dec 2026 10:44:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F5536B05B9; Sun,  6 Dec 2026 10:44:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2D4766B05B7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:44:13 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A02B24082E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:44:12 +0000 (UTC)
X-FDA: 85513979544.12.980C987
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	by imf04.hostedemail.com (Postfix) with ESMTP id C0E3340005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:44:10 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dsHO8wTU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.50 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796571850;
	b=aEtxX4N34MWM8QeXyovDSaN4NOiOKCj3Mcns42zcS2UcTnSkecfK6Mvrm213Xk18avhDgR
	WoLNG4Ti8HEQennp5nF7HKvg47zFvWGa9+uraN30mRDvbubecXnt5bFqmOdcA6oObZn8kd
	fkDmSI7nsuBsJkx1cFD9/6Wqz2V7RHo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796571850;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N7Oa6V1W90Oce372DQe+aenR1bMRBtZGug6f19/cQmQ=;
	b=fUCCFOXLohnsGSeMhprEZFDUTnTH3LLNm04/AMLsH12UOygLGco+NJRlVxjDy5myQxBvL6
	Cx6UW+vwyJ8IuAnGFgAItv7ioECWfEtfe4Y/QF8m7vAzEnw6GgkNUaHil39IZEQXT4WMUe
	TXoiQ8CeEU5179uZxvPuY5k/0MNcEWw=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dsHO8wTU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.50 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5552751333so40381266b.3
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 07:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796571849; x=1797176649; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N7Oa6V1W90Oce372DQe+aenR1bMRBtZGug6f19/cQmQ=;
        b=dsHO8wTUsXpBPwKUFTerhccFGzJud3eY0eMUVJXromO1KGYomQ2Dxfiv1gBXa+JWcJ
         vMJs+hlh6uPWyjTq16xktgkixBX+L0hz7TEYDCkNOlt6cgPQBLzCWxR7rgUjx54V+9gR
         DBTIBpzSrn0KChiPDyUw36IKxxHtxvypEMMp6OTHnbbIntpjJkuMOFfytPAPcpet8hjp
         QXtPuhJj130aLJU/galUHdNuP5bTgRlHuSmLD39DGXY6AzMDL3CiYXcw92fmeCw1zK77
         2hv6XE/3x9UxzQP9aH16lwDewSA+Z9v9LMfRDC1wIz3wrTQXCgnlEiiIgpzg/8tbohOl
         I9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571849; x=1797176649;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N7Oa6V1W90Oce372DQe+aenR1bMRBtZGug6f19/cQmQ=;
        b=Jn2RV8dUWaNjWxXs5CYnlJgEyLfrAiONdOfJSut3mdY/58LBpUtUlbFicvLXuPQwiE
         6gwCO28KO5N6ImVdgFAcJvlgnLnL2RSR7FByOgJ2gtV+sEJEVEi9n+/kKcLO4f/RaEUk
         z2vso/gYLDFIWE4Ddxl/VCSuycqyVVRgTMYhaFamZ2qOzox0kZDJa0gF/tUJU9D0dzgH
         xZQ24S/PPSkEJSlEjLHGqqGPk9iyQOiqz32oMMFWxvHZXSnhJcmzY5hCeudgYRJa0Vcy
         lW2zLQje/n2aS595TpFEvuxh30bn5sG3CxYrFQx35bJo0pyAEJ0DYQbgKpxpzNOGDpOc
         kM8Q==
X-Forwarded-Encrypted: i=1; AL+hErGLL9uHlGfyqg6pa5s3drVDYzgmMOZThM8fIWplfkAs9WXnHF75zpx0JQXY+LsPA9oWWNww235wlg==@kvack.org
X-Gm-Message-State: APuU4Z+0pJVnQFxjNfts4hQ8SrpDgzY7PuKXgwDHlXgFaIDvNBJreuOl
	ZOKna/eLoKs4F0HTmCP/w3hmk3AEGZQ3diQmmEqnbwB1KbmxtIYj+inJ
X-Gm-Gg: AZFdTZdD3ms4RTmVtRzbnj9fNAr/LyJaqaY0VoxNgqLMuZBsp6fo/wiw6izZQ8L/A2u
	8n9ZVqz/dOinXilyL07MJ236PZ5ghV5b+V416k62gp510u4uma2MSWTtoXOpNeqGUT4S9clNzB2
	hANr5O8gPYOxQcrxI742bCeYABupLYP+qkVAMklk/ZfWxATgmxGHZVsSalEb3TA2TCI4v/k96Ju
	oNHKV9GKO/OuXZcZtBCylewGgG9IkU2lJbaulsTrBhecqhRk7u4pB2K+VQGc6Nwta+o9kaqeTdA
	76DES/WQaxlsg/VHZqvSpG6PnHp+Bie2F3SQcmufIL5DUCkGyQ8hTdR4e1pWF0j61vSI7oulbVD
	qTZ6g+q2rYgqa51XvsbKWvXyixx9vgPi3+LM83KegpWfA332SSYksUK/fJz0feK9jK5VLRdG0uu
	yb2y8mzym3EyTo5OXYZKZ+1pfLe4YOkxMRjyOIl7+ChLa/fVVgO1+rWI2YlW5gM1A9KOA5JcRyj
	SwJE41lasA+CCrxSLYy7qnu95c1Q2uUSPgJscnQYrh69VIre+aydbtHFplrY148s2dI
X-Received: by 2002:a17:907:d64a:b0:c50:4b6e:329 with SMTP id a640c23a62f3a-c52624e2cb1mr539235666b.15.1796571849413;
        Sun, 06 Dec 2026 07:44:09 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd01sm348387566b.16.2026.12.06.07.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:44:09 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Sun, 6 Dec 2026 16:44:07 +0100
To: Ye Liu <ye.liu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
	Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 2/8] mm/vmalloc: extract pcpu_release_va helper
Message-ID: <axWCx7jBxP6u1uTA@milan>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
 <20261203-vmalloc_cleanup_1-v1-2-6ebde19040f4@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-2-6ebde19040f4@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C0E3340005
X-Stat-Signature: yoen1iu9khbzigtaghznmk9ukqshzfce
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796571850-510568
X-HE-Meta: U2FsdGVkX1/eqyWAjEBL2JRq4oblR83uDtKMBlKsXMZxR32nkrBpSBx7gpQvigxDNKwcs6N/hPcfyzKI3ESjTFjh2yBvJtXyu+h2t2wqJK6BrFOLmzLU29FoMvjyaQD8FOhZVHIhiMQs+Afelbxk/GbMosy0qTFIVn4uIOkHwC+/dgLl8ZZATEilq7mf9XLVhSKirPGXfEmJq90axmG0NlYC1ECCDQqqL7b6pOhaygWiNYJS3vtGwPKtuMrxnz61S9OpWK1X2gjr3Vh4TBA0z5o53sUSergWF41aZA9d6KVmF1rjYmPD+Su8J5SwlA6DSRgPnjt/vlxfYwS9xua7RRQa63XTdpBHGjDpb7dTt8JfE/IUU2ON6t3LqJWECUQqXKKxJDF8Edgn54fi/HoS/w9kYM1c+X7ESd7WyCtO6egZoq2j4rSaJ+WfG9n1TNCgm7mqlFeLU3xPSy3jGh5/bJmpOIFsaOT6BYsjEjgWFrHz7IbuuT48/+Nj7F7CPRq682wgoj/icwkRumIHDdqo+YG5LIakIzyYos0LMXlF3GQMtlL+8xpsspAI1USZXNNFsQOlSxaKHi6S7XerIjcpl7Bw/zgtDqrT1sDn/+e/a7G6Cn3yS5hKznhZYaU+gthh2f08q0KaIMBiDj8wURVHNmTn5DCw1eFuWqoiMAYC8OszBUNOffX0yo7rth+cTZbWQKVIHRU2823SrJAk9dpWRTpSGSVudlO/mowxOMpOqqiTOA+ov0iXrqSx447bPjJKUbt5lkxe78GGyuYP0ck+JeMn1TpnDDa1JeXdf0ti/VJw06t68Z1dnNcXlrwZ+7OyUC5ElqpcdIp0SIAe9M8BRxBawejvgzeHe1vgY84pGkXbRrITKtkx4XxJpKZWSxX0vPWPvLVvc57lUtIx1TqWcGmbbmEtzC32elcrwI2/cKYV7e8cJFvreOhyH3UvekeEbf4aklk/6LIh74w2k1n
 1TLMTF48
 W5JwPvaLXerEbhK1sYzQaQ+sEBgohshUCy2P8EjPLBR4q5IOnAL0Tm4n2d7QjRVqfUYn4w+9ZvQNWNnPCerSo0sBhtzb2Dq31+rZNVBN+w/I9wUDrVdRAnp7a/vzR6INRqE/aLaqm8FjsPRl87g5UTKZhH6e9jGM4FHAyPbfe/0eS/mkO9pA11ktCm77rdMuLCdBfJ8n54sh/4w59Sj9uAQhClRRo9pTizBP2m6KgoMRTjv1VGN5zw7nPG3CEZCL9L5alqAJW8zC/Q31kk7blAhjiWskjW4kVadFRT6Rke7YXYhAubp2OJ83wDexuMHUmy7g6UGNyKX9gxVIGskJmQYZOjdIQFhkMmLcEh0is1/xfrM9nAdc90aSaUFZdzqqDT15a3BEtcdI8dDeXp0XsZtW4wR5Tg5mdu9P2+Wmg9622LICig6f7XKX2+IgHO8bQIc1chs16BDKvlzg6jT/n0XWSvuL+cX8lrXzDKdQwHsqGeEgAhpps1P0UMWp33nX4EIO15v0ueQEawSLm+sFEx3GjOD/vIOyte8aAfFsKX0LI9q3oVX0e8r7fHaUl6fWXLhePkOjVBlS5rRze729Zj4GrIYeCvwFqbM7OVkNjXugGtkbKpMJMRwQkzn8oB16IgF61YT0lZWgBU6E9Pc34Csiasf5Hm9jpTlos5Z8JzjKqR4WQuRe+p23pjYA+asn13TCnSZPQW+evU5ws9ltFA1o/iV2MlV8WoPI9IcInVQp6xxY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:22:13AM +0800, Ye Liu wrote:
> From: Ye Liu <liuye@kylinos.cn>
> 
> Extract the repeated pattern of returning a vmap_area to the free
> tree with KASAN shadow release into a pcpu_release_va() helper,
> used by both the recovery and err_free_shadow error paths in
> pcpu_get_vm_areas(). No functional change.
> 
> Signed-off-by: Ye Liu <liuye@kylinos.cn>
> ---
>  mm/vmalloc.c | 38 +++++++++++++++++++++-----------------
>  1 file changed, 21 insertions(+), 17 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 56f0bfc3147c..1f6ef2530e9e 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -5181,6 +5181,24 @@ pvm_determine_end_from_reverse(struct vmap_area **va, unsigned long align)
>  	return 0;
>  }
>  
> +/*
> + * Return a vmap_area to the free tree and release its KASAN shadow.
> + * Must be called with free_vmap_area_lock held.
> + */
> +static void pcpu_release_va(struct vmap_area *va)
> +{
> +	unsigned long orig_start = va->va_start;
> +	unsigned long orig_end = va->va_end;
> +	struct vmap_area *merged;
> +
> +	merged = merge_or_add_vmap_area_augment(va, &free_vmap_area_root,
> +			&free_vmap_area_list);
> +	if (merged)
> +		kasan_release_vmalloc(orig_start, orig_end,
> +				merged->va_start, merged->va_end,
> +				KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
> +}
> +
>  /**
>   * pcpu_get_vm_areas - allocate vmalloc areas for percpu allocator
>   * @offsets: array containing offset of each area
> @@ -5215,7 +5233,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
>  	struct vmap_area **vas, *va;
>  	struct vm_struct **vms;
>  	int area, area2, last_area, term_area;
> -	unsigned long base, start, size, end, last_end, orig_start, orig_end;
> +	unsigned long base, start, size, end, last_end;
>  	bool purged = false;
>  
>  	/* verify parameters and allocate data structures */
> @@ -5382,14 +5400,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
>  	 * and when pcpu_get_vm_areas() is success.
>  	 */
>  	while (area--) {
> -		orig_start = vas[area]->va_start;
> -		orig_end = vas[area]->va_end;
> -		va = merge_or_add_vmap_area_augment(vas[area], &free_vmap_area_root,
> -				&free_vmap_area_list);
> -		if (va)
> -			kasan_release_vmalloc(orig_start, orig_end,
> -				va->va_start, va->va_end,
> -				KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
> +		pcpu_release_va(vas[area]);
>  		vas[area] = NULL;
>  	}
>  
> @@ -5433,14 +5444,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
>  	 * being able to tolerate this case.
>  	 */
>  	for (area = 0; area < nr_vms; area++) {
> -		orig_start = vas[area]->va_start;
> -		orig_end = vas[area]->va_end;
> -		va = merge_or_add_vmap_area_augment(vas[area], &free_vmap_area_root,
> -				&free_vmap_area_list);
> -		if (va)
> -			kasan_release_vmalloc(orig_start, orig_end,
> -				va->va_start, va->va_end,
> -				KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
> +		pcpu_release_va(vas[area]);
>  		vas[area] = NULL;
>  		kfree(vms[area]);
>  	}
> 
> -- 
> 2.25.1
> 
Looks good. Shall we move the looping inside the helper as well?
I think, the helper should be renamed:

pcpu_cleanup_vas()?

--
Uladzislau Rezki

