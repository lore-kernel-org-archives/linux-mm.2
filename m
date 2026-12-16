Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33095606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 14:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jK2zoj7Z
Received: by kanga.kvack.org (Postfix)
	id 519F56B05B1; Wed, 16 Dec 2026 09:20:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CA3E6B05B4; Wed, 16 Dec 2026 09:20:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 407776B05B5; Wed, 16 Dec 2026 09:20:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C6FE66B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:20:39 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 562401C3D1B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:20:39 +0000 (UTC)
X-FDA: 85550056998.28.F3C6A35
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 9DEE11C0018
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:20:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jK2zoj7Z;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797430837;
	b=UiIDG/sNoncFcbanWgkQRZXFEer3U4tb4ykFh+l7b/qHFgcrL6MZ+lPa814ztoZ1nJYY8Y
	kw5UlPzihvEP3n81IvlWye6klnsAPERHWutE5qjMFpJSnApua3ZXl8+mt2F+vfsxmUdone
	TPJWjvy7Xm6IxwBWDz1gmJkQ218C95M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797430837;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fZw8Wy74YjK5rCcY9JBzP/F5Nb7Tg+bmRAII1WfDY04=;
	b=Cn3/fKkemS4pvSkdc+wPN46Ax68ZxBZvGCDYbXvkJ6MvTsFnmrfcicYehQeb7WiQjgishl
	juE7YYsbeZizjQ/oVKjV7wPJKCyb4fvccOD3JZI1SAZfjQbmfr10eHV8FegORZvK0T0Znl
	NV2qboFvAjVwSZpbAPMC3Y/2nRscXY4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jK2zoj7Z;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1013F627C4;
	Wed, 16 Dec 2026 14:20:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F521F00936;
	Wed, 16 Dec 2026 14:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430836;
	bh=fZw8Wy74YjK5rCcY9JBzP/F5Nb7Tg+bmRAII1WfDY04=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jK2zoj7ZDkHRUpL1j9MWk5kz9ff9YPeoOrcjnbMCyyCVUp9SqBVrs7iv19aHcSkEI
	 usDQTwGn3hEonT2d6NrJqlOF27CpiCZj0VA1JDtBJKlbi96qjkez/T9zpVc23kWKU/
	 kF2VLNrlqddn1PHXfQ5V26nOlrMH+4i1g1OwsDdoVWF53BRB4SVGfVH1gEaceQqp3W
	 LtZJNXrdFcbnSWvy+8ruqXok1c1AglUn/NuXR9OttRWHyIeQ5FInBQmS8tzOU8+2UZ
	 ZlyRF8shxaz8rWyARhicLpFEl2XFSaOy2dVIEERmsCp/Cqa5w0Xkh3q1xyMRLYysxU
	 PmPH8HBNncd2Q==
Message-ID: <sashiko-outbox-273200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/gup: check write access in memfd_pin_folios()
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
In-Reply-To: <20261215142008.23424-1-dingf3ng@gmail.com>
References: <20261215142008.23424-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:20:34 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9DEE11C0018
X-Rspam-User:
X-Stat-Signature: k5jkqr576zhagkedohj5ogp8ac4q8qpy
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797430837-520664
X-HE-Meta: U2FsdGVkX18ByHCv8HkXKbuok80po33/aKGWnqgN1gIcJrm2dcQJefe4NvhrI0XPpkP9gaZ+0/EOQ1mY4wTu9yTOzUYUGaC50/sT7Zu4eLXH2K36mRN+o79SH42+Xa30AbIUWrufKwskw/4UqwZBKXdgf4jDU8o1Vy1UWEXnX9drnmGvTWskf0DNstZ3gyjYGfrvdDOLhg/bMFFHWsMBn2nZ88U61DRikPMBovZJB+6QvqR11PufRvGIUg+ekzY69QjkCdPkRa0x8MONDEVjACQvfuJquOnvQGUPXcPDgkmK3//PWKVnz1VTQqfMP/cCSOVVIrlfZYQS1Z2w4k+FvNjs0dW3JsTuCxH2G76Cmz0HDdNDuZbFHcB6775UuTHD2AnYMnw8yAceyfX+SpP0R4J6zlT0i3EIs5c2/r3hboJqHgDve32qIis9zslf2jYyoNSwSBcVVsO4AIpA4ZUvlMUwJCuV00HL1TOmFN/cKFuNyLwK5YvpPq1jrhyZgko7XF/Dj9jFaA/J7XBUaDcZ1Wjec8u5A+CNbAmhn6DOYZLXIj6WjJv3cbpMJrwIKD/twu9c/cOhXkY11U1EqdNLS6AKNHqb94ntzH51w0CFhRjKSBdo5yhXW8fr2BhzOrxcA4otcTg5AdgoxD5XIY89qZAc50WJwqQrCkeDRVU0mcVL10ce86d+5e5XoojUyOw9GkJZDA7xUDQumXleT0LQRz1BrxKvTbotvXVPoY9mXfYikGMFwvuu4RHXjnOGzDu61/xzTvhc/LS4m1/vFFIbyOKpKxM6GMT52Ork1XGKabmQEERjTn0uwOAppimFdoMaqzIFkvgaxRz7uY2shZFw5ouLPgaPHuBqb70nKPuo0b61HHZrTMK/M/NqVItN63tokbLNddxSNOO/W9BUG+gXsDmF/THvGtLU9QDB04yjHxYRw5v/1jWq3l8S5GF3FZaRjU80Do5JLQsGeG52w1/
 zZI814VO
 9QxiF5gMkLZDtmt3YLs+OyrAlCcwHZo68gEVHmIqUKz1IET/PVG/Y/8nnUN486/Cvu/Ox6B4IqGWj/lJH3b+zXjmB1O0ZRHDwP2OLKIQ9X4gRac9ZmhVxkDZx6P6jX1xWkXzMGS9kiAAmTC+9qrOR7WtC4HhO6i5EjgtuEBEd7FmNDK62dubmFwK1wEg456cDNfN5q/PoPLntSgNWyr80g1REvicjo1XeGzX5dTLS8Vf198+7FVKjJe/n5ZK4ozTmMUpi5jw438HbqDqwOWu+mpPCxNO2ICCtyPZfamT3rwdhVH/BvpBVY7aOz9B2UFeM4LCk8YOwZhNiEqdSsAr4pY7M3jPEKfw//A7Y5YiHxZbUpDdpWKkNEKisVrb8vXEhXAZ6/kMy5AyZRp58yLyX4t5h6OiCwWn7r6zcwvPcprw7KoPZ0s59QRD0u+B78nLa8rkbrw8PuGT12lT8ETnHJIN1GNqK7iI8H1tjutitXH2x44VF9ZA4nGi9XlDqDQQXzrkeapaTKJXgyhDd2UVb9Uftobjgt14DwL0DB2JfOObH+z7WNDRFOhg2X9Dq0SSMBmLuQ8CQJl6J60K58MBThVOOPyi4LnKtDL7w3PSOZKxcK+vYXenNjfBT3uMlVwGeXYz35gnW9bd6AwRwBDkByUTcCV+WypoLbkK7somXD+M9/CED65nflblzwXsQoefhTo6U6Y936J5kjfbpVWUhlwjfBOXp8Fs8KSU0YnRv7Ti+QHINCVwZQ4fyMMXPPrP9DINv1i9rmjYI/C2TZCtLXnIgYt2El8yYqQF5m+x48MP2l2clVoNijBQz2uGFFNgUbc7N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/gup: memfd_pin_writable() omits IS_APPEND() check for
  append-only files
- [Medium] mm: memfd_pin_folios() calls memfd_pin_writable() before
  argument validation
--

commit 75b8a01c72990a8952a3481baa28b1dcf5f31d18
Author: Ding Feng <dingf3ng@gmail.com>

mm/gup: check write access in memfd_pin_folios()

This commit adds a MEMFD_PIN_WRITE flag to memfd_pin_folios() to enforce
write permission and write seal checks before pinning folios, and updates
udmabuf and iommufd to pass it when write access is needed.

> diff --git a/mm/gup.c b/mm/gup.c
> index ace9e6832a397..1b98aa939d409 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c

[ ... ]

> @@ -3753,6 +3727,72 @@ long memfd_pin_folios(struct file *memfd, loff_t s=
tart, loff_t end,
> =20
>  	return ret;
>  }
> +
> +/*
> + * Checks what a new shared writable mapping of @memfd would check. On s=
uccess,
> + * i_mmap_writable is raised, so F_SEAL_WRITE cannot be added until the =
caller
> + * lowers it with mapping_unmap_writable(). Once the folios are pinned,
> + * memfd_add_seals() waits for the pins instead.
> + */
> +static int memfd_pin_writable(struct file *memfd)
> +{
> +	int seals =3D memfd_get_seals(memfd);
> +
> +	if (!(memfd->f_mode & FMODE_WRITE))
> +		return -EACCES;
> +	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
> +		return -EPERM;
> +	return mapping_map_writable(memfd->f_mapping);
> +}

[Severity: Medium]
Should memfd_pin_writable() also check IS_APPEND(file_inode(memfd))?

shmem_fileattr_set() allows setting S_APPEND on tmpfs files and memfds,
and may_open() permits opening them with O_RDWR | O_APPEND (setting
FMODE_WRITE).  A caller can then pass that fd to IOMMU_IOAS_MAP_FILE and
overwrite existing data, bypassing the -EACCES check in do_mmap().

[ ... ]

> +long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
> +		      struct folio **folios, unsigned int max_folios,
> +		      pgoff_t *offset, memfd_pin_flags_t flags)
> +{
> +	long ret;
> +
> +	if (!(flags & MEMFD_PIN_WRITE))
> +		return __memfd_pin_folios(memfd, start, end, folios, max_folios,
> +					  offset);
> +
> +	ret =3D memfd_pin_writable(memfd);
> +	if (ret)
> +		return ret;
> +	ret =3D __memfd_pin_folios(memfd, start, end, folios, max_folios, offse=
t);
> +	mapping_unmap_writable(memfd->f_mapping);
> +	return ret;
> +}

[Severity: Medium]
Does calling memfd_pin_writable() before __memfd_pin_folios() bypass the
input validation?

memfd_pin_writable() dereferences memfd before __memfd_pin_folios()
checks !memfd, causing a NULL pointer dereference if a caller passes a
NULL memfd with MEMFD_PIN_WRITE.

For invalid ranges such as a zero-sized UDMABUF_CREATE_LIST entry, it
also changes -EINVAL to -EACCES/-EPERM and transiently raises
i_mmap_writable, which can fail a concurrent F_SEAL_WRITE with -EBUSY.
Moving the parameter checks before memfd_pin_writable() avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215142008.2342=
4-1-dingf3ng@gmail.com?part=3D1

