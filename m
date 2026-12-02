Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 921A6606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AgbQz/UG
Received: by kanga.kvack.org (Postfix)
	id 80C416B05C7; Tue,  1 Dec 2026 23:57:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E4006B0601; Tue,  1 Dec 2026 23:57:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 721ED6B060F; Tue,  1 Dec 2026 23:57:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DD7076B05C7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:57:26 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CE9291401CA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:57:25 +0000 (UTC)
X-FDA: 85497834450.06.08511B9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 340AE180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:57:24 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="AgbQz/UG";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796187444;
	b=HwrLsL4E9pAcPw67NvRxa6G4WGZ4WcHXJ+TjRTH7UYnRziKvuu+Aps8y8nAe3bod7N28Ke
	bJa8UlOtfA8ZurNT3mPpeeExc+t77WrW6UpAu5ZIHaBaJDOGDFOLCnOkP2uIRG75RHfCwX
	oZT0abTG0sm+9nTYuogjXJvPRBuRzz4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796187444;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ENXLsh0KQ1tFo72v2z3PofJqx+Oo7s+SfkErmYp/Acc=;
	b=4SdDEpzO6joF/ncYsHGj4TZuMMqtcJlYEOoNQlcUw3bL/VXVTyRa5ETkzIUHgElNkSvQ8H
	a+8mtd90ESmzMFZdDVCrGGAXP4TeFsYFLzxuXs2OMU6xXPJ8nmTrvzThntfQyXeLule+6z
	praUJTXgrP0G1NY8ADqopSND5+r1FiY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="AgbQz/UG";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EC3B605E9;
	Wed,  2 Dec 2026 04:57:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415631F000C1;
	Wed,  2 Dec 2026 04:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796187443;
	bh=ENXLsh0KQ1tFo72v2z3PofJqx+Oo7s+SfkErmYp/Acc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AgbQz/UGlC4jMt3IEpTHQiA/OJ/0K4pWDt3j2WisbB+9KLwmIcGPZXqVzCkz1j6HO
	 ldaxK5bu1ZpRRMDrIgD/Yurvwpr0ESN5TIltf0KgqtI6ffasMoLtBBPelQQVGfqQar
	 PIlYcJ808kXVBIN5kidfqgoGQQmgStsKfFHCvMgJIqMhz52nNbNoXImm1kLfXsIyvx
	 JQAqE+vtsvbZBenCr4d3ri3CbZPpF1kMyEINK/3Bg8OomGCnl8dsGXQMZgpYd/j6P3
	 1Zpe8jCIiE8ioVJNPktqWRQCRbjGCuw5rz696zaxRnD+0jxIxIYXeErenWJ+fUREJl
	 NHZmM/lrEckog==
Message-ID: <sashiko-outbox-244874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 09/14] mm: enable device page migration from HMM
 pagewalk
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
In-Reply-To: <20261201045531.3622535-10-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
 <20261201045531.3622535-10-mpenttil@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 04:57:21 +0000
X-Rspamd-Queue-Id: 340AE180005
X-Stat-Signature: 6f1m7m6geijgjahfezegos9bx6ydsso8
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796187444-132546
X-HE-Meta: U2FsdGVkX1/ikXkmKji4hkzlsnYOtVKOwU4Ahw2wktygqNBiSNoblB7wR9C5J396I66wnBMvNorZRNA38unflWtgFk/u69F37lm9oTYDRo9nFvI0fnppNuaj2WoPYGkF0fPL69rsod5er/ZAZezHYEv3EyIXnstJYPzVE7klNI4UW1EzZyv+GbrrT3NH0j5JrvN5Jpbcju9BPmV54sFD6i+AksxSRwPiag1G50UuIbTeaoFtmTh7sVYbKgzQ+pF2L9J3e69TaB+WLt6+Zd7tcfo4BxC/mKERl9c0N3lw38cQz/7KYvOliDhIcZMDXqpsRphgIldd+KMWRmjwIl6wEmhCAMJj5GAVKBkGqeW5i4MSyhMpGPfYuBPDJQaUo+Oy5LQJ/yIfLhqJsDBy6trJMJz5rfjmsycxHCnBKnCJiUPlGs64uwfvFIJCgdPIT+VjNr//clbSSU6iNLeJoPeYObuyr0Xrkmojm/Ux1S94XaEsbJ0+jwd18NGF675bT6dtfRWF6b1mI3NZht2Q35CVGUUhRQP/XT1RuK8NUqfQ0gfuwTf1pGuXgEcwNhLY6jjYgiYQHdCU4Gcve1Ptow5ezt6pz8Mc31ruQnw9bc9ZsOpRaM72G+HOSH1eq6ARHrhxtTC1WiDLl/W4cyibeXSWaeCmiRc4rK+Y+i6uxozN8lXgNSfFirT6Y1tnG6i3qIkSVxHNyGN5dQ0wPtQljg5zMD8vwQubx/daTJOWgr4tvq+gHA6Fq6L7Vw6OvmsOzb/UmkauEnZiWyUEmtPLOCiYmD0iUVTRpqpcqbl9JuoiTiiBCdPj5M3hQtNbe2Bv5zXCnyekcjZcCikjHo4mBs0+m5RQbFfIB+8Lg8zj28pjPvOoQOub301vWwA12yoLLhOoXCa+uuBcqxlGoXuts3SdyhNR2fmgxPU2t27I4mWK2+qWHjMCTd7dSFb1TOempcjw48BVuZ5fGzBXjExX9CC
 jJ/6hX+q
 KaAvJexZ+FMr6mR6dls93cS4QtP6FDn0LxA+PJFwMOGypNY1SWWBwEI9P09IkJQXj6QrA5VKcYkYdTuowwg/7GCLFNw8iQFcvufi9Wf1IKvE+ISOe3lY+btoIL5if3qsOPRHiQzeR5D2pvRJFh9uk+crafTTe8pQvrwVFj8MGCbhQcb1QTmmKh2qRc3S3ukqKtdAViMLimfFQdtrdx8gUNAaK7BvKtIkskZfYoEOKNEKTMnL3AOMM6Kn2ti+35IEJLg/jrgr1+G8Zqk0fppEY/vQzW3PJygIqN1syI5/GYZEwanPBMCcAf/14UlffgCc7bPbhbG6QiS7yj5GYilecJ46w6wY58FT42YpQYN7cCBFuDSrvrsp5PhLNgZ64hW1J3FzPDSrG2egPz+rtLUAN4TYVGhVUKAvw4BUgHfso2aVI0owLT87kqvDazis/0ezIEE5TuRmm6aXJFtJUFyqtx3MCBNnbiiACdfn2GAiid01RfWicvax7JbVCH7VB36OqK5OQULs45ZAtbxNfN/7aVRH2Kbe5kGRyNfhFvqRIzW9+GSiC+VrUJpGz1IxwQlBxexDJJYa7dqgFF8OnJIbwZvy0Zj++TZ9lIkkBhGgtGEGinaQj+E9Vl4dHj71SREGn8LM7ryLgqsybOqnX0u1vTdWhTMf/q1WUODLriAoiTQ3bqnYN6Ba94DgbFm5ObBcpklK5qHijf99W2Q9pB+tNHHRy6Qh2Syx21KGN9nC8UsKU0+E/hzVToF2IDDyhFuFeDNTluXAKltMcE1tG+V8EepEab0VG5XB9vB4LDZYNgozMKypKrRpjC7qkPdjfNl9c3+3xjOfZIlBGah2k+Ga9PpUM9jYDLVqkqEy4JQXBWemzhGvpEnP6FNmSmd60S8xosO85BsFSx2Z5VXc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/migrate_device: unused MIGRATE_VMA_FAULT and
  MIGRATE_VMA_WRITE flags
--

commit da0d8ad178a3383d997413e58f16ad90292f9a57
Author: Mika Penttil=C3=A4 <mpenttil@redhat.com>

mm: enable device page migration from HMM pagewalk

This commit enables device page migration collection in hmm_range_fault(),
switches migrate_vma_setup() to use the HMM pagewalk path with new
MIGRATE_VMA_FAULT and MIGRATE_VMA_WRITE flags, and removes the old
migrate_vma_collect*() code.

> diff --git a/include/linux/migrate.h b/include/linux/migrate.h
> index 9513d1697232e..b13600876083d 100644
> --- a/include/linux/migrate.h
> +++ b/include/linux/migrate.h
> @@ -188,6 +188,8 @@ enum migrate_vma_info {
>  	MIGRATE_VMA_SELECT_DEVICE_PRIVATE =3D 1 << 1,
>  	MIGRATE_VMA_SELECT_DEVICE_COHERENT =3D 1 << 2,
>  	MIGRATE_VMA_SELECT_COMPOUND =3D 1 << 3,
> +	MIGRATE_VMA_FAULT =3D 1 << 4,
> +	MIGRATE_VMA_WRITE =3D 1 << 5,
>  };
> =20
>  struct migrate_vma {

[ ... ]

> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 5db01a728fce2..81fa96e92b94a 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c

[ ... ]

> @@ -771,15 +310,37 @@ int migrate_vma_setup(struct migrate_vma *args)
>  		return -EINVAL;
>  	if (args->fault_page && !PageLocked(args->fault_page))
>  		return -EINVAL;
> +	/*
> +	 * From migrate_to_ram() the fault page is locked by do_swap_page():
> +	 * don't start nested faults under it.
> +	 */
> +	if (args->fault_page &&
> +	    (args->flags & (MIGRATE_VMA_FAULT | MIGRATE_VMA_WRITE)))
> +		return -EINVAL;
> =20
>  	memset(args->src, 0, sizeof(*args->src) * nr_pages);
>  	args->cpages =3D 0;
>  	args->npages =3D 0;
> =20
> -	migrate_vma_collect(args);
> +	if (args->flags & MIGRATE_VMA_FAULT)
> +		range.default_flags |=3D HMM_PFN_REQ_FAULT;
> =20
> -	if (args->cpages)
> -		migrate_vma_unmap(args);
> +	if (args->flags & MIGRATE_VMA_WRITE)
> +		range.default_flags |=3D HMM_PFN_REQ_FAULT | HMM_PFN_REQ_WRITE;

[Severity: Low]
As reported by Christoph Hellwig on v15 [1], are MIGRATE_VMA_FAULT and
MIGRATE_VMA_WRITE needed when they have no in-tree users?

The migrate-on-fault callers added later in this series (commit
"lib/test_hmm: add a new testcase for the migrate on fault" and commit
"drm/nouveau/svm: add support for migrate on fault") call
hmm_range_fault() directly with HMM_PFN_REQ_MIGRATE and
migrate_hmm_range_setup(), leaving MIGRATE_VMA_FAULT and MIGRATE_VMA_WRITE
in migrate_vma_setup() unused and untested.

[1] https://lore.kernel.org/r/arY5zKsLuf7f_EYw@infradead.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201045531.3622=
535-1-mpenttil@redhat.com?part=3D9

