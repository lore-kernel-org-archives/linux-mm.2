Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0A58606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdwHXt72
Received: by kanga.kvack.org (Postfix)
	id C73DE6B05E8; Tue,  8 Dec 2026 10:07:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4AB66B05FB; Tue,  8 Dec 2026 10:07:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5FF66B05FC; Tue,  8 Dec 2026 10:07:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 92F206B05E8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:07:58 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 29E3F80CAB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:07:58 +0000 (UTC)
X-FDA: 85521145836.05.404C469
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8C90C40010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:07:56 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hdwHXt72;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742476;
	b=5NPmiZiubS7aO2W9gt3Op9gxpeVGXHnNadGk7TmMUHCEAnLmwQvAkFGyAOOa2Ow49DhSmF
	AcySXoZe1kkcqRPZ8psHJMAu9OrC+AIYERctNCs5fo27RntYW1SoJynidJyOdMuBHItzYj
	01kVNpVX1cYKXMMmDw9NGoGJt9ZhU8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742476;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/N2awOQRlhULcp7kUCtromAAmqFqdEv2xmESlnEClEs=;
	b=DeNRvXZEwigw963S1zcml+qjUtkBbEyGtUFup/CUwjSf2FXas1XltpbIj3ceWY2I174bqU
	4tXQcOhZP0peBnJRFNRsEFkYTNsiJwhjZTDRqZoFyda7uOn8IGIM3eTXmzxLPCvGxR08j8
	fmUlM9G9r9yae+nNIcWdlSRbtjnyMV8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hdwHXt72;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 27C11609F7;
	Tue,  8 Dec 2026 15:07:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F4E1F00936;
	Tue,  8 Dec 2026 15:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742475;
	bh=/N2awOQRlhULcp7kUCtromAAmqFqdEv2xmESlnEClEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hdwHXt72clZSRc8IRX9LNVRXLsfLIx0ApdYJKfA63GMW99iRWyCC9J+C7Qz0SHJgO
	 96kyrzovEgnCGp0B4XFHz4eptGbd6Z9DyyUQY9UmaX7iegPz1Yl089GTBUFGt94r3a
	 GUgN2FrIni9RmKRm+Kr/iqaP02ENdLP/asYZvbWL5ZstfH+waERVrPe21JGD0mSAbj
	 FExs5g1RSMAwZOiDkXZKS6EF2C44kdApx3546bhQ4nQnpw1DOuKbDJbYDZ1EqUKh2U
	 8IZJJFE17aDe/IQgOB/bB9WKcVg4t/X3TOlMMw0/IWRXc+mWijiRG0YsL7rvjXmNtE
	 APEBsaeUyfNYQ==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Tue,  8 Dec 2026 07:07:48 -0800
Message-ID: <20261208150748.95088-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2f96f0ea-07db-4019-9107-cb278e2a4c5f@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ugjptmkwspzizs15tw3a199a87o5jbef
X-Rspam-User:
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8C90C40010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796742476-127517
X-HE-Meta: U2FsdGVkX18RFcx6e5XaX9kY7AQUFq6Ligtl59T7uTt139nu1yW0Oe37uUkka+5orVnbO4RxDOQ8XuU09yYfy6QYhG8nU8O6KwmQdyDrJmH26HrkkAo1r56Uy2rsRWcZIgz+m3uBladibrAZvI1kF9/rWe7950FVQ9hjswylpjtKeunbuZlzBTLn6AaEGtl0hp5b4Oks/Z33ZeG1iQVd5Pfq2HztpVM5m80iRvqxm3HsyUckCGE7OuXwMpVdybfnSHF/+s7r0SRcAmQHA7cGgSQjyddiNDnaoGVEUcU4ouiKhZc882nTvxWMuE0NT3x9CFPvr0aq5L9UEO/EnybHRhUahRNZdLIry+72W+5AV0MQvJ3gavDXYJdtkwuDUgSNpNV0cnZ0FgZo2QI52wnKCXC2BRud5j1I+BHmKqegLM3jhT2pBh6QjiIKgp4i4Jc92BW/x0CMKKgmnEuZJ2RWWOiXAi1VSm1CCkh/NH5NTFqoQspYy5MTrB+M0DtTQu/vZ+6rpY5tpZjRyeKax7K+vYl8vPSsYocZE0cPpJ7VAuczXkG8dGXwhQgCXXIkwNDMMSjQZG0m6xIU70qgS+teyWoKDIf6zIlg+XZjsvPLO1/h1Qta4ZzcELKf/8Fv0gEGomeZq1MELqtGFTtG+iSz4QNaJQyKHMJEFm1ea1ifKfxSjz2oOstC2swHGDlXvwk36xtqmNuEWxKsW63h2JGw3Ekp9U0hbZB6RsoG1wKDNWldEJ3owe7ElfCxs73NPucpMYGFqaCojMXpM23rrD9YcAIHIGFby3Fe5d/u2l8fCGby6GnAGBHSk8Sk1323FmvMnpEFksN6MBmdEaqQsk5XlSAwv1lHy3UmNmpc63r/Hwaw6w8vYb9HZecr66QCSrz3HwSt5xn0GEyr5lVtvm6GuIxAl5uDO3ipCk4Ij37TevWtmN+xmg3luibPFkHCLOZvFTjBiviRzEJ2KJuS4ih
 DBEfCvpe
 tgDxrd/oPLQfwNhHpM8CjGTF+CqCywGbX87OMnmtmbTC1ZkhN4LYAAf6BHCoyqfqXUi6MnmhPEBzJ/UjOK2yqwrFLhxobhEZXMy10DhEoid2dx/rfBDGMxqwOMQKt3tlEpFNnMdNHxOFAi3iKr4m2VMuLCSZAfjmcs+yNziWZFGAWKBoR6nRkkZgK6vPkVtN8VuPGR+ZUX44TrJdUGIj5luCela6Uo4K+K85EeFr8Y4lUSTkaosKLNBQ8nJ8ImRvmpT3gNAu1ouBVykCAb/+3Ol7ZEmD4ui3N0LCebhwY1ECZBMgCZQMo16N3HI3RP+Or/5yP1I7BJOhRv+f0+gyfJh1g7xsezh2wd0YrOhzXj8m2/rWhfs45g8nFT5aCs6ZlcWVYyq8a6bQZlUwvnGdQRh0z4f1ZffNDO+SoAIgW1XVux4EQJHy2H7s2XRRwjLnUYTO7TQa+jrtu3wsOO8fdB8/1zb2qf14vIhinxNJmDhJCc2One931UvzZJL+KCSCXQqSi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 19:06:52 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi sashiko,
> 
> On Tue, Dec 8 2026 at 2:39:33 AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Low] selftests/damon: missing kdamonds.stop() on skip exit path in
> >   main()
> > - [Low] selftests/damon: early exit during sleep bypasses stats None
> >   skip in main()
> [...]
> > 
> > [Severity: Low]
> > Should this skip path call kdamonds.stop() before exiting?
> > 
> > Until proc.poll() reaps access_memory, damon_va_target_valid() still sees
> > the zombie via get_pid_task(), so kdamond can still be sleeping in
> > kdamond_usleep() when main() exits.  If the next test writes nr_kdamonds
> > before teardown finishes, damon_sysfs_kdamonds_add_dirs() returns -EBUSY.
> > 
> > Calling kdamonds.stop() synchronously waits for kdamond via
> > __damon_stop() -> kthread_stop_put() and is a safe no-op if kdamond has
> > already exited.
> > 
> >>      nr_tried_stats = [s.stats.nr_tried for s in schemes]
> >>      if nr_tried_stats[0] == 0 or nr_tried_stats[1] == 0:
> >>          print('scheme(s) are not tried')
> 
> It seems to me that it is not needed.  The loop only exits once
> proc.poll() has reaped access_memory, so kdamond stops on its own -- SJ
> said as much on v1 [1], since this is vaddr mode.  This test never calls
> kdamonds.stop() on any of its exit paths, so the skip path isn't doing
> anything new here.

I now think we should call kdamonds.stop() to avoid next test getting -EBUSY,
as Sashiko mentioned.  But that's not necessarily a part of this patch.  Let's
keep this patch as-is.  I will separately add kdamonds.stop().

> 
> > 
> > [Severity: Low]
> > Can an early access_memory exit during time.sleep(0.1) still bypass the
> > s.stats is None check and fail with exit(1)?
> > 
> > If access_memory is alive at the first proc.poll() and exits during the
> > 100 ms sleep, it stays an unreaped zombie until the next iteration.
> > kdamond remains running and update_schemes_stats() populates s.stats with
> > nr_tried set to 0, since age=[2, 2**64 - 1] needs at least 200 ms.
> > 
> > On the next iteration proc.poll() exits the loop, s.stats is not None, and
> > the nr_tried == 0 check fails the test instead of skipping.  Polling proc
> > after time.sleep(0.1) before update_schemes_stats(), or checking
> > proc.returncode != 0, would catch early exits during the sleep as well.
> > 
> 
> You're right, that window exists.  If access_memory dies during the
> first sleep, the zombie keeps the target valid, so
> update_schemes_stats() still succeeds and fills s.stats with nr_tried ==
> 0 -- and the test fails instead of skipping.  That said, this patch is
> only meant to fix the crash, and the nr_tried == 0 check was already
> there and is a real failure signal. Checking proc.returncode would cover
> this window, but that would tie the skip to access_memory again, which
> SJ asked to avoid on v1.  SJ, WDYT?

Let's keep this as-is.  We don't need to make this too complicated for such a
corner case.

> 
> [1] https://lore.kernel.org/all/20261206190025.87138-1-sj@kernel.org/
> 
> Thanks,
> Enze
> 


Thanks,
SJ

