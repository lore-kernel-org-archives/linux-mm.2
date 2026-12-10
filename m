Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01E94606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGzmqDNi
Received: by kanga.kvack.org (Postfix)
	id 0E1E66B08AC; Thu, 10 Dec 2026 11:56:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 093276B08D1; Thu, 10 Dec 2026 11:56:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F112E6B08D2; Thu, 10 Dec 2026 11:56:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CF89A6B08AC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:49 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 53184405B8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:56:49 +0000 (UTC)
X-FDA: 85528677738.02.2708B33
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9E8E8C000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:56:47 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KGzmqDNi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796921807;
	b=XjdwyABUt2LAXeD5F+ionoBJx1CXzMBE/GnnN7iZmbIRi08FMdLMPrtLvTQe/ugP8i9/oi
	z1AlOD9473AKT9c0eN+Htxm0AjcwJnse/ed3c8rshi1YAre9GluWDCTWKN7pt18AJhxxbW
	CSIF0umF8M9hmTZuILaogNsufA7wlmY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796921807;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=snBxAS7B/t2tSc6FPb9sWNI/rcQ7mN+2ztwJfFfZAUw=;
	b=dFA74NGlcrtP3xCDUNXX89sPv7FIqrPuTXS1AvBPXaPsDs1tPmtHgGXkHVtX2Qf3EsJfHQ
	nGLfvBxygfV+6C2Hmvs3hUeMPePAzXzlEpRG7NyknQwV/CKuznrYO9AnMG4kLbYbmImzHq
	74vFTdD6G7EBRZJ18gBYji0/k0PlmJ0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KGzmqDNi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F044143888;
	Thu, 10 Dec 2026 16:56:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3691F0092B;
	Thu, 10 Dec 2026 16:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921806;
	bh=snBxAS7B/t2tSc6FPb9sWNI/rcQ7mN+2ztwJfFfZAUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KGzmqDNiZFlxHjAUx+ccS+y3Ke4TZZGyDVJuKHbkltwRvw1DHNUo4TMZDY4BtFIm5
	 1A1BD3mexgIXXfMj5sGB1mD/6obVkuk9Srx6lmGUjInWWhvtB+NnylZzSeUzvtj7jl
	 y83eip2DGS0rNuuxPgQpAw9St9AuOZWxGrKz9gzNi5J8esjvp5vn7qwkTHUHDpFXPN
	 Uxtq7khJhf12bnfSYwMQMUPaQMJYodnpqKxehn49SuLaS54ZGIsC2w4Y/RbAHKcbdW
	 SdGJJYpkHOZK9smmVdTCTZlXU+8ROvlvip5DMMthOYzn4nlScMWyl0OOJg/SOHPOr3
	 p0I2uV1c640ng==
Message-ID: <sashiko-outbox-261681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/8] cgroup/freezer: keep the freezer state in
 cgroup->freezer.flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261209165525.3433580-9-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
 <20261209165525.3433580-9-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:56:45 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: iny1tw5scnhu8kn3aubycqto3rke5ukz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9E8E8C000E
X-HE-Tag: 1796921807-152744
X-HE-Meta: U2FsdGVkX18o51bUBm6WtfcjU9zF82MpDjprDDyWzrJ9AAX/0+6ahgEyJr+fw4cQFohR9W3TKyjzta8MxxXkOC2yn0s2399aUfgXJdouWAfasFq5EMfiPChJnFcQexqUNh1PNtexPIm8M33udj2+lyiFFBu3REro4VxKuikfCKVSYiUv01SJaW7lNIjeizg7Y8RfAn0vwZnzImBetIiYjqv+/spsh201V2Psq/haCeUiMfk+6GNf0BcrWOb05uNmdjboB31T2JvdfbTqtMqfDQ7Ph2kLkcm1TYlun9sggMAHiP+dbad/tEaVsVAnG06bvJLD+HIJ/Te8XviCVe7NCbho0vcyD1XyfQNOrPPImCs/aYYJ3p+0YpY81/fTJuGJDr4LZoliA93uaOXlgDHorJV3PWSc2lYYj310ol9aegy25Noq4JMr4LU5/2SXLyQWh5ItevELbudBVqibA5ZjeMGbcl1wEOZ6Ee1MxVY030hqxS99OYHfOyYSvbZ6QpiUM4T+IzxzKgzQI7mB0w51FIRfruvRlJTRQhsEp99PFL62Rp7tFVWCNqORVw+ONTpU4jp5+vilwbziSKudEhEsKl6ZEp0YWSp7d7YKui4vvs2voK06h1ig99dRS+r/B54eVvaNsifQtX0CWwSZ8i+xFiEgmspXg9vLzPZZxz5Vu+ohq1AMTa7CPIIj15KSF6c6ppTPbBzz0lMHCY28mwZEM9ANdvY5pOsS2x5exBT68dA5xNZmLrHgrXeGhA+ieqFe56OiNK2tylL4asztqIUny5nIeVJOWvOdI+urBygZbM6ueq3Mg9nJcEjCHEfVlJkSd7NibkmHNaW/PcAZx1clAu9fnWcLKweudVxjhZY0Xo8UknodYkgQL9lY6lfR+n++vCy95bQZ89SGo/nKagdMcY78f1y8LEur9A8xwJBmIiB3uWcascue/+qw8bhQ7hIwCrh/txkEu7jhfDtJ7zW
 DLbersj1
 aVqmi8sLdtMLKNdonmOnvGIA3p3uXZDmWe93qWyjMnInsa5kpC+y8J1iXtgFMTrBLlNdC5t6qJAjMwfOCjdkk+sGjsush+A+x8fSUJK405eNlGPejqV8k9TImjpIw/qyIgSC+oZ3A/DmIv3TEuvpXsZPQoFzRPyRdTZMnYJj1PwY9cjJCeHXtb0JGNQ0C2aTNk2efDYALZ2c6RxXZ2u0HBWzxgeOC/Ws4AinANDphHXis/T8ZxxiKS7NF/KuGneWDkRNXyi0tfpZ/jcjA1New/luBH89t0XTY/RprvuJl/HLJg6YWUF/7YAe0n53711Hzt6t+9JSaw9l9S1SZPUQC/RU0wrCU7CJpUpxUzBny8urE7XeazSgJK0BzwMKam7x1dnjpoO2H1nwynXTsq7OIpSbSUTyt5swbgZxQVX9VSseA23RMm79kNV0tlz68aKx5z+ucl/kzv3Xzcm3pzkTaDzx9ufFgrgRgaL1xzkynZRGBEULKNhTlcnec7wjH1Fm6TJVspakQ5nQRzEspdmqR9ZD6Nh4tBe75eSWu7trjLIingGME49dvk/W5pTqr+cvKVtkBiGYW74GsAdch2A+xopJkvp732v/lzEb484H5hPqA5/HJt7NCTRvCuZFAFkbB9qBPid1E1fniQ3JxSxrza3wdG+fqzK8Cw2ed3RO6JQA5NKjFNPHrpbpBk2VYLSpVU8VxcV/ELnorBiSlZclMPbnjms0Nhu/+iO/xpdccrwE/63uRWWYD8U7Hkg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cgroup/freezer: unmarked data race on cgrp->freezer.flags
--

commit 465a649a22a295f1b85227604ec291826ed1cbf9
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup/freezer: keep the freezer state in cgroup->freezer.flags

This commit consolidates the cgroup v2 freezer state from
cgroup->freezer.freeze, e_freeze, and cgroup->flags into a single
cgroup->freezer.flags field protected by css_set_lock.

> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index ef85b9cbcae94..14a5d7e83e037 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c

[ ... ]

> @@ -4038,7 +4042,7 @@ static int cgroup_core_local_stat_show(struct seq_f=
ile *seq, void *v)
>  		sequence =3D read_seqcount_begin(&cgrp->freezer.freeze_seq);
>  		freeze_time =3D cgrp->freezer.frozen_nsec;
>  		/* Add in current freezer interval if the cgroup is freezing. */
> -		if (test_bit(CGRP_FREEZE, &cgrp->flags))
> +		if (cgrp->freezer.flags & CGRP_FREEZING)
>  			freeze_time +=3D (ktime_get_ns() -
>  					cgrp->freezer.freeze_start_nsec);
>  	} while (read_seqcount_retry(&cgrp->freezer.freeze_seq, sequence));

[Severity: Low]
Does reading cgrp->freezer.flags here introduce an unmarked data race?

cgroup_core_local_stat_show() reads cgrp->freezer.flags without css_set_loc=
k,
relying on freeze_seq.  However, freeze_seq only wraps updates that change
the combined CGRP_FREEZING state.

Two writers under css_set_lock modify cgrp->freezer.flags outside
freeze_seq: cgroup_update_frozen_flag() toggles CGRP_FROZEN with |=3D and &=
=3D,
and cgroup_set_freezing() stores new flags when CGRP_FREEZING_SELF or
CGRP_FREEZING_PARENT changes without changing CGRP_FREEZING.

CPU0                                CPU1
cgroup_core_local_stat_show()       cgroup_update_frozen_flag()
  read_seqcount_begin(&freeze_seq)    /* holds css_set_lock, no freeze_seq =
*/
  cgrp->freezer.flags & ...           cgrp->freezer.flags |=3D CGRP_FROZEN;
                                        <-- unmarked data race
  read_seqcount_retry(&freeze_seq)

Because freeze_seq is untouched on those paths, read_seqcount_retry() does
not detect the concurrent write.  Under CONFIG_KCSAN_STRICT=3Dy, the compou=
nd
write in cgroup_update_frozen_flag() triggers a KCSAN data-race report when
cgroup.stat.local is read concurrently.

Using WRITE_ONCE() for cgrp->freezer.flags updates in
cgroup_update_frozen_flag() and cgroup_set_freezing(), and READ_ONCE() in
cgroup_core_local_stat_show() (and the other unlocked readers), would avoid
the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209165525.3433=
580-1-shakeel.butt@linux.dev?part=3D8

