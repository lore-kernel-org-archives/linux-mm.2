Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C12EF606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 04:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7LxAOlU
Received: by kanga.kvack.org (Postfix)
	id 9A7F26B06B4; Thu, 17 Dec 2026 23:44:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9806D6B06B6; Thu, 17 Dec 2026 23:44:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BCD06B06B7; Thu, 17 Dec 2026 23:44:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0AAEC6B06B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:44:55 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8491BC0415
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:44:55 +0000 (UTC)
X-FDA: 85555863750.10.07D4C16
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id CE0191A0007
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:44:53 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b7LxAOlU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797569093;
	b=SYdSB2lfDoXFJT0mlY2OF0K2CkVtNOuVr9/jBWgCGzda/njXBUYyHyQpVKwDJFhrX/xECB
	kmkUuY+6kd+1xqaIyvbrGynmBAHuKdVLbinT0zkG9/DdRjBHK5qwMEZzQGZ2qiqwvohFwD
	+5radUwyQskrLrcvIUEK3Jgvs8BGNfg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797569093;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SS75camxT3zwM5glwvr2zGv2C/cOREOf7omD6pzZ/cs=;
	b=zoguxfb+D5M5o8hUiHLscQ3E+5AKYPBKbON35GuIlKgoQXfiiBbhISQ6GGs+vyWAOfsFnG
	kRIadd9BZrMPtdE057r4uI//N76efX7C+rBJds633PFA4rdiBLneS8JZ/jNdaxVU96uNXF
	RWOkuIh9wf/WXATm5hAx8jOhJAhXUPg=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b7LxAOlU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73E1161244;
	Fri, 18 Dec 2026 04:44:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E021F000D9;
	Fri, 18 Dec 2026 04:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797569093;
	bh=SS75camxT3zwM5glwvr2zGv2C/cOREOf7omD6pzZ/cs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b7LxAOlUNd08VBUHPqJjl7jJ5IC53WlfejUBuAhofG4C6W9RDb6zHOQLlhlaJmouI
	 +iF/mMJeiSL5sJ9l6u45HZIRd1diuz/1CCHxWPb7qQNvxNHOTV2C2CyHzit1V37ztF
	 ICopUCcmsDksn9DISN7rR3W76cOLSzsCqEPYDUMTaZSy9qNvK+oAZiSwQq3h/+l+pt
	 WVvO31oYhbtfYg+xSoR5J/JRc7MpwfPcG/aB2L0MhkZulUNvwm5Yo78Nwmg/6eV+Fi
	 QMHuDYHwY7l35QnQLFzJqLieDIRqxC0uAER2PuQgz74zxUJ6QY0iKBqJc7rKmRR8sa
	 wpCbI4LLqSc7w==
Message-ID: <sashiko-outbox-276731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 19/19] drm/nouveau/svm: add support for migrate on
 fault
Reply-To: sashiko-reviews@lists.linux.dev
To: mpenttil@redhat.com, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>, "Leon
 Romanovsky" <leonro@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Lyude Paul" <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <shuah@kernel.org>, "Madhavan Srinivasan" <maddy@linux.ibm.com>
In-Reply-To: <20261217044208.3464597-20-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-20-mpenttil@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:44:51 +0000
X-Stat-Signature: 1o64euzgouytbxoj1wgircu868qewgf1
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CE0191A0007
X-HE-Tag: 1797569093-705940
X-HE-Meta: U2FsdGVkX1/zmO5Ftf+J/cJHq3OayId5AD4gWIpi5+90r1VIWCvY42swyzbuYupUOlMLWpcOm8i06TSwDhcrYiaS6PYZ7iLwt60/yGLUPQuOe605udmM8zWT4H1BNi9C+LTGBz31FFX9yyORZ2yf8zzVWXQZb0oFzf3L/dD8knQFradamAGS5MA+RfK1MExsB8bWTMNfv6bekh6qGNzqZJvdlioTVE93RErSBqgXq61mmyg7gZCB6jvRlU8cRDIIaC5DgrMKhb4HlXC392mIbR4K/Qq5ecD3LzutAzsTFHXqrwlRuxRTnhJ9QNLLhTfzXL3eJWoIf91I+02CAX5raRq2OTNpoRnfbtXtuxpEHUw6n5McL6eBsStWMGstyN/u7/nfS0Zesg60l6vyefNJlYYmksZ/6Mur0nqw7yDMSTHqANdyGYoR6TjbmKWoRHohaRlT+WkSG4plyFDGFgTp7ZVu1Ob1xUKXrGm88afU1bUL2CBqXAj8IxekcRAKFhoYKJ4BQ2fSDdfOMdyuPe0bXeHXF029YonCh+gfUicSyTBd0d0luz3DIMB7c4fWKV5lUEqQGeJINFi7k5Fd843p/X/1a5bgmI2Bs6BW6LICZcStaVEDarkh2Hugm8ggyDuoKtBOOqYW+7dkVra0hp1CHg1RUHT8flToVyFDTmffbTKm/qHEn7/AJEDsqbjtaVXyMf7Ct9rXXcm5Ul9wKTuCU0vHUBA4s6/lAFPhOAeNV0JKbf8o2b/YaDiAvZhskgKcgHrKgp1545WQAbvmOeVEbvVQStqa6oGqGlSDr6zDkw/GHqkLtJSpcvJuu6oCldWhFQT8QvnFrQ1XQOB7XoSbPy1j4RCVSyrJRWmdsAiNzfDgovt0O8aDeLEB06QVjFmUhoJ/JpZcngqBODA4gzQxbzjL4AiYghyA5c/R++XPqq4ceBy/+nTXYO8a5oYSPSUcpmWiuPas5mfx2uvcYB2
 KIiNJeEP
 ZRXzJuzegQd7YMgm1z6+hZOKJnSm4fD+cvBGMHz18PqDxJrpXvTztT6moeKYgKSFFhaV6Xi2AerYMrhak1VmV1asLkdPuzc+tSvsfTAMg7YvnOsFpyMmDo0oYU8BaBj8VdUkklbqzoRvfX4opqt7GjvHzq5HHG73v3Z6sOPC9ouHcM9dD7auccDARkw8UcuczhW80pxEfQZpLY151kpx3/pu45lBUVRUXKU0DHpyT7KiDS/361gewA85lX3M5OKoc+P4vkbR4954xNNo51F+MQY6we5NriVIQanceFePsI75vmKPn3HMg9uhklY1QcLfsi89ArK/FmGV+aKobk35ji9aZiKEBvo7iCNfDPwtnPkwaI4Gub0s67k4IZC/lQL6Hjks7FZT81b8x0L8zXy71lgHrVQMLarDbT+qzvdjbWciO7runil4drGwHqiW2A90XRKwAk2jbhDbGGrgvSWr+Y0xRjVRNDzLCy0cX897iH249RLD2CFyyA8pN1Vqq5PJ4glPP1bNgGTdRCaSoLKvYi50YFf8yk3Xs6vE6lo+x+wDfwUyip6c/RAEQD2juSEca/KLckR4uAvnwuQc2jqXSMhcY/wIfk+6jaHsX2M5Dh5qtIAWTGkXndNVxySKhGrnVBWwyegrlK0jI3TzaCWpgsGLDfMlhO89btAsIDM0QRWuJllGE4JlSkaIde2aXUibbc3zPFUmfkWlCybm8XbuQ1pY4lL1rozlguKrzEDb6p4T7mtOVv8hFMK9Jfu1JtuqZvZ8MY3dcHLB969M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau/dmem: aborted fault migration hangs teardown and
  frees chunk BO
--

commit 3e588e5bd892baebe9cb8daef626fee46a787809
Author: Mika Penttil=C3=A4 <mpenttil@redhat.com>

drm/nouveau/svm: add support for migrate on fault

This commit adds opt-in lazy migration on GPU page faults for Nouveau
SVM, gated by the svm_migrate_on_fault module parameter.  It uses
HMM_PFN_REQ_MIGRATE in nouveau_dmem_migrate_fault() to fault and migrate
system memory pages to VRAM in a single walk.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nou=
veau/nouveau_dmem.c
> index 2b92f9f896634..9f5c7f0ff06c9 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c

[ ... ]

> @@ -973,11 +1145,367 @@ static void nouveau_dmem_migrate_chunk(struct nou=
veau_drm *drm,

[ ... ]

> +int
> +nouveau_dmem_migrate_fault(struct nouveau_drm *drm, struct nouveau_svmm =
*svmm,

[ ... ]

> +		/*
> +		 * Commit the migration only once the copy is confirmed. On abort
> +		 * the DMA mappings stay, and here they map the sources: keep a
> +		 * reference on each copied source folio, so a source restored by
> +		 * finalize can't be freed while the engine may still read it.
> +		 * The destination VRAM folios stay referenced as well, as the
> +		 * engine may still write them: their chunk can't be torn down
> +		 * then, so unbinding the device warns and waits. Migrate on fault
> +		 * is turned off after this.
> +		 */
> +		if (fret) {
> +			for (i =3D 0; i < npages; i++) {
> +				struct page *spage =3D migrate_pfn_to_page(migrate.src[i]);
> +
> +				if (migrate.dst[i] && spage)
> +					folio_get(page_folio(spage));
> +			}
> +			nouveau_dmem_migrate_abort(drm, &migrate);
> +		}
> +		migrate_vma_pages(&migrate);

[Severity: Medium]
Can aborting a fault migration here free chunk->bo while the copy engine
may still write to it, and permanently hang driver teardown?

When a fault migration copy cannot be confirmed (for example, a fence
timeout), nouveau_dmem_migrate_abort() unlocks the destination VRAM folio
and zeroes migrate.dst[i] without dropping its allocation reference.
Because the folio is never mapped into a process page table,
chunk->callocated and chunk->pagemap.ref stay permanently elevated.

On driver teardown or PCI unbind, nouveau_dmem_fini() calls
nouveau_dmem_evict_chunk(), which cannot evict the unmapped folio
(migrate_device_range() -> folio_migrate_mapping() fails with -EAGAIN due
to the leaked reference).  nouveau_dmem_fini() then unconditionally calls
nouveau_bo_unpin_del(&chunk->bo), releasing the backing VRAM BO despite
the leaked destination folio, fires WARN_ON(chunk->callocated), and
blocks forever in memunmap_pages(&chunk->pagemap) ->
wait_for_completion(&pgmap->done).

The comment above notes that unbinding warns and waits, but
memunmap_pages() never completes once the device-private reference is
leaked, and chunk->bo is still unpinned and freed beforehand.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217044208.3464=
597-1-mpenttil@redhat.com?part=3D19

