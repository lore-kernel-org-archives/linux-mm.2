Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94254606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 23:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=crLwp0Bh
Received: by kanga.kvack.org (Postfix)
	id 7E2B16B00EF; Mon, 28 Dec 2026 18:51:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BBAB6B05B0; Mon, 28 Dec 2026 18:51:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A80C6B05B2; Mon, 28 Dec 2026 18:51:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 43C7B6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:51:28 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9DE9C12076F
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:51:27 +0000 (UTC)
X-FDA: 85595041014.12.5FCA96B
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf13.hostedemail.com (Postfix) with ESMTP id A4EEA20008
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:51:25 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=crLwp0Bh;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of tjmercier@google.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=tjmercier@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798501885;
	b=8n6ktFd9I16oioqhWC7KG6XX4Mq9H+bXBqK9AXceTCgyP7JjyQ3ZSi9gLOaN7f/Bme09nD
	VlICeKSGKOZe73PjlEmmYkgG6u2wxDaGRzVA71y45S6/VWhDydIrvnWEacb9P4qRKBjDQ1
	fP3Af30z+ds9TLdJ9Mg3xdizZD2VQMY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798501885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yKN2+A6wtDjkpmr1dCrgHiddGzJCe3lCbuo0M/aasaY=;
	b=bnVlcGThk3n/cQVEWICFwUPxpOd9KZkMVkB1Qe+xpeW+Xe2RprB9i9vnY3Y1KHztjaimEJ
	bMUwoMIGMdpM4hS/QZNHIdcF4mKSap9YspIdxnR8tnFSHtq/SzRyBro1cYLPTQa7vBHUOh
	Rd+cvXPs/bE9abTZReqLlrjCeATQm1w=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=crLwp0Bh;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of tjmercier@google.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=tjmercier@google.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a018493d57so342175e9.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 15:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798501884; cv=none;
        d=google.com; s=arc-20260327;
        b=QNjgwsB0pw8tSg12jH6FTEz9LgGpppszlaPNd21GlYU2FSwn5Iq/O81sChXGDJkxPq
         BUqwkjMwTvkP16wEQlYfuIr3MPuOudEhV9szmKlQKIHGgM85LLLEpfAGdwjUpabV/+Ye
         EZ9+Nsp0LltQeOArGKiUKGgVuBE7FICVEU+J/dk2tzDS654l4SK64o9aNUMVBLe8mw1Q
         XWOv+EZcEkg0jfC7TdMRtDfr8ITU5D6LA9a5JwJX/o6dHEj57HYkPmXEtfChY1eLAPDQ
         GT3eAWFRfj/P5JiW7tCZS1CvwB/8cvnDSpU/q00pGskvu7N0ZcOX+laWsNJijzQ9HrQu
         UOFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yKN2+A6wtDjkpmr1dCrgHiddGzJCe3lCbuo0M/aasaY=;
        fh=2kGYEBlUnoeDC289i36cQQqqcll6velzuYp9IyEaijE=;
        b=MwLc4/DlbIraq+zsvqzSmxXtVsvY22TSt1mcB8mbmE8VpBy7wujT24HpTI5xMNavPR
         NxnKcCxm0QNZTRlPTEdTSSXTmxSYjgsdBpIcI/sr97bOiEyOlFzXPn4wT1JMKAoN3Lvz
         PuKnDAA5o4AruSXdJEQdXM+yfc1v7CCC1/8A/S90HXG0d3hZKt0Lr5dGyHbLoIw1/TWa
         xVTh8cT3kHmaRJjiWlL2oo6eH98JOLfuPhSKtdnow5xb15UHyK/vD0G/dYRqtFIbP1Oi
         pEsksszycaegce/jbkB1jLnxu35IyDqQOtbjTK7w9A6ck8oj/h01ZDN6bk54A9xzZ5bX
         b53Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798501884; x=1799106684; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yKN2+A6wtDjkpmr1dCrgHiddGzJCe3lCbuo0M/aasaY=;
        b=crLwp0BhtMDEDdMZ/Q5JT21jJ/cYDq/BFrL0mbtbsZ7FEfquPBs7clDhyuZhda8zZa
         D60JpGEE//wYKr1m5petRzDbtIy856rTCUnERn6z+xsBPCbRvIDY9E/IfuJdSf7hFFIY
         FBNzkzokDO9Mfkg9Mpk9/avVgzURalsLaP4uKJIbzx+teDz65GDy0AUZ7BRvGLL7nlis
         LU6qWdNfDepypQdYpZUVJUm4N0jU2qotNUPhI2tMeehHr5EyhAbuLmbAS7GyqLSEx2DW
         V2AmvudEq7829pZwaEfKwEH2+QCa8eqqdAZO12zO+ZJoYkExJAwPZedy1GnPooAZ0PfF
         JesQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798501884; x=1799106684;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yKN2+A6wtDjkpmr1dCrgHiddGzJCe3lCbuo0M/aasaY=;
        b=SKnllGSlB3HRa91hMwZ44uSo4VfYyiLwp/okhTFzt4Mscdz6QyFre83O2NT+x5pfIT
         6UBATNn6J1djLccUmlUTHjfkvKcUAJIVCbKjD0sVmFndEP3Y8yRDwoUkVVUISjxM7R+S
         06zXBGJwIKmVHwDYnDAMaNBrA/JD5Q6phIvtEpOobS0zQbs6bMYff0EpGhjz6INNgZeb
         8jKAeiY5DvQi+0vRbri8/f3s25q/7k/89WpdF2LcEewPW/WSK/a6Z7QMLZoSUFpjMrNg
         FE6MND97k4wuOCySICBzEBYIVyrLMGq5QPVGBH6GfmbZ6W2Y3KdLK6cNcc1n1r75Ajde
         FWiQ==
X-Forwarded-Encrypted: i=1; AL+hErGLwxFWii12/zmnNa8fxsszqfM8lx+gRvnTamw4eJ8iGTEgjthFwKECvlsT2gi8WXR3eXVClvyFxw==@kvack.org
X-Gm-Message-State: AB4q+uE51AR3J8td0LZf6ylezrZFSAhfASfGZ6X6lidDg6uU2khqArc8
	zVi3w2y5sldk7hn0qAFHw1258oinshPO4pJ8VFMgMCoCW4/oBgT8sb2NVgeVCLgvqZLxHLV4pDN
	anrYAAawTeuasQCQLILXRbUpLQLNexcSnaRAx8h1n
X-Gm-Gg: AZFdTZeBRrRPbpIZympAu6HiaP62ih2gys+UOJ8oLisnq5tE/ek6D4ir1sc7d4VNm7O
	WpHFS/krrR6QE0FGUF/WcM3P5anijWapeEMA7BcE0FtkcDJeCld5t3gM5C4jrtOkJqJuxsj7ZMk
	TcHTCXYHMmegoyKB44Mn51zmi7WlzrdJGd8Hrq/kTYOSUrq/0d7z59FzLfrWvPoOUI72O1mKtNy
	opUtEKgB+Ksrbk2pRYycXa7GW6X2t5Y8wa6oMr/CWZos5XYaQRkFL0n+tVC9qXmeQazVOY6b6Xj
	W+LAqKMc8rcGHQqSYOEk187C/BVjlTEPyiDnNtOzbkX/ecF+a32+qpoNBLy536icsOhUdixPEZs
	YPlNUQj4fxo9BU73P/6i0SOYWJ7FBh3uevwkFVLie+yISo2WRZpLLusPf+iwm9J+m+cO45+YlM9
	vUX8z6N5y7GzsmRGs=
X-Received: by 2002:a05:600c:c116:b0:4bd:8de7:210d with SMTP id
 5b1f17b1804b1-4bdcdf5a5d2mr2601815e9.9.1798501883749; Mon, 28 Dec 2026
 15:51:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
 <50e92efa2fbec41802a865ceec2c0a61@kernel.org> <ayrrKHpU4Ujs0zcN@linux.dev>
In-Reply-To: <ayrrKHpU4Ujs0zcN@linux.dev>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Mon, 28 Dec 2026 15:51:11 -0800
X-Gm-Features: Aa3M54rMFDWm7Vk3qpHrBsLHarfvUYqYwaZtHjcOs9-c9qRHjAuj6VT-e-JUacg
Message-ID: <CABdmKX3jJ95bnEN3Bj-Wy-1P32rPow71bZGWBoGntXgfzA60NQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
To: Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Suren Baghdasaryan <surenb@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: k9e899xghmzxhcwa3ccp7hkxjqfgnb18
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A4EEA20008
X-Rspamd-Server: rspam07
X-HE-Tag: 1798501885-504085
X-HE-Meta: U2FsdGVkX1/dtoBratn6zDn41MaykoanWfAuEvwQ38EU2AbZuP8F0VfA5uBP3FtHLdqcDzCWMKpxeiHwZfqYKcj3AtDv1AKO8o6Twx87F18OiFBujY3Zw+Oe9swfnEDfCVMWiiRut5LBfyEjxXlosFmffGnpcLRj5j2GnuD/8H1IEUb9HRlIPcsOBfi6SAHfzYcjndi2a/VvD1xTtwTdLrmT6GtmUzTDIA9qZ3FUZpMkfEv1YzdalIorJSA5qQRHxwb1u9Hkqi2NerozFrmkWITuu3tuhbewoZgjCSWcFIwtM0t2mXYI1J2tq5b9M33KmU4GPLFVKh6ux8ufdvRNBoTlmw2MVzPbee9J/PSZY0ZWIgWOOwFX8zLhVwC32PZ/MA6URpvrZJ7uSZUvSZz7wDhxRwiUNLvmBjquXURaaIS6uXMe9qqKn/YaZ40XhHCn46IF0KJdbYca0e1z02HB854eidUlKhHWlY+ZcPWiM+OakELi4VnUNbNiKjtE0EYYuL1/YoVjhr2cFa7wX7/bM8IPF3w6sUB/E1KKKkqztUjkOKUuCw6jpxgtxSWuHXZE7KLtoiKZltfXionEonjEnEPpgK6+Uz6xyUu2VgWC4ySE5brBzd818cNBG/aoPD4haBU44QBprun63KQhA9XELas4YhWncrQiqf5GUzDDxEHWzkt9L12tbHlxynz+xf8KH86fGDY+Gx8rYszF8vah+F0FrMP/uG8l0WLHNda3+xizl4IKvcAnlrVjly83f+p00Pk2RkF0qFmme/HJjdko7Zpw3611EaXEjIURfqmSG2xIxUElEz9ftcOdpd4hz32S8DKlkCRZ7gXO2b6laAWm16XQn/nXZeElTpdhKcT/fzbKJBRENJVD4FHObPU/yjChXo7gDbFXIQZ380SkvHfCR8B/TV65iqy/8KJYFpFsM+80neo8lAZeGLohKk6ONJ8hR2fLriFr9nGtzC49vn7
 XWK+6v0f
 7hh7h4OlQHZUWKJsRdbyZuRX39KHT0gHhcHNF/GLGNF4s6V5mQG8t1ASbOREDpm25OdRp0UgwGqocJRvo86nosdZ57FJImKgKmsMwCA3L3IYtT0Ko3kWpFPS6ahlMGVGVl4EDfmJdpekqfG7/X1mWe7EUbogfd8cI9VCfgOeipiM+isDUonuIYVZoys9rLe/Wm3dZpB9x4ZhbJGlexQgGFDzhzfGlNqwfT6Cyh1nyMld3y1WuuMarSPZAc+UCMwXmxoQRNVuS0p+sXqcE9aTtyb/JiCVonqe1OVV7mn1rv7Y2ZFLkfIkHJB52ctvlB65kKKaiXtlVw6krXZ8+5/3pJMS//LB3i8aWlz3+uwII5j7EtfSpi5kBTzz/fitPY6b59MlbdoolvhG3sJwuwSqb+YFxuw2RZcRFbTmjyp35Wz9EtigQRa+ACJTAbdnne/2ELv/HOkPgG6aybknd5o++p0QidErzJs9b3enxUPNx+jb2ipkEHENRq5qquxH00etCraWW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 1:29=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
>
> On Tue, Dec 22, 2026 at 08:48:31AM -1000, Tejun Heo wrote:
> > Hello, Shakeel.
> >
> > On Sat, Dec 19, 2026 at 06:02:32PM -0800, Shakeel Butt wrote:
> > > cgroup.freeze (patch 7) doesn't serialize its writers. New cgroups
> > > inherit the freeze state under css_set_lock. For each cgroup, the wal=
k
> > > sets the freeze state from the cgroup's own cgroup.freeze and its
> > > parent's current state, and updates the frozen state, in one css_set_=
lock
> > > section, then sets each of its tasks to the state of the cgroup the t=
ask
> > > is in at that moment, and wakes the task up after dropping css_set_lo=
ck.
> >
> > Two problems show up without cgroup_freeze_mutex. Both reproduce with a
> > sleep added before the walk:
> >
> > - 7/8: A second write of the same value returns while the first writer =
is
> >   still walking. A second "echo 0 > A/cgroup.freeze" comes back right a=
way
> >   with A/B still frozen and its tasks stopped.
> >
> > - 8/8: P has no tasks of its own and its child C has cgroup.freeze set
> >   with a frozen task. On "echo 1 > P/cgroup.freeze", P reports frozen 1=
 at
> >   once. If "echo 0 > C/cgroup.freeze" comes in before P's walk reaches =
C,
> >   C's CGRP_FREEZING_PARENT isn't set yet, so C thaws, P goes back to
> >   frozen 0 and the task runs until P's walk gets to C. This doesn't hap=
pen
> >   at 7/8, which reads the parent's state under css_set_lock.
>
> Yeah, I missed these. I will fix in next version.
>
> >
> > So, the mutex is needed after all. Can you bring it back with a comment
> > which explains why it's needed? The above should make that more obvious=
.
> >
> > >  - Moves inside the tree: a migration, or a CLONE_INTO_CGROUP fork, b=
umps
> > >    a counter in every cgroup whose subtree holds both its source and =
its
> > >    destination. The kill walks again if its cgroup's counter changed
> > >    during a walk, until the writer has a fatal signal pending.
> >
> > A writer inside the tree gets SIGKILL from its own first walk and doesn=
't
> > walk again, so a task which moves inside the tree during that walk
> > survives. With a sleep added after each cgroup's task walk, a task move=
d
> > from a cgroup which hasn't been walked yet to one which has is killed w=
hen
> > the writer is outside the tree and survives when the writer is inside.
> >
> > Patching this up in the loop becomes nasty. Kill and freeze are doing t=
he
> > same thing here: push a state down the subtree, apply it to the tasks a=
nd
> > catch the tasks which get in while it's in effect. How about unifying t=
he
> > two instead of having kill piggyback on the freezer? ie. the cgroups ge=
t
> > marked as being killed the same way they get marked as freezing, a task
> > which gets into a cgroup which is being killed is killed on the spot, a=
nd
> > both go through the same walk under the same mutex. Then,
> > subtree_migrate_seq, the re-walk and the fatal signal test can go away.
> >
>
> Makes sense. Will follow this in next version.

Hi Tejun and Shakeel,

I like the idea of killing migrators on the spot and dropping
subtree_migrate_seq, the re-walk, and the fatal_signal_pending()
check.

But putting cgroup.kill under the same cgroup_freeze_mutex brings back
cross cgroup serialization and priority inversion for OOM killers.
Getting rid of that is the main motivation in the cover letter. This
is similar to a problem we already see where LMKD (cgroup.kill) and
CachedAppOptimizer (cgroup.freeze) stall for seconds on cgroup_mutex
under memory pressure and / or CPU contention. Moving them to
cgroup_freeze_mutex avoids stalls from mkdir / migrations, but still
leaves them exposed to priority inversion / preemption.

The freeze and kill walks are preemptible and explicitly call
cond_resched(), so a low priority background freezer thread holding
the mutex can easily get preempted and stall a high priority
cgroup.kill. Both of the races identified here are freeze vs freeze
races, so cgroup_freeze_mutex is really only needed for cgroup.freeze.
Could we keep cgroup_freeze_mutex for freeze only, and have
cgroup.kill track active kills on the target cgroup rather than
pushing a bit down the subtree under a global mutex?

For example, we can keep a per cgroup active_kills list on the target
cgroup and a global cgroup_active_kills counter for a fast path when
no kill is running, both protected by css_set_lock. Each cgroup_kill()
adds a stack-allocated entry holding task_pid(current) onto
cgrp->active_kills before its walk and removes it afterwards. In
cgroup_migrate_execute() and CLONE_INTO_CGROUP forks in
cgroup_post_fork(), when cgroup_active_kills > 0 we check the
destination and its ancestors under css_set_lock for
!list_empty(&anc->active_kills) to decide on immediate kills (using
each entry's struct pid to check the writer's pid namespace for
SIGNAL_UNKILLABLE pid-ns inits). In cgroup_migrate_execute(), we can
send SIGKILL inside the same css_set_lock section so it is already
pending by the time cgroup.kill returns. kill_seq and the per-cgroup
kill_mutex stay as in v5 to cover a full kill starting and finishing
between fatal_signal_pending() and cgroup_post_fork().

That keeps cgroup.kill off any global mutex while still dropping the
re-walk and subtree_migrate_seq. What do you think?

Thanks,
T.J.

