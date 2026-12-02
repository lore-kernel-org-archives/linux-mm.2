Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D4A4606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGVmmeFe
Received: by kanga.kvack.org (Postfix)
	id 311CA6B05B2; Wed,  2 Dec 2026 17:08:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C2EF6B05B7; Wed,  2 Dec 2026 17:08:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D95B6B05B8; Wed,  2 Dec 2026 17:08:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 940366B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:08:20 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3366A1604E0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:08:20 +0000 (UTC)
X-FDA: 85500432360.27.C47AE2B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 86C18140013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:08:18 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dGVmmeFe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796249298;
	b=gGiuQNIuDreGP0Zx21LnVlfC4fLcagqxOXj1hTZ+2ro3mFOyor422dLGjncWxXC5yT5eU9
	wUZHpnqRcbkeFUmHi91gZxti/0ZqkPi3lLjLQ6N367ZPcVQEU0ogS3QG1c4UC6jfjq2Sog
	T4jFSmWpL94+uZyQ4o40ptXTlqDaqfE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796249298;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rb4dfAx0zxHY8JK5oTcU5KogSpqb/L/aamAfCrUr1lk=;
	b=4fgjhMC8nxwmu7LssdDR0DMPyktTKklZImbJh/sEiSgzbuOgZLk7fvV8Spt2VfU47lLTyd
	SjbcwZ3uQ2JKctviexbgmDMGvNiDXq7Ynn13At9hzlncpiDdiB+byV/u1V8ybr9+UyYnWe
	A2uxn77FkAsL9b8HsbKVVJe5dq/z+ls=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dGVmmeFe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B58561D0C;
	Wed,  2 Dec 2026 22:08:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968B01F00893;
	Wed,  2 Dec 2026 22:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249296;
	bh=rb4dfAx0zxHY8JK5oTcU5KogSpqb/L/aamAfCrUr1lk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dGVmmeFeBzCkFilKBotFkViorltZt/OfaRi2bqNv30q2j8+84Hhym6B4TgfkWBnJZ
	 Ipi9v8ZJS+aa58f00hXxipbti/Mme1xKuZl5FTy3cCqk3kClp0GFvY2MYPjcL8gHrh
	 g3ysTvDQqb1lc1eQIgQwZfqsFsCOx2EXd9R2sSsAwEgqHqBAVwxmdttHw5TIeQI2mg
	 68Rpls2S2iiOLRuYaqv2lPgf9U4O5CH4bjZmMp+V9rO3vmeWeTUml6dZhx+0D24PMv
	 xIy4PZBCIuN8tHjYuGen+bXHBLnJQ74rkqIh2sEC9HIs3MT3r0hiV5+C7sPznXRQk5
	 vjyaElhBRjR0g==
Message-ID: <sashiko-outbox-246678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, =?utf-8?b?TG9yZW56byBTdG9ha2VzIChB?=
 =?utf-8?b?Uk0p?= <ljs@kernel.org>
Cc: "David Rientjes" <rientjes@google.com>, "Ben Gardon" <bgardon@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261202212147.379270-1-mhocko@kernel.org>
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 22:08:16 +0000
X-Rspamd-Queue-Id: 86C18140013
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: 657hriahcw6sbp7p4t634kb8yhm3e7gt
X-HE-Tag: 1796249298-346756
X-HE-Meta: U2FsdGVkX1/jtIUDUBgB4Gl9KqMRzdTI6ydjBAaVuRFkWToDTfDMlPBijELB9fMj0a1HvCT82BGKlK2OiveZFjqxA0abUs3dPyw5bQ7cyZGgrYUq9t0R1i0gTuIi5UcJBL4Wp9ejMZZWZc2BvhkPtklZg1cZqYVZJS+Ydrba2SvglUpxBHFkKuFL+ceLVeQKG/4lNvJViLZCMVmoUCewKd0ybgZh3jbEnIHEQV0g2uXA+76O0FVz2g+Fn2JT1vUifzd1Dr1TcGe3uUL32PkbXtIxZtjxioXo97eFvNs+oUPUnA0ZrZNPQIJDhbNAKrdGd+FtuUsRxI+ulkX9Cycdyx/DM54CNKtcS5dtZJiPoIQ/LxB3tqK3vCnr/544lUYaDv5EYycMFrOTZKiN6pGtGqbRYZjYhqm+imJsjFUuzNXJgCm5lOUIHGql6nGW5S+1sdRtlAaMRRrg/GclVd+4ebcdUHBrO0DpNIsdsZxZsj+VOnvPg0s+q0O4tx4JgUW0P/ih8lLBWSRUgvij9cfkkDnRxRz8Zbv15lyqabcM0yc2RkUiRQZYm+lgYhcLr7pPODAoe2/ANlCcHdMrimvWF0mOzWjWvy+CDviCIQgR5WQnz4x36oBLwhUlo8GgFr1trkvPpiFK3xIb67SIzEuhd1LuK8AosVOStB8FmbTHlObqekQ8k1p0zBkSj3E+dVFvdR92Um7EqCr4etEkY/qnCdLiqhbrKsXLn7TtB1jM+X2WItwBKRGpcr9+tL+6glQg9TBjaTUyXqk0S1nrNjk2UnLA0P7t5vZVDz1BzrvLPKQTV4TfeTNDus+KDre9T2xFh+lj0QTN2VxlU7v+gGFCF6CC7A5hcvTXSwc+YuP9dIDFphOoiRJZlvOzWBmqZcxvjiu7u0DeBQq2Fi6ikEcUn7gWFOkHKRGkSJSg/i7La8b5R55lf1/IPcUs+q9dBMx2tZ8jPRbF2ELk286nhG1
 NEhgzFbA
 LQ1UTdk/XSZjHwhnesIQQ331CccfVLYzSy+SSUkuNrwFC63y+GjRAuKc4DC/Iq4eUuEn4u1gWq4djXlUN/P/DvU6dbqPbuGw9IGAqWI7kJC3w/yYgluuR4e27ciNxC33pUo7xXsV9IOLtenwfnTWdHR1to8pxBTWNk4SH76emPE3RoBbaQcd+ynGEmirOWwOHqBMSoHRFHZ63k+u8+BdpRlN2Dm9Bc/BpQVJr+/pNMnZIOMUtI+Hyoa7FnBRC5a+e8brqyT9b7w+caSGzsI7o8etr66zfFxvgR+B/HXHizLRymc0joyKn68aLDJlYVTT3cqYpJNdSCr81/G9Ghx+EBQ+bbcGVPfyqXgBD0HGWbAM9Zki3fL+vpsMck/l7AThB0wqmmP/2lLdDx7JqQEU7yd24UcWiafUIHR+poo2YpvEPazFB84uf7DFJahU83hOseGPWRXelS93FU6L+tQ9+wYm35MbHGOcdpN0vfHG+PWW9q7+3ofgKsPly5s5fPfCRkUuZzA2pdmWTlKuPBS8cWdJEJVg0ln+dukEPA/Ww7pFPUSV5NXUMSAjUhXL9NPcKVc754+DkleEDbrIFVf3Ixl8QSj9np7P6KXzK5z5m0ovJmpIK8efF0klz2d46b1fo1ITl9wVE+OMOm73qcn2brhZOPbxxteaRsJbMKToBX65W8jj3GLF6WzLQxfLofQLALO1jjThe8RjznjS5DbbCTVEY4etWgSbuYwjk9omg/vl/J6LbuNY3ZqDqwcAPNz5Bk5B6xiBgcWPf69TJuN4Do4hJuF0tmkg1raVVOlsgFyhoCIxjRk8g2ZWODp+set22XHBd1Laky7aDeoMoXz6qKiT1dNYmDX3LTzy1H92QLscen61YQUztUImjFSKNgtL9IYYoUJQs/hwEdZJ+OAq11KWv7Q5GgNwIxqkqM3mVx8P26DQfXSE82ibfbpumYyLL5lHpzsgSR0ttbQU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: delaying MMF_OOM_SKIP in exit_mmap() breaks oom_reaper
  synchronization
- [Medium] mm, oom: redundant rcu_barrier() in exit_mmap() and
  oom_reap_task()
--

commit d8b9a20b6dcaba9ce0a826a457c923a1fe4ea9c1
Author: Michal Hocko <mhocko@suse.com>

mm, oom: add rcu_barrier before hiding victim from the oom killer

This commit calls rcu_barrier() before setting MMF_OOM_SKIP in
oom_reap_task() and exit_mmap(), and moves setting MMF_OOM_SKIP in
exit_mmap() after free_pgtables() under mm_is_oom_victim(mm).

> diff --git a/mm/mmap.c b/mm/mmap.c
> index ec55ccbb88055..deec8f3d20d05 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1318,19 +1318,11 @@ void exit_mmap(struct mm_struct *mm)
>  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
>  	unmap_vmas(&tlb, &unmap);
> =20
> -	/*
> -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> -	 * killer will only skip this mm if it's already freed all it can.
> -	 */
> +	/* Free batched pages during unmap_vmas ASAP for oom victims */
>  	if (mm_is_oom_victim(mm))
>  		tlb_flush_mmu(&tlb);
>  	mmap_read_unlock(mm);
> =20
> -	/*
> -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> -	 * because the memory has been already unmapped.
> -	 */
> -	mm_flags_set(MMF_OOM_SKIP, mm);
>  	mmap_write_lock(mm);
>  	unmap.mm_wr_locked =3D true;
>  	mt_clear_in_rcu(&mm->mm_mt);
> @@ -1338,6 +1330,15 @@ void exit_mmap(struct mm_struct *mm)
>  	free_pgtables(&tlb, &unmap);
>  	tlb_finish_mmu(&tlb);
> =20
> +	/*
> +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> +	 * killer will only skip this mm if it's already freed all it can.
> +	 */
> +	if (mm_is_oom_victim(mm)) {
> +		rcu_barrier();
> +		mm_flags_set(MMF_OOM_SKIP, mm);
> +	}

[Severity: Medium]
Does delaying MMF_OOM_SKIP until after free_pgtables() and rcu_barrier(),
and gating it on mm_is_oom_victim(mm), break exit_mmap() synchronization
with oom_reap_task() and process_mrelease()?

oom_reap_task_mm() and oom_reap_task() rely on exit_mmap() setting
MMF_OOM_SKIP before acquiring mmap_write_lock(mm):

mm/oom_kill.c:oom_reap_task_mm() {
	...
	/*
	 * MMF_OOM_SKIP is set by exit_mmap when the OOM reaper can't
	 * work on the mm anymore. The check for MMF_OOM_SKIP must run
	 * under mmap_lock for reading because it serializes against the
	 * mmap_write_lock();mmap_write_unlock() cycle in exit_mmap().
	 */
	if (mm_flags_test(MMF_OOM_SKIP, mm)) {
		trace_skip_task_reaping(tsk->pid);
		goto out_unlock;
	}
	...
}

With MMF_OOM_SKIP moved after free_pgtables() and rcu_barrier(),
exit_mmap() holds mmap_write_lock(mm) across sleeping anon_vma, i_mmap
and RCU barrier waits while MMF_OOM_SKIP is still clear, even though
unmap_vmas() and tlb_flush_mmu() have already freed the victim's
anonymous pages.  If oom_reap_task() runs during this phase,
mmap_read_trylock(mm) fails repeatedly and oom_reap_task() finds
MMF_OOM_SKIP unset after MAX_OOM_REAP_RETRIES, emitting false "unable to
reap" warnings, task dumps, and debug_show_all_locks() output.

Leaving MMF_OOM_SKIP unset between mmap_read_unlock(mm) and
mmap_write_lock(mm) also lets oom_reap_task_mm() grab mmap_read_lock(mm)
in that window, walk already-unmapped VMAs while blocking exit_mmap()
from starting free_pgtables(), and set MMF_OOM_SKIP in oom_reap_task()
before page tables are freed.

In addition, gating mm_flags_set(MMF_OOM_SKIP, mm) on
mm_is_oom_victim(mm) means processes killed from userspace never set
MMF_OOM_SKIP in exit_mmap(), breaking the MMF_OOM_SKIP checks in
process_mrelease().

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 3fb70495f0826..6ff2650e1d58c 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -614,6 +614,13 @@ static void oom_reap_task(struct task_struct *tsk)
>  done:
>  	tsk->oom_reaper_list =3D NULL;
> =20
> +	/*
> +	 * Make sure that pre-exising call_rcu users will get a chance to
> +	 * free up memory. This might have been exiting task itself as well
> +	 * so call this before we hide the current victim from the oom killer.
> +	 */
> +	rcu_barrier();
> +
>  	/*
>  	 * Hide this mm from OOM killer because it has been either reaped or
>  	 * somebody can't call mmap_write_unlock(mm).

[Severity: Medium]
Can oom_reap_task() and exit_mmap() both run a redundant rcu_barrier() on
the same victim when MMF_OOM_SKIP is already set?

When exit_mmap() finishes first and sets MMF_OOM_SKIP, oom_reap_task_mm()
or oom_reap_task() sees MMF_OOM_SKIP and jumps to done:, where it still
calls rcu_barrier() unconditionally and stalls the oom_reaper kthread
before it can reap other victims on oom_reaper_list.  Conversely, when
oom_reap_task() finishes first and sets MMF_OOM_SKIP, the victim is
already hidden from the OOM killer, yet exit_mmap() still runs
rcu_barrier() under mmap_write_lock(mm) before tear_down_vmas() and
__mt_destroy() can free the VMAs and maple tree nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202212147.3792=
70-1-mhocko@kernel.org?part=3D1

