Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1684A606A681
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DeX8u9Bl
Received: by kanga.kvack.org (Postfix)
	id 2B0A06B05D9; Wed,  2 Dec 2026 14:23:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 260AF6B0622; Wed,  2 Dec 2026 14:23:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1772C6B0636; Wed,  2 Dec 2026 14:23:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E91666B05D9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:23:21 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8D4B416044D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:23:21 +0000 (UTC)
X-FDA: 85500016602.29.27B9845
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf13.hostedemail.com (Postfix) with ESMTP id 716C02000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:23:19 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=DeX8u9Bl;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf13.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796239399;
	b=7xc2ojK0Sya48yulAfY9GQhaTEdel7sc6Lt7AH99/BX/feWkNJkM68XnLzkKfFWHFOOX1l
	6nMSGgs+6EGcV7ktULbQJjoBKSh5dTyB4wUJzupBWYHBqszOV1mdPYWYfaZ1QdqO0vP67X
	ZLFtoF5JPxVcTsC3FMkSXcBIgwW5+u0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796239399;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2oxQGKpd+Gg3fKYjowXQ4oHt9bIWDVvRp+Vfrju5wYA=;
	b=AU85EvypmQB1EiGHgPmn6NXxt5N1oG1+Og8+F5ZQKxM0u1RKb6Yboy7UrmfpueK6fju5cj
	YVjpFgGHpQRQi3j8NUO2PwojCvHI5kGm10dTntd+hOSKBDxsQMqIQb7PKJKGdlDP06KWPc
	ygUJpa6bdjDp7Jr7aTeOvBSeAwWisiw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=DeX8u9Bl;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf13.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so117092115e9.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796239398; x=1796844198; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2oxQGKpd+Gg3fKYjowXQ4oHt9bIWDVvRp+Vfrju5wYA=;
        b=DeX8u9BlqBSQi7/yxYSKZZ6Agjp6Ad27uvGBi3URFVpVzqJqWOVYyXg3UZCrkAve7R
         LohceZE5uXBIceU7ZjLfJPn5l1JvEUpSuz4QHCHtPCOia/ifIpG1iGiTLVWD/bj3k/uz
         uHXfc04HLEs5YXLKnbi90dQNm3vDD1b7ECmPc5Tk7ZkCmIER68/h60fV+YeFGg26yUXz
         urSJuIRi5etTwd6bgolDR1SJdPNT900FXKPH73Rn/B+RDz+05bUi4+9AlHyM6QKXTqnf
         odwKC3/spJlaKn96J0C7IEtQ/nZtUGvpAo1Vtx3lzCj/vWBRd4pnyzvirtwM6HbMYgPh
         GqLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239398; x=1796844198;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2oxQGKpd+Gg3fKYjowXQ4oHt9bIWDVvRp+Vfrju5wYA=;
        b=joHuO79XKZaHbkNnIpITbRT3ffGHoxnv2MrGi+1lzSjSVjoRUaEkUyKnaB0sUUU289
         lXdEG/OP2le/lds3v9+aba2jZNQplLHOpUs/pfRtqvXED2Crf6gKvLf4X8Os74tcOV9A
         HIZ+QOlwBFNA2DKDXOiY3KnHugipsECuhUrVk19fYebIx6c6muXgKOO3A9pYGzTB79L5
         bnRCWAqje5Q+xTj7vR+RxkbCjydFisvJF4rqtikqSGxdghGgcqgOls3PvjOcnEp9xeKN
         ijQUXm6oE2u9giL1yd6Bs2cEPSdW3y474Pvtx5CcUzlGdzMq7Ys+lB/MD3heEnGhIk3e
         ChfQ==
X-Forwarded-Encrypted: i=1; AL+hErHXWRTF34d477QyGf/uemDDmlNEgsyseJUpgZw4SZm4SUiBFf3LBypvRKKrJhRR8D/VmfiM1y+R3w==@kvack.org
X-Gm-Message-State: APuU4Z8Fr+KxhvteWo82/hf9CP+YwvjxgEFdm3MEaE29cwrmpaIK/L7i
	zXVhoCeCpZhCsGR80E5DAgzKxwPfriJ7EaM54CvuEqoMYHoaUoH76eTzA5QtOUhOSKw=
X-Gm-Gg: AZFdTZfuTcP8MxgLktVCatx99YWMvHCuyvLP5RcSDDqd8ucHZ2KFlg3+Bzn7VebW4p0
	pzkZ/zLQYS/LWuEZdrzfpR0FbosbsISYjB1z1guJzJBZpjLE62mRLFC0kGL3XadoWBgEjSbUIL7
	fwAWfF9O7BWdbjPvM2T3zL70PEB0WkYa4Hxh2qVAy92duC5gDzcHATpSqq3yU9gvsq1MHiSECB+
	zdKZckq8cgQ0ucJ32DmSfPGRHdXqB4+XknbjIH9fgCb75lyel+6dS8Cdq/j8g8E1rXxZ82Fl8tp
	Aydmpsnm5gCsH9sEa/2IGPUgPO3AptH+g8q6/reCEjUVHCYYOVVdEAyd/WUV85tCnGjfUsYG97v
	GLTba9rJh9YqgfyjaAGMxlPrvFusm+ud0WDffiIPoPUrRjcn/bZTk2B6y8r5F3pG1AK0xmXseMJ
	lz6EgerhsH7Jul1cy2Hy4XNZ0CHyn5w2nXmkwh/JQy6ZOIil3f1l+DFKjvCvEYpvUSt2tFoaKsK
	uMsMu0IG+74ThT8W7V9vz54GpMypgPKjwL9PX8wsc+PDdybLn1iDcQ5eXRfT9xdidZ5ZiYSYUc9
	i5S0QUVl+2A/LCVyIp+dOwDWPIAlbXPSJ6cNOiM=
X-Received: by 2002:a05:600c:4f16:b0:4a2:47:b79c with SMTP id 5b1f17b1804b1-4bb8882a66emr896978025e9.32.1796239398160;
        Wed, 02 Dec 2026 11:23:18 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm7437195e9.11.2026.12.02.11.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:23:17 -0800 (PST)
Date: Wed, 2 Dec 2026 20:23:16 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 05/10] mm, oom: thaw tasks sharing the mm with the oom
 victim
Message-ID: <axBwJJgSGlaReEgn@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-6-mhocko@kernel.org>
 <sashiko-outbox-246215@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-246215@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 716C02000D
X-Stat-Signature: nxe4yhuq4u3fx5j5jye5kokdqfeq1ad6
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796239399-520556
X-HE-Meta: U2FsdGVkX19U5JkZ8Zd+GQLyoAXgDOxUP/vJYkRVh4i7VY/33SAL8lRutXCsSG5pLFewQh/UcoDD3GbaCaE5rZbk5u/uPJoTr/8lIVYcIzPgJFMg8wjtCxUNY8kJ8neqJmKXF6lhdv2XIqRE1sWL8SrzFJJ0aEhe0Wu8odixK0UZDmZ5ai6/pQmIvC9JQwMYTx1o/DkAhYZlNk41LQ3Y1vh13MVETtVWWqSyNBUO2Q+X8AJRjkJCd/u+CsdSHGYjPFaC6N3CXSzbytorcyyolCsMQTQgG1qL11IhRaOdjLNlx2QnZRphZ8fEbcWdWTQHlwh1UsSiqxllT5ndIw0HtR8Bz3Z9ZSTZGkx4IHE2f331KpYI7cgROS6sPaQnnUJxLYVXA1Pejo3F8BQgZmxg3kDkXG+jxOHo7whUNYmX4L7VJt54p5cBmZ9FAKkozVrbZrKG+j7shZ9aKllCJ7x3s5OlDKjaHd/0+/wEIGExXrsvtCidYG8CRVrbTxhL+ZgaL6iGVmguTVC6+1gs6HeQpF7EctZ+OwyLHJJTuVqL6KXmn/3kdY5zjiK/WdtK/9HviEkpLtAV/0yAsrE7gIDh08DY2lDfLIDWxIVgiKAcAyrRvh8NMYJv39Ng6jqj3h3lKYDSa/uFiiwhe3BrJgaaFR2hhnrCZHg3J9pXi+U5rczBs+59U2e37QViNlRKsGKKWfPB5icsif8GJvhkUcxWILynM+PRfbSot8WVcnDnNy/CChv/KqMkn6jMntHGGl2r2hBh8xiitugBgRsU/ICaSf+3QalS6zqZ2RZphTs9mzsF4LsMhl+1O5VON+HDbj90s+FFWnQxbkNegPZoGIh6aTbBH2o7eovpLJO7XVAKUMXjExY+r+01Ft9yGuPltlMTcwOLl3Eg2ZsQUq4r1P0Hag8zrDWdm7QHN/vebsE0WW+QeFhQY20bHIADGPpBAyejuwyCYXJw81UB19bYEYN
 Ct7BJHnm
 kic7suRxQoudoW1HUuyoCycmvt3qYTI99Rec//RnLkqAuOrKW90VYPcN48HNr9r4p7Ej6gGTIfTXRGDX2p02uP3RsFZ0B54F+fHILcSyKC7YVBoUna/AbKtJ3qw2rff9KjLCM3nuJJRkLuBBTRjFEhjKo7ZVB/9n7EqPMj4hBVdYct8iMsC/H51cZyr8W4B9TtuvzjHx72Em+v6+GOgJNsbxkr+BB88jRMSSo5dmrQhfMH861m86Bq9evJ/cGOWljhRzfZfOrIb+MPa9BBPf1a4gldZMyMU1Z1i+V7TaiOOD/cLBcngzBVFpXCmgBchzs9NbixObB7wRauNG/2VKxm61ClUKY7dyHohst8C9T3x7Jb7hWK60sb9q50pxlHSSSK8V9gyEVZw/OV+hGVrA/ObZth6NS8zQcXJ8zGy5E6DvROBc6vpGGimttJ/D/BuirT4ZbyEV5QxDvpheWkrm82isKRNPBgPyIV5UC1Cg+tpiC5DFKoaDWI5BkYpZOKBrrIq+nDGrlhUEJAHyHGNydP7EBMyT09gUehRB8PvftJFpnEyGHAcvbjGuAtgYNm48AIgbj04X6E11ISLObTPIRuPkgPmHVMxuoSLBtGUscfghlYjpXCYhSjTJMMlIVRTwtu4eG5EaBTqFMEcZeJC1EjZVy4AShAUM6WHd3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 16:30:59, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm, oom: thaw_process() fails to thaw shared-mm tasks in
>   __oom_kill_process()
> --
> 
> commit 342e5dd06461083fcf31f5a288fe32e31c789a6e
> Author: Michal Hocko <mhocko@suse.com>
> 
> mm, oom: thaw tasks sharing the mm with the oom victim
> 
> This commit calls thaw_process() on processes in other thread groups that
> are killed because they share their mm with the OOM victim.
> 
> > diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> > index 56e65fa1b08e4..aca0e816b87a8 100644
> > --- a/mm/oom_kill.c
> > +++ b/mm/oom_kill.c
> > @@ -990,6 +990,7 @@ static void __oom_kill_process(struct task_struct *victim, const char *message)
> >  		if (unlikely(p->flags & PF_KTHREAD))
> >  			continue;
> >  		do_send_sig_info(SIGKILL, SEND_SIG_PRIV, p, PIDTYPE_TGID);
> > +		thaw_process(p);
> 
> [Severity: High]
> Can thaw_process(p) actually unfreeze p here when mark_oom_victim() was
> only called on victim?
> 
> Because this loop skips same_thread_group(p, victim), p has its own
> signal_struct where p->signal->oom_mm is still NULL, so
> tsk_is_oom_victim() returns false for p's threads:
> 
> kernel/freezer.c:freezing_slow_path() {
> 	...
> 	if (tsk_is_oom_victim(p))
> 		return false;
> 
> 	if (pm_nosig_freezing || cgroup1_freezing(p))
> 		return true;
> 	...
> }
> 
> When thaw_process(p) wakes a thread in __refrigerator() (or a thread in a
> TASK_FREEZABLE sleep that enters get_signal() -> try_to_freeze() before
> checking SIGKILL), freezing(current) still returns true if its cgroup v1
> freezer is frozen.  The thread goes right back into TASK_FROZEN without
> exiting, leaving the shared mm pinned and failing to avoid the extra OOM
> kills or panic this patch aims to prevent.

Correct. I believe the following should address the issue. I will fold
that into the patch. Thanks for pointing out. I always forget all these
details about freezer. I thought thaw_task would act merely on grounds
of pending SIGKILL. Mea culpa

diff --git a/kernel/freezer.c b/kernel/freezer.c
index a76bf957fb32..61a4c1607743 100644
--- a/kernel/freezer.c
+++ b/kernel/freezer.c
@@ -44,6 +44,9 @@ bool freezing_slow_path(struct task_struct *p)
 	if (tsk_is_oom_victim(p))
 		return false;
 
+	if (p->mm && mm_is_oom_victim(p->mm))
+		return false;
+
 	if (pm_nosig_freezing || cgroup1_freezing(p))
 		return true;
 
-- 
Michal Hocko
SUSE Labs

