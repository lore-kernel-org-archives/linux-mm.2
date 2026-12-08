Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1631606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRn5sPsh
Received: by kanga.kvack.org (Postfix)
	id C763B6B00EF; Tue,  8 Dec 2026 13:36:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C00386B05B0; Tue,  8 Dec 2026 13:36:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEF806B05B1; Tue,  8 Dec 2026 13:36:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8B7196B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:36:35 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 256FAA7471
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:36:35 +0000 (UTC)
X-FDA: 85521671550.26.750438B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 79FB040010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:36:33 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CRn5sPsh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796754993;
	b=pFinKAhOix7+nctqpomMhNiZ23bhA/j6mu9ONFj1nH44oOpJVyOTbA9me+gmh2Xnrpnme0
	Jy9UoI+wtDi5DoQDOv2YRNt54sX1oVKe3Ynn9sFPF/OyLHDGkPfdmXZR9cMjKLanSJ/FVQ
	CQ3N3c4BTHfcQeT9UFQ8F8iLrV41pw0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796754993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mPg9gVClBRHoINYLX1K33W0345UQPPkrZ2a7tu2NGiA=;
	b=3NZ860dMIYJM5lXXD784WMdfM2QiWrX1x2qROdFvJIkbIyjaoA1rW14dmaeAigY+vy7pK1
	YlL+UkM8bZkfF7QEnSxGdzwPpfv/kCp4egDFTmWsBsEApt2sVdm0KYag4705cRRJtqrWeH
	IAur4S5wXGBv+UDVksWERj6mtClyG5A=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CRn5sPsh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ED86F60E28;
	Tue,  8 Dec 2026 18:36:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CAC51F0092B;
	Tue,  8 Dec 2026 18:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754992;
	bh=mPg9gVClBRHoINYLX1K33W0345UQPPkrZ2a7tu2NGiA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CRn5sPsh/ji9lYNqmfkUy7I6voYmNfQTuxD0B8m9L8ckU28FB0c1jo7+1Ko03av2x
	 ynGqT7rpDe6xF4ceJvbUMQopDBajD5xBXDU20857LVzZmXjg6jjGC4icLDeN6Y9ESl
	 Z7BQxuSveOTIGTrkotOFHB6w0qdtvzaaSu+8UVbyyOCrHW4Li3wMjJtAXgnpxWuC6d
	 p2H4dQGERTI6Fo0VhhcimYkIc9hv+UztRykdbnpXYbndh1I0DAN/ws0oBjZC6layul
	 jp4IvrvyctfBUppdwCvbQFCoiumlCHsrdvUhCgOTky/eYPmVK6jWBQlrP7/A5A8kEo
	 yMAxnVhy4WvqQ==
Date: Tue, 08 Dec 2026 08:36:31 -1000
Message-ID: <2b4d6edf050b4cef91a689baf9a6e0e2@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze
In-Reply-To: <20261204184041.1489976-13-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-13-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1q8eq3316e55brd1w3nyk3nia93bar9n
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 79FB040010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796754993-431619
X-HE-Meta: U2FsdGVkX1/g1RSDGEK4fL+sPgkpXufGfdKaUcjbu+0R8Vz+rkfpfH1TSDt66r3c4qoehOuT3L3dgDLox9VFfC1wOjC/FVj6IiMtDRtvAWB2DvWOy96HopcRrrBb3SF1FlpQQMwNDemY8BPm8G1nMpdb/EaJ0Yvr4xr2S3lFznv8xzBRcMr2TQMphaTPoGJPSbKldBK+11glHP/64MNl0IvaPK1ewYnfFwlwvgYbEUsEWB4rzAEMntqjjq7BzD1+SjnSYy09G9nTBVEs25Mr18U31iC1NoVD1QsNJU6PDrSPjQqdGQx6X3JPrJlKem9lkdAlKnnnbWwwZ38Q2w2SmS/S8a3O+eflq900fJ3AOEPAxwseuFaD2r+pu+edK9siMR6b/A83IP0J4LHkodPh3T9doRuI3iNV1bcB+AbKjPUhrDz7Fz8ISseysRz+9QkAMLwnXiEfM0dA0dZFOLEvRZhqyIB5NGbZeAfJc1D5JIjuRhP5BdOyS/JdCVx2MFILHEEBzWfGuhmD51OnYhKzcVTasY1jykB30coxei3Q4w68YytZi11H98ECXyXa8x3pWDac+7k99WJjNccfkn2B+69B/mfRZc2LEe2tXtp75xkU3SYcAkZkhWMZ2YM5TeDpkS/SO3NmMFf34YWtTxE4AbK0Dy3Jt/1Ij0hWB5c5Y2dFUKNudVG9tR8Z0Oqttb+2lClXGJdTI9NEroaZoCQviUCEAKS56qC9gjcJLxgaAwKsbl44vWbhSpUvMNMVEAnfWG/uksexQ3y4K3IgeSBQmY/ngANQtaLyKHfhj7TzNbWmk/SirXhhjU+Pp0FSvRxzFXCsZE56wQnN8XSw3QsQ24sOna6O4k31jm2l5JGikn0wf877XuHXOkOwB9sFQdWENWnaZANuZfFD62680a0v4ItMy+I75014mS6JMevANspdNG66JlcEEI2mREx8v58sCCau7sGuyRVoGVh0ZaN
 Wv8q5cSk
 T+zT5pNMc/Did6l1bmnDUCSusHfUoSU+/0yM+mmaFVaqZ0YCvW6IF4OUSBPexy4Qe9vnDCweeiO8sE+mirKs+NtMZcYK8+vqhMKtRVDbjfcgB6Ryp7DseY8bHJmFMPbBO6UPESjCMqV7oCu47YHp9DLk8D3mYQzpz3nyE6iNwoi1A25v+GLYI9LhoR1SLTUGCIOpzyWYbzNnDlnjgGTdpNgRuV6PfBfWSnfB98u/7f3Zjuu5Hh0MPTc9BhNneO3+CyA0Ywk3jFY2PJSRNLMpmdoXEYKPCogs3dAnceHHR24y5Jn0I8i1PczkQRO0aA3BLXUukv/BJYsoE/yuXP8ZsLqdgobzfsN4EZ2/qELUjqbBfyt1X1D1FWgxiINVwJwT9e4HNTibrhlNpGGkwlU+rvQtRymfufPwGebJCzvKDDtX/5vMFz3U+wNnp3CyBUdlw06iFrzCganieVrMfCY7HYhi3hInopIHZEI1slrxWdUNp7JlNDzzgQ2/EiVF0Tar5ls4oNvQAtRBVaOMHZT2fdxLn4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Fri, Dec 04, 2026 at 10:40:41AM -0800, Shakeel Butt wrote:
...
>  - Set the new state of every cgroup in the subtree first, and walk the
>    tasks after that. Otherwise a task that this write already froze could
>    move to a cgroup that the walk hasn't reached and run again until the
>    walk gets there. A task frozen by an earlier freeze of a nested cgroup
>    can still run again if it moves while the states are being set, until
>    the task walk reaches it.

I don't think the two passes are needed. css_sets are what tasks migrate
from and into, and that happens under css_set_lock. With the freeze state
under css_set_lock too, a migration always sees a definite state on the
destination and cgroup_freezer_migrate_task() applies it, and the walk
applies the state of the css_set that the task is on at that moment. A task
can't be missed either way.

A task which moves ahead of the walk can run again until the walk reaches
its new cgroup, but that's a migration racing a freeze and, like with
cgroup.kill, either order is fine. So, can this stay a single pass which
sets the state and walks the tasks one cgroup at a time? That would take
out walk_seq, cgroup_freeze_seq and the skipping of empty subtrees along
with the frozen state races between the two passes.

Also, as everything in cgrp->freezer is under css_set_lock now, can you
move CGRP_FREEZE and CGRP_FROZEN there from cgrp->flags? I'd rather not mix
flags with different locking rules in one field. Something like the
following, which follows the names in legacy_freezer.c and replaces
->freeze and ->e_freeze too:

	/* cgroup->freezer.flags, protected by css_set_lock */
	enum cgroup_freezer_flags {
		/* cgroup.freeze of this cgroup is 1 */
		CGRP_FREEZING_SELF	= (1 << 0),
		/* the parent is freezing */
		CGRP_FREEZING_PARENT	= (1 << 1),
		/* all own tasks and all descendants are frozen */
		CGRP_FROZEN		= (1 << 2),

		/* the cgroup's tasks have to freeze */
		CGRP_FREEZING		= CGRP_FREEZING_SELF | CGRP_FREEZING_PARENT,
	};

Thanks.

--
tejun

