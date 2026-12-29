Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38A35606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 15:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K475QzKM
Received: by kanga.kvack.org (Postfix)
	id 3A84A6B05B2; Tue, 29 Dec 2026 10:17:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3595F6B05B4; Tue, 29 Dec 2026 10:17:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2706D6B05B5; Tue, 29 Dec 2026 10:17:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 00AAB6B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:17:51 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 73F244020B
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:17:51 +0000 (UTC)
X-FDA: 85597375542.14.1BADC16
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id C3AD940007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:17:49 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K475QzKM;
	spf=pass (imf27.hostedemail.com: domain of frederic@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=frederic@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798557469;
	b=Co+smMmh6Q6KW5Vc9FUcJ18Vn7/0KgnN5YA9bPFfsfoOsm7FaNXegY7GTnQXvZxCD2X9Wh
	eqdg7oc6qwkayvZZETTP1VAj4Ouap4P94XPWPqhocHqMjtIzLVYqmy3tcOyVoKLAedhePK
	0ZwELQYOUZqZXqjkkCqTeclRTCmDksQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798557469;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cAiBr4W8t8OWDgAEErLh/QW1Z7wqrho9Xvunb15ktwo=;
	b=sfpddp/h4HgqDBpJM7KeiP6XepCC/vVI6r62Zw5mCPMNqb5Z76+rdkQA3xacYp4ui+drdh
	6EGHaWZ89NQjfv4GUgaQROPJMuZOsWLYhB0HTLA0btkCwn1qS0GSVohIiSW7U967/5HijH
	nSjwI5lqFwEmTQwILoC04SHQjf8GCJU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K475QzKM;
	spf=pass (imf27.hostedemail.com: domain of frederic@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=frederic@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A01C6149D;
	Tue, 29 Dec 2026 15:17:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C4931F000DA;
	Tue, 29 Dec 2026 15:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557468;
	bh=cAiBr4W8t8OWDgAEErLh/QW1Z7wqrho9Xvunb15ktwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K475QzKMM5ryvYZwyBG9w1GbL3RnYHx7wOf5WGvYylUCw3Vj1YwZ5npb66yuiy8oN
	 G5wXExPAHoKHC9NPWfDxVHJsUxzKleJvB0cgHv+EJfdzJ6lu5Acpm3Ile14slWszli
	 7OHqh+5vy5e5/MbRMtNEbuvzNhzmL8KoiZgiWzCej3MXnIug4qg5SVIilHHTjNY6bv
	 0kFuZfyfFTrUcDIaV6Cstoab29Cva6dwnMkpuGZSB00DPC4fT4t+HMuo89fK4UOcvu
	 3aWtunGoFnN6Xxb93xN0eZblc/50RvR+iaw4sbrJkFpATVN/8p7gcJI/dB7YcVRxsN
	 jDpOc7kHKhIgg==
Date: Tue, 29 Dec 2026 16:17:46 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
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
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 3/4] sched/cputime: Flush pending user and guest vtime
 at exit
Message-ID: <azPPGkCFnL_AXpzE@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-3-keisuke.nishimura@inria.fr>
 <ayv_8S2TCUD67xbA@localhost.localdomain>
 <ceefbddb-50b1-4b62-b6f7-b7182b3bd539@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ceefbddb-50b1-4b62-b6f7-b7182b3bd539@inria.fr>
X-Stat-Signature: t3e18m3zieccga7mne7zizjckk3c63np
X-Rspam-User:
X-Rspamd-Queue-Id: C3AD940007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798557469-973633
X-HE-Meta: U2FsdGVkX1/J1M4LaqjgzbHssm4IFU44PdsGBLzELF5FUHSeaQmYJ3svr2U1GPeutswynRiftil9zZBiFys8axBysZUJwfxQhXRiPkAyzzB07mNF7MyhIM68DL1bqQiH5pbgBhjtmxGiD7pPyVq8gpIINf31VGOIu8YftDEUBzp+5lFqi64UlBWeVck9FtCuLdGMlxQMMrpofNR9Yyxr/5lNcfYdJrH/sh9bcF5eyKX6jXHZI29PMrm/ldqzy4mKYfDV/0dFO6LZM4J36cclZ8UQW2R14oVpk+2vzkxaxHwUx6IDJM5inrwO/lZ5HepvxFdU1IzL+pt5i7m9AoOTY9Qz92SgW0dyjCZIiNx55cPlQ2/h6FAH0V+IQhyK7MAeUox6oLNhPsqzjWmaGRICt8CGEbUFl419Rhel4WT9PofHjchJM6PA0XkxH2ti7ruB1+cgoeIzIGVBYC7CdZo5LWoivSIl2M4o7ANE7fAgAsWnx6MAiPR/CCppXI3t+0Km9LjIFAFhxujAyGM7+Cq19caWkkPLbqsOLrAv2Sr9H65+GAoDj1b89JuTnq6bTRc4iydNBIWAEoFADzqoN7oNUP3JbFHRz+gAnA0nldcj4Anaw7Mou73ArnQob2so58Zk03UnwfYWhP4zIV4z2ntep/yjyGuRNN7KhRM3t5AEHXiUyDp7BJaFdCcTTCdyvEdbwZmUDsu9aT6rLOB14SHIS+BsEtRViag2fdLdjfVmUdqqlN/41eW7vLe9hlV5q8d5uMFWJxOSJ+wBVnyxUS7/qicrdxEMDydveCrIAtmIB0snnq9GopRdfqIYl52+1BcABrYWstA8WHs6FZxOTGOdkwx0Qr4b0SbQS+YWPCuhu7Kw2ss7coMay9DhwjZm2AqZpKSvc9hy6qtShYCooDqmcEBojrCVcXta+x27kVej/QtYrtLEe2MWDolSrs/JZVbkhjeiUNG/bDReFQCgB5y
 L4mh9vWs
 BvrlDr/7X1oAMYhvog2yoriCmOFHTnut1+7CLevjL2U3ssCS4LDoVvQk+c9wP6rBOTFQ83DJmeLPCAISg96qLI1m0mF5uv1f1C3UhRArZK/g6XJZftbVUcnvms7sLdLkPYdwAH7jVcEiXNcAWqD/vzHjJI7y5JGsRe3xPIfen57ytgtQ/4d4b/aaMqxUEt8xzIcrt5qiuKZf4ncutDGGNibNiAA7jLU3o2uHwJVGDOyg7RWdA4xk03obmsALebhRZBJr7HtEIXO1kxFIbIVY+z1bjRHSvHTKwVocvgLm/5+flmxjtm9MJdgfC6YfEaxLOq1DuRPOysBybSQ5XPfGhUUPdrUKAGGxOtQITn1ARZaiWCmOeKv5G+Rsrhf+1njSg5GlQuFRsPgD9U0cQ7lKJFN5F/JtCjh0ZnW9qevC4+D45plJ9WrAqLiVS89HXYcS7V0y8drx8NFR30SgEfl8RF+kAAw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le Thu, Dec 24, 2026 at 05:23:21AM +0100, Keisuke Nishimura a écrit :
> 
> Thanks, I like this approach.
> 
> My concern is that it could extend an existing double-accounting bug: when a
> process-wide POSIX CPU timer starts, cputime_atomic is synchronized with
> thread_group_cputime(), which includes pending vtime. When the accumulated
> vtime reaches TICK_NSEC, the flush adds the already counted time to
> cputime_atomic again. Currently, this only affects pending time included for
> the current vtime state of running tasks. With this change, it would also
> affect VTIME_INACTIVE tasks and pending time from other states.
> 
> I plan to send a fix for the root cause (probably early next year). I will
> include your change in that version.

Ok.

> Also,  maybe utime should include vtime->gtime?
> 
>     *utime = t->utime + vtime->utime + vtime->gtime;

Looks like it yes :-)

-- 
Frederic Weisbecker
SUSE Labs

