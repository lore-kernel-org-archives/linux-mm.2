Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A05D4606A338
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lpo8Myqh
Received: by kanga.kvack.org (Postfix)
	id 94BBB6B05B3; Wed,  9 Dec 2026 10:14:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FB976B05B4; Wed,  9 Dec 2026 10:14:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 839016B05B7; Wed,  9 Dec 2026 10:14:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 61A6B6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:14:11 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 727CD1A0421
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:14:10 +0000 (UTC)
X-FDA: 85524790260.03.CECF29F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id CD43F20017
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:14:08 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lpo8Myqh;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796829248;
	b=5S/LDRp2lwDEVr0M0mqfWCL1et/m5OxpdTs9SuWclg+/9qDcQfPGMb8jDoiw4yNxveuRPj
	5bm/PLYLxhEbg18eqpZv18zYSdhDaaSoGQ1fHZU9qQdKR3qgaezI+z5hTxglXsreIOZAZp
	WBXyZ3bTKQUvECiVJecA4OPDFJZxk2A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796829248;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/XFRczIdH0G8AN7gPj5PFXHLnXVIDNVChBQzFQM2UPM=;
	b=kwAamROycu9gSEWmeoi2GUhgKu7/qjyiL8Dj/HezaNSDKhgCQ2RT/P//woYb7D103wtZev
	kGgGE+aU/t3rV6+jiNlxrII4MKgb+29cWS/HJAxzfjOJ4wZY+QnHAubvEo5OrNWDIj/oIa
	LZ2bTlvL6ZHXdS4Qs4p8Vxni02MjZcY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lpo8Myqh;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D37D622E1;
	Wed,  9 Dec 2026 15:14:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782781F00A04;
	Wed,  9 Dec 2026 15:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829248;
	bh=/XFRczIdH0G8AN7gPj5PFXHLnXVIDNVChBQzFQM2UPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lpo8MyqhivoB2CNuSXE253O/k4O4JBtaBDBD9c2XMqKlcu5HnJ1Cnh1A7R+0wJ5lw
	 uNgIDqbA8wTqDzCTu+Hqe7tB5m59QAxONymGwXXUM/jDuc/5L2WpH685qeSWXZSd/w
	 k6A7Y+/FvfONY7tNQDplkAYd8nblGfPnzCSzlzXnHVR2jXihTOR/tBr6V3zdNExsQY
	 AbskoGaXIUIvXRvPj0CYgJTd9cLRQDZoSOB+3ujojEinbYHYCLvYA2YtqFt5B5Xr0y
	 KUEK91W02h4+yEJWq6zLcYJDO8awSICuv+p54jNDksm5+N9WAyz6HCyiBclEsQm9RS
	 Y+oOARPPsqOkw==
Message-ID: <sashiko-outbox-259013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 10/26] lsm: add security_bprm_revalidate_files()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-10-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-10-c581732d7247@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:14:07 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CD43F20017
X-Rspam-User:
X-Stat-Signature: 6w5nebpfbmoo9wcuh5psuyfacms5ejyr
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796829248-727451
X-HE-Meta: U2FsdGVkX18bT5Sx6IqOkm73HXrvQYncWlSmjx7Ero8Ohj8aGqg0XAMvx2NTF2b9+mLKO7YbQx5MJiUvbwQDWN8Ok3z6fpX4Mci5UfMtHTwvY7igj3GOdxzVmTICQqYmg4bFGC6ghGtoEtpSAKjPZzbk1MMGVu9bt61oJiEsF4+/Sok/FH7Pew2oPhInGHKPhgfRlNTq9J+J+jKHi9Z+Z+2LEOJhi1aSpcPXO8XVfBdg+KmdOSswiPRo8mYu64icBJ4ZOoB2jLNgNTVKxYEU3zbVdp8FYTyAnIPj7Cf0jUvPkBF3Nbb0heTSJr9EKQ3thJLBxjzb4OfWNFjet/dKl1PU5QXApdkSERYRWpCSyTf+ncMs+DzyK7t74j/pj7iNOyDNcLDesC0Ou6pdWJI+GWB1hFZItw1OUTUKupxrShAKaX+81TSgsGnabKrRPvQNJ+3MUMbMHzHa//TMSqfPZ173jxoVcflTa4U/oCA3/lbEW5g+ZL/KaHSfgSBNcgTPCRrBJxS0om7ZStSbVf/KWHH22RvMTHYFmyKP6+/MxlCmIZOWlDZr2z5bTtbhjoffce74+Jw+WVYlbtj+2omAZqHbFclrgRdLpdG0kWMA8XF05rk0cfdYdXlIqgHESaOuoiBIoZvZp/a6RJps9RX0TN53RWqKQ1evHD7F3L2/Io5K35j+1wlHWf+XkHs03mONrNN24zc/MsgvBoBhSqffSQ1XqffsusP0ydpCUXu8OmhXDQTCU5tuvM7spA5QZAmzociWR2eIFR64z3KlAB28a7C37B/eYkPSW9PZ94uq+g+g6PZi0kEyVFKT6RCRtVqoEjv+gUecAPgfvVrhYIGTkuiJvZ7sjOxPTT02RaAoVaxlmIsKH93wMQAjTAftwKe6WSyn99dWrAkpjPsnIoOGsINlxLyKp6lM0ojNuZWiDVXWc/CTWUGA8veSKmUnqyErc3CQNpPm6zRQU5MdOxG
 +MQX9cAH
 kftfpvHPTyrZsHsf5xvfpqex26l/WF7jPbrXfXD9kRyGjP0l+p0SmeXJ+rLR1bUlKY0ScOtH9R16KJi5D6u4IUa1pXIACa2LjBwGrIFLE2vQKmn/JxWMw8cSN8D5VVTeFaSg8Zuztv0jpdjsHsTUawLII5cFRG+S8Qa4oAqB9dHgGZNbYi8imF7AN4yYtpsxpa707gX82uhKx4kpNpxG1qG2WOqDex2rEKGAyY6NQKTW3QUYa5eq3vQldXTVlBKx6ldtg6w8KyXPJIxPK2FJgtJoZWWcPk4PFK8lXWpwTxPvVEIqHajDQMmIrqVQv9MlPxO8NBsumoUBzb20DMjdR6meFAcsf/thvWMbH0WVf+YsHic5N4dRcPJDjsqGXYR1zUOOA6PUAyay/Tc/pqhN5sncXz1yPXAklr0SCWI2H/7eYf5axY1QiyrYKjiHlDvIRmaURnb1QZzynbJ2jZyT9wvkpdBDb6jrhw5UysqLZR1jo4ZwEwOn1ycBJD2f6LqCJgD+QnLWAInzFG5RL0isCYudlK+jsZP65HpNqe6mooXRmZznNZi7z7yE8HimlbQ0GDQceVjgp+XExnW67egURi+MJ3TEgGibfgx3ulSXX62t0L3AGz8w+PDn2KYpeseAoXnBmnddoqH9SoBCSBxggqipHvbWrbCa1K2Cfi3PtKK1wZ+HmBGLC5l+/3TOq0zvBZqFiUSN+uvyMZxt+9NancALwwCJGOsv4jmC3E+xsiRZUVp04dQKC2dZ0pNr44mECIWuIUiUUQ6PXx43K4R3KuvNBHHTGCdhl0qmFLw+m0s31v0ypJvfY9bTw3OdYOSteaS9QkTDKdaO0NzvWNP3Gx4eyow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lsm: commit message contradicts security_bprm_revalidate_files()
  tty contract
--

commit cadb1012ec23d08d0dca398b7f7b84a6534d7efa
Author: Christian Brauner <brauner@kernel.org>

lsm: add security_bprm_revalidate_files()

This commit adds the security_bprm_revalidate_files() LSM hook in
begin_new_exec() before exec_mmap() takes exec_update_lock, and moves the
task rename ahead of it while keeping PERF_RECORD_COMM after
perf_event_exec().

> SELinux and AppArmor revalidate the controlling terminal and the
> inherited files during exec when the security context changes. Files
> the new credentials aren't allowed to use are replaced with the null
> device or closed and a controlling terminal they aren't allowed to use
> is dropped. Currently, they do this from the bprm_committing_creds hook
> which begin_new_exec() calls with exec_update_lock held.

[ ... ]

> Add a new hook that is called after the close-on-exec files have been
> closed and right before exec_mmap() takes exec_update_lock. At that
> point we're past the point of no return, all other threads are gone and
> the file descriptor table isn't shared anymore. So nobody but the task
> itself can install new files or acquire a new controlling terminal until
> the new credentials are committed. And nothing between the new hook and
> the bprm_committing_creds hook touches the file descriptor table.

[Severity: Low]
Does the commit message contradict the contract of
security_bprm_revalidate_files() regarding the controlling terminal?

The kernel-doc in security/security.c forbids revalidating the controlling
tty in bprm_revalidate_files and directs LSMs to use bprm_committing_creds
instead, since begin_new_exec() calls flush_signal_handlers() only after
exec_mmap().

Clarifying that only open file descriptor revalidation moves to the new
hook while controlling terminal revalidation stays in bprm_committing_creds
would keep the commit log consistent with the hook contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D10

