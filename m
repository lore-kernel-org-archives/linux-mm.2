Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70F02606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMZ7BkXy
Received: by kanga.kvack.org (Postfix)
	id 52C1A6B05B1; Sun, 20 Dec 2026 21:04:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DBC46B05B2; Sun, 20 Dec 2026 21:04:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 37D576B05B3; Sun, 20 Dec 2026 21:04:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F1A2F6B05B1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:04:01 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6904B1A12AD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:04:01 +0000 (UTC)
X-FDA: 85566344682.24.D3F6434
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id BBA0C40002
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:03:59 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMZ7BkXy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797818639;
	b=dLE9ditmxdXqomJg1+Ps/7H3LxZQ7zJCoY2Qum/6GcmA11xF7EwN8yMTEzuQq137ZAabNe
	l8RWmryS4YJ7Pw+lCyq/tVm6eK+vuz0517DmX2X2G7mCh/P+IN4ewycb7dYhl75E24L66t
	WbZP69UXnd08daZ1XjMYT8eKRHAVd6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797818639;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tGUr7xFeZ9Bx302/qcZJfKeGchVtxMEjp9UJ3UR8lsI=;
	b=iubJAlAJ4sqXKMnHqJeMthBqkBhjNPVtIgbTb2P2NS2yUleRqV8k9eFMkHSqjtCJ8gkOcO
	U0kbUgAYmnIqblOH3IA4rkrBhTsHHvYeB2NmGanrsZtPblnUaOn08TjuQSBhCaxGYbWcYv
	QO8cg5zfZEppa6ROJQHQ8UZZA5+o8sM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMZ7BkXy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1F7AD444F6;
	Mon, 21 Dec 2026 02:03:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 515B31F000D9;
	Mon, 21 Dec 2026 02:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818639;
	bh=tGUr7xFeZ9Bx302/qcZJfKeGchVtxMEjp9UJ3UR8lsI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JMZ7BkXyAyF035kPjFoCURO1sjnli2FVyo9TkU8b1rbCb0ahNPZC29gtvNd1ck+eF
	 dq5IMacCph1Wtsvx+OATDliU5n1DwMBdeWW9iOjJ8e+yv/J/ufEWGslIUOcJ26MiX0
	 1e6dF1eWUs53izBw7dLk2LDh8ptXcDcmXU0vwAKUZR3k9Np6cDlYERmf+PvNQJ8zfN
	 bxlKwfYt1JVoNF6aJuf3D377oZDPuaziGNAF5ytTSVpiRNLvozkQnIyvc5yf66ur+y
	 75ypgsFfhXclZPMf+mEnGVU5hCm6gMdLswTkEgQ9zi7ThHOQWKqbcVstPGPJUsrSY5
	 oQouzO3fnlZbA==
Message-ID: <sashiko-outbox-280852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/8] cgroup/freezer: keep the freezer state in
 cgroup->freezer.flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org, "Chris
 Down" <chris@chrisdown.name>
In-Reply-To: <20261220020240.1706607-9-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
 <20261220020240.1706607-9-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 02:03:57 +0000
X-Stat-Signature: bfuxt6ut8ixopx7ofgoj7gy6cionrq3w
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BBA0C40002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797818639-901627
X-HE-Meta: U2FsdGVkX1979beZzBKtf28NgimqdnRz0diVAg+rEKtFyXknzvAd5P9e+MuD6SmIv1RDks7eiNa73H2uMHM6My9z8Jtk2+NeDrNPuL0wm5mSGPcKb8p0gJR2CgKFv+g1PAg0IMcKFnRpzzqM57CLq37sqpy7TeXv7jidWL1hmrdupI4ZdLt/b4wyMJuTQ6ZkprVD+bE2Ns2i8fn4GGZ0IrrFv2iDHEM0WOHc8e8tTgvO6U4R7fFS0WdX015IRR4CkpWg7WhiCqxntH3H9AAwt2konMnDXYberIYDPNNNhzZOUWhxGclGq789IZRj/12ygK+wQl4QN+Xx+QlJVJ9hKoPrRrEb7fHoNUq1f+2EEIAAi/omRtU1jGD2szIo5S+RJnTPj0ulGzNiGlyVf58gktYKZnQ2TzJiWCixftVtzPPlgO0toCu87KY9/9ZXb9/wY4H5dwGyfnBFnf1RtiPHwx/1axoMf7001v6YUv58R50KVaL4TnkmxPFw03jnjIW+8yCugVxYZHyFopks7QwM9MNbjIS9anGBdxuFCnoLGCuEhgWoR9Pp/SFe2YPEMZYiKPzKlMcAIsfPoD8KG9icgvyoqiQtIMBOrTcLmEDSoztWEYMRIsAMXu9JkenNV9/uU9rff7w0YQTtYSvGNFvvz3Nqnd+iXPp/v/dk1qAUQeHJ0buNKu1Vp5OVZsaIWWBSIwHYAwBPar3GtBLYbioxm0TeJVMl4m1ezZaDZF2uxFHy9WxVIGPvetcQ6NeB048bid5Llbmee5eqvXoj3bKyrMU8vNREvTEWMWN4fwfPQyeNI5scWgkqj7UhAt6UXLCKMHF5A1vnRhcz44kFofOnLujdjV0MRrjt9ef1fwg/wmmqUmWiJ93mZJ8BxKhB5nr1Vi1iKtIVRGK2ZxZBeph0W46i8FHcN/iXhaYLc8q2cQREJ0TV3Ynj9xSmit13ZIEL6LL3pSluCR1+suK90mj
 pOiEac4K
 PIllVggUmupDs0+NkgF6D2nLicEMt72WyUzLt2uLoX0cPwiQFC3fs82lKF37qO35GNaye0vcDXCzaA9/XXHthegs+xFdtbp/TpZz+EOzkrFkoCMpk0A7x+8XLDftveyeWw0KRQllyEccOmxQbBSw0x9ngzJakRLoNoxVLVguX9yi+i8bv7o/XaBLCR/qtnmAP/5cIxLV64x5j3Ki0Vit5mv4CU6ZRs1gZKyedoSUOExR9lR23iowawcq9F8DZ4vfvhJxD2J6XYnCaUysVTobIJOrLCXVkI3nsBw/lRDjAiuRLwUQCPPu8Bn5daBI+5CepKgGzwTqifutsSCT3gAamTOTIDOVh3l0CNEEHOwmNhw8Igba8Sc3JsGYCg+o8dm0pkPQ5rekiiQKJ6JGUNGEoC7fX3DcUzE0mRXMzWMn+LrGLIa8kJ00TEmfM+toP9t5JOhOCe8hvuSzOCi2oClMIYCLc9LvmDxHRyqXG9cbtG51LRJpI3hfk7cDKwqLQ4Wn1wh+oP7xBmnGhOMEBZ2v1tpxy1qTOJDb0QJI4mq7TW3VfL9Xf8uNZF2fhCT4PuuYSpfk8uXLrNZ2pnmOUU6vJgcwM2O9/IONmlRZABR6tVxIhGvv4zl+MSJUFElibUU0lm+dC+60amdJastkggtn0MeVzbYek5qpNL/IfwkWG7Yn5XnBr+vrkLUzOHp1RDBOs0XClbbslvBRLfPpoQ1q18osbUXJ441ZU0fbAs4j3VHsgaa4CPX5xp9MKFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cgroup/freezer: stale CGRP_FREEZING_PARENT read in
  cgroup_freeze()
--

commit 9f563466adf39f2dcb44e11ce41f257f84b9842d
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup/freezer: keep the freezer state in cgroup->freezer.flags

This commit consolidates the cgroup v2 freezer state from
cgroup->freezer.{freeze,e_freeze} and cgroup->flags into a single
cgroup->freezer.flags bitmask protected by css_set_lock.

> diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
> index 18d16aa496aaa..2addeff293c65 100644
> --- a/kernel/cgroup/freezer.c
> +++ b/kernel/cgroup/freezer.c

[ ... ]

> @@ -353,12 +362,11 @@ int cgroup_freeze(struct cgroup *cgrp, bool freeze)
>  	spin_lock_irq(&css_set_lock);
>  	if (cgroup_is_dead(cgrp))
>  		ret =3D -ENODEV;
> -	if (ret || cgrp->freezer.freeze =3D=3D freeze) {
> +	if (ret || !!(cgrp->freezer.flags & CGRP_FREEZING_SELF) =3D=3D freeze) {
>  		spin_unlock_irq(&css_set_lock);
>  		return ret;
>  	}
> -	WRITE_ONCE(cgrp->freezer.freeze, freeze);
> -	applied =3D cgroup_apply_freeze(cgrp);
> +	applied =3D cgroup_apply_freeze(cgrp, CGRP_FREEZING_SELF, freeze);
>  	spin_unlock_irq(&css_set_lock);

[Severity: Medium]
Can cgroup_freeze() read a stale CGRP_FREEZING_PARENT bit here when a
parent freeze walk is in flight?

Previously, cgroup_apply_freeze() checked
cgroup_parent(cgrp)->freezer.e_freeze live under css_set_lock.  Now
cgroup_set_freezing() computes CGRP_FREEZING only from cgrp->freezer.flags,
relying on the parent's walk to have already propagated CGRP_FREEZING_PAREN=
T.

Suppose parent P has a self-frozen child C containing a frozen task T, and P
has no unfrozen tasks of its own:

CPU0 (freeze P)                   CPU1 (unfreeze C)
cgroup_freeze(P, true)
  lock(&css_set_lock)
  cgroup_apply_freeze(P, ...)
    sets CGRP_FREEZING_SELF
    cgroup_update_frozen(P)
      sets CGRP_FROZEN on P
      notify P/cgroup.events (1)
  unlock(&css_set_lock)
                                  cgroup_freeze(C, false)
                                    lock(&css_set_lock)
                                    cgroup_apply_freeze(C, ...)
                                      CGRP_FREEZING_PARENT is still 0
                                      clears CGRP_FREEZING  <-- stale
                                      cgroup_update_frozen(C)
                                        clears CGRP_FROZEN on C and P
                                    unlock(&css_set_lock)
                                    cgroup_do_freeze(C)
                                      wakes T -> resumes userspace
  /* walk reaches C, re-freezes */

This breaks hierarchical freeze monotonicity: after P has already reported
frozen 1 in cgroup.events, an unfreeze on C (which may be delegated to an
unprivileged user) flips P back to frozen 0 and lets T resume userspace
execution until P's walk catches up.

Symmetrically, unfreezing C while P's unfreeze walk is in flight can see a
stale CGRP_FREEZING_PARENT and emit a spurious frozen 1 notification on
C/cgroup.events without thawing C.

Refreshing CGRP_FREEZING_PARENT from the parent's CGRP_FREEZING state
alongside CGRP_FREEZING_SELF under css_set_lock in cgroup_freeze() would
restore the previous behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220020240.1706=
607-1-shakeel.butt@linux.dev?part=3D8

