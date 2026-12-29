Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2985606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 15:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atGJS824
Received: by kanga.kvack.org (Postfix)
	id AB8636B05B4; Tue, 29 Dec 2026 10:57:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A41C66B05B5; Tue, 29 Dec 2026 10:57:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 958276B05B6; Tue, 29 Dec 2026 10:57:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0D4756B05B4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:57:23 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 763DE140986
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:57:22 +0000 (UTC)
X-FDA: 85597475124.07.4125202
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id BE4B080008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:57:20 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=atGJS824;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798559840;
	b=pNJys3FDIynbEiDzQyFQiKq+29zlToZSI53Z+Bwe3vEJSka8y4hdQqN8aRSdY/dzEjKl9o
	25zcbJsH1X+3iMI037orYR5EbEPiRpbOHLSVmzX0+loDm9LoBGShhDGnyJ8hXRApfq1S3t
	smWeLcLNFH3Gb6T4RYVpTlv0ATIFU2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798559840;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kyl27FkzwAv7FCW6bc/827soz1k+oywuV9RtE7KSWoY=;
	b=o3HMpFlV8mEVjtysS6B/Oqev6bVY7lQRhorLTVlwzOpzhFWQi7kTRPaYQOy0EptG+DEBXF
	UHmbUQM9wCA9+P3TNxCZUfGfAoYG3AuOOu9eqMFr/Ysuw9uRICR/+z3EoDIpVwdkAllthq
	dyr99339AXjA784UamhZPwn0IYUzOM4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=atGJS824;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D22AA6053E;
	Tue, 29 Dec 2026 15:57:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AAF71F000D9;
	Tue, 29 Dec 2026 15:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798559839;
	bh=kyl27FkzwAv7FCW6bc/827soz1k+oywuV9RtE7KSWoY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=atGJS8248hVnMHLQ2QAXrfya6e/p+j3TcBeaJfU+iCGAka2qFwAiGmBS2xSer4+Nu
	 P8zSRwSUU86V0T4oGPOttlQ0AEXtMxYFgRYp6KnuhrJzxKDYP0FvzBSqa7Vhp0v5z+
	 CIe7yY0nn648eL9x1nVAYEkCvViwsiR2Je6yFKAsD3ae9N0vBrw7B4b6ZowBpfn0rb
	 AGuc0UK6DUxqFwccwmCPCffPTs8gOXpG//pqjVD5Upj0FjAYWvTRgRCAhqM7jk19N1
	 L1Jrfkmc8bghHGisVToo7JcfvgeAvGG7hhKKl1LEUoVQfNrQYoHAY/LvSzpFBFgTRa
	 t+hb0ZAWkfB2A==
Message-ID: <sashiko-outbox-291749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/filemap: skip already mapped pages during
 fault-around
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bunyod Suvonov" <b.suvonov2022@gmail.com>, willy@infradead.org, jack@suse.cz, akpm@linux-foundation.org
Cc: linux-mm@kvack.org
In-Reply-To: <20261228155513.2711622-1-b.suvonov2022@gmail.com>
References: <20261228155513.2711622-1-b.suvonov2022@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:57:18 +0000
X-Stat-Signature: 7xgmnyifjx9a56myf5p55mrrtsdy7j4r
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BE4B080008
X-HE-Tag: 1798559840-792374
X-HE-Meta: U2FsdGVkX199BvzdkKnRzKqFQxl50fKgNMpm8TmL8z9TqdnaKY8LotUVWJDnYIG0ZQPcwuRedMgBiTNJbmKfZU6xLUVtXZeY+v9YXazB8EUwAKqT16tit28TLnS3Fiaa5cKsFeJsazEgzL0LZwMCvqOPLIDuNkP6XAelv0ctlw0sy2pHjeBGdbplNgoxHkPmS/0KlM5vJ6fdWpOARlndkU36f8hAXS9tdZ86aRHX784SeSDIzmGIn4OuDrGey6h/L7zXwnBvSOQQzeuUVawfGkrvgTrCKeW0IzXtZUL1Hfjs3F6WNWQWlipeR782cXjT8Gt4wxFrlHOysNoA0EOfxSXup/KfWtNujqzJo32YiAR1Yk3MS/to4c1M2b5X7s9IQSGrFu0gLRnUnm00zabe9EmBq9w3Wwohk11XUtG7/9pzGWqdB/kv2NrU4bSgLFY/WOb4dFcZTtIiRhM1avdlut8WeJp+2yyFQqv/JWK6hUxzk5o/9ZgTIcgw0rIpyOPy/55nwUP3kMUAuNUg8Tfxiy0zjNCO3x3PpgUgJf5qBzbTGegmxq49yTZRrOgD4yCGHppBwAJLQEJRqNyfGLfePubu3IZb5/OPBlRjgllaWfo/DgHFaZje2ikCzLJSpmyeAlnwJHUqin8fvQaA1nTgy88Ma/PMWUyUvMA9aQm6/VteuaXOGNTCjAtYiC0xE/wMTUi32bz9iLcUuYzOXKqHuZPXBmnHjReMJNCGcTO5oymbg0bNsIT0skPvw11n/aWnnnMxv7C6ogFbK30iW7zhUX26o3NTE/s6Ug/SJDVPGcqFEcArSULlSCMkPuBJRijmynrGLbzwJPKQZt0akbaV74nGOmnt3Oc6/v982a6UXXVpFCoGoiUzL1YP5TBh0fafBxtU6f9tiFCdzM3uEgqrhmWrZy3rFJ0ahvR56Ck+3ftgr+UXOCOi+qwjRnv8LR0/igwpYqcyIFoAzoVd44G
 aj8YqmQf
 LkJ9myCXYM2gyGI+NxS8xzDxIZtC/LXjhvJSxbGsy2ered59CMLzEnyfQpcElF4qWVXDXuLIykRwupFEsdasZoY61m7rqS24fehHw6kM11MtHpNhGpQNoXeRnBavfHkE0t7xnCQIX85MnxsHakCKbzXaL6vGEJ3UkvSyQmzO8CJ+IFp3keljX5hJbUB6OCYywLl4mJXN81XlqsuizhQxID1TspRZdtLFo2C0er4kECu0yl3vS6Y+M+Xbas74a+quGNvLj/AzpjD4VNlsWA1G8XhBKXm+u6jwIDXy+uWI00/iBUHX8MkAwBselWxzZJYhyQMrd5m+TXr9NLilaC4IBatZmVpYpYUEfxtK0QBddIWtR/PuI90in9PAGZAYE09Dv2Jn+Y4qpYcW9/0y2sa/qT9bBQcel9i9XDgFhXi9BBaQMr2R6DNtzi1/baq/i8qPwo6XJLupqBFAcaf+BHDROqsTNVIxP6yDTFfakzJwTPP8GyFaOTvZMTzrG26e4wsoiCdQZvHYleGDPqSwmqNx6uXAqYDZgSQQAoJ/V7vsSedLAUnvWqruSN/ZxuqOAZm2wcCOlhbKu1DGtUX2IkKibBhAH41uAzS3kAuebKbSJ5jdZYWX8Iw219+TWEk2ii14hU1djMLYuQMXwpR9WUcl2vHpkqYPahFMgi3WOU9VzoPpIFOTUqL5IUtFhBV75UNsWYcqr4hxGhkWxz+KqFcWr5p6crk8et5erQ3f4IDhPIm4N/wZIWNTHGGx2digtRhBI31kPysCYU6Yf1RD2PkQB7+XUbyaUqdFfqv1x0913jAZ/Y3zUG6ZTZWxT2M/PP6IfDDCSUQARU5ZblUyhwua45dLLJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: filemap_skip_mapped() discards cached leaf xa_node via
  xas_set()
--

commit 7e99efd325522dafae946d59ae818e62c9ea597e
Author: Bunyod Suvonov <b.suvonov@sjtu.edu.cn>

mm/filemap: skip already mapped pages during fault-around

This commit moves order-0 folio mapping into filemap_map_pages() and
adds filemap_skip_mapped() to advance the XArray cursor past runs of
already-present PTEs when a folio installs no mappings during
fault-around.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 5895c9a7bd4ca..6b854639a6239 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -3891,35 +3891,26 @@ static vm_fault_t filemap_map_folio_range(struct =
vm_fault *vmf,
[ ... ]
> +static noinline void filemap_skip_mapped(struct vm_fault *vmf,
> +					 struct xa_state *xas, pgoff_t last, pgoff_t limit)
>  {
[ ... ]
> +	pos =3D last + 1;
> +	while (pos < limit && pte_present(ptep_get(vmf->pte + (pos - index))))
> +		pos++;
> +	if (pos !=3D last + 1)
> +		xas_set(xas, pos);
>  }

[Severity: Medium]
Does calling xas_set() here discard the cached leaf xa_node and force a
root-to-leaf XArray walk under vmf->ptl?

xas_set() sets xas->xa_node to XAS_RESTART, so the next xas_next_entry()
call leaves its inline fast path and descends from the XArray root via
xas_find() -> xas_load().  With 64 entries per leaf node and a 16-page
fault-around window, pos usually stays in the same leaf xa_node.

On MAP_PRIVATE mappings with present anonymous COW PTEs over empty
page-cache slots, baseline xas_next_entry() skips those slots inline
with no tree walks, whereas this triggers root-to-leaf walks under
vmf->ptl while saving no folio acquisitions.

The same restart cost offsets short skips in larger files, as seen in
the 16 MiB order-2 benchmark where CPU time regressed by 0.61% despite
25% fewer folio acquisitions.

An XArray helper that advances xas in-place when pos stays in the same
shift-0 leaf xa_node and is not a sibling entry (falling back to
xas_set() otherwise) would avoid restarting from the root.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228155513.2711=
622-1-b.suvonov2022@gmail.com?part=3D1

