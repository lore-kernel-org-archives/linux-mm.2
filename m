Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D973606A331
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDTOBz0q
Received: by kanga.kvack.org (Postfix)
	id 52E946B0672; Fri, 18 Dec 2026 14:44:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DFB26B0674; Fri, 18 Dec 2026 14:44:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41A756B0676; Fri, 18 Dec 2026 14:44:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 185AF6B0672
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:44:12 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6AFF514097A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:44:11 +0000 (UTC)
X-FDA: 85558129902.13.77BA04C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id B6713C0008
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:44:09 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FDTOBz0q;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623049;
	b=gWryHgxlZRryEi99XM2GO4h3BjnU0Ae0/uPzUvR18DVoNtt/gDWl51zqkbUYgaQGhrZdd/
	+2zujLVzDle/8yJFmZtp3cfVc34zz2sffujHoEjZ0AZuOTDgJxWzNXfqA40MjX4bWkI7Ax
	ylaH+y9kGmEizGFjaeT52XLXF3hLVmY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623049;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OWiKfdxHYawxYin/hbCy7SjAMbSfz1guPxzFq4HL258=;
	b=oOd/paE3zpL8/x1eUoSXDT9kfvjY8rRQGrcz6AiApv/rj42vGa6H8W4kwebH+cHN+eY5pp
	4AUg3O8m+TnVjoWmy/QE6h5alrKgFSoevtsRXaquuyJfbJT2M+G1J5Xw2VgjABl6gEXrKX
	F5+3nX59ZAUALUL16dF1buEEntK7+zo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FDTOBz0q;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F1E7A408E8;
	Fri, 18 Dec 2026 19:44:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B911F000D9;
	Fri, 18 Dec 2026 19:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623048;
	bh=OWiKfdxHYawxYin/hbCy7SjAMbSfz1guPxzFq4HL258=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FDTOBz0q3H+KOTnids7XAtzx0iOy9szS09SL4ydNilz0dgeK2pFkBH95pOdbGpU0y
	 /DipfzywYjRCpJ2mB0p2AbBBsFMu912tvVXAOU3wuW6zV/Xb0cBAAaX8Wzuf/Gv4Ni
	 lel1E+cugbeh5ULi3Y64VXRpdmA2JVmO1HT3T+SkSUpGwHBGa6I1DIc4XsxowOFXyR
	 tseVOOZ6rZUoQS7gQ3KufYydclIli0nRuIPXwmkUDWQ5QNbEAATCROSPhhfSDppON9
	 xDTZWAH3Zftr4NVd8eCLx2NgwREDC9tB7fnR54jn49xzCEuVTChXBvRvIeh6NIP/zt
	 w8HHV1ZsamCyQ==
Message-ID: <sashiko-outbox-278566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 30/83] pipe: leave a slot for each task that waits
 for space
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-30-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-30-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:44:07 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B6713C0008
X-Stat-Signature: bdyai74ssrks4b59wmwxgfunwntnbj5u
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623049-183099
X-HE-Meta: U2FsdGVkX1+eg/34+E/amrviKjfcY+S0m9FBJJcGi3ds8aFrjsXNqJZIb/hkD02aqBy2lUM3aTbYWUu5otr1bL9/Pi+EUVjfuYl0x9HDYJVVcsVhOrv0tAtjhg+aepVlFxdYNrGAuV1JSYZ89r2zR8nuHWvG4W0PQy9Nki8xarqE/vBSjkFtgim8MFquX+ClODoX+6OBmnyd1JBXL/+ztY7yTfZ/eT/J9xmMAQsjcaBVixJslE54HimhNpwM/goHirBDDnpIAfmPy5wLuCJ0vQ5ohXUiH6B4IlG4js5+tRBLNIDWOdVffsRiaZS4/X/b06mH2oNsQWfRZJaISqB2WqUrdbOsi6cK3wT2cwAml1O0eYURNDCrZTECFq4C7eksfy73Miu5NtWnsHgINzD1uc7qWfKh/a4k8FgQXI+1WQIsC1+etLYs5RuKsH2xc/77c+sQdSykwprRxM1leHOdpoo151BhZmiZfHXaH8mnp52xC90ipTLy3LnQnWVLBoHUqE1GaN97ktCbuBukGjZlQ+Pd3ND3QzW2YwlOFJssc3CbgKw1Zgh0gASY8Fr6xvStsplJLDR19wvV2GbKozIYPUHgd4nKPjKrRwfL5cNGWXeg1eCnL8d54vAEPynLOqL1spsiB/clghiyaogq+gKx0wB9nycV67Y77Tc4S708InqXsGxSAXJSpIV6ABbX+XhR0j/8TrwyCT3ZW9fmF2OGxuN7G49q2Na5sxpqcXmYFsoSjgQkWJVOEZCHXL+dNYKzO9h7bdLGeeRCgwveR21SLl3ObFjj9ApN6E/Gba/nUPfu4LelKoFyGQuo6pI/rgc9ta3ALUiGX6DG++jfwHehAgGNF0rWMYBK+R4wm87Dvp/avJoe0xiCjBqZts3bArcd6gUY5zXIWc5GlNUKsxFp3rca/7Idw1WVn8cNuzzZ0yQKnHn9BTuWKnDwoP7wPnAxxm9LXjuO/LBcAe+jodV
 dd9ynx6H
 l/mt9iSE0m0+WiaemXq7nPdpMkeKneqI24TL7GBZattxack8OPWsu7/cN29A4E3H+zNy63ZKhRagvuG0y6KZynOXNUuZl6aC6/7dlQjV6wkfLETeCHjo5JQIrCTHzWQrR/rHCXBSTJz0fJV30RGvFmYCq7OcPWIJvt7upGHcxxJ/eeYs40GatC/7UFo96jtwLynsMeqjWRY36xKQ9oB6vHn50WcbKi/X2mtLJQHiV8QWNDKLTUVr8TWgqamA2MHEFAYG34pl8vise7liYjtJy6xbzvox3vFFhMVYWxgh7rH9fVA62etqsDBdO0+fPw6qEcCBeJ9lLrQghEemIiuYlnR+vuQFOM50sBEkgTmtV0X4e+OA+2Dp3o0Y8+voDQmZc1WCbFLor+g/7A3UjH38LCh26aPAw8cMFMnkjiQuLQm9U/1ZgV9oaBEPIP8MLVHOBh78gt8oXg9ByOTEgIiQErvrmoHR1ZDa7JjrYaYVtkknwQWdiv+4r6UyhOfa90twOGcncgXC6TU1h3OYss9Rp79TT1nczx95feZctW5tGgc5O65oefkSnnHdPv1BKV+dVaNxLKPOUy3Sr5n93ElVLYcCGqfleLu1YBGBOgua4Xgst24J8819xmTGb/pEbj/djrpSmAWs7GPYA4fW3MMphrJnrETgGdDS4V+QHjKtfZvpo1CHh26rwxEvFpeW8kbo+m8APo3dOeSMFgAi30gtPIlx+cVzKwI/9nkT91guX6wNtbq23Z62MVVuAvInBRnClWH34TxbKT5en6axHX8w83qZOdg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: pipe_fill_slots() still exhausts free slots and starves
  space_waiters
--

commit 61bb643389cadd83baa8624be997b7de8e217f33
Author: Christian Brauner <brauner@kernel.org>

pipe: leave a slot for each task that waits for space

This commit tracks tasks sleeping for pipe space in pipe->space_waiters
and changes pipe_reserve() via pipe_fill_slots() to leave up to half of
the free slots for those waiters.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index cc459c682aa6f..8f2702de11c01 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -336,10 +336,25 @@ static unsigned int __pipe_reserve(struct pipe_inod=
e_info *pipe, unsigned int nr
>  	return nr;
>  }
> =20
> +/*
> + * Returns how many of the free slots of @pipe, which is locked, a fill =
may
> + * take. We leave a slot for each task that sleeps for space, up to half=
 of
> + * them.
> + */
> +static unsigned int pipe_fill_slots(const struct pipe_inode_info *pipe)
> +{
> +	unsigned int free =3D pipe_free_slots(pipe);
> +	unsigned int sleepers =3D pipe->space_waiters;
> +
> +	if (unlikely(sleepers))
> +		free -=3D min(sleepers, free / 2);
> +	return free;
> +}
> +
>  /* Reserve up to @nr free slots of @pipe, which is locked. */
>  unsigned int pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr)
>  {
> -	return __pipe_reserve(pipe, min(nr, pipe_free_slots(pipe)));
> +	return __pipe_reserve(pipe, min(nr, pipe_fill_slots(pipe)));
>  }

[Severity: Medium]
Can pipe_fill_slots() still exhaust all free slots and starve tasks in
pipe->space_waiters?

When free is 1, free / 2 truncates to 0, so pipe_fill_slots() returns 1
and pipe_reserve() lowers pipe->max_usage to leave 0 free slots.  When a
reader drains a full pipe one page at a time, a looping splice() can take
that sole slot before a woken writer relocks, sending it back to sleep.

Concurrent pipe_reserve() calls also drive free to 1 and then 0 on any
pipe size, because each call lowers pipe->max_usage and the next
recomputes free / 2 against only the remaining free slots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D30

