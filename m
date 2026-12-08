Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B475B606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcXQmKKJ
Received: by kanga.kvack.org (Postfix)
	id C3B376B05C0; Tue,  8 Dec 2026 09:44:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEB356B05C1; Tue,  8 Dec 2026 09:44:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B01E36B05C2; Tue,  8 Dec 2026 09:44:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2C1A66B05C0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:44:25 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A50E7A0709
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:44:24 +0000 (UTC)
X-FDA: 85521086448.23.C0EAC9A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id E8E7E40016
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:44:22 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fcXQmKKJ;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741063;
	b=neMy6KYkUI2ydLJWV2C68x3wTEFgAthcr7uJNuhzv+8q8C3Wgy8e8dH0hIUlNEPW4f1PLy
	Jl3LxlUBXA9B/BDyTFz/ZqE+tHd2gW/bO2+bQge0a5H7dc5EkgS+Y7aIRDqlzi6yu7f5ij
	o/pDOXHcR7hOEVkq7QdCXC8S+T+Bl6o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741063;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TJpL7cXWkyc1uaG+lnG7RJofBFhnohfbpxaYUzxKzM4=;
	b=PaRLBYHYe7mYVEYGXxSX4Jf8qgHZBPT1nS6LCnR2Ic8gxA4PMZDo/xAjwQBcIn6k8lHhZB
	ItiDfINT9JMyf9lhgGGENIHzRw701Pk6O9Lk2FwC2qZIkEOzzIoXov3cOG1KWs1xd4Rk1Y
	GYwA9UG0XQz9Id7pUO478/LDzH+uZT8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fcXQmKKJ;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 43F6342245;
	Tue,  8 Dec 2026 14:44:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE411F00A04;
	Tue,  8 Dec 2026 14:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741062;
	bh=TJpL7cXWkyc1uaG+lnG7RJofBFhnohfbpxaYUzxKzM4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fcXQmKKJJWXHi6/BNra9QmJ5jHoYAeZD2PGTyE5eqV5jeHnc80Uq9Liq+fzIvbE1e
	 bUSKT/x6Xa/T5kKIAnumxvsYRSHphu6FTvd5ZVdndaOaA1M4CTBomu8Qwc3GRUTSOw
	 cxUgt8QeZ3EBuKcwVvcl1d1JXGAn25uuTFgl8BvMZAPvd5b4Fr8wEK/o4YeqtRCXrn
	 m/E12JwpZmx3VDmbdiFv71AFNhW5bUoGtzFoj4uCy76Foakwl8tJ+z9qLTmb8Mavp0
	 oEgssjOjxXgpuI1AApZCtbTogBTg82vn0XNXsu7bAHlXpYBZxFvKxkXHxyswh/kFoX
	 1FWX1Ge9pxOhg==
Message-ID: <sashiko-outbox-256789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/userfaultfd: wake copied pages after result copyout
 faults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>, akpm@linux-foundation.org, rppt@kernel.org
Cc: peterx@redhat.com, linux-mm@kvack.org
In-Reply-To: <20261207144353.4092886-1-shawnq1@163.com>
References: <20261207144353.4092886-1-shawnq1@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:44:21 +0000
X-Stat-Signature: 5dkj1k43t43zga1oe7ue3fnjizhot8ui
X-Rspam-User:
X-Rspamd-Queue-Id: E8E7E40016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796741062-730004
X-HE-Meta: U2FsdGVkX18s7UvlPvHWR/cmhCW+ZIEGDocviKKdlAXpDXXXF8dSVwfAaIQNvl2bI62MRd4Y2K/mo6h/fgygNXINLDYx6aRDkqxF1fGFXpMt3yUZKK3qEbT5YSkMRnmmptRd8LtsTUoQDa4s7eGrNP6hQKWRBEPyY4Oz0BNvavV1/TzBmHY+oI11vZBU+0x78C6WbuzkNvjdjBoXIas3KWDBz91FwIUyZcLlizeaO6efjF3pxw/kw6hPVb5dnfkpmrfMFWxh6vAZqdX3j09W6eiGyJOdoTZdiBGyIikqdmZnvo3uGEK6z1mWrlOEbNCxPyU+/+Y9X4Wokee1EuLeXjOJH1QYymlu632U3eqrKp7SfANK7PXb4tPtZE47mmzAuUn4PoMLKLCnty9SJDzMzgbx8Z1tukkPUzWepFVK2xlFvgI1FL4c9CSZTXBvXuTW3FcFO4vu8VVc939x4n2e2ph0UJTPda6EfeCehn2AvJd17nysU95nxZ+B0mGHAntINFREbEeYXinx6ciH/SMJbofK7gz4u4syvJQIG3OK7MjGf0+DFr5O1218dqQqQkra3S9VaHAtPzWWJPCKzJEfKc08qpTAqG8EMIEiWW3M7X7RR4nB+2lmxxvmrHyuc13dRIo4kQRKrmTwt5AKWeVjFDYjOJaWo20WpIMX/19q8lm18RfnBiIh1MUOK/EqzYAajqsRAWxXce898Yp4g+sGva3H3BnNoW62jJN4EIEMdvdomxJqa0WeuiZbdGBgYeDgpG6fG/PMaek8zmDEI2r96u068p5VtvO41fWc+dlZsNZHiPLIBweSYU3VhWIImajHLoO7vBLDtek4/baEnAne1lDBRwidrUVz+z/qD2wuyfsRoWiouQvNIKvNq7alQOZUBeiIYLju5rteXgTDRh9548jNKv9n8w9YMp9WGs/sU0UkBW5qFG5hs1ETix51l/uhaf3+W2+kt7VeDmi/JXR
 qtlTgN4O
 MPMR6kR7eJJ+T+ome1Xg3s1gPYoNK0+CzWGi1lPci6ckaBmEEyGQxQU7BVED2UqXsPDqVkgZ70H8THmeUKggBJVpFrzwtc8vDu4xM1K7jJO7AaHyXWIAb4OIaSGNtd2FmGg/SC19+cXaPmfMpqm9EjrUbaeGIdh8GJIenft2m762bxzDQBkZ6roDcTZ2neJYBHsdADsmchj4B/g9o9Uc9ufvJDCDpvoSY8FJ/xI29+boQjKoRjjkHwmXJ2MKoF51YBH9cD59w094Ix6b4w5JgE50MI39o2fGjOP/k5NpAgg1vim52k0IRnsaP2bHuOu1dFPM4SfitZ88qnyDrYa8uIz2rVueql39TVUmhJjx8r9JwqLM2D0a3q2GkWBwNPUlofLdJ4SP3oLD3G3RLk3TwYfAn2PvE/8Kp8Vsj+ddOwsV2YP39cSIacRd99mkralK7lmuvF5QIJsmC0N/VvQ0x4MeWIMmitzZwMmc8gPJststFvtzG8a4RBqv/GBf9ln1QMVoEvSHe4d2/NMGiDhz7FbWFznIIUFvw28Btk4VIIdwse/K7Rz/iTkeYVJYv23M3SIkdC1cs2BHh/IWzcwHS6+FXeJRXxou+vq/neWmeRSffzA5voAJ5WlUjCWDNWyepS2o1+tdgl56GIidiQrUmD63gtzNnf+f8sVM+pE5IAIRL8uFp/0zRmxP7rH50tkDSEcKSMXUnOaoWDkHYkUrQG2P/Noa2Ux16GA1qob2jDzYBR9ggfjIY8gB2GChtp7WZYp2D0Wal2lxxHqV0uIfZJE4mWHbFuu4OsLRiX4RPLLqxsoxIhsIjKkI+KM+m5Hh/3ImqhcnvrjjoX4yguE3KBkKsrP+fXWgqNlDX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] mm/userfaultfd: duplicated wake_userfault() block in
  userfaultfd_copy()
- [Low] mm/userfaultfd: Fixes tag cites wrong commit 86039bd3b4e6
- [Low] mm/userfaultfd: commit log includes email boilerplate and gist
  metadata
--

commit 29c5537620618488e1ef239f5b6fd2d6efb84b15
Author: Shawn Shao <shawnq1@163.com>

> mm/userfaultfd: wake copied pages after result copyout faults
>
> Hello,
>
> userfaultfd_copy() installs pages before writing the byte count to the fi=
nal
> copy field in struct uffdio_copy. If that put_user() fails, the function
> returns -EFAULT before reaching the default wake_userfault() call. The pa=
ges
> are visible in the destination, but a thread waiting for the missing-page
> fault remains blocked unless userspace issues a separate wake.
>
> When the copyout fails after a positive result, wake the installed range
> unless UFFDIO_COPY_MODE_DONTWAKE was requested, then preserve the -EFAULT
> return.
>
> On two baseline QEMU boots, the faulting-result case returns -EFAULT, the=
 page
> is resident with the copied byte, and the worker remains blocked for 500 =
ms
> until an explicit wake. With the patch, the same operation still returns
> -EFAULT but the worker wakes immediately. The valid-result case wakes
> immediately, while the DONTWAKE control remains blocked until explicitly
> woken. The patched harness's positive-case assertion expects the missing =
wake
> and therefore reports that condition as not observed.
>
> The Gist contains the reproducer, initramfs builder, kernel configuration=
, and
> baseline/patched console output.
>
> HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
> git tree:       e278a1c710c228a94d5da930ac0404597987c57e
> source version: Linux 7.4.0-rc5
> architecture:   x86-64
> compiler:       gcc 11.4.0, GNU ld 2.38
> QEMU:           QEMU emulator version 6.2.0
>
> Gist: https://gist.github.com/shaos26/4d97732b3b67da399648a2aa8db4bc98
> PoC: https://gist.githubusercontent.com/shaos26/4d97732b3b67da399648a2aa8=
db4bc98/raw/3a588b315e986fd43bf58cfcd6754bc08cf4a827/poc.c
> Console output: https://gist.githubusercontent.com/shaos26/4d97732b3b67da=
399648a2aa8db4bc98/raw/b65cf39da0f900f80c032c46fb010430db8ad7c4/console-out=
put.txt
> Kernel config: https://gist.githubusercontent.com/shaos26/4d97732b3b67da3=
99648a2aa8db4bc98/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-confi=
g.txt
>
> Thanks,
> Shawn Shao

[Severity: Low]
Email greetings ("Hello,", "Thanks, Shawn Shao"), local build-environment
metadata, harness-specific notes, and external Gist links should be trimmed
or moved below the --- tear-off line so they do not end up in the git
history.

> Fixes: 86039bd3b4e6 ("userfaultfd: add new syscall to provide memory exte=
rnalization")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Commit 86039bd3b4e6 ("userfaultfd: add new syscall to provide memory
externalization") predates UFFDIO_COPY and userfaultfd_copy().  Should this
cite the commit that introduced userfaultfd_copy() instead:

  Fixes: ad465cae96b4 ("userfaultfd: UFFDIO_COPY and UFFDIO_ZEROPAGE")

> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 84e85a007116e..dc2347053a07d 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -4127,8 +4127,15 @@ static int userfaultfd_copy(struct userfaultfd_ctx=
 *ctx,
>  	} else {
>  		return -ESRCH;
>  	}
> -	if (unlikely(put_user(ret, &user_uffdio_copy->copy)))
> +	if (unlikely(put_user(ret, &user_uffdio_copy->copy))) {
> +		if (ret > 0 &&
> +		    !(uffdio_copy.mode & UFFDIO_COPY_MODE_DONTWAKE)) {
> +			range.start =3D uffdio_copy.dst;
> +			range.len =3D ret;
> +			wake_userfault(ctx, &range);
> +		}
>  		return -EFAULT;
> +	}
>  	if (ret < 0)
>  		goto out;
>  	VM_WARN_ON_ONCE(!ret);

[Severity: Low]
This duplicates the UFFDIO_COPY_MODE_DONTWAKE check, range setup, and
wake_userfault() call right below in userfaultfd_copy().  Because
wake_userfault() is __always_inline, adding a second call site also inlines
its entire body twice.

Saving the put_user() result in a local variable and sharing the existing
wake_userfault() block when ret > 0 before returning -EFAULT on copyout
failure would avoid the duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144353.4092=
886-1-shawnq1@163.com?part=3D1

