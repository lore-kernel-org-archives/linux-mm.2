Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 858E0606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 18:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zf36WpWl
Received: by kanga.kvack.org (Postfix)
	id 8C8806B05B0; Tue, 22 Dec 2026 13:48:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 878DB6B05B1; Tue, 22 Dec 2026 13:48:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78E6E6B05B2; Tue, 22 Dec 2026 13:48:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0B4E66B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:48:35 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 80E5D1C543F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:48:34 +0000 (UTC)
X-FDA: 85572504948.11.8D678BD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id D79FEC000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:48:32 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zf36WpWl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797965313;
	b=elWy687xM80q3bRk9QwH+9lHS9CIKmwct2Ro+Vv4Kg8aZMuaQWaBhNsOKksD6K+Dx2GhI0
	0xGLA0tfnQLe4AEAKegxw695kSkyPRpG1MEoQcgyhaUv5HQ4ovxyPV9HtQvZ3tHqz6+Ikq
	ozB3wuAgpk2PIoBbv+EXSUNO+HWrPrE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797965313;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4GLcbeXbFmiQnU6U7aUuJ7s8aQzlqm5ei66A2laBAHc=;
	b=6QGvd59FJQM6LD0Qe8aThKznWATWLwpMhfNVho1gTbz4TEbB+tfURrz4qST4oDpmXCC3HH
	KVEnwXuE9sCoBR+XKm6J/IQMIj/BU6tDjLdefIiXlqfNVuuypPuYSx1jAS7mOCSCTtHcGK
	SI96IAVlpLsl1sxeqaCsArl9r75JNDg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zf36WpWl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 575F3605FD;
	Tue, 22 Dec 2026 18:48:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3FF1F000D9;
	Tue, 22 Dec 2026 18:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965312;
	bh=4GLcbeXbFmiQnU6U7aUuJ7s8aQzlqm5ei66A2laBAHc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Zf36WpWlz8oqNGgkABY3XPgNb/jrGtW7seUHwi7zDX6M4Miu9WAAbR4Hq6yGh5Bml
	 +dwQ+1DSKjFfQsgE6I1BPpTMscXIm+4l+jJqgeOhbehvTOPOuA2c8tYmMVldpad3RG
	 W9gDBKz5ZuV/ymVzincupWSvr3e807I0R9HnRDVuaDovgGORb2mOgsG0gkAGI/Tuxr
	 d6lN3Wg+PGnWHrVzPkxuh5P81nnJoqAuEZkGggbaWV8QPZz5j0yJb+anxcltEchMu9
	 bzVk1tWziergMIuYFJ0cH3Osr9ePFF+PqisirTjVP0BJG7nS8Boibf39Eq6QdHrX/7
	 j6vA+lzSVaUeA==
Date: Tue, 22 Dec 2026 08:48:31 -1000
Message-ID: <50e92efa2fbec41802a865ceec2c0a61@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill and cgroup.freeze
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: synegim67i3rtyzcbfppgiweod9c7iaf
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D79FEC000B
X-HE-Tag: 1797965312-75914
X-HE-Meta: U2FsdGVkX1+Ug1nQWmcpiQgL5JC+EOaZ1hEg48g+hHH1pKUFBW44nuDB1W6SP4hYXfuvl+rgMS01ejgcSd+JVhwmKwIWmRYp7ayeUuIkTEWf6dPOotn8GJ/tpccUzHnre4C/LUs5QEr9kDwwCdT4z2+nboM7nDyAbFFnsDwTMJ42gYBw+Fsfj7jw3y1+Rqp2ygbZ4eluKbFdx1dy8tBboPkyADDaHgRzMdgF84xL0CEiMcywANXObTwABGwXlRBCuUY72iVnjcZpgwSdxSBbMe3/M+AQbWwu5qD+PAMZSQ5S/GXTlnQYc5x7JgdKpKmm9myFpcXLofnbAP45xkhnKfQoTVN6x1QbC1oIgdpT477N7YECaaYNLqrzWZKMxUZxchWWfGxHcC2u5P/T6R74xXLGFcJJEpEW5hhI7v+uUrnsdgGMmt1i4qzuO9dPvN21mWXc+uSyRh3VR+2W4iJQN/rtcRTrgtgx3Z+JA5XS3LdXej8nOCH15sZaRWNd3Q+bQy7IAyPdvvqKlK47FqJWOCH6rfWWOU+aRqOe5gisI06Ljr/ABjmDVPOoJYw7g+l1sGJWhwgwZRlOLuv3gQ0qw7q39XAKjUhiqN60JVsDXmSmjyETpDKtuPMNbdwFLymWIix7almA7qYlEZ2x4omTKgxE4p15ZhvT62Mg4Y/aaKxi7aTk9ap2UmCJkb6CqxRWuPtN1whN/KrXiqRS5FiKSqYU1Sdcxc7b1k9a5ZdF6lzBdtvUS+8EdCDXxldOpgSzuVZx8gnLe5hjtsou+NOzrUNUbUfYZVE1qNE9D2RObweE82BQXf9plRQBA8+hYRmAheKbXMIgzQ2nD5f0EypjKQI6+1dcVNWXhw/l4U6dtptjDMiGVp1ADOD5kYtcdjFB43wLgFP8grLsrMHZIwdLI7oAEWxP9aW4OIwTKvOez0JNFq9eQBrxWkq64wxvB9Wy9LA4bhN8faO60IkZ7Wo
 qTHw/N+l
 O4HlIsNxFbhG2SPRiokCtEqs8ADEG3AYRc8BjCVGNBLVXq0x65IbP/MljHcMLh00Xq45LooMwUH1ivcJApZT0FOWzCEU6amj5Oq3mUYuFEt90RK5Tjw4jsMRidjpCDbdItV3GIGS412UFT4tuCOA/uzf8dwns8ukEt0sL9gzeWvIlpd6PttYOA3Df6zRAS3586Y/g6FWEbfnb1VbQfG/tPvl8HvkD6MvzNU6MIbWsBRuQ6uxJxt0eDQhtbpWkOBwQ8sblkZMt6+mqfSWp6NaG64iGo8mAyMXWZdK1Z5OrPKOLJ8rv8yi6slVjnW0ATArKtxXFqFhSVey7BLyUtRJToSsdDj6PhNXGmU6vvO2ESP75zPprlq9p2egdRU/bB4wTpaIWGMSDhRxPyFvK45fD4zuxEOLVOYnNVzJ3Vp0d1FPpFjbUlCFtjYIxoFz5vK8AT91SvrehdB41wilCOik+ddYFHTld/f2cWK+kNakO/QI4qVdtXKaKOIqVYJ5GJwXlUpMIOMIHYLyFC1spbtYyKHJpqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Shakeel.

On Sat, Dec 19, 2026 at 06:02:32PM -0800, Shakeel Butt wrote:
> cgroup.freeze (patch 7) doesn't serialize its writers. New cgroups
> inherit the freeze state under css_set_lock. For each cgroup, the walk
> sets the freeze state from the cgroup's own cgroup.freeze and its
> parent's current state, and updates the frozen state, in one css_set_lock
> section, then sets each of its tasks to the state of the cgroup the task
> is in at that moment, and wakes the task up after dropping css_set_lock.

Two problems show up without cgroup_freeze_mutex. Both reproduce with a
sleep added before the walk:

- 7/8: A second write of the same value returns while the first writer is
  still walking. A second "echo 0 > A/cgroup.freeze" comes back right away
  with A/B still frozen and its tasks stopped.

- 8/8: P has no tasks of its own and its child C has cgroup.freeze set
  with a frozen task. On "echo 1 > P/cgroup.freeze", P reports frozen 1 at
  once. If "echo 0 > C/cgroup.freeze" comes in before P's walk reaches C,
  C's CGRP_FREEZING_PARENT isn't set yet, so C thaws, P goes back to
  frozen 0 and the task runs until P's walk gets to C. This doesn't happen
  at 7/8, which reads the parent's state under css_set_lock.

So, the mutex is needed after all. Can you bring it back with a comment
which explains why it's needed? The above should make that more obvious.

>  - Moves inside the tree: a migration, or a CLONE_INTO_CGROUP fork, bumps
>    a counter in every cgroup whose subtree holds both its source and its
>    destination. The kill walks again if its cgroup's counter changed
>    during a walk, until the writer has a fatal signal pending.

A writer inside the tree gets SIGKILL from its own first walk and doesn't
walk again, so a task which moves inside the tree during that walk
survives. With a sleep added after each cgroup's task walk, a task moved
from a cgroup which hasn't been walked yet to one which has is killed when
the writer is outside the tree and survives when the writer is inside.

Patching this up in the loop becomes nasty. Kill and freeze are doing the
same thing here: push a state down the subtree, apply it to the tasks and
catch the tasks which get in while it's in effect. How about unifying the
two instead of having kill piggyback on the freezer? ie. the cgroups get
marked as being killed the same way they get marked as freezing, a task
which gets into a cgroup which is being killed is killed on the spot, and
both go through the same walk under the same mutex. Then,
subtree_migrate_seq, the re-walk and the fatal signal test can go away.

Thanks.

--
tejun

