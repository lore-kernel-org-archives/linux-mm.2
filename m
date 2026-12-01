Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96DE3606A32C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CLEpony8
Received: by kanga.kvack.org (Postfix)
	id 63F806B061E; Tue,  1 Dec 2026 16:10:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 616436B0620; Tue,  1 Dec 2026 16:10:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 559406B0624; Tue,  1 Dec 2026 16:10:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2FDA86B061E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:10:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6874614011E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:10:22 +0000 (UTC)
X-FDA: 85496657484.20.F7FB2E8
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9C4C18000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:10:20 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CLEpony8;
	spf=pass (imf02.hostedemail.com: domain of 3ujcPawkKCMU0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3ujcPawkKCMU0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796159420;
	b=DKCHrP6yu/J/rLPK32N+Yud3fIukCWSU6YF7NdvBGXcUTptd5Nni4fm53nysCdlZPAtJfk
	faWjQxSYXOzuiDM1xHKJ5g95Evii+ZWIAxe3vHsIloZpWFo4EVdnxJvXMxHhMzIDV9k1xq
	C0btGmc7KNgGc/ntZWzugJgbNOmA2IA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796159420;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xCK3fLL1MAsv5tb2PF/vKwAiT+T1LmC8PNox4CvD9Ek=;
	b=aZbJTp+vV7BM2y7RGxgGhz2l+Uo005SkgSZ+IyFVuu8y0I7dpUPEzMqu6J11jNzyUQ+JZm
	RuflVl1Gsmxp7W31Kj+b6D0NosnJOKp6Ek08OttQT4bROp19bZ90m4fSFL3bhcHCXi3pVz
	MAHYd3+D7gpXAmJquWBaQiLSbFLIISo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CLEpony8;
	spf=pass (imf02.hostedemail.com: domain of 3ujcPawkKCMU0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3ujcPawkKCMU0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so14481100eec.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 13:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796159419; x=1796764219; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCK3fLL1MAsv5tb2PF/vKwAiT+T1LmC8PNox4CvD9Ek=;
        b=CLEpony8pb2MGcgHNb2x2YKMcvQaKjAkK8X3Z6AZnWesNeJ6VZw3dkGXX+gyBJ/dUZ
         kKBj3UxNSeh55SfKwB2F6txEKhyT1wKgBk2FMSGVfNnmePm+dz7Bq9rPlMH3kfNbC/Au
         skcgHMPMpvhtDmgot8XotqE0O2r0b/06B3DAS2SJUj/5EmcNg8Bmryc4V1DctmK46hQO
         yVM0jdVhaS6pMMIgLx5KktYoxwxDe9Qki6mp/TOwnCOzyYZjGsn3zx5tK3vR9+LyQD1n
         DEHoqmsGjKwXDUuFWrVOnF7IfuNItN4/CNgguNInvwmHPA9clJ58YbodW7V6Tcj1jaF2
         f6Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159419; x=1796764219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCK3fLL1MAsv5tb2PF/vKwAiT+T1LmC8PNox4CvD9Ek=;
        b=rxf6b5sHQU3ECKmxsq5sRhmrItHuBbq/v39okbJvFn4ZKvM8wq0oINrh+j1EEBrGIt
         OWrH+eczYDz2kTauM9wHXIRWnxAKKrd7BBpJ7MMvgiCMaLKrY1cLcBFs8L92/ZnPu2Jc
         pZYMqsYxm8ZTd4F/6GLfIOGG3ZUtmZNq0rAKlzDFp6Io8FMjFUQCPx2ROQwHsW7/F3Ow
         DF94Jr1nxuFoCF8tMETTEncxCrITmIC7YuomVcUqQnkd/gMXXarZqShxLI3sxUI6dWhk
         I8jqHeoln3tNR7zZKTRXeFsJ80bx02ZO2H3HLbRPeeUo0bpTxoIGMi7w+ghu17otR71h
         LntA==
X-Forwarded-Encrypted: i=1; AL+hErFtK22wIMw6WnXoAb13owIUKaBlepti935OwcPBPQI0fCmBmBXDOZa0oTiKNeySQIGexc1AZpIdJw==@kvack.org
X-Gm-Message-State: APuU4Z/hZsicQlRZ/TiIHrbcivIgdsmhr7nN//1GCZUf2y1GRLZz8iZK
	dFhdEJw9S8HgoXEWdmLgSDtZd6Rpw19g3sUqu8hCzffgzPX6onBz99Ng0IbynzK7xcq4itwgy6r
	ttFN/4kVbXaj2UY/wMQ==
X-Received: from dycc21.prod.google.com ([2002:a05:693c:60d5:b0:36d:8068:9180])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:4151:10b0:387:27c3:7fae with SMTP id 5a478bee46e88-38727c38792mr2385509eec.30.1796159418774;
 Tue, 01 Dec 2026 13:10:18 -0800 (PST)
Date: Tue,  1 Dec 2026 13:10:18 -0800
In-Reply-To: <aw8ixo21YMqkLQe9@scheduler.schedules>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com> <aw8ixo21YMqkLQe9@scheduler.schedules>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261201211018.41673-1-penghuang@google.com>
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Waiman Long <longman@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 9C4C18000C
X-Rspam-User:
X-Stat-Signature: bfrbmxxhrhhosd8e3wmyzxoi9inan3hi
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796159420-75558
X-HE-Meta: U2FsdGVkX19eo0jwG5wipjYeQFkYkpaKk3N57RXbFQ8wTDqRsN/gRCKIp0GlgKJA+qTcVJeCwJ+Eby/dJepdsy3RzjDjcfpY8iIkrWNfb3iWrLezRgu3gh5bKIO/vxX/C2iCLRnH/t8tpDVjHwQWbS7n/hhjW7z+OCwBlubJCNq/H4YtRw8ARcM6Je3i6DPBGZzBBsk4CkpMA7cCIwrNMfKn0Sfs+EfjAE/R+QO43RdSM10hXJYAcdPMSaDs7mfevI+JVkufWgIekXTKwgR4za0RWK5LW8P1dPOFEzkxAGqSKNhRiBpSJ6XlaXSwKIe1Td1ORWxL7oRaQm3vvL/A8UNmB+0mXs5da1ptou9249YkvHP6YrOLKEDvP2RQ4V0KxPI/4RCsqj12F8Q/38nlHYNUPUIcNu5tieUQL7JCPln0Cyq+QC4kX5BXSduZMFUSUrrwd7W2l1CE4ZDdoaiV+IhH1DB/UCfjoTXsW/ugjMgukcyBgkYhe7UUnNe/HM+TCqu89yZPm66WwL/37efP8S0EqcGR5Y5ulrPBvtyynKkKR0qLA7pA9NRGUdiscJj0krqFG3mk9TydnbXabi58IrSwA4CejhGOJLn9A/uq8WU87GWx8M/XU+CIwp0PFyo+zU4ldTarYVISQWZ8g8hZnEHXEyhojsNNUyXECQg3MbJGhpNhHnT/Fuit4VHHXAjb59Tzif07u/vl2PUcBh97bXhn48+UB/hOTGE0ffU9mLpke4754NvyS+RbWXecOtB7jFzbxDQGneafBi6qTe/4zJqEEtfpGqSkpZ21DTk/ETLVfn1lElmlLOQuSXkkpF+732Rscn7PIMvz7anYQK4nV0atDmwupIo+3iv5/+VRNxmoUULwGRgMTGFC/cSyB6SerG1CIbyQMYg5OEI8kniNP7L9m1y2hDgCodLgn2G7c1/wihNv4n7lCuWtSKCiR/s7a1Fvv4FgTV81SMgf2Eq
 4uiO9Lt0
 PkgX4pjqD2tJJLjgF/vD0K5BqcEA/DKJxqzqyKHcYwL/weRxeLTq+ZG8DRcy6bsQaMe73h9Q2LMn7Pk6LtGfJUnonKh/dBKLbULx61ADmv5YiWEXLaEgxZ1kQggcxa0W29gR9nrnC+vt143X1j1w1CbdzniKNNtD8obm9SfI20ftzGTvaKxXbJV6aVP0Cy6T7oY2EVKAZBlQHkKmCd7agD2brRq5S+XKZrydlgx29kiCk+uMIJ/sd3QvK4nN9Fwt0u4RafL0NzSNtnOHQWoo3mUPdbIVEtx11YbbyFYgqzHkFR1c+Y26HwAgpk7jIKTf1P3E77I7wTdMR4PNZly0iDM7VBpv+mKHdsOHdV8sEPV1KvsZHc75+Tsu1ZYCxoM/I7tRLWmWoPYK43jPHX8UNINw/vnC4OCq9i+070DvfiLVMVxfZIWhQSP5kCTlumACGiZ0Rl/wrJEtC+xEJMN5sVJpP0mqK1CHZx1lArHi1mLkiwKDSDBHNDWXuLrXaFK9EZWUJBNsJQnXhWKsVSJVmatmcvPuu9BMaXid7nlKFChR0/4UH9Py2jmSSReL43ZPlchiP3d3Gzp3knJkurH67+1WGypF3Z0urtutyiDSJmTdlo0remSam4VHFieIatZSSu3QLPyfosGJhbUN9bRV4wmK2YzV/qMmNxCOkY4piq6TTo1OjhJG5V0Q3ZA40PpXpyJac8eH+ip5p6JNgAr++C7wwi4Q/Qbn/plsoBeeYZHgqS8RuJ9/VYe4JN1zi6j6vOziXtadNh1Hho1uKvj6LLG/02jis2XirpzQnTWNEnQAvnrEQnnLEF9GUgLtMPGJwezkO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:43:10PM +0300, Kayra Cizmeci wrote:
> Even Proxy Exec. wouldn't help that much. You can't make a sleeping
> task run earlier while it is sleeping.

Right, that's why it's under non-results.  This only helps when the
holder is runnable and preempted, not blocked on I/O.

> But aside from that if we really want this, I think it would be better
> to try to make this compatible with Proxy Exec. rather than
> trying to implement a new mechanism, no :-)?

For writers I agree, once PE supports multi-rq and rwsems.  That's why
I asked if we should leave writers to PE and only track readers.

For readers it's harder: there is no single owner pointer (sem->count
only keeps a count) and multiple readers can run concurrently, so PE
has no single owner to donate to.  And the series already works with
CONFIG_SCHED_PROXY_EXEC=y.

Thanks,
Peng

