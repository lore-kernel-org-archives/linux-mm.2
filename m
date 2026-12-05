Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BBCB606A336
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 18:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0uBM/YH
Received: by kanga.kvack.org (Postfix)
	id 5D5EA6B05B4; Sat,  5 Dec 2026 13:42:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 560216B05B5; Sat,  5 Dec 2026 13:42:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 425F16B05B7; Sat,  5 Dec 2026 13:42:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 157706B05B5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:42:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A68C4160677
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:28 +0000 (UTC)
X-FDA: 85510799976.24.684BE1E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 095E9180006
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:26 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="h0uBM/YH";
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796496147;
	b=GdMo0pwkD5B+MmM0WsKduvjz0VkaNNAiS7E+8TElLJ1KB5BuUScG8K5Ybz/9jUKuAtEezn
	SppklR35GamOgGAjgZ+soLEWM8znSRNYFtdJcwaCHCkV5RtlOiR56Z3119BfhE6QuCJo7R
	ANI3GDo1rRkleO58yG81B1hsclFXbQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796496147;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q5+NZGew7KKPYTNKfLAKOfvijYMpWGdRZqsXFJDVH74=;
	b=726RzV55d05HBDDH3iYlhmxTvYJGqPm00pRjQn+/ZwgjUN/ElsMLYZFLyIEBVvGyBWcEeU
	rX8Fs08JwE5027/U7bp2MMDo0NCpvPEH7alQ1W0LKk1upcrs+AEKp19RxI9gISEOJT9j5g
	4/xUElt6Tzu8n6b88NtKNTGEZwFV6SQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="h0uBM/YH";
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A275C60F04;
	Sat,  5 Dec 2026 18:42:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70E71F00936;
	Sat,  5 Dec 2026 18:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496146;
	bh=Q5+NZGew7KKPYTNKfLAKOfvijYMpWGdRZqsXFJDVH74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h0uBM/YH8fFnlqc8lDzgssvXpNaSEiLaleIduWAKIFyC2jSDVOm+Bv2GePgRWGert
	 VAZhsdSZcWCtbHKEPURJD/qhNgum8YfLDOCd4C7UmBoJV93q7emappFcln0rHXSZW7
	 1SvvjRpOgwCxUi3iAveAShm2iFVu7JODEHppfMWa1XmI9FP/98sQgKuvHMxTxBCO9U
	 m3iyOs/Ed7LnWKdOTlGAKoY7An2aZ9TyxFt7pgfCeYoooIyuNfcQUcOXfz8qwBRgPi
	 uhX+DFCfoiQ8H44vk/0xhtdAld6vbUDHGVg5CPugv7UzN1BBtcciiZSJ0+DJvqv34T
	 uPZm6l598G6QQ==
Message-ID: <sashiko-outbox-251808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for
 cgroup.kill
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261204184041.1489976-12-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-12-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 18:42:25 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 095E9180006
X-Stat-Signature: y3msrjmxtxxae9f533j4srfrn7kstjio
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796496146-272784
X-HE-Meta: U2FsdGVkX18lWqlzWYbC/NXh+QTrEwjK5XVvU1G68ugdvsr9zmYWOLzeATUdD+gaaBgCwTxcqlc3Bw0gdWWqFYMYHXNFL7FoWv9zJxYY56k5gdJb+ubrNGJzL4X2vgiW1SnCy1BFB/DXep73damyOzOgeVlLlAr9PzOoe3R3rS8B9NRYTQYpXDf4MbfCeD3y3Ur3T7IEDUA+h50XrjBLLNSHMjfpUpzfR7lzAS4sMWS9fSmhmu1IvD9jAvIvutOTPkYE3tadCmE3uNmiwX+vOOX4l+BZg45KXuTRj2IH5AIfobP32i3noR7YaKPiYmHKzah8a+SEsufmXW+5GtW3xgn0ejEUvoz8JnePo+dwo4xwy45ARZdm6A/3yZkHQ7rmmDm8YAijVT7JOJkX3xG3QWMjviWQqdk8nN1ou6Ctmx8QlpUEcjwNFyInc+m3+Q+kQpAbeQbkY5WuDDQOb35wHAkfyAVQwfUxftaEDS7S9ojNnAFGBupC+hP+cPMiZPb7j3/VBCQPux8rtC4HmAaQo1+4BnBd22jrHRT/F0BInzeSc35tCumrM6zKdzEtVkh6cj/3gcodfFaYGRczL3wGM64fumTyVbvrJkT80n1GtTwkgPnzKhK0nPll9omeghkreQxjR261IT54NRXpWc6vGfsVV+5etvN9LRDseN4jpUpzNfbyZ/IHQl5kbyW2QJnmLvbQ+RHSOYDOE8j80sZIHd1l4CIN7ncagbM7vWV23QGOV46i5PdNBZt+c6bRUFv5XhND1Ii5ajy/5w7IgV0R107ELH4n1z8nWq54eHM0AnexLJSXNuAa9RaIh57G1r8T+g9htsunGJwhF0kjD2Ow016hWn3/8i7ImTmlaEXGqJQXe9UpqF3WJzP2b7rJhPy/2XPUzTfpDnZDK64O6KOQwiMd9yriRW6ZsrigPUC4MbMxZ5un5Ppam6QWc6IIKN7NdKxe/z8/8RnbzSwd6x6
 wQI6lMVO
 z5kxph0EZPH3EtYvSuLq3Y4yqhQJLwyGCleBHekVhGvM9OxRREBjohIV4Df03XZ3wlXSHWxlazQfAo+sBLlp9dBfTvEWuuiUM6OtF/cq4y6/mgyiEKym7L8aRoBs9wAc7ipa8nTTjE1mkgg7pwh/tx/940XKfi4xNd4tJ1s2lvo2zNVAz9EVhiEE9kdsFZYMFAlIHzANBPjrXcuSPrfgb9ICgpcGWa9qVv+/Q/pgvqCH5SXftZ6qBzWUpqJMgF7V8+U2jrx5zpDzLUZiMMfsZtxB2d1T8miGMaoeGhAFJIxOqXJ4mX8qUG74sIfv4DNiTCeQMPKXOWn2n3UhzK8fbiZD0oGF5NnhnTQiMPMbBqGc8xZovSuwGbPndz7mBTsOTjopws+36cW0s6C3EckQbRAJ+0wPd+Evd94MO4PYOEaOyR0RhFbKNcQThdYXa/SXsJq/07gSKg9Cbqzml/YhpT74gwmkUuPc3+FsHa2GALysteJlg0CwKMlYns89O7x5HoCZl6VzQk4H2j19w+eaC9XX0QbuwEjaJnXUuW5fU+nITRPE0XqpjSVNN1T8TIo0FiPlcWUbItiIjnqz7uGWAYOI35DaIB/pz9aF/kftn0/h0dHE7Y7OJrsq8KEKPjrCNBkP5W6OEYV+QSodv4BHOH+4NDhiEO3gD+kcSr0INZjIu1aalrfshTDoGvfh5VmojTqE2QI/Wo0t0l5Agta53Yqpy8s8vzUC0dc2dTGPp+h4gBy1x2dDFN3s8A/ePTPtfIN8SS8HPKyOE+b/kWLyxUoXCdZmHIlhrKRJCN6Uez7Yn3cRPUEAp36NGQiyET4jpz5h5+i8NjCB3hulvfRQTYvUmhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] cgroup: unbounded O(T*W) cgroup_kills walk under css_set_lock
--

commit 8ed7db2d41d411d9d700013aaa52a647279b016d
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup: don't hold cgroup_mutex for cgroup.kill

This commit removes cgroup_mutex from cgroup.kill, tracking active kills on=
 a
global list under css_set_lock and killing tasks that migrate or fork out of
a subtree being killed.

> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index 644bc653b1805..070d15f4031df 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c

[ ... ]

> +static bool cgroup_kill_forced(struct task_struct *task, struct cgroup *=
cgrp,
> +			       bool *killing)
> +{
> +	struct pid_namespace *ns =3D task_active_pid_ns(task);
> +	struct cgroup_kill_ctx *kill;
> +	bool force =3D false;
> +
> +	lockdep_assert_held(&css_set_lock);
> +
> +	list_for_each_entry(kill, &cgroup_kills, node) {
> +		if (!cgroup_is_descendant(cgrp, kill->cgrp))
> +			continue;
> +		if (killing)
> +			*killing =3D true;
> +		if (!pid_nr_ns(kill->writer, ns))
> +			force =3D true;
> +	}
> +	return force;
> +}

[ ... ]

> +static void cgroup_kill_leaving_task(struct task_struct *task,
> +				     struct cgroup *cgrp)
> +{
> +	bool killing =3D false, force;
> +	unsigned long flags;
> +
> +	lockdep_assert_held(&css_set_lock);
> +
> +	force =3D cgroup_kill_forced(task, cgrp, &killing);
> +	if (!killing || (task->flags & PF_KTHREAD) ||
> +	    !lock_task_sighand(task, &flags))
> +		return;
> +	if (force || !(task->signal->flags & SIGNAL_UNKILLABLE))
> +		send_signal_locked(SIGKILL, SEND_SIG_PRIV, task, PIDTYPE_TGID);
> +	unlock_task_sighand(task, &flags);
> +}

[ ... ]

> @@ -2820,6 +2930,10 @@ static int cgroup_migrate_execute(struct cgroup_mg=
ctx *mgctx)
>  			struct css_set *from_cset =3D task_css_set(task);
>  			struct css_set *to_cset =3D cset->mg_dst_cset;
> =20
> +			/* a task can't leave a subtree being killed */
> +			if (unlikely(!list_empty(&cgroup_kills)))
> +				cgroup_kill_leaving_task(task, cset->dfl_cgrp);
> +
>  			get_css_set(to_cset);
>  			to_cset->nr_tasks++;
>  			css_set_move_task(task, from_cset, to_cset, true);

[Severity: High]
Can concurrent cgroup.kill writers turn the css_set_lock critical section in
cgroup_migrate_execute() into an unbounded O(T * W) walk?

cgroup_kill() links a stack-allocated cgroup_kill_ctx onto cgroup_kills for
every concurrent writer without deduplication or a concurrency limit.  An
unprivileged user in a delegated subtree can keep many writers on the list
by repeatedly killing a cgroup holding a same-namespace pid-ns init.

In cgroup_migrate_execute(), cgroup_kill_leaving_task() scans cgroup_kills
for every migrating task under IRQ-disabled css_set_lock, even when
cset->dfl_cgrp has no ancestor with nr_subtree_kills > 0.  This stalls
fork(), exit(), and cgroup operations and can trigger RCU stalls.

cgroup_kill_forced() also computes task_active_pid_ns(task) unconditionally
and keeps scanning after force becomes true.  cgroup_kill_leaving_task()
checks PF_KTHREAD only after the scan and omits __fatal_signal_pending(),
causing redundant scans and lock_task_sighand() contention per thread.

Checking nr_subtree_kills once per cset, filtering PF_KTHREAD and
__fatal_signal_pending() before scanning, breaking once force is true, and
deduplicating or bounding cgroup_kills entries would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204184041.1489=
976-1-shakeel.butt@linux.dev?part=3D11

