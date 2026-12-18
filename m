Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87D34606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaiZVPuN
Received: by kanga.kvack.org (Postfix)
	id 083246B0697; Fri, 18 Dec 2026 14:51:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05A8E6B0698; Fri, 18 Dec 2026 14:51:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB3C06B0699; Fri, 18 Dec 2026 14:51:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C25116B0697
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:51:32 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 36805160912
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:51:32 +0000 (UTC)
X-FDA: 85558148424.04.10B2FA0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8CAF040003
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:51:30 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UaiZVPuN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623490;
	b=yJp1Gse46UUFzaMcDLRExOG/PWjK/WK5lLbNKZVhfNl73T6aml//QZo7c04JM6hz9jBNsD
	p8pG9o6MzJD3oX4WHDBqhb/OiSnpDzTtrVs9to9tIShWdmdbxmVcQE4/B1TovGovPIbPKR
	TjI4QCfJSj7tNdmYox3Uy6HLDejFcQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623490;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Krqxav7v30a83Ml772prMw7B1/R5J0zBT79n2Jw3IoM=;
	b=t/rrQ6fX9ex0NUo2jO7qPc1P5w6fIlDr2qJdQ0wvWMlF39xIVkUyHMa+oOXcA/OqjcxGJb
	IIylLm6I4KCFnfpqNnGsf9Ov36dCO8ia+N2nD28QRKIxIZbsLJipez2/JzZVceg5AYWgtv
	Mi+asCiWpF5NMV286xRDLxmRowhFF+E=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UaiZVPuN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C6A8600F9;
	Fri, 18 Dec 2026 19:51:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F022A1F000D9;
	Fri, 18 Dec 2026 19:51:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623489;
	bh=Krqxav7v30a83Ml772prMw7B1/R5J0zBT79n2Jw3IoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UaiZVPuNkagyYZoVsSVOwJWsKFXwrauGGtk1uawFNIit6cerYlOlj5nrFp/q3RqeM
	 LcGfm8iyFbs8Xr6IhsOxW3tM4UI9miHSQW7IdyfoJfPkNhTkDU13yVCBmYHg1G3Wnl
	 8GjtjoVVwNbFboHJITVpTkvNEG5s8DB2v2k3VbjS3OBB9blTnCSc+QjmiEuS3h3Gts
	 +F8zgg4bORTzwAndZVhy15P9eeFzI7axto+BYyb0qvazjp5gHCTTJbtAfgKv2luYz1
	 ifKsGdO3CgCZ4FEA4kxoLF+ZsC5bxaGVvZG11/n2RckJJPun82e3LBdMj74nlXollJ
	 99+ELuWCeTKmA==
Message-ID: <sashiko-outbox-278581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 46/83] splice: don't fault with the pipe locked in
 vmsplice_to_user()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-46-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-46-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:51:28 +0000
X-Stat-Signature: npjj93h19ffb9nj18iedx5hkfzg9w75g
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8CAF040003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797623490-549738
X-HE-Meta: U2FsdGVkX198pbhJSIfr/56+vOKmonVRBsFPHHNPOE3/8vCZKTeZoVgMitGN0OKyHAfs4HbWGzI2nHe8ifrEefoqcUEepiOQHi6Ezodl64fKvoVZgY0gZ4x3ZcZsP80tkZTJ6xy77YXpqoWXZVHF0uE4+I0uC33p+g+ZoAwpK0CaavaF4uj5/qj35qMamVuqcS4v3eKfV3IVzGpKKj33F850MvRgD6FajNxpX2OT4+LsFnlMf71nElgvzpt1i6WE6MgkE3LmWayWJwm8GwSJJJIEEoOHlwid1Xk6q+CJz/t63gvkSV+pbE1D4eL6qaHN5CbfBKR3OWtiV04DJkVnLGFadrrw020eI22+pjNaJ/ZwF00a6ktDrD4GKwA5O3z3V9eb4jE20azqbyw+AgSHUW0k9CSx5mxrQP1uOf8hlRtrOwFIk11ncPEYhlqnj8ESbF9MzQjRIMTrVuecwnc1pm4IELz67/FBI0HksEoTb4LZ5Ukbwhjj1LWxtvTclEUVf2SU7lyXDIFuwpCUDWsQgrmXpQsjMJ0rw+4YbA1O4IvxZrAtvn8NhnLNB55ouuGin2ilc6t+J/j+47vdrp0OngwLQDM7ADssIbbUUEevJ26eMktdHBcYaXcfQ0kiDrrrxvF7zds7xCgRKjRsQNv3RURBV8g5DoOEUmtj/Mtjov+rUys1EZY4O7Xa/FTYaiKhqAvL/hMv8cZM67+hEB/jpn2qy9hvkWopbABl5KJto840l31LBsHDx43H3wBzhiWbaWgW148FiH1TNm+HYVg4UeyawBSTUGFE8j7TC4JkoazKjVtXlJBrwNLoRrbq8rLAjhFDsmqXwNuTz04aPaRDEf1YfZL2blfpVt3N5aS8q1EC4wuI5DZcdn7DrlyX/huTjChO10YRbEnAx3moc8gtW2EExM9j7asb9wEwP7tdaDMt65z5FDtW6L1JuOD15wB9euEKnfDX+vwz/J2VG4e
 3ZpmJEzs
 Xjxle5MhisOmZ3PxBDjSa4onzEYPo9JwxQF7EhWUm5B0EZYWXEae60fTqSF9X8o1tScId/Hd18zXDMpLUO8UOBugF0djhu8QpmrMpDjp9ciYZqx1hodglhGB/KHu6Mk+Yo0Q979pJaPrIPuN86QdGL7bF8KlFoYJAlwJSH2Inh9FygvTDxnW0DMh6V4XWu7VXBV9l0DPk8VnpUSFYHMHq4uQUZ6OaHKC/6PCeIRbOvod8h6WOV+VU2ZTDoOZVKkAcu839zGrCuxnBKU203Sohrvj5G24TlaEEDSsrj356mbcPbOQpgs9IbwX6ZSlsABcWf2OofwRLXSLiyBlHhkcfgDJ2kbcepMyiNQvdT0W6CjE7lUl76ILDawt4ab2KQJODf3xdOsGv2FNHMonOV9ZKUXIIcb0kVf57wQtUCZesaMReSeyBa+S2dYlCYrTcNQpGSxADmNGr+uJMagqTQ0qQzaIWrMa3eSP1VJ5qpFKZjXWgEwebcLdH109nIKUY75HfiwiHtqR1MHlLdyQsyOm/KNl2r1Te9jvCQNXnot4dUktgDYPkoqSu90XBQ/TR2w4W0moCkQ8waeqHxMMeq9fej0w4SV3e9LzPLZfiJhbbb852vWD5hwLua5S9/glO8I/QZKenPFnpcP4o+FSZNzQJ1Oq0ifl/5NnCg6ShZyfYs3/wO7IqMoi5N+uEOK1KEyXLBSOSd0/N4mhyy4usR24y8UJ+LNGiw+1SvY3wV+KufvH1MdZzR6/lNrAd8ejCYuZVNU+cw1+jCeZV5hmESfa2tC833ho6AQoJHpM2V2xeFR7NYVvS+YCfBOoIVZjKnC25rDRh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] splice: unconditional wr_wait spinlock in
  vmsplice_feed_user_unlocked()
- [Low] splice: batch-1 demotion for O_DIRECT pipes in
  vmsplice_feed_user_unlocked()
--

commit 7bfbb8c6a2e514c00dbee0e9161dd4babb49afd9
Author: Christian Brauner <brauner@kernel.org>

splice: don't fault with the pipe locked in vmsplice_to_user()

This commit gives vmsplice_to_user() its own loop so that it copies with
page faults disabled under the pipe lock and falls back to claiming a batch
of pipe buffers and copying them without the pipe lock on a fault.

> diff --git a/fs/splice.c b/fs/splice.c
> index 7d080567a45a0..90455a090d34e 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c

[ ... ]

> @@ -1701,11 +1700,101 @@ static size_t vmsplice_link_pages(struct pipe_in=
ode_info *pipe,
>  	return total;
>  }
> =20
> -static int pipe_to_user(struct pipe_inode_info *pipe, struct pipe_buffer=
 *buf,
> -			struct splice_desc *sd)
> +static bool vmsplice_feed_user_consume(struct pipe_inode_info *pipe,
> +				       struct splice_desc *sd, size_t len)
>  {
> -	int n =3D copy_page_to_iter(buf->page, buf->offset, sd->len, sd->u.data=
);
> -	return n =3D=3D sd->len ? n : -EFAULT;
> +	struct pipe_buffer *buf =3D pipe_buf(pipe, pipe->tail);

[ ... ]

> +	if (buf->len)
> +		return false;
> +	pipe_buf_release(pipe, buf);
> +	pipe->tail++;
> +	sd->need_wakeup =3D true;
> +	return true;
> +}
> +
> +/* Copy a batch without the pipe lock. Returns like vmsplice_feed_user()=
. */
> +static noinline int vmsplice_feed_user_unlocked(struct pipe_inode_info *=
pipe,
> +						struct splice_desc *sd)
> +{
> +	struct pipe_buffer bufs[PIPE_DEF_BUFFERS] __uninitialized;
> +	unsigned int copied, nr, i;
> +
> +	nr =3D pipe_claim_tail(pipe, sd->total_len, sd->end, bufs);
> +	/* Wake the writers for the space made so far like read() does. */
> +	pipe_unlock(pipe);
> +	if (sd->need_wakeup) {
> +		pipe_wake_writers(pipe);
> +		sd->need_wakeup =3D false;
> +	}

[Severity: Medium]
Should this call splice_unlock(pipe, sd) instead of calling
pipe_wake_writers() directly?

vmsplice_feed_user_consume() sets sd->need_wakeup on every emptied buffer
even when the pipe was never full, and pipe_wake_writers() calls
wake_up_interruptible_sync_poll() without checking wq_has_sleeper().

On a large pipe with no waiting writers, every unlocked batch disables IRQs
and acquires pipe->wr_wait.lock, bouncing the cacheline shared with
pipe->mutex.  Calling splice_unlock() goes through wakeup_pipe_writers(),
which guards the wakeup with wq_has_sleeper(&pipe->wr_wait).

[ ... ]

> +static int vmsplice_feed_user(struct pipe_inode_info *pipe,
> +			      struct splice_desc *sd)
> +{
> +	bool unlocked =3D false;

[ ... ]

> +		/* Memory that needed a page fault once likely needs more. */
> +		if (likely(!unlocked))
> +			copied =3D pipe_buf_copy_nofault(buf, len, sd->u.data);
> +		if (unlikely(copied < len)) {
> +			/* Copy this buffer and more without the pipe lock. */
> +			iov_iter_revert(sd->u.data, copied);
> +			unlocked =3D true;
> +			ret =3D vmsplice_feed_user_unlocked(pipe, sd);
> +			if (ret <=3D 0)
> +				return ret;
> +			continue;
> +		}

[Severity: Low]
Does latching unlocked =3D true defeat batching for O_DIRECT pipes?

pipe_claim_tail() caps the claimed batch at one buffer when
PIPE_BUF_FLAG_PACKET is set so read() stops at packet boundaries, whereas
vmsplice_feed_user_consume() ignores that flag and keeps draining up to
sd->end.

After a single page fault on an O_DIRECT pipe with multiple queued packets,
every remaining packet runs a separate vmsplice_feed_user_unlocked() cycle
of unlock, wakeup, relock, and pipe_unclaim() barrier instead of draining
under one lock hold, even into already-faulted user pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D46

