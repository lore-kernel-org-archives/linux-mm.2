Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9692A606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CbmzJoo2
Received: by kanga.kvack.org (Postfix)
	id BDD486B068C; Tue,  1 Dec 2026 12:56:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB4C86B068D; Tue,  1 Dec 2026 12:56:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF1BF6B068E; Tue,  1 Dec 2026 12:56:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8E78F6B068C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:56:16 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 297B8120FB0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:56:16 +0000 (UTC)
X-FDA: 85496168352.25.F28C1F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6CF2FC0003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:56:14 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=CbmzJoo2;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147774;
	b=k+GDFHiJUcfDzGF1CUCYQN6WHmZZ4u2cABlQQBSQgZs8T8nBaZhs2vAJI7fMOpY/kFnjK3
	et33Tj7W7Nhxr/+A5tZ3HAPd7UrkPTpMTUqGb7lIGAyXMMVmn+eLSzyG7NBGXeBGQdrFyN
	6iT7nW0ILIPUJHv02myGm6uoLZqs37w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147774;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wxjqdqU8kGym+OgN4Roy3iuvmR9twqrzHDs7o+IOq/M=;
	b=tzYiRVkMWbaglONCoxue0lzUicPxMorHvz8vKrsu2y1pWCHrYT5fg2u8sVb5c88PCYIOco
	w0bQ7/Xv73Zrz+uYmS2LQGQI+GRIjfPg4Z9x61KH9fEOrjeSGJQplxU2MUtBBPOmtpEwC5
	P17IexDnI1iXc/cgMOnyb253oo+ORZk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=CbmzJoo2;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C78924079C;
	Tue,  1 Dec 2026 17:56:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A5A1F0089A;
	Tue,  1 Dec 2026 17:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796147773;
	bh=wxjqdqU8kGym+OgN4Roy3iuvmR9twqrzHDs7o+IOq/M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CbmzJoo2xPsTcAK8PzKFzUIwI1/UF5bj/VrQoKpNeQE2GBsUs1ouyceYwqrrsyUkF
	 JoPIJlRLovIbsXjIL8qFuLoT2lBmZednEOFzQzsDSd+9q1/OvlZO1dIykrG3Qqzcdv
	 AXLcR/oVwFC905ngewJcMtnlSdjRmTXtP4d3JUCc=
Date: Tue, 1 Dec 2026 09:56:12 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal
 Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg
 Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>,
 "T . J . Mercier" <tjmercier@google.com>, Usama Arif
 <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/11] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Message-Id: <20261201095612.936988f85920786ec5b0464f@linux-foundation.org>
In-Reply-To: <20261130173425.4117363-12-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
	<20261130173425.4117363-12-shakeel.butt@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 6CF2FC0003
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xinqx37mp3zizhg9k58msg8tb3mcq73m
X-HE-Tag: 1796147774-160155
X-HE-Meta: U2FsdGVkX1+prfrVk94Ypt2KJdeWN2yzg3bWUmkuLkiXFMOCyXCPsg5lE7cB3WTW0jcgsktjmzeo4BJi4r5PGvxcJv7W5PKv2558I5Dg5PxAARackk9/DT+XE2Gv4o/l6TAKXjCzUBCBHzgBc+fvcbn/UdiX2c5OIHs21PU0TExUkuIF3XfcgoAqlLX6oks8rKeTsZEiN4LisM/5V4fA5DeTuMooFAaDO/tFZbqiIMsHfvyNT883wLIf8gRFn2lrlzouVXrNcJw3HzoP3Nkq+QZtI7zDpljpN45BQO0fRq8r0FGk7QULibn3boIbyY8/WjtIuF/tB0K6zgPq9nXpYGHUiZZm8y7kvZfCjeSSc+xuTq9J367lpyu6Af1Gefb7HNsxjyTNVNfFAKT9qUaryQoJxdjqCr8CAFAjx+AWe/ND2n/K4jkQI8rcObpO0YIO02cBJXTv6lGZfz+VhJ1Jm/lbINfxF2DBYNETSrHPDOthkDav91rCFpB9qRGevjvUvX7EWkLHS2YhlwvWgJj2F/e1MQv1n+hPnozigPsmeFYmRW4FGgoTAkoktUkmhqDMt/lTT6JUK2cjWogkrNZYrhwgLYZ605eQ6yTvJ4MmwVoUZ28qPVckoOFALsKQRRn2NgEMUA0DTHNX+v4q0tV9VAtQQUzwaQccI4EPHWsFNhUa2HJU9XZUGlYCN86hR6TLEO3dY+JOKa/efJ6CuHWz9lLohX7gsXZtLV0p9vVutWsXgXWMDVsA9YhyLBWw3MyKfUtQjLmvMjmxROSpAfcD52YRXt5BqXiqRjNC1rVj/TV1c2Ht/7viVtQX3zDGa2SvOvsGUGNtS/KO8mqx7qIsZ3P3TBheWqaZAOCujwq5AKuJtOwzSeW0kXi/352iUyyo5/2hDAIMuHk1nrwwxJJujsqEHzLXi6kX9DalFWYJT9d0EHy1J7OB5TY78IQ+FVwbjuyKBuM8hsHBGQriazi
 rnqjPpN3
 uf46pmWu83i7Umx4a60s4mrRjdBlHq4V6mEUU08MKUNelOidR7XdznpUW8lUtKupz+WKG1UT+a1EdQMaoJG7nJyL1pHV1PA6/pGvWQfVKx+dfP7vFTy3UUfco19erYk3Ot8CGFWvyvJvHZmZkQSTSEndvexQv3Rm/Uv+Uidu1lKwytiaTqiPB0SUXmtIL8iARB+d+XFkUBK9Ny65v1LotPoVFDr+BXVgKmAJElIBsP06Lg0LIu/TsJq7/MqVYWLYbhK2QmcjbqtngAvpw7zImm/xb39/ngysoQvZdLC+4mN70QzQ6U9YWgMhgF1BGNxxz+aCrzHhhb/x1CiRmXfDwlEqHbNfd9lPHsFo8E7MBdT8/uFQrjOo14u8lh/Fs3zrXsZbUHjmFp2rPlLzVdgVBFTzF1olJkobtf7vnxN1E8M62a5kuKKK70WG0BfywJme+7KmigAno5MdVO+PxEpUkGBMeqm0A4yAbMOLxFrDvUMl9VRFaxG5dIqZzd5CpTwBT3OdtTjhWYSpu4dGRqR6nbX7SPRGA7EwSjpuR+NnhDPJBD8jEfFrnGbkrpm66VqNGAhtgYgz7SKPSqkDQVH7YACwngtLkOzb30YE/THbABkNMme6Rg5M5czKoMLnBibsi7i/foP4U4VKTGg2NW8o1COFlY/zK9VjTw2f6QjOzMtoCVPeve/YragOlhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 09:34:25 -0800 Shakeel Butt <shakeel.butt@linux.dev> wr=
ote:

> cgroup.freeze holds cgroup_mutex while it walks the subtree and its tasks.
> cgroup_mutex kept freeze writers apart, gave new cgroups a stable parent
> state, and blocked migrations. Replace it:

From: Andrew Morton <akpm@linux-foundation.org>
Subject: cgroup/freezer: skip empty branches in the task pass
Date: Tue, 01 Dec 2026 01:44:33 -0800

The lockless cgroup.freeze implementation walks the subtree once to set
states and again to visit tasks.  The second pass pins and iterates each
cgroup even when the whole branch is unpopulated.  In three 64 CPU guest
trials, 60 straight-line writes over 1,024 empty descendants had a
median latency of 273 us on v2 versus 193 us before the series.

This fixes Shakeel Butt's "cgroup/freezer: don't hold cgroup_mutex for
cgroup.freeze" patch.

An empty branch still needs its CGRP_FROZEN state and trace event updated.
Do both in the state pass while holding css_set_lock, then skip that branch
in the task pass.  A fork or migration into it after state propagation
uses the new CGRP_FREEZE bit; an exiting task will not run in user space.
The state and trace updates remain in the same order as cgroup_do_freeze().

Link: https://lore.kernel.org/r/20261130173425.4117363-12-shakeel.butt@linu=
x.dev
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Koutn=FD <mkoutny@suse.com>

 kernel/cgroup/freezer.c |   16 ++++++++++++++++
 1 file changed, 16 insertions(+)

--- a/kernel/cgroup/freezer.c~cgroup-freezer-dont-hold-cgroup_mutex-for-cgr=
oupfreeze-fix
+++ a/kernel/cgroup/freezer.c
@@ -349,6 +349,18 @@ int cgroup_freeze(struct cgroup *cgrp, b
 		}
 		dsct->freezer.e_freeze =3D e_freeze;
 		cgroup_set_freeze(dsct, e_freeze);
+		/*
+		 * No task in this subtree needs a signal.  Revisit its frozen
+		 * state here so the task pass can skip the whole empty branch.
+		 * Forks and migrations into it use the new CGRP_FREEZE state.
+		 */
+		if (!cgroup_is_populated(dsct)) {
+			if (e_freeze)
+				TRACE_CGROUP_PATH(freeze, dsct);
+			else
+				TRACE_CGROUP_PATH(unfreeze, dsct);
+			cgroup_update_frozen(dsct);
+		}
 		spin_unlock_irq(&css_set_lock);
 		applied =3D true;
 	}
@@ -377,6 +389,10 @@ int cgroup_freeze(struct cgroup *cgrp, b
 	 */
 	rcu_read_lock();
 	css_for_each_descendant_pre(css, &cgrp->self) {
+		if (!cgroup_is_populated(css->cgroup)) {
+			css =3D css_rightmost_descendant(css);
+			continue;
+		}
 		if (css !=3D &cgrp->self && css->cgroup->freezer.freeze) {
 			css =3D css_rightmost_descendant(css);
 			continue;
_


