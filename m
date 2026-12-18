Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B52C606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM6AMQJ6
Received: by kanga.kvack.org (Postfix)
	id 641296B05DF; Fri, 18 Dec 2026 15:02:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 619176B05E5; Fri, 18 Dec 2026 15:02:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 556E36B0608; Fri, 18 Dec 2026 15:02:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2DA8E6B05DF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:02:10 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 907BF1A09B3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:02:09 +0000 (UTC)
X-FDA: 85558175178.19.37FEFC1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 745BD20017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:02:07 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fM6AMQJ6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624127;
	b=310EjOBREoLMZhzLvlUb/q4uc/ydqpgWJqyUxEpTpKVSMV2IWu2sYwnimpPs4Ef3kDcsTr
	UcU+Q0rty6GfKB5Tw3zvA2aGN4VPxTFnwGozhiqn8sUwEGgUj7LFXRx9MfiS6mFp9vA46C
	qn+EFXjxK/+Tem6sqKHDKrSJFz7Yb8o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624127;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lMjrNfmOMgIJBrXRGPVanFtm6py+X/T5EhC4Rstuk0Y=;
	b=LRTutGgSB9uaL5qRVGk5cHCBpblYyonrFplWxZH5kIgG7xq5GXsdPAaD9oPrdjUdgkXo7e
	eb1ZuWU/RTiNeJHcI1Mk7MgxgQE7Ro7h4r+McxL75z+m7hMb2pjJtngLHo3qiTWaoyY+ej
	58WlzB6/RewrvADYpxWiowmqfTgWxbk=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fM6AMQJ6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9AFA41E89;
	Fri, 18 Dec 2026 20:02:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7C5A1F000D9;
	Fri, 18 Dec 2026 20:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624126;
	bh=lMjrNfmOMgIJBrXRGPVanFtm6py+X/T5EhC4Rstuk0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fM6AMQJ6lBfV55aBDoSfhQYsVoIDXne3yGKGOHyRvryRS8NONK1kF3Bf7PYTLF68g
	 rfQT9Rc1gG5Yhc9/UTT8dwtcWfM7UEZVsbyRZmmsBHWyfWpuaj9uVy4CEi/3ZcIvRQ
	 fEIKEGwbvRQl/EE8B0sMmBGEfpSNQtMT0KryxNa99wMtck1BtDqBVJQWheuCOcx7eL
	 KQ7LmRBnFjj5BUzJcbyPz3qqq0T+LObShFBKLSeqThqZJ0sRWYvKPbDvIZIkEr4aDB
	 a6PrQVqfICjoAe6uRRLp2fYr1DQtsgkNdr0jiS9VNTi5aD+5z7Bpqkq3VJexxx8+CS
	 YpQhkcSQekNAg==
Message-ID: <sashiko-outbox-278605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 64/83] pipe: bound what is copied under one lock
 hold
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-64-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-64-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:02:05 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: zgn1uy5x38e46s5tt199tq54jbiiukyp
X-Rspamd-Queue-Id: 745BD20017
X-HE-Tag: 1797624127-521058
X-HE-Meta: U2FsdGVkX197QO3ebNcrLJewjTOS421K/Q8Wlm9KCOYO1bgotcQFTBgOz2ieUCLrr4jSSTZXG8gewQksH0epdV3zZn0S30RVOpD2QEUdYNMovfwn7lKaLkpwRH39h5ejycvSX9FSyQ6aqplP1SXUBOur+MlfTjjITqc+6H3SzbSdGdft0kmEs8feLTmi8beVAfXNe72wxfnX4+Mjp3X57TI/g0UQprU/tzZJpe+pdijGh5zlQvGnSwzeFH+5WIVz+zSHQtvZ9hM6t/e93ucLYrrrnHCR4r8ag6xEqItDw3Uwhfk2H9Sf6PFsoUi66gfyJH7pe6CJU+7ilQcHnf6DzqUyc0WokLvtUAKEiSNfmLlfuF6Rynk4r2Cc3ggDHfsFWjykZkR2BVuTYBme4wPAoGyaW9iL5VNBAxMThiPErUcIjBf/RCVAad7FB5LTXarH+Rp6fTO7kLiLoUV3OXiyzOUXN0o3rElfuVVgfrSswYr1XZthVhVaAAvf0U/ZqW/C4/3ZiLdEE+Yc4CSWgB7Yz7yRMiFqsPd4//WKW/cvq/trhATgmtF/a03BNvhN9tpRBoiYkE+GddoCCBkuKtjAvoEOIOPMgEgkxB56OsCFkCu1OLNeVKWxWALkf1W8aOee3yv3j/QuhWLEDpKlXEW/tPf7YXzNyU5+NPJMcCu3Yx+cGmZi+3FazjSlVSrpAeLf1l54PHhhAjoCuEBwXPFSOsV7dQ6drycWQROga0klsyk/T5zdwOsevSVkZhO+lpsG0ppVRQkII3L3N5Z4AZFh9qtd29bryJUjgdMdLu24VwYCKTOHgNv0LiC2X6kaeFbPNuj1fGSDbPpfOdUsr51HfZ3RcmOpPWGo5W47gt/Ayhxd7s0Z2JW3kZXSnWkxIfOtagz9Uzodg6jrqsa1eV7CHk+iYA0Cz4bN6RjizkBmBBCt9aaSy0SOugVF4jZcMxs711RzYhoOTGJrXGJCCMJ
 3HrN9Dch
 KnyO/ovvzs6wdfGKMiXeELWMvhiUfl7JDThbmHLSsTQb/UQ0IW07ajux/bOsLxH32k3lW4ixewf4GWKnKQzyCqHwCvknvCoI1PvNg9hNp6+Ei1IVcosNacHZOj5eUTpwLSnPsljOfaYAxdct/p1ulXvUCjXPqw4+8HLJZ7iXaL7gPL7vd6wK8nVfHXvjKidkcwr/Z/DIwiKuAWqiMG4DkXiQVXjhTdn2YZ8nz0+BZGSzJPJ7LzF99Iakk4GYH/kvStcZyWm0gOhuSaAXRCB5Bl3gOIuIDxeRpSNzhOjHzqKWNUqjYVpLlYrKjVhTmx/UTY5JUXooH+mYL4ls5ET1AO6weOF7hG25H04rIxr6ZV5y1wvPN00Yo8fnIOEPDOuprm5udWA0ci5h6rCeeczbpsCdnm5c6dxbrI+6sqgKy11pDtzb35I5RCpDGFqqoslQs+CJjnwq1TVKtcXnAYejaTF8Qg17f4v50lEoMD2kNhtWUPwBLd1Q6QlHpxdNVHYx77CRzbaKdTUdU9OM0Gzea2SCBMrArE7vSJOeVdktiAYFCoBQygoCda/fXUdK105O9Hm00fneREC0DK5Dr0Fy0sUDnclIBSPzY6ifJ0W8Wa8E/LpW7TxnTyOYJVkngZ7V7e1UetweI3nm5n75FTrhGNq6RUWqNdfYfpmffFElJnHJjzsC5DGwQprBJyj9gnvHG2VMbHdt3eKZgFEa0JNStkDIJT3k2mOUYo4A5Z6OKMKRh2o0Fr6mnZxcFTTnpFE2PZHmSDcbKOnEYDvpxClCxenHZdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pipe: anon_pipe_read() and vmsplice_feed_user() overshoot
  PIPE_HOLD_BYTES
- [Medium] pipe: anon_pipe_write_unlocked() does kmalloc/locked kfree on
  >64K writes
--

commit 2978bf1b6fe0a01d4d4df5d2588c5a196309bb03
Author: Christian Brauner <brauner@kernel.org>

pipe: bound what is copied under one lock hold

This commit introduces PIPE_HOLD_BYTES (64 KiB) to cap how much data
anon_pipe_read(), vmsplice_feed_user(), and anon_pipe_write_locked() copy
while holding the pipe lock, falling back to the unlocked claim and
reserve paths beyond that limit.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index e5758b750c61b..8b12f7cf84895 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -1037,11 +1037,12 @@ anon_pipe_read(struct kiocb *iocb, struct iov_ite=
r *to)
> =20
>  			/*
>  			 * We don't take page faults and don't wait for the
> -			 * buffer to be confirmed with the pipe locked. Memory
> -			 * that needed a page fault once likely needs more so we
> -			 * don't even try then.
> +			 * buffer to be confirmed with the pipe locked, and we
> +			 * copy up to PIPE_HOLD_BYTES. Memory that needed a page
> +			 * fault once likely needs more so we don't even try
> +			 * then.
>  			 */
> -			if (likely(!rd.unlocked &&
> +			if (likely(!rd.unlocked && rd.ret < PIPE_HOLD_BYTES &&
>  				   !pipe_buf_try_confirm(pipe, buf)))
>  				written =3D pipe_buf_copy_nofault(buf, chars, to);
>  			if (unlikely(written < chars)) {

[Severity: Medium]
Can this overshoot PIPE_HOLD_BYTES by up to PAGE_SIZE - 1 (and similarly
in vmsplice_feed_user() with sd->num_spliced < PIPE_HOLD_BYTES)?

Because the check ignores chars, a 65535-byte partial buffer followed by
a full 64 KiB buffer on 64 KiB pages copies nearly 128 KiB under one lock
hold (and 256 KiB on 256 KiB pages even when rd.ret is 0).  Once the pipe
lock becomes a spinlock, that defeats the 64 KiB latency bound.

Checking chars <=3D PIPE_HOLD_BYTES - rd.ret (and len <=3D PIPE_HOLD_BYTES -
sd->num_spliced in vmsplice_feed_user()) would enforce the bound, as the
unlocked paths already handle entry with nothing copied yet.

[ ... ]

> @@ -1265,6 +1267,14 @@ static __always_inline bool anon_pipe_write_locked=
(struct pipe_write_state *wr,
>  	unsigned int head =3D pipe->head;
>  	size_t copied, len, bytes =3D 0;
> =20
> +	/*
> +	 * If more than PIPE_HOLD_BYTES of the write would fit don't copy it
> +	 * with the pipe locked. It goes by reservation.
> +	 */
> +	if (unlikely(iov_iter_count(from) > PIPE_HOLD_BYTES) &&
> +	    pipe_free_slots(pipe) > PIPE_HOLD_BYTES / PAGE_SIZE)
> +		return false;
> +
>  	if (mbuf) {
>  		bytes =3D copy_folio_from_iter_atomic(page_folio(mbuf->page),
>  						    mbuf->offset + mbuf->len,

[Severity: Medium]
Does sending every fault-free write above PIPE_HOLD_BYTES through
anon_pipe_write_unlocked() introduce hot-path slab allocation and
lock-hold overhead on resized pipes?

Because struct pipe_write_batch sizes stack[] to PIPE_DEF_BUFFERS (16),
every page-aligned write larger than 64 KiB on 4 KiB pages has b->nr >=3D
17 and allocates b->pages with kmalloc_objs(..., GFP_KERNEL_ACCOUNT) plus
memcpy() in anon_pipe_write_copy().

anon_pipe_write_unlocked() then calls kfree(b.pages) while still holding
the pipe lock, pulling slab free and memcg objcg uncharging into the
critical section alongside pipe_end_reserve()'s smp_mb().

For unaligned writes with merge !=3D 0, this path also allocates b->mpage
and double-copies via memcpy_page() under the lock, and if
anon_pipe_add_merge() fails on concurrent fill, anon_pipe_write_commit()
runs up to PIPE_HOLD_BUFS + 1 put_page() calls with the lock held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D64

