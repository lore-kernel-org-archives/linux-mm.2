Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4177D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8tW1eIQ
Received: by kanga.kvack.org (Postfix)
	id 52EF56B05DB; Thu, 17 Dec 2026 13:12:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D8826B05DD; Thu, 17 Dec 2026 13:12:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C7416B05DE; Thu, 17 Dec 2026 13:12:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 166326B05DB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:12:13 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 999851203C3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:12:12 +0000 (UTC)
X-FDA: 85554269304.18.1CCA4FF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id D37E84001C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:12:10 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c8tW1eIQ;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797531130;
	b=wpa7r8SyFBxa8xA5TbpzqCu7aI/eQHX/ukMV5nJK+MmSN0tZsRTB6WGAaSZzbYumLM14Ad
	g7aclu0ywK3V8HZDl1FxiGMJD7T8vInYKtiV6DSYVeoezgPk7evkXAt7zKWg3a3N7DE/qq
	KuzXh0HIbhEdn2fMRNcFFhIRJaZNhrc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531130;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j6td+v4oHCKiHd3zfnVJrk0PbpRGGHNbqQJX9XWB0pw=;
	b=QpRPsqBLfie1UUKSYKkPrRgrwZ0dWeNlmuEimTz3PKntN27lSLYuMr8eBlZbJuPeod+ygr
	3MzSfHBNlLfpgGhZrhXvlL1dpITGOAgqxrXpFOJkugIOk+8UXeeAYiJkBzZf8xWR1okb8c
	ChVYbijjBxYH+QLHOwQaN3ET382Aczg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c8tW1eIQ;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56D13605FD;
	Thu, 17 Dec 2026 18:12:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 189731F000D9;
	Thu, 17 Dec 2026 18:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531130;
	bh=j6td+v4oHCKiHd3zfnVJrk0PbpRGGHNbqQJX9XWB0pw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c8tW1eIQUYBgMD56lFDBZ5ZTDgcVz0bUERb+uJ/7CRFma3PZEr1qUMJ/gib2zicXm
	 FA5xlIVNoGyXIH0tItM/2LtO/XWBme5KvF6QF28YoM+kqa3k5cLqunmvcdcw2sUuFg
	 5D/7TF31CgcU8uUt/pWGo1pLm4K/MVqvseMFcxjl72+ANS34kKIverogfUfmAaNPLc
	 p1WznUkhHTTA5LAp6dh8sW6BSoogBfiD99Evuff+uuDJN4Wn9ccvFz2l1fYzf0ZSa0
	 va1cQRMY3eYDlyKQIoHGgqSqHQ9v1z/Ta0YU8PppFlHA8x84h+rkelxbQdfaUknIbm
	 HTuXoRUe+M7NQ==
Message-ID: <sashiko-outbox-275876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm/gup: check write access in memfd_pin_folios()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ding Feng" <dingf3ng@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>
Cc: "Yiming Qian" <yimingqian591@gmail.com>, "Keenan Dong" <keenanat2000@gmail.com>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Liam R .
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Sumit
 Semwal" <sumit.semwal@linaro.org>, =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Philipp
 Stanner" <phasta@kernel.org>, "Kevin Tian" <kevin.tian@intel.com>, "Joerg
 Roedel" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy" <robin.murphy@arm.com>, linux-mm@kvack.org, dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261216181137.9736-1-dingf3ng@gmail.com>
References: <20261216181137.9736-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:12:08 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: D37E84001C
X-Rspamd-Server: rspam03
X-Stat-Signature: 3u73qneerxq91j5csjaqus8i6rcioei8
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797531130-338108
X-HE-Meta: U2FsdGVkX18LAbZN8hHrpKIA8l27TVy2LpesGjGESqyEzVoui3T3RLvdAx4SukFJbKB0I+mCCYfh0Qx82sBg5M9PlZDEoFZ7u8moHdJA69YG/VVdLlBu6aV2RFd8WqL5bgZhr0G+LBa8AdElSCmwc/S8XgzMDCQVE7RjXgiAApqOiOsBBC6OKLJHIOyGx07ghe9w/1SdKcPOp/lOYUVmHMjSNoa7Rr9uCm/gCdQwd+TLMOtvqOtzAZE4pnQTdUpZIjvho1E4qplTmbqv5cqihUfIMONgc3ZjTyIf1u+bt/iSunC/cFXNWoqyMNhGFhp8rxU6Eb+3/90O4dcfIbm6z+hVM5aaTtXEd58jGfsXfVmuvN2q3lwcjCPEzey0o+diRqGJFCerW7bgmYikUHpZdCIN5RrolE0PmF+G8a20njui8QNFihHvg7s2O9jEdTfvaaXrOi8Zwb81kHxwcMyhrzS8KSIXixMKlnVJC5VwDlh2ZJ+0kNQRtm3nBOaHhMxRFqW5nmqZJzW+HhJIRA12fAnxatzurGrsEK11FysR4S0ZcC2HuxzxGXqHX6AOIrjXqxHFfIlHfzZCn0E6v7VgaQ1ib+xwLL55R5ZmscK01LRLLFKaL2SGP71HhsA37JmnAo5n7kO48s3bQUAA5Ffied53aVztBaUuVdhKs2SSe0m+SGdup0G7vB707N1VcQz171dqOcZENSmljsRm1mKky/0pam5S/9mo9Z3dQub2jMf3XcKwQ9hrRCNYdklqXscPsLGksvgyED3lCp1bH2nJxSJEYybKeHWJWO5n+zGL+BdARjbfKnwSeV5K7mtpwslO271VUqdMi0C9fwBv6/MWGK8bk/+1g04w51AzugCe//eeY41krAMlmOz0Pr7Qbpdo+3ivWwxc7T++W+8YisZR6y9BC/O/i3OajIPjp4ET7ECupx5KfxKDDJwTjiEa0Xft+ql8ZvyDl9vkUT0AfOG
 OOoL7efE
 6Nw+oyY6xHLDUsTBaOhvEjaLAtzubBdvDKu6vX1vyFoYcOOJSQ0i2S+gcSEt+76qWSZIbZF3nHy0zKgmm23OkAIaPgka86lAwB8lvM7gurWLqqo9Y9v9OPbjNHEOJi2Nsb6f3DRPCfCDCRy0n4oFYupcUtxGPA00dctS+LrIge6tX4LDrQbwOJeONhVcIGxzn+PrZUfUvG1S7kIxc2EIS6zCo7gSA9Z07CyowpRBWaXQY8wevuPoGGW9FllfBbdB1ksAAGEvSmPmaVQTP9gDP8x76pQcYYkas4oOQZ28OMfd23QHcAFrI/0IkH5xAtWI76J6mBttkHZA7eRl11dt4Yak69SQYJfOhywrkGRoOOCj5Rm2T3C/gDTtpSVN5BEkXswr16mCu8Mf7QqBjJSUzmpRpYGkFOXyJXJ4zXe1uDrpMmUvQhmqto2Oq6Uok2eYCBECCfoGlTAl0Xy+ssbl6fHvpFq6B2vFG5cycWpZbzKwkeBQXAy/28bP0LMBLcTZTdQYAGyDFwNUmp4RkWwHZoFq4PYDE5tyE488Tjr7oKr0fE9FuLcVAcN/kJ2YM/RSJufhcgSAcE547kLk7/SBXBdFIRm0hJp9j/sjJIIzeCgAbYal0snrqskvFaQX/UGx4BPFD8gQ2d8LyEedMuOj8O9Yl9CXGx32JYdv1FW+Q089iGV+sMrbmzatNRQnlCYqumpHjAsUwhqdLvh5U0zrxUssTv6ND9LrI7SBSK1vmxBfMc+yu6axoxCPeb5AwM8Q/QPnVFXMsxHn8E6m/hGbXZ5F94DfOxlXJ4V7BPGKT4tTI5dKdNwAFLqD/UgotJyHs++qe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/gup: memfd_pin_folios() unconditionally checks write access
--

commit 14e55b189e728d5b5a164740a311d34baba548b1
Author: Ding Feng <dingf3ng@gmail.com>

mm/gup: check write access in memfd_pin_folios()

This commit adds shared writable-mapping access and seal checks to
memfd_pin_folios(), keeping i_mmap_writable elevated while pinning so
F_SEAL_WRITE cannot be added concurrently.

> diff --git a/mm/gup.c b/mm/gup.c
> index ace9e6832a397..6b920da7870f1 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -3598,6 +3598,24 @@ bool file_is_memfd_compatible(struct file *file)
>  }
>  EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
> =20
> +/*
> + * Applies the access and seal checks of a new shared writable mapping of
> + * @memfd. On success, i_mmap_writable is raised, so F_SEAL_WRITE cannot=
 be
> + * added until the caller lowers it with mapping_unmap_writable(). After=
 that,
> + * memfd_add_seals() fails with -EBUSY while the folios stay pinned.
> + */
> +static int memfd_pin_writable(struct file *memfd)
> +{
> +	int seals =3D memfd_get_seals(memfd);
> +
> +	if (!(memfd->f_mode & FMODE_READ) || !(memfd->f_mode & FMODE_WRITE) ||
> +	    IS_APPEND(file_inode(memfd)))
> +		return -EACCES;
> +	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
> +		return -EPERM;
> +	return mapping_map_writable(memfd->f_mapping);
> +}

[ ... ]

> @@ -3648,6 +3671,10 @@ long memfd_pin_folios(struct file *memfd, loff_t s=
tart, loff_t end,
>  	if (end >=3D i_size_read(file_inode(memfd)))
>  		return -EINVAL;
> =20
> +	ret =3D memfd_pin_writable(memfd);
> +	if (ret)
> +		return ret;

[Severity: High]
Does unconditionally requiring write access here regress read-only
IOMMU_IOAS_MAP_FILE mappings?

iommufd supports read-only file mappings (IOMMU_IOAS_MAP_READABLE without
IOMMU_IOAS_MAP_WRITEABLE) by clearing pages->writable in
iopt_map_file_pages() and rejecting writes, yet pin_memfd_pages() still
pins them through memfd_pin_folios().

As a result, read-only mappings of read-only, append-only, or write-sealed
files now fail with -EACCES or -EPERM (lazily on domain attach if the IOAS
has no domain yet).  This breaks QEMU guests using read-only shared
file-backed memory with iommufd and would regress stable kernels.

Passing a write-intent flag to memfd_pin_folios() would let udmabuf and
writable IOMMU_IOAS_MAP_FILE enforce write checks without breaking
read-only mappings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216181137.9736=
-1-dingf3ng@gmail.com?part=3D1

