Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C4B7606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EAGGORLa
Received: by kanga.kvack.org (Postfix)
	id 993536B05B2; Tue, 22 Dec 2026 16:29:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 943BA6B05B3; Tue, 22 Dec 2026 16:29:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8596A6B05B4; Tue, 22 Dec 2026 16:29:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 613196B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:29:31 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A383B803FD
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:29:29 +0000 (UTC)
X-FDA: 85572910458.18.F19E754
Received: from mta1.migadu.com (out-53.mta1.migadu.com [95.215.58.53])
	by imf13.hostedemail.com (Postfix) with ESMTP id 263D220004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:29:24 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EAGGORLa;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.53 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797974968;
	b=Hd5atW+M6m6TBA1p0YA/X7PKWqbjINo5SVrNdHPhHTUNaohiyiThkLz07umHkamQkXfg4m
	lzze1GzreJHT8y9IvpUIS8WOn3mxYlNKo6LSr1TY3D9BGw1USwLiAWKcMwlVgJjHb6ilS1
	15MNLXi+gy1WlTf3hgjz50tpdxAwH3A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797974968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=utZAznVHN/Kd96AcdbrntYn6Au684gHaNDgSZcVfY7Q=;
	b=2/vp4bbWd1dpc19uW7FDmO57VCONG6qeiV+lKX0OYzB3yMvxUcEg6Ss2tcaBuTVY73+YSL
	7lpDC8LZ6kjCykNsd39V8Ks8J8Ix819QF9geyYBCuIfDBmPyJ2P036ywneFhxToTmtgkk3
	Zm9pGOWh9Sl2geJXj+VnfwNuRNm+gxQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EAGGORLa;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.53 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=y41PJnCh6avkLtcL8ISIKIxIV1s9TOYQNS1fvPngFWk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797974963; v=1; x=1798579763;
 b=EAGGORLa4YqSi4KNjiwo13M9DwDqMHj82OP4JZuL1FA/pXov7ZjUTlycp/2cVYz4R+PF5sZH
 EZOEHGdupfEpV11dSc0rq64ZY1G0ls8KrjLb59ZMsrB7GqEvqEOfbVtnANmgkBihJKwP0SxqbFb
 0huf5w3umSLPfXORSh689EOY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 46a4fbd00eedf3ea;
	Tue, 22 Dec 2026 21:29:23 +0000
X-Mizu-Trace-ID: 46a4fbd00eedf3ea
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 13:29:21 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
Message-ID: <ayrrKHpU4Ujs0zcN@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
 <50e92efa2fbec41802a865ceec2c0a61@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <50e92efa2fbec41802a865ceec2c0a61@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 263D220004
X-Rspam-User:
X-Stat-Signature: 6mq6jtshy43s6pk9s6x6y7k3zffxh7qp
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797974964-903680
X-HE-Meta: U2FsdGVkX1/aXBVdGsA+rppgqoV6uNQAGzPFlNg4RgeZhUQjxzU6+jtW9D424zaM0MxpvMGx45vK/TL9AQ7lmsAUx9GYICNklYw9WjyoI9w6tpi/YW61DVdfs6VVwBmoFFaV/roDiYzau2RYbr6rYBAhMsgAVhvzVEvENKDLAZqQcuPQ3HSegG5tmXqKbcs5j3vNhIXBzPjQI3aZvv/PllXQzaaDuDcXIgj+7i2+Si8g14XTEArgGMDvZmhJeA3a0QBRoxVaeGXseV1+eBU9Bm/isBBcKgFTyjWY/ptjUR3l7TDaBgTNTzv56oP8em0FpbFTsoDEe5YJmscMwMV0aYZdzpmHcMPGmkQ5NJKTBsSTdDpg7/lWR6WeIQTp/lofRrutC7u9FyLR6Li9/UPRgz7d6Ld+aPRlwJLah8MolEqjqpEQailo324tF0CYPB0+JKbKutuo1rg3KbuEBNnoKEl6b+jOymUNpnJ0NoJqnBJHT4iVQK6jl3JTSTNWLHHcJxNe7asthN9FEkH3SFrJBeDGgitwblquKo9kmaktjJkL3D9XpZ97on9wGz+yTUyBnQdhpnowI+TxtHp2UPKenmXMFtByGOFsuZoftHjp8fq02STOd2LrTMoHGDdc7OwLpwrKN7qc/dLbpZ2DoA9q4dTnagy9vly5i9YifB+WNTp7vEv1hVvb3mlvIMcXwfRkiw4Dd/S7eI2GtT2Ayy55sRHibjTdFvqk8dUUtsd4KtPr/I9wMw1jqDDWqacNf3g7Z7o0DHKDpVTKZoYFX6sAxyInVqI4GGVjljnfBjcDo0MfdQ6EyZhHidHA4mAmnP0sLmwlu3Sky16yJlzQe4rTFM3N/YOTO8wNJMcm0lw/ASCAIKg497pcnPqosgPqlHBFpYSVDzyDH7Sibfgf/DcUuR0yPAygyFoFQM8GV0/uqXRnia1Fw4u5SS/kB+Hg6TWNhLvT+r6cRSS6G4Vwa8O
 yFCmAZrO
 07fL/3TRXV1qc3hiviP4J/9osY10UvtQXVfmdea2nE/pH3cT2WkhI2T44VN1i900sfiXa9SiYPQSI3aExrzPuBmv2Rswloir58ivNnG6Ehcma7M2X5oyZyxEIQLDuXx5WVnWYxZcN85ETVHrWRy62FCdDWB24gR+WsRxsyNtT07SAdI/Pivvk5zVftjD54Hc8CTJ4m56LgyMppGyLqY8aV7fuEwrRHRftOa1Pdxh7vrQzsX7RE56M/1vy7ZMGA/p1Hn0a6xg7rWaz5V5A+1bYGH1sPBFxPWKOyVPwcDZNxGuLnJf5V0ySGcmTd6Gt8x4u0dVED2FiP2yJtT5+wc94Xkqe1yhn7kuBocHY2PMi/He3aNjBWc5y48rYcyEoTgxn2rcwZl5lpk4AUK3xbkmdXLvXHT7/3A/NZANEmDPvxgSIrpkCpAFqPlIohz88C0XfbzeigaB6UEAJWE/rKkyEwGcy2hfiRudFDFkRB6xgY4Po/E0ItPfyHJ0xF6v3MUgHhmGxAFd1V1SQGrJ2WZomuQixrQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:48:31AM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> On Sat, Dec 19, 2026 at 06:02:32PM -0800, Shakeel Butt wrote:
> > cgroup.freeze (patch 7) doesn't serialize its writers. New cgroups
> > inherit the freeze state under css_set_lock. For each cgroup, the walk
> > sets the freeze state from the cgroup's own cgroup.freeze and its
> > parent's current state, and updates the frozen state, in one css_set_lock
> > section, then sets each of its tasks to the state of the cgroup the task
> > is in at that moment, and wakes the task up after dropping css_set_lock.
> 
> Two problems show up without cgroup_freeze_mutex. Both reproduce with a
> sleep added before the walk:
> 
> - 7/8: A second write of the same value returns while the first writer is
>   still walking. A second "echo 0 > A/cgroup.freeze" comes back right away
>   with A/B still frozen and its tasks stopped.
> 
> - 8/8: P has no tasks of its own and its child C has cgroup.freeze set
>   with a frozen task. On "echo 1 > P/cgroup.freeze", P reports frozen 1 at
>   once. If "echo 0 > C/cgroup.freeze" comes in before P's walk reaches C,
>   C's CGRP_FREEZING_PARENT isn't set yet, so C thaws, P goes back to
>   frozen 0 and the task runs until P's walk gets to C. This doesn't happen
>   at 7/8, which reads the parent's state under css_set_lock.

Yeah, I missed these. I will fix in next version.

> 
> So, the mutex is needed after all. Can you bring it back with a comment
> which explains why it's needed? The above should make that more obvious.
> 
> >  - Moves inside the tree: a migration, or a CLONE_INTO_CGROUP fork, bumps
> >    a counter in every cgroup whose subtree holds both its source and its
> >    destination. The kill walks again if its cgroup's counter changed
> >    during a walk, until the writer has a fatal signal pending.
> 
> A writer inside the tree gets SIGKILL from its own first walk and doesn't
> walk again, so a task which moves inside the tree during that walk
> survives. With a sleep added after each cgroup's task walk, a task moved
> from a cgroup which hasn't been walked yet to one which has is killed when
> the writer is outside the tree and survives when the writer is inside.
> 
> Patching this up in the loop becomes nasty. Kill and freeze are doing the
> same thing here: push a state down the subtree, apply it to the tasks and
> catch the tasks which get in while it's in effect. How about unifying the
> two instead of having kill piggyback on the freezer? ie. the cgroups get
> marked as being killed the same way they get marked as freezing, a task
> which gets into a cgroup which is being killed is killed on the spot, and
> both go through the same walk under the same mutex. Then,
> subtree_migrate_seq, the re-walk and the fatal signal test can go away.
> 

Makes sense. Will follow this in next version.

