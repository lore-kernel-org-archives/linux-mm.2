Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2349606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 23:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSn6r2lb
Received: by kanga.kvack.org (Postfix)
	id 1B9DB6B05B2; Wed, 23 Dec 2026 18:42:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16A7F6B05B3; Wed, 23 Dec 2026 18:42:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 058A76B05B4; Wed, 23 Dec 2026 18:42:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C93696B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 18:42:08 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8315B12091E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:42:07 +0000 (UTC)
X-FDA: 85576873494.16.E24A156
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8D68BC0008
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:42:05 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FSn6r2lb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798069325;
	b=5p1jAhmc7Mj8WOfsB7DZfHuiXjSK8mz0lv0EHWTOhoA/FSq0l3BQG1tHMXIpsCT1nqI8dg
	C/f83enRG8CGovZ1n7lVvpw2xbxWCGtxMKIksN3Y2ITjaV8WFlEbjHp+LLH/kTgBC5P+rD
	2jp0SGwA/FO91uQmVmfLdP0yeXXJ+6E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798069325;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XKT+eZpJnT1uK2guzSMfDnE/C7oAVm+oHqeLkPfRzYM=;
	b=E/G8uYyV7g8WNkr07jTxfze/OEO/1/EQD72E3mr9NOBbI9tr/fSok05qJG6cZBbzAVk0lb
	6FkI0Rs2erTtX2aqi5D1cazh0myYuEmyZmXhUwzO2rLLFVRwvximhl3/+UctPlTjVQpEaX
	21KHnkLIjv2YMCMZ85N8r+KBaqYQc3c=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FSn6r2lb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B3CB43A65
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:42:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3221F000DA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798069324;
	bh=XKT+eZpJnT1uK2guzSMfDnE/C7oAVm+oHqeLkPfRzYM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FSn6r2lb/ijJ8C56CJGSfj9uaoeFRbT5ctqs+YqtYb0WPEN5A2wgKrVbqWaow4M/H
	 ZWvStQyLOqV8CLRwwteMckCXNhz4V6VzVRJwaPwaC/b49nbOB1JWJFqKHkXZiYy7Xy
	 5YbeHAvZieCoOKTeHzjndl6uYjVLqkXo3ZyZCMidloUOOghqzb5JyNm5o9qLzHkvYC
	 AksZeDvBcDuwn/rtFkrjBfi3WtUUMillooZoiuqR4vjIy3Y6BqfPc/tE6iYtexn3v1
	 mVD0YAB/NKE3nMcjL/LTOVoQRM58+pNMR0aj6gf9PEbNfWelapWwnXrnVEeYtX4wg5
	 HSetJbMAcp8Xg==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-95302c86c24so261175685a.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:42:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG/Xa562hUkfAS0nfaSdrv5j+kQ3913slqlaRXafOrT/iR35k6TpC8Dq0zpN0rsZQZr3JnSnX0/gA==@kvack.org
X-Gm-Message-State: AB4q+uHGfloo9pOdyJTcZ+0GqQU3fYqTYFKNT1W4hTQ3aprjEcfl5fo1
	+Jy/+T9YXSBx+fWq8cWFAuxZXjzVFzeyjZIo1sK0QimVyRoPfM1bhqyIO9BTojUVnt2kzGjRf5y
	aM3FuVWCgWyEUCl3gXHS5uJUvMKez3wg=
X-Received: by 2002:a05:620a:40cf:b0:94e:160d:f4f with SMTP id
 af79cd13be357-9562c5d0eabmr1324744785a.31.1798069323915; Wed, 23 Dec 2026
 15:42:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com> <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
In-Reply-To: <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 24 Dec 2026 07:41:52 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
X-Gm-Features: Aa3M54qkPgLUe8wGJRtVQSTXkixFwZNm-IjOJXLtLPX_WnhcFIzthOzfNCDEW0A
Message-ID: <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>, Kairui Song <ryncsn@gmail.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: w3qs9q3fqh57subsf6xob75dxk41ttkz
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8D68BC0008
X-HE-Tag: 1798069325-543832
X-HE-Meta: U2FsdGVkX18DvFuoJzV975gawuzzcamI7CcLC7FjQ/Q65c8Rzk5046jKJEwjuxyhAfeGEcmIyJ5KYC8Ms/DQdU1LhVkNk3yhWbn2Dww6/MJ2WOa9gO7hwrqPb26gbD+Kl/Wf4kYuKvee6HHnIniucUZMEH8ULAaU5IEJ8OSmfIbhewY0B+UYD+YNiqGZFOHkI97AXljJOrjhGqC8MoZieLUPyRaNoRj3KSxmA8pklRUNwIZAqA5RMkaqKh8twU87VI7d+PeJyq6ObqKQNcpCwmQHQ7L+Hlulqk5HL9bh1nzKBKijhNa5Db8C82dFId88EXO6F7oEGiYcX6Ng7eau0OKHOLvNnpbUriJ+S18ofAb/Au8b0BlwYVmeJzNQd4kuE1iYAkAa4Fx17bMg3Pu3YHHpZ1pKqCDn97fJ9dK1hKRryFcwDf251yvvU3LhD1+S+NjlfPSirxZkS1NjCFiD/QyMDbcYfJP82F/6pPqmiMuobknp/g4acuOyIh7jFNf1szHmL0H5k3+tnqjk5AUBNEzFT49RmakCBTpXUXXSbPJAyaegrCDvuj4ckGJ5SDAQDANkE35voOmvuiF4NrE/HyLhuqJmFDoCdm5eflA9LhoG+PdmU7Phv5WlJVNHUVSAcZCwpPpB8RpVz/F+O3Kig30FzHyY2cSliCpcK4Q5zF0Clay2FTIL3qvSTvw18nLHm46rwBJRTpWKb0MccsVglANuGLCUKNxEMys8q96O8rL2V4raMBcAv6nTcNBhdYivJ8E7EDbZhMqvf01Xv7+VvRJVp458M1f7VVmUHs0Flpb1PE6EMXCjZZQcYQprmKbNKPOtOOthQeRu/x/20aLIAb67XKmlNbRVLmToF844Bpkp4JUaISjj6VAc/iU3D6cKMMEpIBGL3IoZKPF4aEPKiEf4Cpzrw3BQYB/r7p5cqpOQbaIyL1rjFVCTgBChyK+KnTbb8kwgOqI8dptmgSx
 k507Hzp6
 E/TobBryMU8kypAG9o1vqYfvzvXnezQOGUbxOBRPeo5bTBo4Uy57F54jcZ2Y73EdrFkpXcV8dDVWzmxJ/ukjAOCzi1ias6EHA+j2pOB/yOwkQrFoyirlq1NPcFwUOr1SeeTszfZSG7FNNTGGVIa8FLUC8IkRvwXnlAzgvnlAWu5vkzrscRpm1aRpQYGN7jNyGJvo5DRwDe672nG/3J4XwGnvcd8+1PrVMUp3THH3XqoCD/dxI/K0Q/i22Nbyj5gV2eJRXLCRWqdoXw8qzeVGG4T23HIVlOaunYawtEJQBoTd14UTue0vc28F92vuHLZxttDWICA0R7C76vY3sZ+zN1AAp8WWPuHaZ0QIJK735m56I5XUf6t27tBtjyBJQzmVuFJawG1JweThRvNAAdc6IA1JHQqxPP1z6dGZOdjumHP9/F47dwozlFjAtx0bQz9GhIZdyDCWFvlCA6MHrpa1fFJwCXMRh90gKR4cZe5SIaqVNwVWW2QbRBTTVgAXHWZcq52FAiiekO5wJweQKLy66X0Rdp484mNbaQxbqvnmoZtWRUu6++Taw5ona2mL+GH0ilUSzSHCGG18fVzo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 8:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.=
com> wrote:
>
[...]
>
> >
> > Another detail that seems very fragile in this series is walking the
> > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > this way anywhere else and I think that conceptually doing this is
> > wrong. You explain why it is safe today with regards to exit_mmap()
> > path but this sounds like a side-effect of the current implementation
> > and could easily break.
>
> I don't want to keep relying on that ordering in exit_mmap() either.
> mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
> prevent MGLRU reclaim from pinning address space"): a walker preempted
> in the middle of an mm shouldn't hold up exit_mmap() of a killed
> process, and pinning mm_users for a whole round brings that back. The
> current way avoids it by keeping the tree alive through a locked VMA,
> but Sashiko already found a data race there: exit_mmap() clears
> MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
> walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.
>
> Both ways have a cost. I'd rather not go back to pinning mm_users for
> the whole round, so if there is another way to keep the tree valid,
> that would be better. Otherwise, would pinning it for the round be
> acceptable? I'll rework this once we agree.

I guess we could do two things here:

1. Pin mm_users for each round rather than the entire mm walk.
2. Check if the mm is going away while scanning PTEs and stop aging
   early.

We already do something similar in reclaim:

https://lore.kernel.org/all/20240710083641.546-1-justinjiang@vivo.com/

It checks mm_users and check_stable_address_space() to avoid
reclaiming anon folios that are about to be freed.

MMF_UNSTABLE is set quite late in __oom_reap_task_mm().
Since false positives are fine for aging, can we check
SIGNAL_GROUP_EXIT instead, like we do in __task_will_free_mem()?

Something like this, with RCU held and mm_users pinned:

static bool mm_likely_exiting(struct mm_struct *mm)
{
#ifdef CONFIG_MEMCG
    struct task_struct *task =3D rcu_dereference(mm->owner);

    if (!task || (READ_ONCE(task->signal->flags) & SIGNAL_GROUP_EXIT))
        return true;
#endif
    return atomic_read(&mm->mm_users) =3D=3D 1;
}

Thanks,
Barry

