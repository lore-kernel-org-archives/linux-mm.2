Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77B49606A6BE
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M690FaBE
Received: by kanga.kvack.org (Postfix)
	id 888066B05B0; Wed,  9 Dec 2026 07:19:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 860416B05B5; Wed,  9 Dec 2026 07:19:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79C0B6B05B6; Wed,  9 Dec 2026 07:19:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 549F06B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:19:50 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 511D21C3860
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:19:49 +0000 (UTC)
X-FDA: 85524350898.26.88DD653
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7CC0A180015
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:19:47 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M690FaBE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796818787;
	b=j19r9lxXm6f5W33WhkYu5SNJZ4+KEPmQI3/zQSupDlKIhFaC3Pw1FcuvApFyqprBQhFjM3
	2EH2ADt8aHVics2WmTWrGkIUsloNh105pSPMrnWsBc7lv8pFGGZQl97sX8DmjZVxjbZHht
	xhXXAvn2nVVDye0FIwRv00YmTUYw2eQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796818787;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iBpNB+SlVHt7yIqIgrhF+4iKpwgkDVQLXZWPImuMPjA=;
	b=ujg0qXmlMJgvQWTy0hQDsZlUgo8iXJ6rE7xdSjhcjicyMNCe5lXv0FQq+G0lhfLeTbO+rI
	CJpidFxyyGHUADXcNw5aA51Fg0C5yBn48gZWf4gPAW52X2/cTBU+ei2RanKu8VR8udAQwT
	fblmgKDZnEHvYSGzYOfNYPApnspkYYw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M690FaBE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B751640DCB;
	Wed,  9 Dec 2026 12:19:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EE8F1F00936;
	Wed,  9 Dec 2026 12:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818786;
	bh=iBpNB+SlVHt7yIqIgrhF+4iKpwgkDVQLXZWPImuMPjA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M690FaBEq35c7EVnpbvBB96NG7m7/8P38GsXEwK+AuTbt5A1p4sjz+9SSsXfULJRJ
	 i6J3MQut8SC2f9xi/2m1evM0dQcsYLTOPn5GbSTg3gfCtZEZWbVxvAXntkXmokYzcP
	 fVyQSf1hhuCw0xQVL8cxJwPpvHrrFLUbbf4jG2+D+JcYksUlEKrcF/LzD1hptSWN4b
	 WB3Rdp5bUdtQuWU1S4BKYVYJW46bVX02zUU+kPoe4KboVLqN/Owr1SwDtMMxqc+rqH
	 5W3tUiwU+7c141IzGOMQOCW4TG7xUkEvcaE7mKK5UkJCP4lzu5s8kCXR/ALtW6Dyc5
	 89DO97yWVIYpA==
Message-ID: <sashiko-outbox-258726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ipc/shm, hugetlbfs: fix size overflow in newseg() and
 hugetlb_file_setup()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vernon Yang" <vernon2gm@gmail.com>, muchun.song@linux.dev, osalvador@suse.de, david@kernel.org, akpm@linux-foundation.org, manfred@colorfullife.com, dave@stgolabs.net, nao.horiguchi@gmail.com, hannes@cmpxchg.org
Cc: linux-mm@kvack.org, "Vernon Yang" <yanglincheng@kylinos.cn>
In-Reply-To: <20261208130536.291507-1-vernon2gm@gmail.com>
References: <20261208130536.291507-1-vernon2gm@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:19:45 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jfhami8zjkeyyxcnaehwycktsw74ma9k
X-Rspamd-Queue-Id: 7CC0A180015
X-HE-Tag: 1796818787-412437
X-HE-Meta: U2FsdGVkX1+PEqglDQjbfsw4Q+DX0YLCFJ/K0xzSnr8rOIpa1oCcVufUEuIQWEnxk2Z2jBJL0+QFYT3lLShHj9qK+7OWfCfxQRMmK7O5fYbNIW+CKeoyT21lIli+GdcQH29yAosMI2slrsx6+NmXSFXVhwEwIFRIo2F7gp+kshBqatYpsDBju81dD94wgIz6634CMBAkOTIzTY1NGKs99VgeXUN9DzYaO5jTzk0cZRgKFQtnijUwaSQroMSkFzvNUqB4hTGgtpJeRgOPikGsyseEL7eYOUIDQok+wHf2B+WvPmMiz3fjnnQmq42//oiVh13lSDpaGjcb8Poa+2d4GkFKM5B6vRYrB8s7QN5iUFPhCvnUhgC84MzRNCcI5Lpystm3Ccm9xMGUhYVe1CkpjzJzGEOuknOSPdbCMWYalgzeZtdcoo31ddxChpC15vRyRSDXaRu4ykLQ/3w0PHdP+9wIHeysUoXo1j1d1lVRIt+7vW6ITTqveiwsQp/YAbD8y63GLoh5ISpGVaAhRZn6Ng/nKelxjtCwAV1wDUIdq2nN3yNxX6Vh1Zi0DSVnlad0XwLhFhaKKxRfzCiZ8DBa/IGyS6KaiBK2+f7bx/zqTe4fa7tXcpaVkM4xA1bDYzzu+TWLW0364grtQan60bldPQ8W99qXOP0S77Uanh+clXvOjcoPfVFKN60Ie6eNKxphMRuFpkIdQFr6a9y85AuutlHBdqvrgAbAmFo+b9Uf5o3YWbiJ30zNtk6yzLj1QtVlPD7OkwjT5XUjYDMAqrIS4FB1jfe4dSLag4zJmnXIqzTttBjCDEyOxP5iRrOcIZxPGV2iPm/CR3SfMmhXlR6GILuZhSZx4DhvxDX0pJV4o2HdRO/uK7QUNSQFYy4nUPCnkIijZFLh40XGqTN2c5pbXeTRQnmgBREfuASDm6Bk2YWcoWieb5NMINI+P5Cv/nFOFlMypqgd0WOtpuvwsSs
 eodVjqhV
 akVz8Rnfw8rKb0YuJXy56AD/qgh5hXLaAO22IvnhfVw5061Rf8ihd926eH5zsvHRr4c5O0gEkgkPsSz+2K5Ju0H8mmafdUWmVpFGcP6D2eyrlJ45RTpNGf+iURGC0GGfuc9wdW3DqXmwFbjW4Hl0/ZOtXCsLLcj20ATxX+4jsrzIEapOY0yNoSCdjzg7hxeQhjFYuWUyXF3KKto0yAGcNWUg9NY+KFVKJyveepebKxyQH5JGz1QfxKEll868oawtJfngkooNQ02D8CWImLCAE/qPPcg9pXQwFRsr6KPdi4sfcv9jnBOLflUHLHrEg6S91TRpCP0WoF0igECfF7L6oEaK5dwdsVKOxMHMyaSdfHrBTdXK7PIdy5abqbejykZV3YA7pmBpMFeLibLLezv3vHycqEX3Na5nQpzfZBMzqCHJqAw0KOVJHQJ92AvOqH66v+2LlaVqM7sCmOA7Ia9NMw9XPquwrWw/474EGAdVrxi2Jp5PDpvv+RKaq1luSrxu5OYrnIUlYElUCrYCs87iI63Ux16STukF2p1ipSQkIGm1q7W/WtgIiq4mDWqVgXJELDO1xiPdoHJSOY9jTZnIUBubPscasql7+kzGRcGfjbi6RplVTNUL9+OfTzD6OZcTd5fFuFcgM8g2CFlaAmgWWqMj9X4icodhViGXmm/QyTP+E/TOi07vk7/dlv+9VRZuP7Mmap3YbBFyuNiQiBoNTxMufJMJWGg16tXIL1408304IQ/CYHRZqGo0basEnC7Z2FubddyIkKyBX0Nrvv8xph2LBjYPs/Qgm+7ErkrebWlkw0OwkYKMY/Tk09tqz49KDZ/DKGs2atWv1DY+Q3is6OFIHbFmKyFyIZNy/eWuMI+Ly9qsB/j56PHrN3tZ6h2lumEgoDg9bcFzuVK4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hugetlbfs: hugetlb_file_setup() size check alters mmap() errno
- [Low] hugetlbfs: tautological size_t compare on 32-bit in
  hugetlb_file_setup()
--

commit e18ae33240f1c992fa6af7c8dfdb7ec8403db6be
Author: Vernon Yang <yanglincheng@kylinos.cn>

ipc/shm, hugetlbfs: fix size overflow in newseg() and hugetlb_file_setup()

This commit adds an ALIGN() wraparound check in newseg() and a
MAX_LFS_FILESIZE check in hugetlb_file_setup() to prevent size overflows
on the SHM_HUGETLB path.

> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
> index 90e5c304e542b..d75457217f1c5 100644
> --- a/fs/hugetlbfs/inode.c
> +++ b/fs/hugetlbfs/inode.c
> @@ -1544,6 +1544,9 @@ struct file *hugetlb_file_setup(const char *name, s=
ize_t size,
>  	if (!mnt)
>  		return ERR_PTR(-ENOENT);
> =20
> +	if (size > MAX_LFS_FILESIZE)
> +		return ERR_PTR(-EINVAL);
> +

[Severity: Low]
Does this check unintentionally change the errno returned by mmap() for
oversized MAP_ANONYMOUS | MAP_HUGETLB mappings?

ksys_mmap_pgoff() calls hugetlb_file_setup() before vm_mmap_pgoff() ->
do_mmap() -> __get_unmapped_area() checks len > TASK_SIZE.  On 64-bit
kernels, an aligned length above LLONG_MAX (such as 1UL << 63) now returns
-EINVAL instead of -ENOMEM.

This is an undisclosed userspace-visible change in a stable-tagged patch,
and makes MAP_ANONYMOUS | MAP_HUGETLB inconsistent with non-hugetlb
MAP_ANONYMOUS and file-backed hugetlbfs mappings.

[Severity: Low]
Will comparing size_t against MAX_LFS_FILESIZE trigger a
-Wtautological-constant-out-of-range-compare warning on 32-bit Clang W=3D1
builds?

Unlike __shmem_file_setup(), hugetlb_file_setup() takes a size_t.  On
32-bit architectures, MAX_LFS_FILESIZE is ((loff_t)ULONG_MAX << PAGE_SHIFT),
which exceeds the range of size_t and breaks builds with CONFIG_WERROR=3Dy
or W=3D1e.

Casting size to u64 or loff_t before the comparison, or guarding the check
for 64-bit, would avoid the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208130536.2915=
07-1-vernon2gm@gmail.com?part=3D1

