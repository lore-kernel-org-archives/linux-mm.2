Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35DF4606A33E
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mP+FTLz8
Received: by kanga.kvack.org (Postfix)
	id DD0F46B05B4; Wed, 16 Dec 2026 05:37:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA8A76B05B8; Wed, 16 Dec 2026 05:37:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBF956B05B9; Wed, 16 Dec 2026 05:37:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 487BF6B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:37:41 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AF8F212097A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:37:40 +0000 (UTC)
X-FDA: 85549495080.15.A1D09AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 10AA7180010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:37:38 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mP+FTLz8;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797417459;
	b=LCnp4ZFxNoo22Dr3pPbKWUqFHDyjv3qrE6s2fv5OLitQYq7WrJGQJvq4dq30kPPBY07XLU
	Ekh6BTZOv56cFhnPGH51X5ZLecHPJA5Q8Ymqwd2KimFs6Q1sh+di9smAAX1sySjwf1czO3
	6w987GYYMN8NskfVFOHlzviSnotns6o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797417459;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7zznfqacyFYr6uGsnnjRNQLsPM4n4WLv7qvFIr/LZ7g=;
	b=J4kYhpHYgHRQsDUyz51tnNx/5Tq9UgpD8oOs5fq8QHVKKb7gqHDmBnJNB03tU3JU34MJlx
	Y4qpMnbSPyvCkWJYSQ0W6NmWmSKIMjm/IUv6q4c/3Uti/F8YzU23WOuTpIqhrE4Uu7VXkl
	aDKcpmcEMXnos9MHO0RhyosfNKipNFI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mP+FTLz8;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A613562445;
	Wed, 16 Dec 2026 10:37:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5321F00936;
	Wed, 16 Dec 2026 10:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417458;
	bh=7zznfqacyFYr6uGsnnjRNQLsPM4n4WLv7qvFIr/LZ7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mP+FTLz8xg3GTPWGTpIMKV5N4/7Yrva//OmUWTyyvQxvQfhe74LN6IXUgjBjGJdCe
	 Fu6GVuU/hZfis8ZrfPWZ1Nygme6p8BTEVbj/kLht2B5ZAzIygFIvfOXv3l6xkOK8Cp
	 YhjNZKC2jt0SuZmcEcon02jwlXXhRoCxGeUyKqi47iUKn9xsdQuR5uzlnyKV7aYVZw
	 N1x29oK7H6axOTVUFKTjfX875EG3oGd5jnVvugkuiLgw28K5Jgiq90oGbcN4aTBdJ5
	 GQVaz6pwVgQEplRnejp5D7Oji/TGe6TLfdyCgujkgBVz5oWiG9NTN2WYISmPcnX1d/
	 bGAi69XIbfLMA==
Message-ID: <sashiko-outbox-272770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm
 has no owner
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongfu Li" <hongfu.li@linux.dev>, "Gerd Hoffmann" <kraxel@redhat.com>, "Vivek
 Kasireddy" <vivek.kasireddy@intel.com>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Philipp
 Stanner" <phasta@kernel.org>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Kevin Tian" <kevin.tian@intel.com>,
 =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "David Hildenbrand" <david@kernel.org>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Dave
 Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kexec@lists.infradead.org, "Hongfu
 Li" <lihongfu@kylinos.cn>, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:37:35 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 10AA7180010
X-Rspam-User:
X-Stat-Signature: amwqa8414rzw7kdbudfwppmgcnrycb84
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797417458-301512
X-HE-Meta: U2FsdGVkX1/MuxrSCXJ5f+qbEQ6ifYxo5g7q+dY2X0gMV2a76zImCyhPu7TGoy2MhfhGWOmQD9/1P/Wp/PCX61xdR3ghstifyQ/FX5Y4I/g+22MzND6E4K3MlsiCoVbKH93jnseosFVXLpzHFgJgma/Rkxg9F8L8QlZTnDh/J5EZh+Jket1MnynXdADyUY0VM75+5yUW8HcyprtQ7HHq6/YZafaPE/40wAJge0/XM+NbanPGhImTdvbKdqp6u+7xtJRtFTPx4vkU/BVLDn1bl+tdPyFTP+vn+AC5UWj3KYzPY8G48Jy++49zFzC4syyNjSJ053bDqOxHEVmoqnbfy2vHOb6YnIryF+A8aQ9l6z2vM9WG6SmAZznYgX68N9B7xh8am94Igh2xwJaXwxaNzWQWoXc4DztUwwr6LtVtT6sdHn/fw5kVw2lmvU/TsDo6xfAr695oyRuoPMyqlnuN3gAakGMFHNbsbWFoFIkjTI5+BYSKmJBhJDg6tphPLgIDjZ60kzNbXbuQzivOLdqKcg1DsY+JyAH+r+6A0iRR/QkoRwzkWYTXXuB+GSzmIjU+aAYGpM12hR7TuVCN/bfYobKk80/L5xh4tvDhkKUSufrK2HaPp64hRaGfliWLMK3eBGJZ9Y6YFzKgMwmAI8uOwFjh97RF12QCiSgYru6XlF9h4EGIlkBf/y0hW99b6F5ELKZY/kNJmSk2Fdw+D1zij/r3bFolUusq6ivfQIPvzsN4c7DSXaYY2/kyjL8MIS824tVa81YHWI7Hq5BQSWo8i/HEZY+qaL9f50i121MitHDwvZwCRb24AYlcYgYIEtdavGWArTySAXHdwRlU8od7AxjhfGLgcxX6gw53vo3wscSeVNe2ymOcfSMhPHa4vXqmHgKoJiQ1xTxxZ4UQ6kKB4019BNT+9dRy/GwBd4i7HhWNSjRyv6/UjdMHwfg1GjpqZMT5B2MjU7S+ri3S50M
 CYsNPjqa
 fNoBwodtGvzqoVP9qFww/rJVDIG+WkMHO/MRuqSi1J+JdS1dnHQyQvyF9bNQ/M9v88+aGB/WAv8HA0z5B3PitoHylF4vlQXvVG4Kd3A3TUoXeNuP84NQCuieFRMdWtsC2KGKmNLEkLwfUlHwsQpgjOsq6CsBx3RY24U3zYrBJkwHx1wWf1Lqxwmjn/Pwc2DbAlqbs6Tw/rGYgIklzIoKiVsQx/gjN3MgGoHJeRTmIFIMs7ktnafkWje/IKmKHnH7K6CVgkK8mga2/3PZ5tHG13x31+TBNxTJd60ZUGGodm1xhAEqft4Mhb/nMvAH/wRegEJ52LGA5OMTmpmzgFnxiugFe7Eok6S+7+XuAGuPJsk+7zwsF9qAvnn7U0VQFvqNHmL16zXgAXtqBrgKZ58TQMmLxwjm/7Z2LsdFi9Q52ivMzWKEuhoRxwd0vkn+MSZJ+un9MBI4qt7JnfbscQLMmXj1KmpHYr4PEHSnKCD4jYa6drniPv8ZxI9fqJkSfBTRmqSH0KvDaatEI9OeueKGJk9voKWUWaWi7yv4CGSnRL0KHIbz31A1ZQwgm85Hjl30HqQilgKR2A3jC5VRrTD5Lhq0vnLwcSBN+qqOU7SPzWAhZbPZr+pTZyn9YFS51HA6YFrICSfpaC7GRJdNlz7d2t4sh3J2kNiAbO+bvEwrMqCuU4Bmt1rtNyp3ou+uzI5fAsHyzfxhQe12fhArWUBmt4jLswaMgai6uDhZf0y7y5fQgWYRIPWvFlqDRh15gVi30wuJqpOKVZ2t0NY0gft6g7z1aI4uCa1uDu8GOiLVHstBcX48G4qr/3IPVOFdcFgb9092/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: root_h_cgroup fallback in hugetlb_cgroup_from_mm() bypasses
  limits
--

commit 0e8b7876cefb8cc561d577cf657073e58370e6df
Author: Hongfu Li <lihongfu@kylinos.cn>

mm/hugetlb_cgroup: fall back to root when the mm has no owner

This commit changes hugetlb_cgroup_from_mm() to return root_h_cgroup instead
of NULL when mm->owner is NULL, and removes the resulting NULL check in
__hugetlb_cgroup_charge_cgroup().

> diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
> index 67446ad417571..51a62f4c4f09b 100644
> --- a/mm/hugetlb_cgroup.c
> +++ b/mm/hugetlb_cgroup.c
> @@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(=
struct mm_struct *mm)
>  	if (mm)
>  		task =3D rcu_dereference(mm->owner);
>  #endif
> -	return task ? hugetlb_cgroup_from_task(task) : NULL;
> +	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
>  }
> =20
>  static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_page=
s,
> @@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, u=
nsigned long nr_pages,
>  again:
>  	rcu_read_lock();
>  	h_cg =3D hugetlb_cgroup_from_mm(mm);
> -	if (!h_cg) {
> -		rcu_read_unlock();
> -		ret =3D -ENOMEM;
> -		goto done;
> -	}
>  	if (!css_tryget(&h_cg->css)) {
>  		rcu_read_unlock();
>  		goto again;

[Severity: High]
Does falling back to root_h_cgroup allow an unprivileged process to bypass
hugetlb cgroup limits?

Commit 5e8c440eea2e ("mm/hugetlb_cgroup: charge faults to mm->owner")
deliberately failed the charge when mm->owner is NULL because root_h_cgroup
cannot have limits set (hugetlb_cgroup_write() rejects root with -EINVAL).

A confined process can create a hugetlb memfd, fork a child that maps it
with MAP_SHARED | MAP_NORESERVE, and hold the child's mm_users across
process_vm_writev() while the child exits.  mm_update_next_owner() then
clears mm->owner to NULL while the mm and VMA remain alive.

Subsequent remote faults (pin_user_pages_remote() -> hugetlb_no_page() ->
alloc_hugetlb_folio()) charge root_h_cgroup and populate the shared memfd
page cache, letting the parent use those hugepages with zero charge to its
cgroup and exhaust the global hugetlb pool.

For the iommufd case described in the commit message, userspace can already
transfer pages->source_mm across exec or fd handoff via
IOMMU_IOAS_CHANGE_PROCESS instead of falling back to root_h_cgroup globally.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-for-mem=
fd-cgroup-v1-0-124d43ed4e63@kylinos.cn?part=3D3

