Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A54EC606A693
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbN/gZ+k
Received: by kanga.kvack.org (Postfix)
	id B4CD36B0763; Thu, 10 Dec 2026 04:30:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFE226B0765; Thu, 10 Dec 2026 04:30:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3B976B0766; Thu, 10 Dec 2026 04:30:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7EB5B6B0763
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:30:48 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1156E4043E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:30:48 +0000 (UTC)
X-FDA: 85527553776.15.6FDFA10
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 41806160013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:30:46 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JbN/gZ+k";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796895046;
	b=QPisrfY6MW5wVqK/caBjl5I8Q2VJ5vIkyFpjv9HpFxgZL0J0foZcnUwjEA+OvJ2iOKa9RQ
	mzNtHWhlgNrN1KSrDDmPqzl3ozBRjQEb4I/EM19gvjvt2V/wGyf0Q/ET5hTDQ+ILYXte5M
	7ksmKmMVOhg42H2kGHn8xmMONi2yNIw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796895046;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HFvliFlxqATAusdWNCa61NFQRPZBszlT+POykksSPqU=;
	b=46KRhxmMRhx6Jn8S0z7kFBILmshNWolQE2wLWh6Io5tCiuVafpEIu3is43S90w50AD74Ja
	uI71X2e8RwxLJUDjb8PaaUV7t3Hr0bf+FCeDuZjjWcbf0SHNn9PV7RXV07Kqot9y5XH9/F
	TpZvWCUlhR5bSy78gE/E9K+VI8QbY50=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JbN/gZ+k";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58ABE451C6;
	Thu, 10 Dec 2026 09:30:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F74E1F00A14;
	Thu, 10 Dec 2026 09:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895045;
	bh=HFvliFlxqATAusdWNCa61NFQRPZBszlT+POykksSPqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JbN/gZ+kDkm/YY6ifzufbQFE5C7BGfLQpGR622a9mIAFAsOKR5uydHvMPGllVX+Md
	 4iwEXYL6wOMFSavrE6Ir4dgra9jPoVcB9EyRyyuK41W1YNS9B68OpsRYupg7QluYwz
	 aVRS/Ot6dnmyIvItBjPSU0VALfI9rCnITVuK3e+V8Ae71jNTQuqK/E91xRjsxVkrr8
	 Fth73BXCF0t3T0bn9LGaZJnAgY/qQ57OVwm+oolPbUquMDfQu++/nUGavLYf/mvHo3
	 /eeEPBs3EOiNKEVspvHmyQB10+3XLBKMx/ScMnzubS5Ikpg8hu/UE8HtZuH+cx5tTc
	 FZBKRYDnUWQEw==
Message-ID: <sashiko-outbox-260662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/8] mm/vmalloc: extract pcpu_cleanup_vas helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye Liu" <ye.liu@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Uladzislau
 Rezki" <urezki@gmail.com>
Cc: linux-mm@kvack.org, "Ye Liu" <liuye@kylinos.cn>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-2-268ff3a99df7@linux.dev>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
 <20261209-vmalloc_cleanup_1-v2-2-268ff3a99df7@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:30:44 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: xnxkoms8dff9fszwfg18jz9mjdqd13jb
X-Rspamd-Queue-Id: 41806160013
X-HE-Tag: 1796895046-89996
X-HE-Meta: U2FsdGVkX18cqK92FNty9woalVhQF02ciNhUgFsH0zuo564vNxCYtlTAcuj/lWv8axerhSIFkJrtW5w8XBJT9yMvKb2qmwKtK6scHeMkUa67K6H9vyEe/8jLoNX63ihND8ATORvbCQqzLF3tX/gxkeb/EBFjg/EKYVln8evt4l2aw4wImq6S4YyRnJgP+pA7n9zEF54OBq5UFEuFhvIp0RAksM3B+DUZBUgN/hyaTlpEXog0M68VD/YuVkBk6ZA5sumlGF5GNnhLJFXftcj9ouyJ7mwCez1HxaU/4O1DQ4NA1gwXhTPh6BlQkXNOzvFFfjyK5Pa3zWYXU3WG9Xi1tcB2FeCKr1hEMsEGtNDxw98CGrVpszCMgB9mwc6U8KPHCxJEyF2/JqT6UZJUY/TefnE7Lr/Q3azGmwSeVmRIcNuC9/AUYCUOaDadCyh1C0xN18DFK/coWkkkfVmXdF5V+ZQ5vkNqRBJ4cEb6+OqW33ICJRWcWnbouUkjaG6pGBV/7ES1WDD5YslnDRT3/BPxWBXeIB//s5xrTR3BrvwcANWnDwYU57MYmP62a8+oal8IUmJCyCP6lnBUY9SCPBpNdYbISGCDEw8+Nzidtoa6Ijx+zTJ8buA9QnLmdNebpi9EQ5Kmf5ihrNa6uEjyhwnQ5CEHNE7LstJ0yppltTSM7NOFIeAkSf0Q1Uq5gFUWpbZ4lSmJQ1zXGjrkQg7dMPYGuGHnPmB8P19RT1oyKHB+O0WLF6iOW2CTHuINSkBsa9xXey0zMOO7sEXg+o+pLSZfZFREaqamEV2MCa0t3ffHMZ4NPaAKK7SC05wGTVcn/FXJ3YoE+Dwima4h1/GxC8BpFSk3QrwE76IpFLUuDS//OEKvZBG1y0cTM3fM/TiFgTrwPnLv9Ff8GIrPNoLFqfVZQT3I+549IW4mM8cux4Q+XnwtiE0PV8MA59spd+Vdx5MMTIMM83twD81q9BjOORN
 Ya19cgWk
 X9Hwy/x0hgcDqxx76ageB3bVASBIXSsMPbeQkFpECLRxZ6KWj+jnaqf3ViKIrnGh8SCrCPdh7AGwVG1xMgFOBTDzpqSMGVTL2LLLwCyl3VrQ5M5pxD5j0r8JxeL3DLrZSav9QB4gN85WSFWi9wnO7xsNRntmtcPNW8hkz37XSX9oITALdOGpbjcTY68+GLCDraEtZkmonXl7h/Sr4eRYwHa2FSlfckt1EAt0xSnbcPTRfq5MpRFjFTW0BCrjJ8nMMU3nO1G3H5jd7+CPksEG5MaY88ajePd5GUH3rHr3HcXZ8x30bcEyFl2IIgsg370ciJCbc1BeWkN0+RZeD76JvHccHkqfuqfAng7LP8TrSpRQxHlfiKCrhe3nx2sGRN/2h6lmE+6OPim5UzFH+kDp9T/eWfSL0EFCMb3WvPevEOSDyDjQeOEyDAERCFvjz61wyMQpxzxOIddSNqnZWIL8Y6Eti4u0O/pAd6tK6zPaLBEunhKaaehecE/tRq0MFBaxFVGdVkLNInOpgVlvx1GRk0rJda2tDfz2nMmEro78r4PNXHWkhy6nagEDAhzYsZ/jz5MghSli1E5Cfy9x9nQMFdfBzTPrdQNTC0v9lDnccoq/DrydcVbcbmG1a2+8UXqLgTua06rPqBXvt5RhxI+bcsyELBmyp+KKAdCw7sz1ZT78+eFhYZttK41lefh4834E5iGzjTN5KkYmAN/OQtSjHuLu/bSLBQBo0km/bdqv0RgdJtNYXD03d9VTWQSjCxl+P2Ze8RCs9ny8n+uyvkXQQmaRZ2wpYAZU6llpC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: duplicate kfree loop under free_vmap_area_lock in
  pcpu_get_vm_areas()
--

commit 77793235dab2e678c49bd4310085e91779cfeb19
Author: Ye Liu <liuye@kylinos.cn>

mm/vmalloc: extract pcpu_cleanup_vas helper

This commit extracts the loop that returns vmap areas to the free tree and
releases their KASAN shadow into a new pcpu_cleanup_vas() helper, used by
both the recovery and err_free_shadow paths in pcpu_get_vm_areas().

> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 8a566e916e0e2..2af533734ac39 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c

[ ... ]

> @@ -5432,18 +5447,9 @@ struct vm_struct **pcpu_get_vm_areas(const unsigne=
d long *offsets,
>  	 * hadn't been successfully added. This relies on kasan_release_vmalloc
>  	 * being able to tolerate this case.
>  	 */
> -	for (area =3D 0; area < nr_vms; area++) {
> -		orig_start =3D vas[area]->va_start;
> -		orig_end =3D vas[area]->va_end;
> -		va =3D merge_or_add_vmap_area_augment(vas[area], &free_vmap_area_root,
> -				&free_vmap_area_list);
> -		if (va)
> -			kasan_release_vmalloc(orig_start, orig_end,
> -				va->va_start, va->va_end,
> -				KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
> -		vas[area] =3D NULL;
> +	pcpu_cleanup_vas(vas, nr_vms);
> +	for (area =3D 0; area < nr_vms; area++)
>  		kfree(vms[area]);
> -	}
>  	spin_unlock(&free_vmap_area_lock);
>  	goto err_free2;
>  }

[Severity: Low]
Could this unlock free_vmap_area_lock right after pcpu_cleanup_vas() and
jump to err_free instead of adding a second kfree(vms[area]) loop under
the lock?

pcpu_cleanup_vas() already sets every vas[area] to NULL, and vms[area]
has not been published yet, so err_free will skip the NULL vas entries,
free vms[area] outside free_vmap_area_lock, and fall through to
err_free2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-vmalloc_cl=
eanup_1-v2-0-268ff3a99df7@linux.dev?part=3D2

