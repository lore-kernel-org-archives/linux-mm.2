Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 723BF606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 18:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVZCh09t
Received: by kanga.kvack.org (Postfix)
	id 8E3146B00EF; Sat,  5 Dec 2026 13:42:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86C8D6B05B1; Sat,  5 Dec 2026 13:42:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75B726B05B2; Sat,  5 Dec 2026 13:42:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 46A376B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:42:25 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BEBF7160677
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:24 +0000 (UTC)
X-FDA: 85510799808.25.9ACEA99
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2AA8A4000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:23 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BVZCh09t;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796496143;
	b=b0vDfxxdfYUYMXn5uCLzH2bMI8N6c8CF/Lht6tECy5v4N1m34L7vJlxMnS1L954wMPx7QP
	nlnx9eLVnmyhPHeJahFT5JvNRqnIEjhnpmD2R8G6iUsTIjkxTa0TC2Ov7sIj/S0lnhqxR6
	SRKrmKpdAFFmVbiaIhHtnV1ueVM2eGs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796496143;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a6v6SatkjOioBS6Dep+D4z4v9wiZ+p4USQ1jqvjc+rI=;
	b=juSEHclhG1FIHrbeSbruQOw17raITRhHrUlb3asM6koCOIlzUfR1DIoxEf6+msw6skNWyI
	gff0l/+IWza0rY8RevNiMydfjT3O76rEsaHIxVKVwDsmBFNRSZ9PIJlbUhW2fyuwySoyQW
	TowNBEK5J2Vk4l3+BDBYvwdGFgQJoHg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BVZCh09t;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E9616118A;
	Sat,  5 Dec 2026 18:42:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51C621F00936;
	Sat,  5 Dec 2026 18:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496141;
	bh=a6v6SatkjOioBS6Dep+D4z4v9wiZ+p4USQ1jqvjc+rI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BVZCh09tOoBqy7PkdajDM5Vtx9kBqtvjDKQIvdmolM/bsG3PXAAEfYTcPbhdN5VGm
	 aofW0K8c57Rsjb6hcXVWtSJdS8XESAl3b9eFjoLkk8PD5xPt2z+d/Yf1I+H17AL4Z4
	 /aV0DLJ1OAP52pPAB3rv9Eom1ZCM/OhpgT/eckBW8klL6BhBSiyieyOfHRKMyRVMzT
	 izLg+x2W1X6Y9cEp8ocByK1l57Buc1tGP3ZAe3MXkkXZMoNQXBBDYhMn4YlpWshqVu
	 pGgA+L/iecIGE5b1A8dkGOkyiBy2B7rpdtRLSIeExWteRVkGkZbT68AuzJQ1aLg7La
	 z1hY2wAKdPIMA==
Message-ID: <sashiko-outbox-251802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/12] cgroup/freezer: don't update the frozen state
 of removed cgroups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261204184041.1489976-6-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-6-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 18:42:20 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 2AA8A4000C
X-Rspamd-Server: rspam03
X-Stat-Signature: z4wjtd9ao1ho8ukqetdcuuxm1pt4mrza
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796496143-655460
X-HE-Meta: U2FsdGVkX18rncIFwg3RFqc2y0vTALPJn4fkAADyuLhL//0vWtM1RoOb7cHSa4xypLjrSvg+oLgNJPifcAH80hpoti9Xq7nmLIe+JY2onI9r4LZzlsyzXqMAKzg7mCOQLrp4JXNs5CKcKQS0srd9l+2xodJ+sRwxiEixR4O3EcJiFSeGTaBgpgCYURY8iyL6hL2F6NHZKgheBF5jDW+yKMZxTZXwiwTE/bS20h1CjRHll6005MGoj6Hb8bV5n5vaGeTLtjg5J6lE0Ixz57dECJSlKwxmmbfG7h2PddKWptL5KDkx3dDTGYcMbyEG+1qI6eFNlbjd3LtZ0QMt9hnHuDFNGXFtrWkyVL7bjr6/QmZSMT6RHSEbRbs1TRxon2jV3RBenoSfestIwcO1TxNW7ruygAP8H4m+SDup1NlcmkA9matXBs9z+isHYySR2vWqMloHLGXvhmmgwG9QiX80ZQHboHoGveAj+vgvSqz4ar3nxMM7qwUljDYx2v1uLETJGbpW+Z9JbXDRyYL7MRSJT+G6r/D78RZDX4xfcMmV1J8aR9+8gIlK+bCTuGClUyoZ/Cey/xQ0GiHSSz70OmAnrwzavywkVYfWVUGnuNmM87Wnaeiv76i6uAEME5lWup6twSP0WW0D+jD1jT8zsGpOzukAy8K9jWUQdnOuSwaaOvbnVY3K+Xfmt+0qmHSkplh/sLYdWkyPp7r4Qqv30PqJCTSPNvxnJKjso/5YRE4BvsGNTRYAj+C+UR77P87nM+jrMvxODlDVG/DftlCFBhfaKxPJTtd57x8+4S2H2zWSPzxCJ9vA3Q8lH14/5+tzaeVFkSQ9nMeY8rK9fqTOw64upriWRgS85fkNNDkMaZMz5p0S+8zWTy4ucockfM4yab4VG8Sz0/ZDUc2BzZNHIAhH3Ew66To9ko5eUw57cft+9J+s1kVRYujZ7T7deKDkefB73ZakhBGVoM4FameNCaA
 DMmx+sSE
 571gpS+MpwdZxFxQ2MLtzyv/d9kjIo++j/aoiretU0xWzVbtViy9qnzw/vCYSI5ySMQy0GRf7GjPUlYkHa/1ekCFlejJURF4Od0Ju7VsPGKB5QOR9mb/m9bsc35Igh5ks78HJSubwFH5dXsDxTNDLXL4KP7wrnoWoFP7/fNYE4ELXqj84pk1AgIOQ6NOxng+JAnd4DkehGD4CuVAoGKhr4d3dt252gaB5nLvIvkKBb1mPWuKy91uT1XQnRlF+4BTKOs9bl/1OC7BhhKrrQhGzn/CpzrlnaUzDyDpL9UvsXK5o7YL8T58PJ+guMLdZ85D3wTFkzEriK7Lr0d28pNvAEo5sB8D/nElG162E/E6ka2czdyQkoilIZuHjtxTbS9fTbVg/N2S8Iobki2EuvWHHHTCHSPMTnMxEd1IKT65g6oQPsGmZ5Z2Ai9cycUPvz9sRlmRmi2ONqesqMn3rwWV0St3FuqgDzbsuzlt/mwK4kgBnIrIQ4iH5RukbdUStcmXKSz9oluQ7hHkB/Wp4GI5yNbQRcNMxUjjwXgwf3hYm7RdiLYUM3Mw3NDGYSwXHGClij6TqI03mM6XlPFuhi91KIJL3zl3EwYPXuTsdmcepenVHDkqxSWqYuviDWpKdG+X29s3P0Y5oGOQJ9WRqkjedKHjDEkWJ6VzCoUXjeRZ2mkbWreoxssjLfU9unXw1jajLwN2wpZgpP+mSC9iu7m/5OAQ4HJlC49wWZWYMOAd74eE5GsYB1AGtgAhDo7Pl8dhrmuP8yHSxHvjymnAY89+f5L7z7EjsAQEsWkPN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cgroup: unmarked css->flags writes race with READ_ONCE in
  cgroup_is_dead()
--

commit 21d3aff2251d5e17e40c0226f10d1d998fb6f9d1
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup/freezer: don't update the frozen state of removed cgroups

This commit moves the CSS_ONLINE clear and ancestor count updates in
cgroup_destroy_locked() into a single css_set_lock section, rechecks the
parent's frozen state, and makes cgroup_update_frozen() skip dead cgroups.
It also switches cgroup_is_dead() and the CSS_ONLINE clear to READ_ONCE()
and WRITE_ONCE().

> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index f38da8b810f10..29e4c5160c6a7 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -6441,25 +6441,17 @@ static int cgroup_destroy_locked(struct cgroup *c=
grp)
[ ... ]
>  	spin_lock_irq(&css_set_lock);
> +	WRITE_ONCE(cgrp->self.flags, cgrp->self.flags & ~CSS_ONLINE);
>  	list_for_each_entry(link, &cgrp->cset_links, cset_link)
>  		link->cset->dead =3D true;
[ ... ]
> +	/* @cgrp may have been the last unfrozen descendant of a freezing paren=
t */
> +	cgroup_update_frozen(parent);
>  	spin_unlock_irq(&css_set_lock);
> =20
> +	for_each_css(css, ssid, cgrp)
> +		kill_css_sync(css);
> +
> +	/* clear and remove @cgrp dir, @cgrp has an extra ref on its kn */
> +	css_clear_dir(&cgrp->self);

[Severity: Medium]
Does css_clear_dir() still race with READ_ONCE(cgrp->self.flags) in
cgroup_is_dead()?

Clearing CSS_ONLINE in cgroup_destroy_locked() already runs under
css_set_lock, so cgroup_update_frozen() cannot run concurrently with it.
After css_set_lock is released, css_clear_dir(&cgrp->self) updates
cgrp->self.flags with an unmarked write under cgroup_mutex alone:

CPU0 (rmdir)                       CPU1 (exiting task)
cgroup_destroy_locked()
  /* holds cgroup_mutex */
  spin_lock_irq(&css_set_lock)
  WRITE_ONCE(cgrp->self.flags, ...)
  spin_unlock_irq(&css_set_lock)
                                   do_cgroup_task_dead()
                                     spin_lock_irqsave(&css_set_lock, ...)
                                     cgroup_update_frozen()
                                       cgroup_is_dead()
  css_clear_dir(&cgrp->self)
    css->flags &=3D ~CSS_VISIBLE
                                         READ_ONCE(cgrp->self.flags)
                                           <-- data race

Under KCSAN, a READ_ONCE() racing with an unmarked write to the same word
is still a data race and triggers splats on the exiting-task-after-rmdir
path.  The other cgroup_mutex-only writers in css_populate_dir()
(CSS_VISIBLE) and css_release_work_fn() (CSS_RELEASED) are also unmarked.

Should all cgroup_mutex-only updates to css->flags use WRITE_ONCE()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204184041.1489=
976-1-shakeel.butt@linux.dev?part=3D5

