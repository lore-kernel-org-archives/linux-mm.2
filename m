Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3DCD606A330
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 22:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLwdARY2
Received: by kanga.kvack.org (Postfix)
	id AAEFA6B05B0; Sun, 29 Nov 2026 17:54:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5FEE6B05B1; Sun, 29 Nov 2026 17:54:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94F3E6B05B2; Sun, 29 Nov 2026 17:54:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6AE5F6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:54:16 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D9C7F1C3F3A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:54:15 +0000 (UTC)
X-FDA: 85489661670.25.DB3C22D
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0EB8C100005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:54:13 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HLwdARY2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795992854;
	b=ZTgaUKf61UhLXnJLrIrQy8XJb1HuLqeQ7YvBE/vqYZnn4fiy53H2lGCw1c9IzVHIku+e+v
	khPFgJabABSYLKEm/TiZj8smUYLjxxOLNNO+BOa+rFCk6G6j4OgGHpE2SYrIMb/VaT466L
	qYyFmKrwqOcOYC82/zuPJFS0ZK290fQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795992854;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
	b=JdWB43d9AXL6pKm4JYazWu/uYDgVcENd4FhBsiIs9pSQ+nMbBFmW2YrM2erSpL4lgd2cSo
	1Lb6rk22eFiWlJQXPvabU8s+t0Tk/zxDEISbXoC6sCm+8nyIW0GnQ+CIRt0vcLH9btOrkc
	McwugxpJSNJ1EKWoM6RRdqQKZglEW58=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HLwdARY2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso41806445e9.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992852; x=1796597652; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
        b=HLwdARY22LyK0XKJjWwBzsGjG9UC0ShlWwVfPCu9x26FEdM2hlez+iV6WB+ILok0xa
         XvaOr0bdCXdGqmoIhIzCB1OdDDD/pqY8qOJilIShqHNOQXZfAasB5mA6z0Mf2tfkVDx9
         9L3xavkRwl6Gtxdv0uPlnP3vuW6rtKTlqhAIdVAl0ZSRhnnKy09ZZE3oggehpPcNrQtf
         VILXVPQzzuh6qBPeueRo5LxH643X2eLarpnoGOWQHmSxItMms0sUdfgOCffpcEsdPCkG
         KJDqF092QGbxoNuaKWEzW3WYvAMSh908qyOgof632F4pG4n4moLhZ2QRE8q5S+EzuNOJ
         Xc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992852; x=1796597652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
        b=WUfiunH/GFTmpElIEaCMpl5s28WHSPyr4a+L+QLn30VYCHXGPU9ob1fyEUhjKBswUL
         /D+sW1hTrSYp9wIkHzdSbNhrRrSIg3d7grU8/yezb59YuWvXHIwLZrx5StJCR/PnjQk/
         TMs9yXUFnhNZaD4oN9m8vgW5o8H0jaxSXFT8ClDF8wbunMzc8N1IjqI4vt81KCdv89xG
         J3Ei0X/yE2GUrR9/FV84/h11YppkGGnX3yGeK8rVB0se7c2Cvh+qS/2JKvcG7vgmyB8g
         VDkV+n5dbGn0NxoUvgL/Cg7i3ZVnd9uON+jgnPxt+aQa6ZQgwyFq5uKjVL2lo0SolIpA
         J2dg==
X-Forwarded-Encrypted: i=1; AL+hErHOEC9T0a9m9oYD4465WZr/sGUoIZO4E7MBAvw6v6SoFEmkaxA8SwnkyRYiJndC9Pg5Ww0pbTHF/w==@kvack.org
X-Gm-Message-State: APuU4Z8LPlPijaLcd2DMPlLz7T2NLzmg2ECJ9WfpDsFmdYSzrgx1feHs
	L5ThQ++XtilgF6tNgwCiK6Dz1YfsOY2aVRjaUDCzNXir002iqxrt/JUG
X-Gm-Gg: AZFdTZcErOBQI59JHmmEpr9+BIj8tq/wUe+yDzonfRy6szbMUe6mbBf3qQFhAO2MJqI
	MbWos/xGacZ/6efHlQc8tQ/N7J9CMOeH3OyXCwKi6YSBe7Co67IyCnSK4JNSle6fdGd5fYsi4Ce
	iqm3f4EC+dFKO3JAK5OZKLWOCzPpv6VOJj6AjSWUNgHOKdkxAVxJch7kfHjcX0/S/5B/8N6hrjm
	Urext+QoWeyzwUxXOPr9eqIlLPdsmlKRbiSNceI1kIyYRhys0wgrxBD/qhM3yJtDMj+xse9rOwV
	BrrF4bftuxmGHxiGviDRRIYEMLMVTaEQgApoRlob1O8poa0iDEy4xFQdrZXTS/49UBXXOC/Wokl
	P8YPGnGMwk6A0OIoNnoJ34MPx3WFz9+Pfwiy1op8cToyqyWOJ6MHRYE/jTUkoCfneVGWV+aiHDS
	scoZ2SUlIRhGWbDnDE4JqN3PVZklZMhd3FKGuzr+5JhA9xsnqgceP3YD8Jyr6fxIsCLCA65J+V0
	M3C4Ig/VZT6SHF7egzK1DM5VMSoUD+HS5PudE5DMvMSlXWoAk4gKY8zzJBknmOkqw0gPlYzuekt
	1N1MIEsgkRME8TCHFPryrBOTKxlYL0BbDVpICXFdSBy7w8KiwkyKLCrkujdAOqwK3Vt2mFP3rUh
	yxrJA9ycr5OREeItiqno54bu3T8gQhTusH3+b0UQ7nYWJEdABcNbVd7jbczIdgm6+h80zeQEP/C
	KQcxjvMfKEyFK/BiP9Zyal0Irbyx5C3w==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr670657395e9.22.1795992852270;
        Sun, 29 Nov 2026 14:54:12 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-a047-bb01-803a-be9e-8fb5-20e9.310.pool.telefonica.de. [2a02:3100:a047:bb01:803a:be9e:8fb5:20e9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm61855325e9.1.2026.11.29.14.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:54:11 -0800 (PST)
Date: Sun, 29 Nov 2026 23:54:10 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	peterz@infradead.org, linux-kernel@vger.kernel.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org, shuah@kernel.org, 
	kees@kernel.org, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	oleg@redhat.com, bestswngs@gmail.com, xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Dominik Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and
 affinity
Message-ID: <awyrCYBrJS-CuBE8@gmail.com>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <87bj79s11m.ffs@fw13>
 <20261128192202.93895-1-kmehltretter@gmail.com>
 <875wxgshou.ffs@fw13>
 <8733sjs408.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8733sjs408.ffs@fw13>
X-Rspam-User:
X-Stat-Signature: 5pqy7xnm1gecka3kph9ok1nghzq43bjr
X-Rspamd-Queue-Id: 0EB8C100005
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795992853-807143
X-HE-Meta: U2FsdGVkX18/O7zCeCvowJgmG6z5b1xrYTzFt+QI2aIMnNcc0saESyeLSn8jcNkzmjp1NfqhoC7Q3Anl0SzJGCfAaPvcuZL/WxR81I4Pv726ojRbr9TGj7bYP3EHo9ZFcxQBx78BH18vCtkihf0MeBJk2Z2HzzrC3rrjagaBv98SOK56jIUujR6m66GnGPeNn4ggtxvXywkTL5gMhpPlGi1T2mGDELUZ8VNeJkR3uJ/9nfyuFn5nCigr8edGmjdnjbcDUYJqswQSpoplOPMDNN/UpyhkD/vWFEM0El6Wi9xnrSNHKFCm3s+r3SiMI5m1egAEOaWw/xsiFEvWvhp0SsHM3J83XOgI471+tW+fnjD/XxVxgJrEWC44NKUCjLzQfrzaoZm2Fp8KnT0paMTts9iCFIfktiYOxaJeOYz1NhI9/VAKuBn9GMwSnaPkRUM6mgIKWzCyCwg6AyZovGUUE2u00GySzvEnTLoncvt3TV5g955w9E/DFUgcFAPDPdf62VsvCu8p+Movtdd3NjmvdIl3R6DjdJuLtihjDUjj7z3ii2Or1/S0Ex2Zz/QBD+anAx40aq6NY/Kw8LUURQgQK4kDuyA7+/jQy5+cVwFZOw0h16SJd2A+STIh1eamS+7Fh1ePB6VyAmaJ+H/tD8bPOK+R9EtwdxmNINUT+jo0rrBt8hUTDNRJyv2tEqOkW+7rp+eS10N9xMHCnwBynM28zWMqD5G8+Q7oRKJGil9mAy6yYYcHABhjN/EK4qOk9pU8hmryprmzOCPNrFMDOAD5xHZ3bqS+RSBoRK50gbgqQi0LViFGMf0ntStan46QxDC7Gt03hgrG87gD/UJXhTwdZhDgabxkmONRRltHebo/FLjYMVZM+tLdA5CU9TCslJXnceES4jwc2uHP3pgblN70rk8AoKfpwkekjJIUWwoiR++ITPx1vfmXBgfoeJ508IZfkU7n+N4KdPeEmdCW2u/
 B2XxXpRB
 bBtvSyE/PJnMSP+ZucP5sExvWGX/bGX888Is7nbZ36XkJLZu5EmlvZNoYNX2uiJ7vZqbsqNwu9BUsNBAy7lGQW9t0YjbDcg5JzmQyBNLdSs3ST4RhdyNrDWNExTPeWUEFEC7CRANtdlpt9/lIWdjuK3JQd9HFogmiSvfdeHDEIhyAShkOTb3/cHsmeeCIcCnMcgP53I1JT7cNicjhnOyoQZYG2OQv3W4bidt3BiOxirzwv/97+VuLFbUQOh1mN61DdZq5MWACZ2aB0FPA8Z7+unxyna8+27iGJ5Xt2/FXwOTxkVQVzwNyiTdcqVegiOYM9xDKuHmaTFXPMo33pWX1xySN6SkuW1xavk0kLhXzkPs2njXuhwRdK6C4SDLUe89Zu6DWpW91wo++zKLxuH4HmKbSsoubugHA5HOMFEcgnBjC5keMizfiD/0BzUnh8VOAEEYkwxEzOO1q1NWD9VsH/AAWBzlgROVu2iVYeRDPxyuNV7NZ31ZtDGMD0u/zXWd7u+J/spY8grmDw70RLz4JFH4vXGtgXLgRjXtrEkUforHdQUJGdCp16VpiciK/m0qRuIVmHOk1acMeEAZ+gEeUP0OpKsba15e2wDxn+YFY7qQBGT45pgiPQfdQYjaTPpvB5jh6MKxxGX/BYW+9TPZ7Ml09hG8i08rvH6zIXFlW16EtSLXOnLhDNcph8BUpydGODbHIxOQKW6/0FIKvVxiw7FlrSQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 10:48:39PM +0100, Thomas Gleixner wrote:
> +	/*
> +	 * Remove the task from the MM CID management which is associated to the
> +	 * original MM. This is done here to avoid leaving and rejoining the MM
> +	 * CID management _before_ all threads of the the process have been
> +	 * terrminated. Doing it here guarantees that the MM has only the
> +	 * current task left.
> +	 *

vfork() and CLONE_VM without CLONE_THREAD breaks that assumption:
de_thread() only terminates threads in the same thread group, not other
tasks sharing the MM.

When execve() fails in a CLONE_VM child before the MM switch,
sched_mm_cid_cleanup_execve() modifies the shared MM locklessly while
the parent's threads are still active. Allocation-failure injection on
x86 KVM hits:

  WARNING: kernel/sched/core.c:11198 at sched_mm_cid_after_execve+0x309/0x3a0

Could both hooks move into exec_mmap() instead?

Leave the old MM after mm_exit_exec_release() and join the new one after
mmap_read_unlock(). The only failures in between are killable lock
waits, which require a pending SIGKILL, so the old MM never needs to be
rejoined. This removes new_mm and sched_mm_cid_cleanup_execve(), and
avoids holding the locks across irq_work_sync() and cancel_work_sync().

Thanks,
Karl
---
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -857,6 +857,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 	old_mm = current->mm;
 	/* Clean up futexes and release the mm */
 	mm_exit_exec_release(tsk, old_mm);
+	sched_mm_cid_before_execve(tsk);
 
 	ret = down_write_killable(&tsk->signal->exec_update_lock);
 	if (ret)
@@ -909,6 +910,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 		mmdrop_lazy_tlb(active_mm);
 	}
 	futex_exec_done(tsk);
+	sched_mm_cid_after_execve(tsk);
 	return 0;
 }
 
@@ -1853,7 +1855,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	 */
 	check_unsafe_exec(bprm);
 	current->in_execve = 1;
-	sched_mm_cid_before_execve(current);
 
 	sched_exec();
 
@@ -1866,7 +1867,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (retval < 0)
 		goto out;
 
-	sched_mm_cid_after_execve(current);
 	rseq_execve(current);
 	/* execve succeeded */
 	current->in_execve = 0;
@@ -1885,7 +1885,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (bprm->point_of_no_return && !fatal_signal_pending(current))
 		force_fatal_sig(SIGSEGV);
 
-	sched_mm_cid_after_execve(current);
 	rseq_force_update();
 	current->in_execve = 0;
 

