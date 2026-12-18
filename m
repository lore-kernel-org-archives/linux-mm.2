Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD57C606A334
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBEPEJaz
Received: by kanga.kvack.org (Postfix)
	id 47D4B6B060C; Fri, 18 Dec 2026 14:35:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42DEC6B060E; Fri, 18 Dec 2026 14:35:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31C9A6B0611; Fri, 18 Dec 2026 14:35:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 137476B060C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:35:14 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3155E4015B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:35:13 +0000 (UTC)
X-FDA: 85558107306.08.058347A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 82D964000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:35:11 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RBEPEJaz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622511;
	b=KkhwxF8EJ24kVxLeBTLjvJP9Hs/d+N9YE8awVB+bV6/TjE9qrtLuItKSiTAGH5vKbd3GZf
	u27HztW9oOOUY6blDzgTAVbVoSQsOs77JQ+MAScxN/BnQ8ZUaWB+IRLkLxxLX8hPVHgbQv
	5htYwUzuzL4ROjIi41bCuGLJw5324Es=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622511;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HjrNao48yuUUG+DKR2wqfYpHZALJMaZR9ezw5qoVcN0=;
	b=CYEkab//E46CW8/D1NiYAWTPyVRU2ceKd/uA4Ml3HnZNwZ3I2un+50iZBHug4oYmr/DA/0
	cdoKXGiHHSDUlmngUI4pUZRVQbtrGdIQxmv/vAMHVELxXbzihuTd9SCo1hpCASrmkjutjF
	saP/XfpPLjLHgt5YQdREERsecfZqfl0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RBEPEJaz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1AC8625C8;
	Fri, 18 Dec 2026 19:35:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6FDC1F000D9;
	Fri, 18 Dec 2026 19:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622510;
	bh=HjrNao48yuUUG+DKR2wqfYpHZALJMaZR9ezw5qoVcN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RBEPEJaz5TF7+hpx3U+HR5ppXlqZXJuv2QPPSoaBhKNlgN7HaQ8qzRfuqeVjNgbml
	 RUA1c5wwOmmnpSG965qfftr0upHCFS/BPYcF++i9zTuZRNJoPYbstfigVstTjMqFeH
	 9Ux/6uxBpcaWn0uplTDlyy3bLkbxZxdNrSmcar6rB2Kkjv75ufLGbxOC+9t0VGBp6D
	 DVC7V2McagD0GkA/Wdg8zszvzS1umkSohAKx+gM9PVre41CFNIPPeryAoLTMTMHkRd
	 IEJGDGx+Tbbsrvdc+53ahQ7Z6hMRnIwcRsKkEuz8zuJYBx6fjEROYIoaPBnz19uiQi
	 XdZVoez4zvSAQ==
Message-ID: <sashiko-outbox-278531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 13/83] pipe: don't request a full page when less is
 left to copy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-13-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-13-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:35:09 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: q6jsp96578ym9stir5r6edq3iz3g43u8
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 82D964000A
X-HE-Tag: 1797622511-828138
X-HE-Meta: U2FsdGVkX19XxzGDrhPkV7GKgDtpm/T95+F2BHp7OnvwWEmYliRQqzhGfX1X7B4mqQzZ2zIx2byoSf0KTsd4nhCvmGr3YxyiuFNfD7Ah9hMvxk0EoUeFEe2/LfzCloLq7RTaRijUwrYCaKGbRzI6XnBXw3GowdDHpKcAo3aGMB4oEpeLUkfg2+t3NTqrz85dX3OcUu+FbM3/bM57gMyWI2T2P0PB7ERh6TUf1j8ayotBiOH32aBHp+HbB33z/YPxhVT5moVOao+qauYRZG16GWD2z376hEbovyQ89EYPPPxOX4ftqCi1PtE8div6Qbvj4C77wr5R0rjwdzLSJJU54sJSpuTyT8jhuwq+s+krGCtk8MnFX3CotKUvJTUKSisvEsuB1cZGLf0vwUEs7Z0yrPnbI+jNv7dMG3lozckzMfKYgvnUD3sLDB5AOBz+Pi33d7xHVZDFOkIVNSRCQBjq6HHVWFTX6g9hP5EYfsRuhQFBGEYnXGz88UjQCAlLDOOy0ADzqMxjoIq+rD6dspWpsRCwhlyUUCxIMF1TQGR9eK8l3IM4U6TqlPYW3agWacZogUt4o9EzaBw4amUZa84gb+FNYkMoKJsMCq79p31THsaB9nsDVFW5HzvjNWo7tCCcMAc62HS5nfdi8ds5OEyHGTp1D5JnE51pzTmLQKEJvEKbVmwSNYvNGWSjpTvOzRB8hBSmfKf0vtPqXAqndJoz6ln40UZIjeUeufL36IPmo8za9avAgJvStJHeeHx5wVPVTj3gmexgU9ID8DXEFGanl/6Rdjb+ztLaXTikEi20ljcHWnCoczYSSMtimBN/t2vfPoT3sRlthKx2fLUHMuhfWWgTTyyP+kIjsXIzfe6w+6ZdAXXcD7BBxXwn+1dhMSaFoBMB4Spmtgl+E/ZWYfE06oiaLWCw3waPIdYYZ8y0x5DwnFhF2UwiNfXHqgB24dBf9oV66k8lM9l3Oq2qcZf
 wg9f7zua
 y1wecXVpQf6WEOw9pRSP59EPvsZStaBq9+d4Zs4VKJ5CDlDnLpuP53jemhgxcVc/glcCYu0WDIr1GBybcVLyrvLn2sS2wjACmyo6wUlxWvdTjJQOXTaVKemYwYeigqRyE8g56GZWOiKd2ocDvHyOVr26utjOAunCkoCtItwvqYudqn6Zdkelrq9iUatHQbgQu8u7EPKnKx6DVUmlwmScDIqVnarqJFLRP9dhJ374m8RGwVe7pVoF15lCjkUUuOqkYvGlW7aUi29qrGoHSmK+Ehsl3ELnDybVGLJroccqeoiEv/dOlNxotXB79KwaLN0GBR9VS/J5xCJqS0WPnjwgdgtWfgeOvrM8W9ssIcrJ2MV+5vuFKf9TwF1x3cQf1cp8usc3tadhK4oB4JIQ43++RHnpxXd9L+reUxGyWqdJQuDN6uW6p/DtrBVZvKhYsLhz8xWSFijjPHY1H9B2RAHScfSgUhO3YONOCiJ/FuMIx3rPzo2zk/bFR2SEYq281RkFyxwCspFI4t8gsTuVqo+aKY5xff3NqTQRLjZFbg3m0BRB3Hd6gALLR67/rFUIGPu+MHxk9EsxsKN9LGApQwYOcUP5jcQIDQMArdAY04GMnbcX5w5RQL3Cd0CY3cnB2zITMyLjFDTg5RYbyCMSpsGmvdD2pIAyQ/Ld/+LBvzD7frO23OMfcJ5NWWV2XRbxG9EpkuPyR7Me8wPmUaLRWL5GtvrRDo+etuNIf74m3cA2MLurSxtImBPugk4+CKOVt7P6/mNX7omPTzks4xGduccp+m8tQ9UMltaYblgAoZitnIsTnIRo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pipe: anon_pipe_write() works around copy_page_from_iter() loop
  exit
--

commit 6f4818fd96cd44e6ad2df6ce63f7afee33a81129
Author: Christian Brauner <brauner@kernel.org>

pipe: don't request a full page when less is left to copy

This commit clamps the byte count passed to copy_page_from_iter() in
anon_pipe_write() to min_t(size_t, PAGE_SIZE, iov_iter_count(from)) so it
does not trigger a redundant second loop iteration when fewer than
PAGE_SIZE bytes remain.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index d0903aa16a840..1517cc492381c 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -543,6 +543,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *=
from)
>  		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
>  			struct pipe_buffer *buf;
>  			struct page *page;
> +			size_t len;
>  			int copied;
> =20
>  			page =3D anon_pipe_get_page(pipe);
> @@ -552,7 +553,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *=
from)
>  				break;
>  			}
> =20
> -			copied =3D copy_page_from_iter(page, 0, PAGE_SIZE, from);
> +			len =3D min_t(size_t, PAGE_SIZE, iov_iter_count(from));
> +			copied =3D copy_page_from_iter(page, 0, len, from);

[Severity: Low]
Should this redundant loop iteration be fixed in copy_page_from_iter()
instead of working around it in anon_pipe_write()?

copy_page_from_iter() overwrites the requested chunk size with the return
value of _copy_from_iter() and only breaks on !bytes || !n:

lib/iov_iter.c:copy_page_from_iter() {
	...
		size_t n =3D min(bytes, (size_t)PAGE_SIZE - offset);
		n =3D _copy_from_iter(kaddr + offset, n, i);
		kunmap_local(kaddr);
		res +=3D n;
		bytes -=3D n;
		if (!bytes || !n)
			break;
	...
}

Whenever _copy_from_iter() returns fewer bytes than requested, whether
because the iterator is exhausted or because of a partial fault, both
bytes and n remain non-zero and force a second kmap_local_page() and
_copy_from_iter() call.

Preserving the requested chunk size and breaking on !bytes || n !=3D wanted
avoids adding min_t() overhead to every full page in anon_pipe_write(),
drops the extra iteration on partial faults, and also fixes other callers
passing PAGE_SIZE directly such as fuse_do_ioctl().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D13

