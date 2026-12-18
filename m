Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 872D2606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yuim79v0
Received: by kanga.kvack.org (Postfix)
	id 18AA96B0615; Fri, 18 Dec 2026 14:46:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13B636B0680; Fri, 18 Dec 2026 14:46:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 02A446B0682; Fri, 18 Dec 2026 14:46:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7D9A46B0615
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:46:58 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E336C120939
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:46:57 +0000 (UTC)
X-FDA: 85558136874.01.118C9F2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 34D7BA0013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:46:56 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yuim79v0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623216;
	b=czrLIvB0MkrVYwF+Z0M7TF4j9RLVmTrcsvcVkND8XjtgHbgLfQp9OwzA8t8xTjQJ40SmbO
	uUXie7idtv2T6GRpxqLutQ39O3xE2h3XDmr2/B05OttOHOwB2tVVibIrXUe2Hu5tWu/rU9
	tBQR1fbd+Cwpi/IuxeRqtt1RbXMS12w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623216;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o1MpVsjjKoBBfhiwzIOuTOKehwVy+wskhnUIhe+vFGk=;
	b=dD7RA+U0B13mX5WPFKqIBWlff/6I4uo1fbjHWsuj8qED3EwiwWHC47WMX96vLse32/59lQ
	KSZmLmrsWvP5sy3UQMq50G8JXm1wK0Y35tzf5z0Tf8WMfVq8CyODpKiGVfz9pOOTZRBUNZ
	neO4Pw2P69iDg9DuwanuHE1T+wRnMaY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yuim79v0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75F8B42DDE;
	Fri, 18 Dec 2026 19:46:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89AB81F000DA;
	Fri, 18 Dec 2026 19:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623215;
	bh=o1MpVsjjKoBBfhiwzIOuTOKehwVy+wskhnUIhe+vFGk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yuim79v0pTP4dfGMdZUVeTTCid3T1ZGu3NCRcDXJ86Hku2Qg3Zm3aH3t4iDiWwC25
	 on4Sr9bBxN2mn8dwQODzSupUtLy0hDAcSsOXae/lQ1/VPlZpfSTo12NUX7OG/7c3xw
	 D4SaVXf3/yN9mbxAUNlVh0kMJ6E79wIQmBJUREmOT3JBPg+k2fTemy2N9jwuaItcq2
	 CxzyEjGDKdcHZTz/HKssaOJ7sw+E0uUTq5RrMsHUnFF4Wd8p4WzVuYm/JYF8JYKyMI
	 9hFOxNqsQ6ng5NgF38r7LD3a3qHgipkP5TrsBVRiPuARS1pJgP2qE31yXO/TRXLt33
	 OW9sQsGF8T/Mw==
Message-ID: <sashiko-outbox-278573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 32/83] splice: don't fault with the pipe locked in
 vmsplice_to_pipe()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-32-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-32-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:46:54 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 34D7BA0013
X-Stat-Signature: apqrutc1y3mwqjq7tt4chzeb48qs4a48
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623216-886606
X-HE-Meta: U2FsdGVkX1/mlWvFgraIklIhzJyARsRIPcFSMIFjmHkIyZu+P3BbjW42MoTKTzOT3IlS7/Zd/5C6gb5YlwjuI7jMPRjzcX+rGQzlGsg6+cO0NrgEQPe5b1GShTAxyU/wMGpNgo+kGOUS9ylWbm0ljTC4o4aHLgK3pKPgl85gcRQ4mjkOOpKJ5HL26YUxdf+3eqCWzjHBhBMt3ykkiOQewChb0E9zUtoko1CwepasW1Yrh/kNHoFU/7Bz3D/qLZ5HYDl+7U1EVyRyfrSxs1+yQJEjioxRzjqZ4AJrxO+g1wwg7F0M2fU4j/x+N2lQIoUMmilCIip1T3q5RLpBTjk4sAzh5mZ4uj3uveWA/x89r7KkcCvYWpKztaxYHW03Cr/A0B7PJ3gTpAUPm/lK75pdUex9qkmDw7S4KbAKNme7OkWEOMhk4CpLDRQfCuRmIdJom0lETwb5O7HRLw3ZdB8HoTKOoO0trXHS1aukBT3xYs55NDjtkNcztBC/g95Wv0qSBdPqqtEMeotagRbOah3AnsX3Hn6w4kfurFHBgCQh2m1AwVuYED2+/OFnHe1PyrDlJD9dnty0UjYXPr1QUnUyPopxG6D9ntf3L1QdI4s/8MFryotxc6cJNSdte0PKxYqsNEWuZFrJzPPtB2kpt1oJjx0WAeGngb1UxQdTxg6fT76JtB5I5S95R2CJ8FSk+LOEtlfqQSSWAilizRqtwHvDX3vMGfshpfMM94fDyMqTGYZS36bKWBE4J/pQgTOrEIJFn0evsNpkIMQsFhxcwnCHoLwx76PA3/PIaJYkFlwdr6O5oCEcW/IAwa3n+wmj/Y8KrXLiTdJcEZxYgToCvXVGQeqz16NWyiOTbcWRGaXYwMbqjNbfbOfMeLWPSD0Aqh+3USoOmbtCmrGRVJrMSHPi1nQofpu5Ej7IAmlQpq4YDqv8TItRbPr/Qn42XU+XbLtc6mwBMhStTZidTT9i2ym
 4Pnhk68f
 7wyesOv9Srj+YzLq8ONI3VbPS950EnVKsdy1oj7xU0zEs3LhUkVuvxIkFyCLKvVeHF+du/aWv663b1a193mqO3uji+khxYBk3V/6JkD6+RWMU9Ul75wjA3crjl4gzayPPtsndr395A9UuS29zttbSSzCEplxPXEowMfbhFjsT/UyIPcA1+8YwUUaE5JaGxT6U6BRF4PCA2OJqieByd2tk12CAreICjaKaZgIoeP25+KCCjlvDys1gJBG/IMb0mzgoqrPr64IEV0D5lBTmVCF7L4o7mxY4TgG1aDy0ARaL7zC2XhXG3ToyCYqj45ixy0m+K1AZ84H29R5EjasZxzm8TiGftYQPleTxQtFpIG91psE0iVogupjK6fG5L7XXy3Z/NsROSwBu0id9HCCVwxwGSlT3b+HREx4fR+4oXaBPJpn5W/xXzLh5jFc3mW6oHeLUcJh3+vEdlBxX2tvWFbHqs1uqVfSfgrFMapV/hIcbjakygwvuW28h7ZVwWbpsItcg2q0PABSmFf6HrV0lpgU+bUxq3e6ExYgTCY1c0wqvSa7ga4AMNe2K97SqDptCO4p74XMvB8zAselhAeLTXqgZGWrN80Y1Z3l7IYyrAcZY0Ow7qGJDAIJo7kfj5zBtpQm8pyTNP7hkhF5JGCJTEytIUAfNtMUSsdCw0pwNBCyrPJ6csRgTVjnVBOhncLS5TWHtTygcgiW1rXsDQbOvyVoXD1qhCHot6im4V/hpSPByem1OOPAO8OU8Rg/3u/71vw+TCuJGrCdyIy6COPgoRcecGU6kABEWm7ID9of70NATA+uxSegqMDJPgXle/ffdNetjM/EL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] splice: vmsplice_get_pages_fast() misses fast path on leading
  empty iovec
--

commit 2d1c3963a5a746aedd77ebbee7da776a07e3c205
Author: Christian Brauner <brauner@kernel.org>

splice: don't fault with the pipe locked in vmsplice_to_pipe()

This commit adds a fast path to vmsplice_to_pipe() using
get_user_pages_fast_only() under the pipe lock, and falls back to
reserving pipe slots and faulting pages without holding the pipe lock
when a page is not resident.

> diff --git a/fs/splice.c b/fs/splice.c
> index bcb35643fcc8f..e8889b998ea79 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c
> @@ -1394,49 +1394,140 @@ static ssize_t __do_splice(struct file *in, loff=
_t __user *off_in,
>  	return ret;
>  }
> =20
> -static ssize_t iter_to_pipe(struct iov_iter *from,
> -			    struct pipe_inode_info *pipe)
> +/*
> + * iov_iter_get_pages2() for the pages that are there. It takes no page =
fault
> + * and no mmap_lock so the pipe may stay locked. It stops at the first p=
age that
> + * isn't there.
> + */
> +static ssize_t vmsplice_get_pages_fast(struct iov_iter *from,
> +				       struct page **pages,
> +				       unsigned int maxpages, size_t *start)
>  {
> -	struct pipe_buffer buf =3D {
> -		.ops =3D &user_page_pipe_buf_ops,
> -	};
> -	size_t total =3D 0;
> -	ssize_t ret =3D 0;
> +	size_t len =3D min(iter_iov_len(from), iov_iter_count(from));
> +	unsigned long addr =3D (unsigned long)iter_iov_addr(from);
> +	int got;
> +
> +	if (!len)
> +		return 0;

[Severity: Low]
Can a leading zero-length iovec segment force vmsplice_to_pipe() onto the
slow path even when all pages are resident?

When vmsplice() is called with multiple iovecs and iov[0].iov_len is 0,
__import_iovec() keeps that empty segment in the ITER_IOVEC iterator.
vmsplice_get_pages_fast() then returns 0, which vmsplice_link_fast()
treats as a fault, falling back to pipe_reserve() and a second pipe_lock().

Skipping leading empty segments (as first_iovec_segment() does in
iov_iter_get_pages2(), or via iov_iter_advance(from, 0)) would keep these
calls on the fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D32

