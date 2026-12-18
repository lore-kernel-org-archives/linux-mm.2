Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B208606A695
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 16:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JgmdarsF
Received: by kanga.kvack.org (Postfix)
	id 3BB376B05DC; Fri, 18 Dec 2026 11:42:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3455D6B05DD; Fri, 18 Dec 2026 11:42:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E64A6B05DE; Fri, 18 Dec 2026 11:42:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E65316B05DC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:42:21 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E5DC2A0835
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:42:19 +0000 (UTC)
X-FDA: 85557671598.11.3E88846
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf08.hostedemail.com (Postfix) with ESMTP id C956F160017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:42:17 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JgmdarsF;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of surenb@google.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=surenb@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797612137;
	b=vWmSJpEoRQ4CuEePCwkN+ZgzeedewGdv6IIEN6t/aV+R3oS34m1F6PXpUCWAvh0Tu0fhqm
	6ntesyrZiSMTpYZWEZGr9DbtFK33lDQqu3nrXQplzGOqgemZb64g0cZdO2bys2R7iJFkpN
	nMVa8toURtL6vJG+bC07GKLw1R2S9i0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797612137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zh7XwSQ26z847wZH/aA2eo0hY9Dgf2MxTs7GM69DBGs=;
	b=E0BxAmnWHcEmwXdOFOo5cYUiVI/I89+uKe6y02pyAQ6tHfY45oOAqaUi14kVZhPStQLcP8
	fSyzvuzGgh6daua/kWcAyCteOG//sUtpuvX5oUbcjsC8dJEmt89XExiwWqT8VchbB1Xw3s
	TrxN/32b0pbpZTHe1ydKSHttwxHtFK4=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JgmdarsF;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of surenb@google.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=surenb@google.com
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55df91cf1e0so26801cf.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:42:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612137; cv=none;
        d=google.com; s=arc-20260327;
        b=hQIXyfelZt58a36xYvtui8TVNKC3ScttKefIIXK5Wn6uftp0g3Q6/UyHUrYr4i7a9K
         2y4OeMb8hD8INZKw2Dey4ItC/nEF1FhKcr8Gd0UPo2Wsr00Pwl/TfyvMIxuvVjzAQVp6
         cK4Th4c3ara4aUIWgMbKv5ycHfdt22fEsJMm6q1r7dityoqM2sJDE2EpfLtZ4x0vSURN
         m0sipUPvni6LGE+Uy9s83Yg9as3vNq+eO6apmy2Ejq+ryiEL9AuB4CnKIjasORlhE3f+
         TeYjSe8M3dg4GWhhuxm3yitGgtODIBmLc/M65I5T5K6b0uLrpKUhvQ0Nay9947u8klXe
         sO6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zh7XwSQ26z847wZH/aA2eo0hY9Dgf2MxTs7GM69DBGs=;
        fh=HuDWhULkCUEc0s7PnZ0cEaNDLcMuGBo2+4SPOROLjkU=;
        b=Nbz+iTxqQfJHSDR85K1Ict5w1zt3wc0CwH5j3Qs6U7aLuVbbxc0hOpPqFVSQSi/ljv
         J10w11NMct6Yjk7HG+bDoXlxo2uT05BwcE6HGl10zYnba2fDEmpCqhib6hvW2Q1snGiq
         gX7ZiHStqwefZY/m12R93MwvDJYIl8ZRFD2AoKRH1KIVQBHQ46bUvt6YocpvzvZ8LPrx
         mzsltQu+USUQUAHlPZ/D/864eMK3XmvSyQ88mQEh6aUAEA18HagdiLScEaCKVb56lcRW
         fIGgiwzSHkIRErkdXTrc4cIvFVA/og1qTmaVx9ke9g6u6n5CB4PiU/p8owhK/tOXjmOw
         u0ow==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797612137; x=1798216937; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zh7XwSQ26z847wZH/aA2eo0hY9Dgf2MxTs7GM69DBGs=;
        b=JgmdarsFX/TwhAybEHB9LJQaDMTGeHTcTdevujIByYvkPVNz5Lq5cy4ZAy8slY73EC
         ZJvzdBAgmNqzg9RGpZv0IPNcicSFpdpIVvxNLczZO8NIQOpwsm5NyDquAJIJTzBUP1YD
         3PlnaEgmH1Opr/Qt7TJP1V1uSa2ieUEaLT8vjWHQ785SdatfkVbUaPlRFochwTeRNKue
         4xXgQgfmRv7gjy2MKmCdMx37lhoYJT+G1eOB6MLTlf4jyTGkGy3VPQmoPst1G5v4ykNY
         PBqqI0fOyOwdOqRrFE3svsoJ0+KxoWhYQV4jblidaOBqVo7aGeSxtnMsMCHgtOhUn/VL
         Y+2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612137; x=1798216937;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zh7XwSQ26z847wZH/aA2eo0hY9Dgf2MxTs7GM69DBGs=;
        b=q6hcbdvYxhnNP5MfzJCXysfDOsIQq8oq7+rbDrno/M8g3fdWMYeQRsyogMNfXZkW4n
         /RQ1J48dFVjTw3pVDc8tOQLgDSPSwV6JFvn/ZR+5HoSg+o3bidPJCufTdwUVNrnugj/0
         xmtk80lBfuBcqMfnuJue9IwrbMNfAB/UC+TC28asOPY6pELpr8ab9spuajQmXkajNlWO
         R+Os2RBUEjGxnNH8opmmO374YrW5VYPTHZoOtJV7YkA8OlXdNgIaOBc8lJxzvyZskir9
         SyW1nMrAAUNgL8DomaXeepLg1VuHx35KPns6m+qTCnedBA/f5yW5ZJZpkBwn1z0VniRQ
         UL6A==
X-Forwarded-Encrypted: i=1; AL+hErGTYuGclL7Hz6/+1xmsActLKyIsSiWhiFkrKxVtZkX4ewDoycTwnC6vKPwnId10vT2gIZQcnh++qQ==@kvack.org
X-Gm-Message-State: AB4q+uHluywflGWFxeNSyltm232Q7gm/+Kiv9WqoczeJoW+e8PR6Lhbz
	t2OEnxNBHGp47YJXpm8PvDihalRfdmh9GqDnmRNA8LT+6yocbHylUKgoNc90ZScczymQWYCH55g
	GwHASqgRzabuwFwrGGd+gB4vqBu9lPrkiUbZjsEeL
X-Gm-Gg: AZFdTZdcFaj5B37TsLocLsniAwJAJIo3E7jAcdOcp7gDTHGcb68njFsnWYGBGl18PMv
	njCwMr8Ws3sM04ldT/s3mNg7OCUWaH4i+K5CLImWA0q7X6Qcxjo5RZ8Dwl6YX01PEwvCiuX8TyN
	nlEm0KaDKw/McpElra1f21/TAue9zsRimHQTguGk5LGmR16TWKlS3xYosDniQNeEDaOIbEK09aA
	HXg/Cf8MISmXPM2Qh3shjPOrpo5aUEzmh69JKAoKQSjKKU9ZWuUvpRvpU5nmqFCY87MA7Snugzy
	6Egp8fLVqIPemzpRPNngDv7LWhg/jsZWsvkg6iYLrBT5gSA0lA+TCsX8xUEOx+BELAj3N9N+WmQ
	PCZWE9d1Rry/09u79MrLYZTgKTmhH6Bp/V0HbKKXeGCnIS9h0Jd2R3MzQvm69bzbMp9VrX29hhR
	2vkN2rNdQahHw/RBt8YqAj69bABpqfnOtlutBdyQ==
X-Received: by 2002:a05:622a:a9cc:20b0:55e:36f3:8152 with SMTP id
 d75a77b69052e-5605c3693e9mr10769421cf.24.1797612136033; Fri, 18 Dec 2026
 08:42:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com> <20261217155756.3506853-5-surenb@google.com>
 <ayVIlRaV61GyU1o4@gremlin>
In-Reply-To: <ayVIlRaV61GyU1o4@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:42:04 -0800
X-Gm-Features: Aa3M54r-ivbWoPX5mkVegW6KpDQXbuQkI-2bfaK2cwTe14tDVc8GQ3RB6CtTJho
Message-ID: <CAJuCfpEJUwTgEvEC_oqF+c5i8EX1oMcHWKkn0W3fy4jp-iz5KA@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] mm/vma: add trylock_next_vma() for iterating
 without mmap_lock
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org, Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: C956F160017
X-Stat-Signature: z9pft3x8imr1z1ztee4sxoaa8mk611ow
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797612137-915441
X-HE-Meta: U2FsdGVkX1/gKbdryKIZAiRTHYvkh843WJ4PwrdlYQ8uGksLMEbfYK+aKpZ6AFrUJrW/HRWCyLfcmmnEDz7QFb55TZKTZRYw6up9+AORkWHQicbSvej0WgKQqnTizwzZimthjnJjD4Bi0sHv7P8vNLyvttodtJl90F48OHscjQNfiyPKM3By46ZROfoeI/VCmuSwLZ8WLdecAn2DilBjA0bw8GKN5a5m/phHPzbUTqxBbG16O9j3Sc6LFc50pQUqBzA+vFYBu0IGus0GIJoyIPHyDKH4qdCVihSU4tYuJFirLPeFtXjQctwCqigEMLLJrwq/pKyGtTP/ky47dkx3QNeLQiBM4mtQGMRhm4hy6Wa6NuCfH6vKrgbpVkM3OFKXLI4VQ9L/KjwXCMWyIyAedGo9ACW6Jui2KLd/1K1RpYElxk6njQ61GyRfavtZxj6QxOzSZJVqRq1J0RoLw4WhtmsnG5rVwebNaB1M5+mjCS0VFMwrQqC955nprCg/h1qWK7wmoInxGXbOzaR/3z8tlqsf5s9SsctrVw/XmMauy1oE4VMiYOOf33HnzWlxt19hL6so6BbxnaGLAZ30F0rqr+fRyO/QDAlUsQQU7X+NgdEp4FoJ3vVh3BE6euw9nSxiL/wEhjmLvUVtSX5e9g+LyHn+uZkQb3ery5zPQeBB5CgJqExbDMJ3TbZOv5n0ELx6yMPY2YdbdnYX5/mLyQ26iNq5nW+pBE89RVR9DxJy4AxfYtJXIC+t8geMDtHnU/E7rsjYAzGc+CV+0BJuSKbzdyEZt7Icy3JwCq+nzETfwYTNvJj/vShyH0jcduGLHaj3ir026PAuYu/w2he7EBCPdY84S2D2QGdE+T1B6B45hUbSPJofKhtnEGjnJWHHZvMf66B8e3Gp1tAg0vOtoLY0NaPol+qeEL8qrv836QOv6PJDWse0A5GrWd/61SD7sbIKxWQfh4ht0FKDYRSi/7d
 ZXAjKjMW
 Mt+jnwp9VQ5iqJR8AvdP24KZCfcnFcs6baU4W7FdEzcks9Awsxuz7z7u3WHLxQ3YGX7D/BVaQRS00A6y6d+G6nsRSBdtBRf9dNxJ3RzTa9zapbO8kPEe9KP0lVNrBw6+GcfHS3vpiwB2ZFX7WtblpejegjfFQzLUwHL+l9NpA3D5xkKC7mJKkIp6ju4wV+KJvadydu03g/i02OdNwXLcd5typxVMdO0d8dmtmxTlnlGRG9E3XXAXMV0mvCXT1zKGyLdj7FTa2KG5PArLwPSOAq7NrtLvFjNc6UgBoKX5eXLY/eOe4dP0MqIV+dKNteeATZhrtKBdkSSmPSMgqPO7ZYIJmU6Mr3HP55d51tnVJLnr2vAoKVRQ0pDwrs1PJ62xoUx9AMHCovTgcR4mNkHDHmLcx295D80xns8jXl+MniygZj36Ul+4w7PV4ymDKI/V3tks4hj0MhxhoTnA/ZXN6KwlUDsh7Bil1WtOA56Jedk6zp8COwQzyoKpg1FW/W+v3UyzlBTKt8OwwDwF0OhfKsF9KAMaeYb/PyMv073oGdI8H03o4mGdzVf3YWY08vOwH1PjgBviZpGN4Y/VOPybEB4A/+zmvNMk4IilMnLDY1LjX4NCGvLtUMPSyaTwc4+Yt627U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 7:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 17, 2026 at 07:57:55AM -0800, Suren Baghdasaryan wrote:
> > The BPF task_vma iterator cannot use lock_next_vma() because it can
> > be called from contexts which must not sleep and which might have
> > interrupted a holder of the mmap lock, so it cannot fall back to that
> > lock.
> >
> > bpf_iter_task_vma_find_next() therefore reimplements the lookup without
> > the fallback, by walking the VMA tree under RCU, remembering the bounds=
 of
> > the VMA it found and then looking it up again by address with
> > lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does not
> > hold a lock on, has to step by PAGE_SIZE when those turn out to be stal=
e,
> > and has none of the checks lock_next_vma() performs to avoid missing
> > VMAs when the address space is modified concurrently.
> >
> > Provide trylock_next_vma(), which is lock_next_vma() without
> > the fallback. It never drops the RCU read lock. To avoid ERR_PTR()
> > returns, have both trylock_next_vma() and lock_next_vma() return an int
> > error code (0 on success) and pass the read-locked VMA back via an outp=
ut
>
> Ah nice, thanks :)
>
> > parameter (updating lock_next_vma() callers in fs/proc/task_mmu.c).
> > Where lock_next_vma() would take the mmap lock, trylock_next_vma()
> > returns an error instead:
> > - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
> >   iterator left at that VMA so that the caller can skip it using the
> >   new vma_rcu_iter_last_end();
> > - -EAGAIN if the VMA tree changed during the lookup and it should be
> >   repeated;
> > - -EOPNOTSUPP if VMA locks are not available (!CONFIG_MMU).
> >
> > lock_next_vma() is now a wrapper around it which adds the mmap lock
> > fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
> > is now called before the RCU read lock is dropped when falling back,
> > rather than after. This is safe, vma_start_read() does the same
> > (calls vma_refcount_put()) on its own error paths.
> >
> > Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
> > it cannot lock, but now takes the end of the skipped VMA from the VMA
> > tree instead of from the unlocked VMA, and retries the lookup instead o=
f
> > returning a VMA when one might have been missed.
> >
> > Chuanhua Han timed the lookup and locking in bpf_iter_task_vma_find_nex=
t()
> > before and after this patch with a debugfs benchmark over a task with
> > one-page VMAs (the worst case), running both versions back to back in o=
ne
> > kernel. On an Intel Core i7-14700 (turbo on, pinned to a P-core), media=
n
> > of 24 runs over 8 boots [min-max]:
> >
> >   VMAs   before               after                change
> >   50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
> >    5023   344 us [342-346]     199 us [197-200]    -42%
> >     523    31 us [30-31]        17 us [17-18]      -45%
> >
> > With turbo off, the change is -41% to -44%. BPF task_vma selftests pass=
.
>
> Very nice :)
>
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> > Tested-by: Chuanhua Han <hanchuanhua@xiaomi.com>
>
> Thanks for doing this, and thanks for following up on the feedback! :)
>
> Some nits below, with those addressed feel free to add:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks for the review!

>
> > ---
> >  fs/proc/task_mmu.c        |  22 +++++----
> >  include/linux/mmap_lock.h |  29 ++++++++---
> >  kernel/bpf/task_iter.c    |  57 ++++++++++------------
> >  mm/mmap_lock.c            | 100 ++++++++++++++++++++++++++++----------
> >  4 files changed, 137 insertions(+), 71 deletions(-)
> >
> > diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> > index c7394f80157e..023868625acd 100644
> > --- a/fs/proc/task_mmu.c
> > +++ b/fs/proc/task_mmu.c
> > @@ -160,14 +160,17 @@ static struct vm_area_struct *get_next_vma(struct=
 proc_maps_private *priv,
> >  {
> >       struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> >       struct vm_area_struct *vma;
> > +     int err;
> >
> >       if (lock_ctx->mmap_locked)
> >               return vma_next(&priv->iter);
> >
> >       unlock_ctx_vma(lock_ctx);
> > -     vma =3D lock_next_vma(&priv->rvmi, last_pos);
> > -     if (!IS_ERR_OR_NULL(vma))
> > -             lock_ctx->locked_vma =3D vma;
> > +     err =3D lock_next_vma(&priv->rvmi, last_pos, &vma);
> > +     if (err)
> > +             return ERR_PTR(err);
>
> Again be nice to eliminate here, but could be a follow-up :)

Ack.

>
> > +
> > +     lock_ctx->locked_vma =3D vma;
> >
> >       return vma;
> >  }
> > @@ -522,6 +525,7 @@ static struct vm_area_struct *query_vma_find_by_add=
r(struct proc_maps_locking_ct
> >       struct vm_area_struct *vma;
> >       struct vma_iterator vmi;
> >       struct vma_rcu_iter rvmi;
> > +     int err;
> >
> >       if (lock_ctx->mmap_locked)
> >               return find_vma(mm, addr);
> > @@ -530,25 +534,23 @@ static struct vm_area_struct *query_vma_find_by_a=
ddr(struct proc_maps_locking_ct
> >       unlock_ctx_vma(lock_ctx);
> >       rcu_read_lock();
> >       vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
> > -     vma =3D lock_next_vma(&rvmi, addr);
> > +     err =3D lock_next_vma(&rvmi, addr, &vma);
> >       rcu_read_unlock();
> >
> > -     if (!vma)
> > -             return NULL;
> > -
> > -     if (!IS_ERR(vma)) {
> > +     if (!err) {
> >               lock_ctx->locked_vma =3D vma;
> >               return vma;
> >       }
> >
> > -     if (PTR_ERR(vma) =3D=3D -EOVERFLOW) {
> > +     if (err =3D=3D -EOVERFLOW) {
>
> So much nicer here + above :)
>
> >               /* Fallback to mmap_lock on vma->vm_refcnt overflow */
> >               mmap_read_lock(mm);
> >               vma =3D find_vma(mm, addr);
> >               lock_ctx->mmap_locked =3D true;
> > +             return vma;
> >       }
> >
> > -     return vma;
> > +     return ERR_PTR(err);
> >  }
> >
> >  static struct vm_area_struct *query_matching_vma(struct proc_maps_lock=
ing_ctx *lock_ctx,
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index 8013e3d6dfa4..bd08f0924735 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -548,13 +548,30 @@ static inline void vma_rcu_iter_init(struct vma_r=
cu_iter *rvmi,
> >   * Locks next vma pointed by the iterator. Confirms the locked vma has=
 not
> >   * been modified and will retry under mmap_lock protection if modifica=
tion
> >   * was detected. Should be called from read RCU section.
> > - * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUP=
P on
> > - * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if=
 the VMA
> > - * has too many readers, in which case the caller may fall back to usi=
ng the
> > - * mmap lock.
> > + * On success returns 0 and sets *locked_vma to the read-locked VMA, o=
r NULL if
> > + * there are no more VMAs. On failure sets *locked_vma to NULL and ret=
urns
> > + * -EOPNOTSUPP on !CONFIG_MMU, -EINTR if the process was interrupted, =
or
> > + * -EOVERFLOW if the VMA has too many readers, in which case the calle=
r may
> > + * fall back to using the mmap lock.
> >   */
> > -struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > -                                  unsigned long from_addr);
> > +int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
> > +               struct vm_area_struct **locked_vma);
> > +int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_add=
r,
> > +                  struct vm_area_struct **locked_vma);
>
> 2 tabs please

Sorry, I fixed some but also missed some :( Need to use AI for these
routine things.

>
> > +
> > +/**
> > + * vma_rcu_iter_last_end() - End address of the VMA the iterator looke=
d at last.
> > + * @rvmi: The RCU VMA iterator.
> > + *
> > + * Meant for skipping a VMA which trylock_next_vma() could not lock.
> > + *
> > + * Return: The end of the range occupied by the last visited VMA.
> > + */
> > +static inline unsigned long
> > +vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
> > +{
> > +     return rvmi->vmi->mas.last + 1;
> > +}
> >
> >  static inline void vma_assert_can_modify(struct vm_area_struct *vma)
> >  {
> > diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> > index 2ee7b3b3c10b..736d9b630fb5 100644
> > --- a/kernel/bpf/task_iter.c
> > +++ b/kernel/bpf/task_iter.c
> > @@ -944,47 +944,44 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_=
iter_task_vma *it,
> >  /*
> >   * Find and lock the next VMA at or after data->next_addr.
> >   *
> > - * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
> > - * containing a given address but cannot iterate. An RCU-protected
> > - * maple tree walk with vma_next() (mas_find) is needed first to locat=
e
> > - * the next VMA's vm_start across any gap.
> > + * This can be called from contexts which cannot sleep and which might=
 have
> > + * interrupted a holder of the mmap lock, so use trylock_next_vma() an=
d deal
> > + * with its failures here:
> >   *
> > - * Between the RCU walk and the lock, the VMA may be removed, shrunk,
> > - * or write-locked. On failure, advance past it using vm_end from the
> > - * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall back
> > - * to PAGE_SIZE advancement to guarantee forward progress.
> > + * - If the address space changed under the lookup (-EAGAIN), look aga=
in. This
> > + *   only repeats for as long as VMAs in the range keep changing.
> > + *
> > + * - If the VMA cannot be locked because it is write-locked or has too=
 many
> > + *   readers, we cannot wait for it, so skip it. The end of the VMA is=
 taken
> > + *   from the VMA tree rather than from the VMA itself, which is not s=
table
> > + *   without the lock, and is always above next_addr, so this is guara=
nteed to
> > + *   make forward progress.
> > + *
> > + * - If VMA locks are not supported (!CONFIG_MMU), stop iterating and =
return
> > + *   NULL.
> >   */
> >  static struct vm_area_struct *
> >  bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
> >  {
> >       struct vm_area_struct *vma;
> > +     struct vma_rcu_iter rvmi;
> >       struct vma_iterator vmi;
> > -     unsigned long start, end;
> > +     int err;
> >
> >  retry:
> >       rcu_read_lock();
> > -     vma_iter_init(&vmi, data->mm, data->next_addr);
> > -     vma =3D vma_next(&vmi);
> > -     if (!vma) {
> > -             rcu_read_unlock();
> > -             return NULL;
> > -     }
> > -     start =3D vma->vm_start;
> > -     end =3D vma->vm_end;
> > +     vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
> > +     err =3D trylock_next_vma(&rvmi, data->next_addr, &vma);
>
> Nice :)
>
> >       rcu_read_unlock();
> >
> > -     vma =3D lock_vma_under_rcu(data->mm, start);
> > -     if (!vma) {
> > -             if (end <=3D data->next_addr)
> > -                     data->next_addr +=3D PAGE_SIZE;
> > -             else
> > -                     data->next_addr =3D end;
> > -             goto retry;
> > -     }
> > +     if (err) {
> > +             if (err =3D=3D -EOPNOTSUPP)
> > +                     return NULL;
>
> This can't be reached because bpf_iter_task_vma_new() already bails on no=
mmu:

Ah, nice!
I can remove it and add a comment explaining why EOPNOTSUPP can't
happen here but I'm a bit worried that if EOPNOTSUPP is returned in
more cases in the future, this subtle detail might be missed. Let me
see if I can refactor error handling here to "do ... on all other
errors including  EOPNOTSUPP".

>
> __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
>                                       struct task_struct *task, u64 addr)
> {
>         ...
>         if (!IS_ENABLED(CONFIG_MMU)) {
>                 kit->data =3D NULL;
>                 return -EOPNOTSUPP;
>         }
>         ...
> }
>
> > +
> > +             /* Skip the VMA if it can't be locked. */
> > +             if (err !=3D -EAGAIN)
> > +                     data->next_addr =3D vma_rcu_iter_last_end(&rvmi);
> >
> > -     if (unlikely(vma->vm_end <=3D data->next_addr)) {
> > -             data->next_addr +=3D PAGE_SIZE;
> > -             vma_end_read(vma);
> >               goto retry;
> >       }
> >
> > @@ -1020,8 +1017,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_=
vma_next(struct bpf_iter_task_v
> >       /*
> >        * The verifier only trusts vm_mm and vm_file (see
> >        * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a reference
> > -      * on vm_file; vm_mm is already correct because lock_vma_under_rc=
u()
> > -      * verifies vma->vm_mm =3D=3D mm. All other pointers are untruste=
d by
> > +      * on vm_file; vm_mm is already correct because taking the VMA re=
ad
> > +      * lock verifies vma->vm_mm =3D=3D mm. All other pointers are unt=
rusted by
> >        * the verifier and left as-is.
> >        */
> >       if (snap->vm_file)
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index af0f46fa7af3..84e2fcbfae9b 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -412,16 +412,18 @@ struct vm_area_struct *vma_start_read_unlocked(st=
ruct mm_struct *mm,
> >       return vma;
> >  }
> >
> > -static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_=
struct *mm,
> > -                                                         struct vma_it=
erator *vmi,
> > -                                                         unsigned long=
 from_addr)
> > +static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
> > +                                      struct vma_iterator *vmi,
> > +                                      unsigned long from_addr,
> > +                                      struct vm_area_struct **locked_v=
ma)
>
> Nitty I know, but still 2 tabs please :P

Ack.

>
> So:
>
> static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
>                 struct vma_iterator *vmi, unsigned long from_addr,
>                 struct vm_area_struct **locked_vma)
>
>
> >  {
> >       struct vm_area_struct *vma;
> >       int ret;
> >
> > +     *locked_vma =3D NULL;
> >       ret =3D mmap_read_lock_killable(mm);
> >       if (ret)
> > -             return ERR_PTR(ret);
> > +             return ret;
> >
> >       /* Lookup the vma at the last position again under mmap_read_lock=
 */
> >       vma_iter_set(vmi, from_addr);
> > @@ -429,12 +431,14 @@ static struct vm_area_struct *lock_next_vma_under=
_mmap_lock(struct mm_struct *mm
> >       if (vma) {
> >               /* Very unlikely vma->vm_refcnt overflow case */
> >               if (unlikely(!vma_start_read_locked(vma)))
> > -                     vma =3D ERR_PTR(-EOVERFLOW);
> > +                     ret =3D -EOVERFLOW;
> > +             else
> > +                     *locked_vma =3D vma;
> >       }
> >
> >       mmap_read_unlock(mm);
> >
> > -     return vma;
> > +     return ret;
> >  }
> >
> >  /* Is there no VMA in [start, last]? */
> > @@ -461,8 +465,39 @@ static bool vma_rcu_iter_may_have_skipped(const st=
ruct vma_rcu_iter *rvmi,
> >              !vma_range_is_empty(rvmi->mm, from, to);
> >  }
> >
> > -struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > -                                  unsigned long from_addr)
> > +/**
> > + * trylock_next_vma() - Read-lock the next VMA without falling back to
> > + * the mmap lock.
> > + * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
> > + * @from_addr: the address to continue from, normally the end of the p=
reviously
> > + *             returned VMA
> > + * @locked_vma: output pointer for the read-locked VMA, or NULL if the=
re are no
> > + *              more VMAs or on error
> > + *
> > + * Finds the first VMA which ends above @from_addr and read-locks it, =
confirming
> > + * that no VMA between @from_addr and the returned one could have been=
 missed
> > + * due to concurrent modification of the address space.
> > + *
> > + * Never sleeps and never takes the mmap lock, so it is usable where
> > + * lock_next_vma() is not. In exchange the caller has to deal with the
> > + * cases which that function resolves by taking the mmap lock.
> > + *
> > + * Context: The RCU read lock must be held.
> > + *
> > + * Return:
> > + * * %0 - On success; the read-locked VMA (or %NULL if there are no mo=
re VMAs)
> > + *   is stored via @locked_vma.
> > + * * %-EBUSY / %-EOVERFLOW - The next VMA is write-locked or has too m=
any
> > + *   readers; %NULL is stored via @locked_vma and the iterator is left=
 at that
> > + *   VMA, so the caller may skip it by continuing from vma_rcu_iter_la=
st_end().
> > + * * %-EAGAIN - The address space changed during the lookup in a way w=
hich
> > + *   could have made it miss a VMA; %NULL is stored via @locked_vma an=
d the
> > + *   caller should repeat the call.
> > + * * %-EOPNOTSUPP - VMA locks are not available (!CONFIG_MMU); %NULL i=
s stored
> > + *   via @locked_vma.
> > + */
> > +int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_add=
r,
> > +                  struct vm_area_struct **locked_vma)
> >  {
> >       struct mm_struct *mm =3D rvmi->mm;
> >       struct vma_iterator *vmi =3D rvmi->vmi;
> > @@ -470,8 +505,9 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       int err;
> >
> >       RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> > +     *locked_vma =3D NULL;
> >       if (!IS_ENABLED(CONFIG_MMU))
> > -             return ERR_PTR(-EOPNOTSUPP);
> > +             return -EOPNOTSUPP;
> >  retry:
> >       /* Only trust the iterator's position if the tree cannot have cha=
nged. */
> >       if (vma_rcu_iter_maybe_changed(rvmi)) {
> > @@ -480,11 +516,11 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >       }
> >       vma =3D vma_next(vmi);
> >       if (!vma) {
> > -             /* No reason to fallback if nothing left in range. */
> > +             /* We are done if there is nothing left in the range. */
> >               if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG=
_MAX))
> > -                     return NULL;
> > +                     return 0;
> >
> > -             goto fallback;
> > +             return -EAGAIN;
> >       }
> >
> >       err =3D vma_start_read(mm, vma);
> > @@ -500,13 +536,14 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >                       goto retry;
> >               }
> >
> > -             vma =3D NULL;
> > -             goto fallback;
> > +             return err;
> >       }
> >
> >       /* Verify the vma is not behind the last search position. */
> > -     if (unlikely(from_addr >=3D vma->vm_end))
> > -             goto fallback;
> > +     if (unlikely(from_addr >=3D vma->vm_end)) {
> > +             vma_end_read(vma);
> > +             return -EAGAIN;
> > +     }
> >
> >       /*
> >        * vma can be ahead of the last search position but we need to ve=
rify
> > @@ -515,21 +552,34 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >        * not be there.
> >        */
> >       if (from_addr < vma->vm_start &&
> > -         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start =
- 1))
> > -             goto fallback;
> > +         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start =
- 1)) {
> > +             vma_end_read(vma);
> > +             return -EAGAIN;
> > +     }
> >
> > -     return vma;
> > +     *locked_vma =3D vma;
> > +     return 0;
> > +}
> >
> > -fallback:
> > +int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
> > +               struct vm_area_struct **locked_vma)
> > +{
> > +     struct vma_iterator *vmi =3D rvmi->vmi;
> > +     int err;
> > +
> > +     err =3D trylock_next_vma(rvmi, from_addr, locked_vma);
> > +     if (!err || err =3D=3D -EOPNOTSUPP)
> > +             return err;
> > +
> > +     /* Wait for the writers to finish by taking the mmap lock. */
> >       rcu_read_unlock();
> > -     if (vma)
> > -             vma_end_read(vma);
> > -     vma =3D lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> > +     err =3D lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr,
> > +                                         locked_vma);
> >       rcu_read_lock();
> >       /* Reinitialize the iterator after re-entering rcu read section *=
/
> > -     vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
> > +     vma_iter_set(vmi, *locked_vma ? (*locked_vma)->vm_end : from_addr=
);
> >
> > -     return vma;
> > +     return err;
> >  }
> >
> >  /*
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
>
> --
> Cheers, Lorenzo

