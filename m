Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A1B5606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 21:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DJksjXG2
Received: by kanga.kvack.org (Postfix)
	id 5DFBE6B05B4; Sat, 19 Dec 2026 16:00:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B5F36B05B5; Sat, 19 Dec 2026 16:00:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F2F76B05B6; Sat, 19 Dec 2026 16:00:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1F4A56B05B4
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:00:49 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 523411C49FB
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:00:49 +0000 (UTC)
X-FDA: 85561951818.11.49C60CE
Received: from mta1.migadu.com (out-244.mta1.migadu.com [95.215.58.244])
	by imf19.hostedemail.com (Postfix) with ESMTP id 198AF1A0014
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:00:46 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DJksjXG2;
	spf=pass (imf19.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.244 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797714047;
	b=wVSpBb1bjUzqcVVtlsmBmdhYjpR8bhaIeNtYglr6lTpVI63qZbLGu3+FYP/TIMDvbq5V3/
	L2GncbWfuAg/zIWUvpdvqKChMgIbuBkCvA7BVT6HXrovHYqs8VHSuI88NM3tp2o3pJLeNz
	AxsHfMc44eNKTI8lkH4IOLiAa07arKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797714047;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EvMy1ujALnfPNOsZwnL2P/uvPaC1gMPik/nCzmn7njM=;
	b=mQKb+pjjc7156Y5ywVr9CSdeNQa0O5VywTgIMWSgC7PqjWf/MUYihxr4uiMXomPojpm11y
	u91MdWTlVtuENn6yGkLcQdGyW5sCpIU0fbadAd2NqwzqJF9ecWaWTaxU42uPWx1R+WaNVa
	wcWYby172ThdCJ8AaKYe93gzcrJ2NJs=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DJksjXG2;
	spf=pass (imf19.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.244 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ZTEm9/H167YGAdVj6KhB0PyFkqHTcaHpD9xOai4QE9A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797714045; v=1; x=1798318845;
 b=DJksjXG2d+MYywOsZdeH5UnZGK0f4WLaOWmHas77ADYc4V1Q4SX4FX6W0yr/40+NcsiE1Kq5
 ibDMfJrkuOPYZnsSk+TPV2F8LcTjSebWopSWnViOfIOe8KLsfyrAJBzpRSPvdPlthMiJ5Q27rUF
 cZeeiDxqYcrxLnInam/KjPow=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4fe751be77d8a371;
	Sat, 19 Dec 2026 21:00:44 +0000
X-Mizu-Trace-ID: 4fe751be77d8a371
X-Migadu-Flow: FLOW_OUT
Date: Sat, 19 Dec 2026 13:00:41 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
Message-ID: <aybdM3gtfFoAthe8@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
 <81ed67f14fffab8813e2755019232079@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <81ed67f14fffab8813e2755019232079@kernel.org>
X-Stat-Signature: sifwcyppog95cccniebp7dz7bgrdyj8f
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 198AF1A0014
X-Rspamd-Server: rspam01
X-HE-Tag: 1797714046-168240
X-HE-Meta: U2FsdGVkX1+c7IW2cSD2pzllCrZPTZVecMozh88QTCFG5OBkSYIvpx6Hq1Ep4xd8/ARKlK2aoCvfkNdnIyQZMT3edQJAsuu4PQ1mtuCLhleSVNeey19meOW6GqappGOwGM5/T4u5kCFNmDlt0sZKdAK5Sx9nJwF+LrIdSzcK/i5ztc8ER2CSghMlchC3bR75qUac8lPCPZTDCF8xVPd5LYVOUObB19woq9+ZzlIzypjczc7Q2C277oNwEUGPdtljQ+3kbR9YwzWuMY8bXAaCov50eH2DhMczkxLsqVGcHszy/yhUNeiig8nCoUmZJ2nVXpBFZSz9QZLXyJco4E6+/ZEE6QMffyYAbKB/8Kh3repUZi0s5SSw65vymxz1lUut6wAO5NFSGHK13J1HfDHb94vxegrtHSa4lZfRRKWh2OgLFbFXA4bS1+NMpNQTjxViv1Xx6DfRqaDWsb+iKDn0Qa5kgFgZPsxuvZmtL6sPHmtoFc3ph1b0riwVOyhaqYvNCWDixVzcIu1uvepXWhuKVktuqpf7lBqk6KioHiENY9zSiZRNQK70riIjNln3piQJTqtdALUS4eg5eK7omaS4AAfTzNSlanUQZ9Myf1nNFsNrzb0M/0iBZQtSQsszjlh4kybgpoNruKcXny2jUDJ9kCpSKGnPeWR9IeAgQ0IA0YzTUSFAFyQiLURI/bGrGEc3t7o6S9c6Eoc81HpCUPm596t+wFIZnDU35BBe14ckuQbyjC6vM4iT39U4IYXPH7NMPj789WgL/FQQST/m9YlYduOjaCbGUXEGXTu46BLOUhPBgircF7bTpBQq903jWj2IGXV/G296ssbwyZsS10NMz6lf37Hel3jPjuDuvhe8k7IQeK7IhIcfh0g4h/IBAv1U32OCWE3p05sR1SPdNnqdKdDpIOGhDn0r7Feqc7xFQdWJTHuaKvG4UBA8B9ziBp/lKOvvI+jQi2jY6+OkAFC
 eELlCkEP
 opme5A59mDF1RH2u43wgdxcWit/ipUJxOPVLh/HBYCN/QAwAisqr0RdJlpNrWz+TFADCLwBYA+9hznTr73f/WeaUDtejjMQGCLpeJytPGTnCx7sVigGrT1eTe6bN0js0F0IHpgHIASv0A+77i30e4yE7hs0vgHaHMYJMFaQ3Ol2KG6DVkiNCUn2sKtR8VeyLTfQEAAxpRgbXldvAja+mXBYVzv4fKUEwUMphOY9Qm7kFwx+OXaDojSo9kxLYJeLnZ6dKAis6B3bdqr4yL+KD/2r00IZvBA5O9Kui0A81cHsH7MtuOdUCGiQky/CB2Z40FdG2ydrg+R1muJdnRlsBWy97kwiSn4A0kosWeWhMyjhxKGru5sXHih6t9t9EN/eJ00ZFFYqStV9KxC5kYlN9KIiR1b/S5xP03BM7EUiMU0Ib2LtZ743DxME9qmqBfOLJLWSMSIuv19CZc7hCpx3NG1jv7NAz926agSD9/xOeuaJ+PBbpf3SKn27PV6+Y+Uzgvz//B0qQlkuh+1C4OXTiJ4bQI0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 07:03:13AM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> On Wed, Dec 09, 2026 at 08:55:17AM -0800, Shakeel Butt wrote:
> > Patch 4 tests cgroup.kill in threaded cgroups, which must keep working,
> > and in invalid domains (bug 2). Patch 5 splits the kernfs active
> > reference handling out of cgroup_kn_lock_live(). Patch 6 moves
> > cgroup.kill off cgroup_mutex, patch 7 does the same for cgroup.freeze,
> > and patch 8 keeps the freezer state in one field under css_set_lock.
> 
> The kill part generally looks good to me. Some comments:
> 
> - 1/8: kill_seq_changed is a bit of a misnomer as it's also set when a
>   walk was already in progress at the time of the sample. Maybe
>   kill_raced?

Ack.

> 
> - 6/8: Can you use guard(mutex) for kill_mutex in __cgroup_kill() and
>   scoped_guard(spinlock_irq) for the two short css_set_lock sections in
>   cgroup_kill()?
> 

Ack.

> - 6/8: cgroup_subtree_migrated() sits between cgroup_migrate_execute()
>   and its kernel-doc comment. Can you move it above the comment?

Ack, kernel test bot reporeted the same.

> 
> - 6/8: Can you add a fatal_signal_pending() test to the re-walk loop?
>   Keeping the loop going by moving new tasks in is user error, so I don't
>   think it needs more than that.

Ack.

> 
> - 6/8: The walk doesn't reschedule while it goes over unpopulated
>   cgroups. Maybe do what the freeze walk in 7/8 does?

Ack.

> 
> - Let's use a single space between sentences in the comments.

Ack.

> 
> I haven't read the freeze part closely yet. The following on 7/8 is from
> a Claude-generated review. It's fully AI-generated and I haven't vetted
> the points.
> 
> - cgroup_freeze() decides whether to walk a cgroup's tasks with
>   cgroup_is_populated(), which is also true when only descendants have
>   tasks. cgroup_has_tasks() would skip the cgroups which have no tasks
>   of their own.

Yeah, cgroup_do_freeze() walks only the cgroup's own tasks. The check
runs after the cgroup's state changed under css_set_lock, so a task that
joins later gets the new state from the fork or the migration path. I'll
switch to cgroup_has_tasks().

> 
> - cgroup_freeze_mutex may not be needed for the freeze state. Every step
>   of the walk sets a cgroup or a task from the current state under
>   css_set_lock, so two interleaved walks end in the same state. A model
>   check of two concurrent writers without the mutex found no violation.
>   It didn't cover freeze_seq, the cgroup.events notifications or the
>   order of the writes as seen from userspace. Is the mutex there for one
>   of those?

Yeah, I think cgroup_freeze_mutex is not needed. I will rethink more about this
and resolve before sending out v5.

Thanks a lot for taking a look.
Shakeel

