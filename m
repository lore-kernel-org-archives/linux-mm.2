Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97D6E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3gvu4DT
Received: by kanga.kvack.org (Postfix)
	id 4B5EE6B05B4; Thu,  3 Dec 2026 15:02:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 48DE86B05BB; Thu,  3 Dec 2026 15:02:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A3666B05BC; Thu,  3 Dec 2026 15:02:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0C0956B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:02:04 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7FB3616012E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:02:03 +0000 (UTC)
X-FDA: 85503742926.20.774BB11
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id A0298A0021
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:02:01 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d3gvu4DT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of "SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796328121;
	b=fdTZeaCu+cZMW5XxERaUm5x1YkHo+QqmThB4Ht/c1NjIsnlQOfBC5P8ZgasUtc5wTVrrTP
	G6z2qr2l51t1w50lZrVkh8QAksRsVSLcoK7oLyJP3bfUm4UkAx7OvJ7o9MvsLdmFJGdeUR
	a/XMgdE7q+8Panj6SQvmQzRyC0KDDLo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796328121;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2ccKFdmnYL99nRh8etqSmqB96cXxPTKHJcnK1NW8V60=;
	b=On+pXQGO6rW444FgM3+r4PZYOYF/OQmr+xxHy8OsO3oAnMNTrF/DMsxTFm7/UmaEv9+yRE
	xkvY0wfSHCHLdGh7jo2wHhOopJgbMAtgnG6m+uV2l+DPcjQosoY1mUNAdwCcThMZXaEgR6
	MOngT0cv7NCqzvY6iG8nRkX1bvBvwhw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d3gvu4DT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of "SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 103866011C;
	Thu,  3 Dec 2026 20:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C1E1F000C2;
	Thu,  3 Dec 2026 20:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328120;
	bh=2ccKFdmnYL99nRh8etqSmqB96cXxPTKHJcnK1NW8V60=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=d3gvu4DTAURXM29EF5vTOi7b0Yxt22UdT7V9Atu1QuRWirHlquCOWHxpUAE6scndG
	 FxXBtyzwhVpCTKQMgGkwLQVLLrhubsCWZ8dGOSEShb/JbyEHCMs3KR6NWlJvUkUo7F
	 +Y8SpfIcW7GzkapAwjp0ugbsZrmxLxMwXlzhcQKIW7r2fMcSskDSJ5hp43kQTNSEIr
	 +CvOUnnopmmW7Bd/+V8jDBMac690QVsecxVmesHIQDYuk7y6Aja0D5ymsFDtbP1OlK
	 RBstXINCi+IE0gXDkcR4p/4wS/1KM+uUUGT599keC+uTcgrmFY9nWT/x61Vf3tzZ+N
	 bGPHmc96S65aw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 79387CE06FB; Thu,  3 Dec 2026 12:02:00 -0800 (PST)
Date: Thu, 3 Dec 2026 12:02:00 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axGw2wieU-VXyFdF@tiehlicka>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: gue3fz1wtjiuzozqxyhqctwwkui6e75a
X-Rspam-User:
X-Rspamd-Queue-Id: A0298A0021
X-HE-Tag: 1796328121-604093
X-HE-Meta: U2FsdGVkX1+tf2iGrnnt/z/byLpi72l7CYVEX6sXWGoDHIBTqg/4VwcvT33TdNj69rZ21hpMFB0YpGVZKSDfT53Fv3DN76MNrVBj8ZbsYkxBxQUyFMroI0Iv+d+KiSxxFuvm9GUI/fQrEVpnED02RkUchZ8XDTJ+hi4AvdANGHqhLet+U6R9TaARqbewFVOO3IVj06NhHEZtT5oMYZHPyRLmx+vcI21oToY+mwDaPu5Y1pVfslYPLUhmobq5KVpggM4kwo+M41TTW2Hl/oS1EytKSU1X81cuoCusi7SsoLtTJ5kz83awiaoWmd+t9t4dKGPoRrb6QEw46a1lQF2hsR0C+NKsnaKm5kndPfQ/klSeRXn41mjp/67gHtdcOCcIFSMma7lmAyhcWOTo+IJ23IChxH9ASewiQXuz7fFL5aHsVLITCns7uSIcN+TrQEX+vWPHmzHm+HSPbvdL8uYxWK8u7B2R/dJ7PSBm/QmJEsqLztIdoZqokFVxZBUDE5gy5nskqYovd/jy+v0HL+1D0yBTGmLTTfA7XhG8G984oiPfy7gMPf6O3oMX/wsMVahiBLIwS0d6NYR9kb6lPXRsm584im8fRgLpDXavfJJNwwfB2ZK2qBKsC5Ega9S0N+2LncHhCceBavsHKDv8lOAa6c3VtRiEEC2CDWDxAJ0N9X1nwUnfc29VBeQzMGY2k/o9PGhfKFmPQVewwsW6sP++5HI2Ao5FOpxpsrnA+6Zv6LM0Nkd6x7P9jDH3iOCcntXeZcTnm8UjPzU/PjFyiWV5AlvNBFiRXGfgFfPDAlciYmnOzM+UMfWBVpALYGYYqYwi2vk8a9/bgZ0IQBtkVkbdMo7HhWK8+dOiRemxfw+i4BXTLpUPdjoOvxA9SvjFqiVnAsQMau1d+/vrFXYp3sifymMB5xnz5o97dwxJuW8c3RB8e3LEDhUN0IogVgcf8dSm++uw5v4PtWvcexjE+zD
 FwpMHB0N
 je7jkh7G94alkzEmLBgH5nEMJkXhUpITE0+iBZrctZFvUzlECIu8fjag6L3NN9Gee7gtslusowiKnNwXW5nSilFyHZdKSd7pEHHvlvoSw9otn4QBsR4SEoV2aaJGY3DzOS0yJjk1Bt8lVMbzKVJCdfLiA1b4Oj3NieQuyqgM7j/T9gCP8Q9LFR791S6iVmyDLnAi6s4pVSQkCYGthSVJlJ+MoqJJLbCMNPnk7B+aKxDSj20MRh2qg6Lbm1qktZMr1VV7WkZdlRD1lWXhsl0D99UkmqG7de3T5tmAjqrvm9q9dg9dGc8pV8LhWPzPfcS4X5XB5WcapKQuIXmo/3yNigkV8isVnLnGXDKokof0YD8NAQ5TMkyKwnQ6N2Mooy3GxtJ5k7SeGcVb+0CblhVI9Baoqq7ahrISo3hOzPMYVxak/cIC/UJHlA4cKty2dLbmQdw5aG9P2Xdd8AMvkVD4x9Lo/NCPAgZsEQHOZrhj+dtN1Dj7+1HwIxSPy3qSRwwXRyK/2+yd+mWyuHDV9Q4tCQ6NWhE25HKWj8KskNeSlfAwXGADyuEtWWVPNEDSvfeeVvjJh6ZCmkBD964adbtf3tjOYMDu+Rzq2yVj9A/yclO6oiqirhWGriFWwzsrkSFn/MVNXB6x7zxo3QSfvgVgTCjqx/u1o3/b4w5sbGxfvlwcbc1kSmOq9cSePG1V4Y0BcIKQVQIy/VKVknui8K8BiWXzLJAcqX3dbfWBC+TchglNSmYPu2Le6K1NNvJXaKB6DeUJIZzEHC2TRSKUkHxocsghZgLreXevX3maYpygRa3YWue+LjJxPXI4tL2odZ2N9Mi+nb6e64xkQa5z72Bz81P9a4SOvYfI95dZwTj70vL4lJYKpeb5VVYqOZZdRkEcMwUX8s9C2zIV/cBaH2yQ+vBne6OIklJIjw5Ks
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:11:39PM +0100, Michal Hocko wrote:
> On Thu 03-12-26 09:39:53, Paul E. McKenney wrote:
> [...]
> > > And this is a super sensitive point - will this always result in forward
> > > progress? Could it be significantly delayed?
> > 
> > Normal grace period latencies tend to be in the tens or hundreds of
> > milliseconds.  And RCU CPU stall warnings happen when a given grace period
> > extends for more than 21 *seconds*, so long RCU grace periods can happen.
> > On the other hand, grace periods this long are (and should be) treated
> > as bugs.
> 
> Yes, I guess it is expected that this can take a long time. And this
> particular patch adds it to two places: 
> 	- exit_mmap for an oom_victim
> 	- oom_reaper
> 
> The former is dying and if that takes longer while it is guaranteed to
> release its own memory from page tables which are freed through RCU then
> this is good. We do not even need a guarantee of a fwd progress here.
> 
> The latter is more sensitive as it needs the guarantee of fwd progress. 
> Although it doesn't hold any locks explicitly it ensures that the
> currently selected oom victims will be torn down - either through them
> exiting or remotely through the reaper. In either case they are declared
> MMF_OOM_SKIP in the end.
> If that takes longer then still not anything really earth shattering as
> long as this cannot block for unbound amount of time.

OK, good to know!

> > > Are there any lock dependencies that could be problematic?
> > 
> > Given that you are asking this, I am assuming that if this rcu_barrier()
> > gets stuck, reclaim also gets stuck.
> > 
> > You are not allowed to acquire sleeplocks in RCU callback functions,
> > and you are not allowed to hold spinlocks across an rcu_barrier(), so
> > at a high level, no.
> 
> Thanks for the confirmation. That was my understanding.
> 
> > One theoretical problem would be if RCU allocated
> > memory while doing a grace period, and the call to rcu_barrier() blocked
> > the grace period that its callback functions were in turn waiting on.
> > And there might be something like this that could happen when a CPU
> > was coming online for the very first time, especially if that CPU was
> > a rcu_nocbs CPU, which needs kthreads to be created.
> > 
> > No locks involved, but self-deadlock nevertheless.
> 
> Could you clarify a bit please? So this would be possible only during
> early boot while hitting OOM because RCU internals would be blocked on
> the memory allocation which cannot be resolved?

Also when bringing a CPU online during runtime, potentially.  There are
some oddball configurations that bring up only some of the CPUs initially,
and bring up the rest later.  One way to do this is to have qemu and
the kernel have different ideas about the number of CPUs that exist.

And yes, my concern is that RCU grace periods are blocked on reclaim
while reclaim blocks on an RCU grace period.  But maybe this code is
guaranteed to run in its own kthreads or similar?

Either way, I freely confess that I have not traced out an actual
failure scenario.

> > So maybe make that rcu_barrier() execute asynchronously?
> 
> Well the thing is that we need to use it to order MMF_OOM_SKIP setting
> in the oom_reaper case.

OK, that would rule out asynchrony.  ;-)

> > And/or do a
> > synchronize_rcu_expedited(), also asynchronously?
> 
> As this is mostly a best effort to ensure a lot of memory is not sitting
> to be freed in rcu callbacks then I would much rather just drop the
> rcu_barrier from oom_reap_task.

The main advantage of doing an rcu_barrier() would be in kernels built
with CONFIG_RCU_LAZY=y, in which case rcu_barrier() would "motivate"
lazy callbacks, potentially large numbers of them.

On the other hand, RCU does a shrinker_register() in that case, so
maybe those lazy callbacks are already covered.

							Thanx, Paul

