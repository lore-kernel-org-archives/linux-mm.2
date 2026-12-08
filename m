Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C53D606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mk552Iu0
Received: by kanga.kvack.org (Postfix)
	id 37F9A6B00EF; Mon,  7 Dec 2026 20:08:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 32F686B05B0; Mon,  7 Dec 2026 20:08:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 246416B05B1; Mon,  7 Dec 2026 20:08:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BBAE36B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:08:14 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4D817C0B3B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:08:14 +0000 (UTC)
X-FDA: 85519029708.07.D19C49E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9F56A140003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:08:12 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mk552Iu0;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796692092;
	b=5FVTifMQ05eN0jp+LvppbJvrGAkeQovpWe4kH1FZAZKHa4WrUWIRRWwJPq0tQQK98w9/Vt
	r5gjlHAgM682p8B90YLYvAh0FlMZU2qMizPWwXQeanYRuis4FgUzmvWFQd9qFOnJa64mhr
	85yMCyw389lQ0wCAI1i2VzpnIXHRnJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796692092;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2sNY4Mmd4s22o95gkgy2pk2niFBJPELMBv4unw0rTMo=;
	b=IS35zVKkn2bUII3AsbyMV8J/vRvCQyBQoWcLlJ1zfkedGkV33gW3MWlvN4ifkCZgJTBrEM
	1mGYWcoVCM5rh0PWBxswRk6h6zUYdyE5/uMPhHQHw3rhRnAYO88PFqtEgD0/xG75dctgLB
	HU4iOA6Tzwnw4EUHQFaITelJbXnY0dA=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mk552Iu0;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83DD845140;
	Tue,  8 Dec 2026 01:08:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4F51F0092B;
	Tue,  8 Dec 2026 01:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692091;
	bh=2sNY4Mmd4s22o95gkgy2pk2niFBJPELMBv4unw0rTMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mk552Iu0opEhuFBxJsVeh0us1isF1ZvFRM8bcEsGyCZ0eSnH3ZOdr1UAshMqz9RE5
	 NpzuZFvlUZSmtZLgVsxl2yxJPvYrDsnQgsJtd5KYWBt1c55HqefUp4x4dKnU++M9II
	 VqtFnGOnGz2ZSFCNvvxiUFG52nSsF3hk14vbESbrSKn4zlOXrcoGSqz4gIqqxggxlT
	 BdoaGAsFCRcxdooNJEiYDhZXvi3jIMfRLRVBcUJyh34upBDZlpGPWz+1OiST2rbsC/
	 2lISt3B/tWuUtgpFrtrClg8DZbF8ZfSa5qirvG3QDM4CwPl2nlWEN3I8vDloY1bmjD
	 uZ89gcQ2euQfg==
Message-ID: <sashiko-outbox-255510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 19/21] proc: call task_vsize() without
 exec_update_lock held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-19-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-19-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 01:08:10 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9F56A140003
X-Rspam-User:
X-Stat-Signature: kq53bf8bpepe3wia9zmohc4iqfsx199r
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796692092-642684
X-HE-Meta: U2FsdGVkX18p6TP2dhEbQIlppXCG+q+QF2OnKNVxPaULBy3zbpzZ0q+lId9Je77lmN+X1vMshqShY3gNYNy07jQRsz/DqNVYRuTqrIdZX3ofTPtO2bBaUif9+5JnXpwuXPIFR321K9xC+llS415reGfYCZLTGzfnsoQLrOWqpihfzwmf/wm5ttpGvlWpHxAVepxxFFJ6ttheNam+W+EEsWB6qv9FKE4aE7Ef7vKK+7v3MFCvRAy/7ztoDA6ocWpFCCOx4pZo3lukcXRelJZkqTkPH5cS/fIL7v3sceH+ztgTRbLqqkU12wdR9O17RWMHMAQZoxcz2YqEjkJccVQLAmeYaXw1Q84dmOXcU5GVftnq97SB/svjqtgQL3V0Fm66IMq55rFNQ+IaS29Qgds6w9WlVMaRnITgNnBMBCkjoGT8ntboyASWVkFk6bBLCWt6nzYJS3unOR99CDGUMkdXcCDU/MgN3KD22/cbF9WcGyxGzC+e7B24HGqxGZ5LrzgEfCM1TYsdedRvPFux1Axn7EnndiU0ABNaOHck0BrAv0mxT4x6am5rfmIYAlhYpTnfXzNf9qpfUcKfEL/Lh/XbT1LA4wrj3YIPLbo22OpugCEIJbw7A5EOvrlmTSxVONf2ZQdJuxdBIOCmLiRPfY66/jFhPtT203Nbak/CyZAoYv7sPi9xoljBNxwj171V6ky1M5swzj59KsE+7A/3LpjuWgIf4V1KxeTAsgIqM9EPS0IBsb1mrp0mNsCrjXHCWIzVIKd/r13m8UW1vU/tV5cZZg6EYHxL6kEabZYFYLyLAOFWeHOKrXMHw3SbheUyJVeQTOw47dnAp27BtP+KDQL9rue6ZA1YjKhQBXy/Wu3rhddz7Mv6TttH60T9uzc8QIbwhZXThxxe5UkMbHT01Oh8ds0s9UcVSLDarTOkarvd3us6xw55oYTyvMuwiPULBhuUQusGsw1IdNoMMK18GGJ
 zzja+kMY
 qCNbHfewjCx/SSHqJBNmny5jqx+H51+I9qYdubGmu8nAAQ3J9WWtx7e6+eb5xLoNCBuxhWftc++EbqEmDfUpUUpMyl4abbouW/OPGl37jdHvhUI10NgF/BnCs9x3YXgfd9Uq5Phgow2JdTOSVSxHuLJCzyvjBs+41Tt17+I9WGI6lg9sfCaQOgC5FTJ+veEyeVW1KroJjI2AbMKOqQ1exeCZaGcXKqAAbM9Mvi0wBu0DDBZeF1UcubQgKXzR+YVRnbjtNIJFhlWsmmqim4/CiEtXf0iVypyACvgYJoy8MDYTaS3CdmeYvuGrQdy6iLyLvfG4OShSnKmyoQP10N7HIbncAaujUalflLqgk3w8aijOZV0QXyknspXQ8amF6VNka8ndcz57q4sC1JMVHrm8RS6tZxFfRnsTENyMS1OMWrpj6tUPFuuQDa5eQm8QXWDJZhHeANOcUgjNw1xwp84sMIf0cu3/stK2hmqy1JYmWKsDkzuvRkGRJTuedLwB2BsRkMllkTHT0uCo3g8xxU/JpCy6++9v9IqXR1T3c17wiX8k5y53PfxLFBJVkK5k+6T2QaDXklpuLqdJkt5PXVWOLilRYaiHBcYyv4O+XYEVm2UujfKz/c+kAdEOVkoZFCnsH3DajKmSIU1zE6YQf93a6AMo+qigSAXwPK+tvG44HBIbv2bzX5hAuBpHSvl78Stbk9Rq4HnGZhzXxtnnUGLM6bIHHzv1KVOuxqPiiut+f3eOzNa/ayQWZ3bVB9jXZHUy+BKx7L5w3KQkz+cZtKhjZQiR2X4yVEtpzMdSFQswPY0EXf3rw2JmPRRECcE8LZVLFInAwMzTSj94fogzFf+lVkKyCWTCI2ZKtTCKsWt1Uj6K1G/Q=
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
- [Low] proc: missing Fixes trailer for commit 6650527444da in
  do_task_stat()
--

commit c3e8549b61953201fad99f575b53acfac321f8a8
Author: Christian Brauner <brauner@kernel.org>

> proc: call task_vsize() without exec_update_lock held
>
> Since commit 6650527444da ("proc: protect ptrace_may_access() with
> exec_update_lock (part 1)") do_task_stat() holds the exec_update_lock of
> the task from the access check until the last field is printed. In
> between it calls task_vsize() and without an MMU that takes the mmap
> lock to add up the vmas:
>
>   locks held by stat-reader/46:
>    #0: (&p->lock){+.+.}-{4:4}, at: seq_read_iter+0x38/0x32a
>    #1: (&sig->exec_update_lock){++++}-{4:4}, at: do_task_stat+0x50/0xd04
>    #2: (&mm->mmap_lock){++++}-{4:4}, at: task_vsize+0x5e/0xd2
>
> So a read of /proc/<pid>/stat waits for the mmap lock with
> exec_update_lock held. And without an MMU the mmap lock can be held for
> a long time. A private mapping of a file is read into memory with it
> held for writing:
>
>   locks held by holder/47:
>    #0: (&mm->mmap_lock){++++}-{4:4}, at: vm_mmap_pgoff+0x56/0x136
>    #1: (nommu_region_sem){+.+.}-{4:4}, at: do_mmap+0x21e/0xb02
>    #2: (&sb->s_type->i_mutex_key#7){.+.+}-{4:4}, at: blkdev_read_iter+0xa=
6/0x1c0
>
> The lock is only needed for the access check and for what is read from
> the task depending on it. The mm is pinned and everything else is shown
> to everyone anyway. So drop the lock once that is done and call
> task_vsize() afterwards.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

[Severity: Low]
This fixes a lock-scope regression from a commit marked for stable.
Should this include:

  Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_=
lock (part 1)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D19

