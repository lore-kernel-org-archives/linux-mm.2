Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA2F4606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 21:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L2UZlx67
Received: by kanga.kvack.org (Postfix)
	id 3D8676B00EF; Sat,  5 Dec 2026 16:04:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 389846B05B1; Sat,  5 Dec 2026 16:04:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A03E6B05B2; Sat,  5 Dec 2026 16:04:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0773B6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:04:10 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 87055A8269
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:04:10 +0000 (UTC)
X-FDA: 85511157060.05.327D8CD
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5BC03120011
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:04:08 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=L2UZlx67;
	spf=pass (imf29.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.185 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796504648;
	b=cS38LqtiRV9CSfc7Z5jRAidtX27IzMQB9MCeGau2284QVOFJtI6LrWiVQCIEZhGOTrwFIJ
	MGAccZDm7mDid2x/osIgxuuFANPGhwlDRQkom1rlsp6oNwfsOd86zCF/jpk4Em5Bb98VvZ
	afmXDzLtTDNio0H4RoOn2uUwA0w7jQY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796504648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pAO6JIhHzSStBUCaMlKpWw5r4EaqYMK8sRJMFZxU1OU=;
	b=eQ41XBqH6y7h9nJtkoKpPSQ0yyZopNtYdfEHwhzItNVX54UeEiHlN75y6mqb5o95QGzlPF
	u8guvBNDWsVdzdhD7ZnZ6zNd6h5tUTivXED1c+PxysckR4In9+BZcC8gLvMbP+xPZZjCQH
	0eIaQYrS8CFM5mmrl++BK4443bd8mhI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=L2UZlx67;
	spf=pass (imf29.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.185 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pAO6JIhHzSStBUCaMlKpWw5r4EaqYMK8sRJMFZxU1OU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796504645; v=1; x=1797109445;
 b=L2UZlx67g5Kjuj2VX/h8LoSHKWrfSPjcS3/pN0boMZBbnZ9GDR/qTipgMvG4JFEbofRQo1Vg
 0SaXXjLY7lOqR1GtoD5uNtoipDW0EzjPgqMiqQlpRA7q7MGeyOmfkd2Q6oSr14n0mjwQ6Uv/fSN
 Wjo97YKOoWBCutmtOG0j1FqU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 05b36ef1c67d3266;
	Sat, 05 Dec 2026 21:04:05 +0000
X-Mizu-Trace-ID: 05b36ef1c67d3266
X-Migadu-Flow: FLOW_OUT
Date: Sat, 5 Dec 2026 13:04:01 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, Espen Tveit <espen.tveit@outlook.com>
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Message-ID: <axR6pslefJKZYSE7@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-13-shakeel.butt@linux.dev>
 <sashiko-outbox-251809@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-251809@kernel.org>
X-Stat-Signature: a7cyem57sifb98x7gitx737wjg6b7d8q
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5BC03120011
X-Rspamd-Server: rspam01
X-HE-Tag: 1796504648-943411
X-HE-Meta: U2FsdGVkX1/fbVqA2YS+nLL/kimBIuyuwxmedvvOxHcRo4pJYRw+I+eB1ADxBjqQR2bMXHUo6ZrA2kVqvLawjK3rDlU5SasjiRGpaVuciUNQlo4j1bgivCAHQIlH4T0LUqF1YiUZimZmDjiaSO6nRULJ5STMEenvX2BVgzralcPM5rCfFDzpdkI53Ym9RyqRWu9Iej02HRafy0aOz6LDY0fU3dI1s01TK6tJEptL/tfUdx3ryH127rL0NavVeYic3MLxiPew3UfCj/azNyMG5a3J4o1Ti9IazHu4yTZkrKeQjQniHSj+cxK+CezUYnb6O+mQ9P8IUUvcjo/pB2jq+/q5ZGx8E9QTKTxnm3sa+BJTty/q7O5/d/Ej9vVNq1URZ/ifnHoYfl62ocvL/GmjpH87U94x/vH71K5y6Z/uKxv6Ig3Uto3JE5IRcy3K7FCd+ABF92tWwiYtFTVVCOGOiuw0yqfdpBP3hPCo+25F6n+pVjiJunUSwjACaU5lEYi6QQZzBG+7+KjW7WugXla6sVXw1XjIPrlHTc+RLqzL/N0S5fxGNxH6WEoebyVc1jJR1PaIxsgjAeiVU2yWEXegNJ1gHHqi0g7xzxO4a59JvUdEdouIpjc7BMdNYnWUR1tMYaHcv4ILcg+xvWv9qkqjTkDlz9GUpnaPoIf5UzBEpNfewHaly95m49UWHGj7Q8L0QV5p18ItXfVAvRJO4LcLFJc2MljIJJwcOkeAx/DRNhkIutB0KpT7N1i9Ruaf8LZr5lE/Iy/KYBQhMCeeev/Oknegc/haDXedPy7n6F0ssk0Fn/DSKzuVvTgG1HRrc8MVSP4cietD84c/Bfp/omh35sfFWcspPEsaerykcflJo/K38hHTdsAVGSU4euzQZ67u/ZuxZAfJH7YvoiISxHBrGvruVKscehGHcCzfWqKGMWynxPhmff7VGBqeFqAX+GtVtQygBuBCq0RYSB4KVUo
 MLLrriI6
 Wgb4kUSC578mmHM3LQrLCA8KMIN+coCGlfmyu5hJcYX87WbDGDIa73zIf0NpN+C0DzUQects0QMP/ISMnTeRgGxZbRAPZNV6pzcN1Mkgp/FXIlt29pnv/FzpXIkybBsSVi9qCDOwN/yuy8RDCnH7Rb+EKbtRNygfWmoh6pwGetZPgpMlV4VGL05qSPJ/0H9CTP0+xpN/ykyrGQAwOY8GstRL9RObLKbCsD4S5UzBQFzyKVyeW2828F47zDqh4RsXLm051KR7qxk9tBbsKdr3u0a2Sal1oqXbtnbZRtn2V4GWntViNyor79yo3HF9LU9YAzJYHmKk5iCz564nNWvIgOWApUkmO0nooT8hhroN6AXa5LmiBwd5KJ0VtOzJ8nDb0Apr8FegZsLPMH/KxBJPMHAhTBgIOcS/EMRzLpZAsSw5hs87adQ4WDGK+ha2wD1QPWuN85IHO1KWlC+l1gaTNZ8kagWYqLk3ppI0c7pmIEtwLaDD3qoGitI6WcFG+bNTqhpYtF8OExtE2WbrE86uOS1NNRjXkfBI9qiLIYMIOF+TQkJ0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 06:42:26PM +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: High]
> Can skipping !cgroup_is_populated() here leave CGRP_FROZEN permanently
> stale if a cgroup becomes unpopulated between pass 1 and pass 2?
[...]

Espen reported this race as well and also found a thaw race: the first
pass clears CGRP_FREEZE, but CGRP_FROZEN is only cleared when the second
pass gets to the cgroup, so a task that moves in between runs in a
cgroup that still reports frozen.

> [Severity: High]
> Can an exiting task finishing in a dying child also depopulate a parent
> between pass 1 and pass 2 and leave its CGRP_FROZEN permanently stale?

This one is new and the fix I am working on will handle all three cases.
More specifically the first pass updates the frozen state of every cgroup
it changes, in the css_set_lock section that changes CGRP_FREEZE. The
first pass also emits the trace event, so the duplicate event is gone
too. Marking only the populated cgroups would fix the two races above,
but not the thaw race.

> Does holding global css_set_lock across cgroup_freeze_task() create heavy
> lock contention when freezing or thawing a populated cgroup?

It costs some speed, but the lock keeps the task's cgroup from changing
while its state is set. I plan to read the cgroup under siglock instead,
in a follow-up: a migration sets the task's state under siglock after it
changes the task's css_set.

> Can 32-bit cgroup_freeze_seq wrap around to 0 and collide with walk_seq?

Yes, after 2^32 writes. With the change above, a stray visit only sets
each task to the state of its own cgroup again, but I plan to make both
64-bit anyway.

> Should pass 1 check cgroup_is_dead(dsct) before acquiring css_set_lock?

Yes.

> Can this unbroken rcu_read_lock() stall RCU grace periods or trigger
> softlockups on large or deep hierarchies?

On kernels without preemptible RCU, yes. We can pin the current cgroup and
calls cond_resched() when needed.

> Does pass 2 still perform an O(N) walk of all immediate children when the
> entire subtree is empty?

Yes, we can skip the second pass when the cgroup has no tasks.

