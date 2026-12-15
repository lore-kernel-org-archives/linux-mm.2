Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E7FA606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY1Xr8BR
Received: by kanga.kvack.org (Postfix)
	id 5314E6B00EF; Tue, 15 Dec 2026 15:18:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 506096B05B5; Tue, 15 Dec 2026 15:18:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 444106B05B7; Tue, 15 Dec 2026 15:18:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C6EA66B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:18:53 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 486561607F6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:18:53 +0000 (UTC)
X-FDA: 85547330946.28.D79B2B0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id A33191C0017
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:18:51 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AY1Xr8BR;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797365931;
	b=loGRKI0RQ5nOv9ATFaGklBCsqoXmQli8LkEaJfTkg+uFsyRb8AF/AmDsU+BtcRguIP3o3R
	pj6z+/DHXXTegN2Rs9kOc3IP6d6NNXa1S3dD73yScCrrcvdk0fP2ofriVptAMkco1bkZ2Q
	9MfSpCLCcQLUmUWDLlR1KSwKI9W75GA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797365931;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4+o0QDo4PRnZPulngDAam+TgPX8qjK6uZmzJo8FBaT4=;
	b=credQb6UHpcU9qavJqE7bdagnH9dz761reLUHeKVdcjyhHSPKpTCrqK7jUdL6JRbc7Zh6J
	5Ww6K9JZK0jbn5stZ959HP7PSWnWbjfMwIh1572LNUtohKHWbLjzEkl+SVrbQ0tejUkfiq
	RmYx/USajMgO5oXamvh0fqKrqGvbspg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AY1Xr8BR;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B163761106;
	Tue, 15 Dec 2026 20:18:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F4B81F00936;
	Tue, 15 Dec 2026 20:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365930;
	bh=4+o0QDo4PRnZPulngDAam+TgPX8qjK6uZmzJo8FBaT4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AY1Xr8BRnr57GiILFF0a/BFxw/TigJSscz/21oObVXOMQavfihxYFClb28SD3zSr1
	 85kEWITTYQ5FWOVlCpCz20vXkJVbHAAfG15z3uJ6970xySHoXWeNjAKSr/gBrxZ6gE
	 cB0eGsEapsj/EmCLftpekrIVKF/LLYc07jADhQINQIvxTZQG4rPz3EzubhLi/rlL5d
	 vG3ClEBHRUnG7AQpsfGOSHDfD9pa3y+E4KrWXPHGLaIJEHbh3z0g6DyLeQdrtEiW3b
	 4+nxaksrEBlwbBv+vPYvvMIgTvkSXFaoaKCB4X002yK9oR6Dp8XMUoPk3iezSkLFWA
	 TbaYcVo7XtXrA==
Message-ID: <sashiko-outbox-271435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial
 hugetlb page
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, "James Houghton" <jthoughton@google.com>, "Peter
 Xu" <peterx@redhat.com>, =?utf-8?b?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, "Muhammad
 Usama Anjum" <usama.anjum@arm.com>, "Arnd Bergmann" <arnd@arndb.de>, "Andrei
 Vagin" <avagin@gmail.com>, "Stephen Rothwell" <sfr@canb.auug.org.au>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Ying Huang" <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 20:18:49 +0000
X-Stat-Signature: 69ue1ccowhoac9fdee78nhrx1a13ucmn
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A33191C0017
X-Rspamd-Server: rspam01
X-HE-Tag: 1797365931-970893
X-HE-Meta: U2FsdGVkX1/ZAJtyGvprkQ+2UAXy/EOQ4bb0GOgwDcwjlQPB3wYWlC/QqWw3fK3KO5SzWuaqANXZ62CMQnZK4XtTRbWXLAuyAMtUzwXJmCpay3V45Fp8xLBe4jnazRvBS2EYHPEFjUDtRJ011juCOafX4KOmRJauuAqsDW4Q4Q20/exDn5bbgR5oB5hq+7YIe7i4g5BcTThiUVBuOIKJ8CdILHrA6VKvJOj/QI0/T+EsSWqcRhpFC8T2biS58HCs0DTKWNSK21JvCkxOjSbdlj/4zk7Q94X7FubTtDkzOhhCTg646lg52IewV8Ch2MRmNTFNbdghPEH4G667V9SAfqMI+NsvqEePWE0V9eHSyL5ZKlJqFxR2xOYuYcB/8McJx5jV50ilOkzbUYY0lX6m5crRnyKn/asQPaKMW91e/aSjzFPmkBdQ+/v1tL0dmIK0vzhYA+fBVUHRuT6bwJ33fHg+CDXY1EpAittx3GJvmA0xk2ymkMQvAtQDNsbyWhW6X6KwUIJ2L/uM7TWvw79TJ6TQ1FTrTU4HQg5tMyI7no1+dwiz5//Lax2XtuqOzBBVuFtmsdJWoowfuGJx9KdAMvQpXXJzA7NbAtPGfw8uNF+AFhelEghMhn/tlFVsTBOQ0K38jP0IW17IGJKiiN3cn6UJj4+dCX9YNMhgnWLwIxvhzQKi+VDbosD0ZPqMnb+NtAfNl/a4gbxxKNDupRatkDrAveFkEUQ4WO1gomP2BT9hfD2KXra3MTYdIZAXKWK6XQfXLgAr/8X936QaM+Ufx//7XJeV7vEFRgESBIBV61u+UqVcSJcoNSsg49GPa1eBrh1obouuDKGI3r1itbuGrncwbn6VHLGX14nhVHqbDoUZSj0IYbCYHnFSnX3fupj37n97lCQbyCBUMVieTVvzOl8sgL1Bx1Jw7SYL4QRIHUI+P/O6Xuz04jKD+0S76Ost1N0XiPuT0K64sSYSG2h
 mMLPu1vh
 KVm74OW6Q+gmfD60QM5129k+ymghEdXZOOLYDluFw+eGH04grMeokUWUEgHPH/UkprcpXh8WV+5rigXVJB82uWzksxhuawTse1OwqltDdPsvX0+3xNFOtlCcbUGGFzEpqXSU6BrjaDZkllw04VzcXtMq5YpdDKTjhnaYdDShYHiBUuWXZmHWbc8E4cUl31gTZGPKUpCXu6ItUw2tY0N/DlEn+04nMNP+gX6zWwhCkCgEQ/q/GjcNtQ7GrX8tfqkC6DGjMOSmdhnHDBpQMVgzPNtuVeWsRNFuJD4pE7vmuvfW0P+VjOHqvAiK2oOHjj6I8nCzPwF35dotuDJyIgDeQiw7/AUCd0IqLB7o0TmSxlzb+y075D3vHcY/2m4ysIQJmZn0vIOyjjQr2vOSg2XJqoj79SHkyMqM/O9mwx7vbDH1CidXbhuyzjS0EDdGsL+6bByaUD9rEfpkEsRh5TdYW8WG6H42AWtHkiM6bkY8FnxNv+O6KRqY2y9llDjmEwF6NxdS/Nkz2NLsU+6jHZPwBy7zmJjSADVPxulXCojNCHySN09eYatWZmJfId0Jxnw8FQ71U1Ztbp6uHE8AR7VUP2L6uGFMmuUXJQ5x/RdOonEU0VQ3RysdFSjLdxcAe/Ovoqw7rE2DRJ86Tl2Nu78QVDXF0lKlLNYo1QbWRz0bPJOI2egtfyiluUSX63mvV3Nx48CZIHIzzbIhnQkAEwHeOyFP74mfEbL7HDK3ctG4mhnlCenYVHCRDQmREBksX7st89beFTkPiuocq18ZI+zfeJDi2+Os78sa0ry/m6pPTFe6zgfLErWvyDQE1TEsxS7g5Xuc/EX6R1jQEhVR1M1q8u9R/hne3RsO2pBNHj1LMiUscrV4/u1lkoLrzZir4lP5qLLf/TcZ2Lvdlh6g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs/proc: redundant second walk in do_pagemap_scan() on
  partial hugetlb
--

commit 586cd0fe48f0e1552ef960fc7de52ff015fb2608
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial hugetlb page

This commit makes pagemap_scan_hugetlb_entry() return -ENOSPC when it
backs out a partial HugeTLB page so the page walk stops, and breaks out
of the loop in do_pagemap_scan() when the walk makes no progress.

> diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> index e3d894ed2b913..4fb8f26985d22 100644
> --- a/fs/proc/task_mmu.c
> +++ b/fs/proc/task_mmu.c
> @@ -2896,7 +2896,7 @@ static int pagemap_scan_hugetlb_entry(pte_t *ptep, =
unsigned long hmask,
>  		/* Partial HugeTLB page WP isn't possible. */
>  		pagemap_scan_backout_range(p, start, end);
>  		p->arg.walk_end =3D start;
> -		ret =3D 0;
> +		ret =3D -ENOSPC;
>  		goto out_unlock;
>  	}
> =20
> @@ -3178,7 +3178,8 @@ static long do_pagemap_scan(struct mm_struct *mm, u=
nsigned long uarg)
>  		if (ret !=3D -ENOSPC)
>  			break;
> =20
> -		if (p.arg.vec_len =3D=3D 0 || p.found_pages =3D=3D p.arg.max_pages)
> +		if (p.arg.vec_len =3D=3D 0 || p.found_pages =3D=3D p.arg.max_pages ||
> +		    p.arg.walk_end =3D=3D walk_start)
>  			break;
>  	}

[Severity: Medium]
Can overloading -ENOSPC here trigger a redundant second walk in
do_pagemap_scan()?

When PM_SCAN_WP_MATCHING hits a partial HugeTLB page after prior progress
(start > walk_start) with vec_len > 0, pagemap_scan_backout_range() drops
found_pages below max_pages and sets walk_end to start.  None of the
break conditions match, even though flushing vec_buf cannot resolve it.

The loop then drops and reacquires mmap_read_lock_killable(), runs
mmu_notifier_invalidate_range_start()/end() over [start, p.arg.end)
(invalidating KVM SPTEs), and re-walks the same entry under
i_mmap_lock_write() only to back out and break on walk_end =3D=3D walk_star=
t.

Returning a distinct stop code from pagemap_scan_hugetlb_entry() instead
of -ENOSPC would avoid the extra pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-sashiko-bu=
g-fixups-v1-0-8973fe8293d6@kernel.org?part=3D3

