Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56C2C606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 13:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSUsRs/o
Received: by kanga.kvack.org (Postfix)
	id 64DB16B00EF; Tue, 29 Dec 2026 08:03:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FEB26B05B0; Tue, 29 Dec 2026 08:03:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 515496B05B2; Tue, 29 Dec 2026 08:03:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 317EB6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:03:34 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B403A1C436E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:03:28 +0000 (UTC)
X-FDA: 85597036896.26.7470A48
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 1278F40014
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:03:26 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="MSUsRs/o";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of frederic@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=frederic@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798549407;
	b=Xn2HgjqSENmU1ziJFwqjPcK6GIGxI7hwZlwcMIi0hjnANUMHBZaBJoCFdtoAGt+mqzQxf+
	eopN+eQeAzWjvMUayWhm3HfU1Z5/UqCk57V6QtOa0fCuMSEEaZ1KOQnXMTkybmMHbbG2uq
	rgEUh+a5PvVzD44CUyBFMG6IlEyHuKU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798549407;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aOxHwcFB9zhDzGPhN6RobRvXKJ4fCEIwEorlqMNVX6w=;
	b=IvgU+fOny0Pa5ayexZyjKlGhnlpq5Z8JqhVcoWQSzoQgWK9EIVydFEoMSwNUsdBtt/D0yK
	NgYMbYqPVzzqPCoEnWlG+9yiDHbjQxuDgZSlfVGax0M8SED5olUZqWj682U+/iiOfAHyOs
	inhrcrLPmYhTpQvptpn4BZZmtgFYZGQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="MSUsRs/o";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of frederic@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=frederic@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89DBD60606;
	Tue, 29 Dec 2026 13:03:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB43A1F000DA;
	Tue, 29 Dec 2026 13:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549406;
	bh=aOxHwcFB9zhDzGPhN6RobRvXKJ4fCEIwEorlqMNVX6w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MSUsRs/oqvMxGeWFms4NM7ALJiKg+i0Ug8cjbCWa1JI2ZBuLlTXnUMrBL+LWfz6pH
	 jZarmmVIxwwBHGmMA1VYXgT8+GVffCsQO0GptQoAoPppYoo0Hfyqkzc6BDy0dn1ild
	 IuAVV4ekdDPx/n5ORnCuM/b1GZHJzfS66LotZNqV+HBIt29y5cnxKAzlItQGAHsYtG
	 okRF05009ClVBk3AJyxo/ESOYBdDrQJysS020nM7PdrNj0zjikntmar9r+VSuuzQbg
	 R8KRQqpm5ifVosjB4kNM3OyqvfNLGJiPLzfD6q+TXwpfVEJhLIYp8BPHAEMorNqYp0
	 PULbEJoSiYgFw==
Date: Tue, 29 Dec 2026 14:03:23 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@kernel.org>,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 2/4] sched/cputime: Flush pending vtime when TASK_DEAD
Message-ID: <azOvm3aeD5bNJ3sq@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-2-keisuke.nishimura@inria.fr>
 <sashiko-outbox-287366@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-287366@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1278F40014
X-Stat-Signature: cpfkhpe1su9ssy7isapz55cbbb4xiceo
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798549406-810689
X-HE-Meta: U2FsdGVkX1+rhBRpb2ePhhbEWrI1Qs7qIO/yqM3/1F2lVpzX5uTtRV9QXt7LSNm0LF5hi8HXupoZR0RePriqY5sJ64pakQt1gWitjPZqeeqKTf4Y6a9z3fAij3rKCsBqP90W6qRGTg8L55dN4Ek+gncYEht1orbdrPnFjgvHEnTMqr+sgub95vGoi5Cd2s8HWXZI1r/hkVyzx8nuB9+92QqUIndsxwwz/L1oV2j6Nz+2DE3mMjVN3HJVkzRoHTIq7xqIngBdY7Zkeu1lgjYBvXMSTSTkEABN0zGxEPxg6q9TueaLS8YU5Ga6uOjYOY2F90z2JAIUYhndWTjVwUSMnSLbPcgHppGNvQWg2M8Epy0ByyOrAKNph7q5Sj+JYK/246LmQvvc6wIVReJynPTUFLvrwmY+d5o/SA+dZLwo0bC7D+hTfJPBNL3kVqfMHmXdnx739JQ8P0rx7dR7ja3Wei/nCjz5XVYyy/quizwVVFXMf+Axk33HYxneFUWuCxlT/NIeemZJCXR3Sebhcf9twNhocWAWWFAulYNOscpbHFOfiU8OqXYk5O7Zca4ysbcxisG7bRoEb05hHCEmmDgM9lx1ZjMkVLVd9DPCz0tgQolvutMtcVINkYsHUZs2MIAPtfe7PQTqyFHH6ygMiXWAmj4qEhExV3CwzVVYpG1DOG0faCuXRvzd23HvmIK2aahNXKINjGJCpIVbfE+zzrI61uRtbVzeEw3BGAh504LCoFCUV68JonyNWKu7JAKoNiyRRQvl/dBRCKOqHQWhHX9UMWqHu8szW1NTzVzrNRu73ezSpVUYJglhib23Fc0aLv6M88gvdpRnkAq9EUKXWEzIDJNn2kuVHowRlSmqJoP2XM1tqGq77r9P8Rfl9P19IPvR7+2Q4tGwlbFlrEOFivG1BjK6Vfrj4Fbz0XQ0MuzgVshbUGZdSES/azpbKTEFr2ElMbsBipoNhiLBfV4IDp4
 qTkKDETZ
 gVhEJ5ZDvQ+9FQXMVH7sqlx+RApAOJTHWDLn6PTilidQ0eA00cRUK+7Wyi26VKjKqp1pLocAvKHFYml7OmVORNG5cXJxn1iO6t4c4E4nh97mIOkY9Mct/c4wUZ8ighiOYiFEESY0sJqF+45BZ2eFYs6QsREoeazZob971q0vesoXBWx3GW36ewXsNUZKi1/acmFUi5lPcP3nZiPhifOJpSSNFyw+vfqeG7opu630PYdiIy1KVG0CSFuddDgX19zB4ULMlgRgi2aMSIEUn5sw5PclJyShaGQcwei0kGG8m+8wCDOSZNvGtuX5nNPYjhWTMEDcKdvfYZMPzhKkgkJaeZQ3b1hhws8cML7fIZPUa/U7Nq/+VqlAPzE8tekUgD5+4PxdCeHcq9FmS9xp37J9u5YkQrBVxFUYxRj7F7jKCzobun/ySN63YF2f/EpvY1soJShP4sBZmoDcgdwUFwCEoIe6YiohJyby1UI96nw1hTi/DmwKyA4uO+dZXad2qih1WjHMoSmHesSpDlwYRLNQijxyisw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le Thu, Dec 24, 2026 at 01:20:04PM +0000, sashiko-bot@kernel.org a écrit :
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] sched/cputime: vtime_task_switch() skips TASK_DEAD flush on
>   non-vtime CPUs
> --
> 
> commit fb0df21b7c6d47ba637f0c494865e8fd52c0808d
> Author: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> 
> sched/cputime: Flush pending vtime when TASK_DEAD
> 
> This commit flushes pending user, system, and guest vtime in
> vtime_task_switch_generic() when switching out a TASK_DEAD task.
> 
> > diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> > index 17f3cbd5d403a..822c55a5e4a06 100644
> > --- a/kernel/sched/cputime.c
> > +++ b/kernel/sched/cputime.c
> > @@ -1001,6 +1001,23 @@ void vtime_task_switch_generic(struct task_struct *prev)
> >  		__vtime_account_idle(vtime);
> >  	else
> >  		__vtime_account_kernel(prev, vtime);
> > +
> > +	if (unlikely(READ_ONCE(prev->__state) == TASK_DEAD)) {
> > +		if (vtime->utime) {
> > +			account_user_time(prev, vtime->utime);
> > +			vtime->utime = 0;
> > +		}
> > +		if (vtime->stime) {
> > +			account_system_index_time(prev, vtime->stime,
> > +						  CPUTIME_SYSTEM);
> > +			vtime->stime = 0;
> > +		}
> > +		if (vtime->gtime) {
> > +			account_guest_time(prev, vtime->gtime);
> > +			vtime->gtime = 0;
> > +		}
> > +	}
> 
> [Severity: Medium]
> Does this miss flushing pending vtime when a task migrates from a nohz_full
> CPU to a housekeeping CPU before exiting?
> 
> vtime_task_switch() only calls vtime_task_switch_generic() when
> vtime_accounting_enabled_this_cpu() is true.  On housekeeping CPUs,
> tick_nohz_init() does not enable context tracking, so that check returns
> false.
> 
> If a task accumulates sub-tick vtime on a nohz_full CPU and later exits on a
> housekeeping CPU, finish_task_switch() -> vtime_task_switch() bypasses this
> flush and up to TICK_NSEC of pending vtime is lost.

Right.

-- 
Frederic Weisbecker
SUSE Labs

