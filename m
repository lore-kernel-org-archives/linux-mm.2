Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 739A9606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 23:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWmyEsiS
Received: by kanga.kvack.org (Postfix)
	id CBC116B00EF; Sun,  6 Dec 2026 18:07:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C93916B05B1; Sun,  6 Dec 2026 18:07:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA8D26B05B4; Sun,  6 Dec 2026 18:07:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8A9696B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:07:25 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 045271407A7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:07:24 +0000 (UTC)
X-FDA: 85515096450.15.731A50F
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3E69640011
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:07:23 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FWmyEsiS;
	spf=pass (imf07.hostedemail.com: domain of 3qeoVawkKCDYlSjmfkSZmYggYdW.Ugedafmp-eecnSUc.gjY@flex--tarunsahu.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3qeoVawkKCDYlSjmfkSZmYggYdW.Ugedafmp-eecnSUc.gjY@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796598443;
	b=dTM7fDpndHRAoBV57LPV5qQ5NoDdFebt+VZPr7yJ4ud62fWk5bPui5wRQa70HmTqDMJPdj
	dNJ5FdSMyO20RZxzbWMdacDTv+fUeWCTOO+alRExR/ZG/a664atbJb5Ql+8EziDcLJ2O4f
	TldT5HV+XjweHaM1pimIPJgqyp0NkuA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796598443;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JbIW6bMQ6/O2D7nMnvEAZTrBx604GGnUvurrklm0Ef0=;
	b=hsb08DYBITCuAB5NojFt6LTDdoWGT6MbX9sMoOPywTjUmpM1U1tD+ZtTB9DTAtecY3DDw2
	lFGTVDUz0tKVIxIej3iEeU/x9TxyMRh+eykdysj/mdyZ5a4ZQKur3cOgQgRWDWrldLWkEH
	fHwti1jHQ+TfeqY8dTqbHgXTLXX/OIA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FWmyEsiS;
	spf=pass (imf07.hostedemail.com: domain of 3qeoVawkKCDYlSjmfkSZmYggYdW.Ugedafmp-eecnSUc.gjY@flex--tarunsahu.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3qeoVawkKCDYlSjmfkSZmYggYdW.Ugedafmp-eecnSUc.gjY@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c554240d84dso71197566b.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 15:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796598442; x=1797203242; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbIW6bMQ6/O2D7nMnvEAZTrBx604GGnUvurrklm0Ef0=;
        b=FWmyEsiSEH8Yz6CLboCg+4WTaWa3gZ1yuRUlC+G3wtDs1Ojw+5D3216ABv6sOdcDZ7
         I9Nf/Z7xujrcFOAyHAvL8Qmn8POGtUpc2v81a+wZndKEcr1VvqaEyIHCcYIWhjkAZdWi
         9CYQ57xZnEJU4N8zhkYT0YgotTyCFnvI4+/g/8SlaabhBn+Y6HZmEp2xb/DhNZNyB7ot
         qW1ntyPwVJYMM0TVsZQ38mn1WpA87A0ZKgu+aCSIX8XuIaQmSE/adiKWcmvM9b0a79VA
         709NzZfm4+Zvw/o4Npsn7eUIkz9y+QXCTCw5WTxZt4y7yWh/yeL6P7Yv1NtNILrnIoet
         X7DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598442; x=1797203242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JbIW6bMQ6/O2D7nMnvEAZTrBx604GGnUvurrklm0Ef0=;
        b=gKshiXN6VN8D4RySJep6cM4ubcINi3gCIOsyi2IoOWTZgqPQSHOoYU1S+/tO5GEKtl
         4lNwKeUEc16zUY8mvCPArYGWgdCKxAVuTwdsjOjP3CaYg2wgvEHsRP00esmWB1slZ33y
         MfKu46fEvOtbTHuywbtMTYjUoi+HvhRdIb6mMeGMJ0zSnCZexPvlRdbXzEuYO3QoSq48
         iZrv9ER3uCN2TrcSw/g8rXTuqAUg0jUhwuH5cpxHmpTUEe/LYVZ1O8hIeR6zKzEsQbKG
         O18qcmpup4Xq/6WtOQQ3Nnxq72AFlamRImr4Zz4+nI2aE4G8GqY1ZjxWo0RUbwcrJnGr
         eLcQ==
X-Gm-Message-State: APuU4Z/y1kas+2mf2Lt4WggPp/6ebjfYuk0YKCOwO4bRWYM7vNEcTJVB
	0ZvIXilu1Zpl2rAzaVB+Av0dOlXwon4XrvPKrPORxclybO+XTa9F3fvfbFnMgcMrD3dP2udJ3R1
	eUiv8bXysPhc1k3EE7A==
X-Received: from ejek21.prod.google.com ([2002:a17:906:2a55:b0:c3f:70da:329a])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:c8c8:b0:c29:4fcb:2886 with SMTP id a640c23a62f3a-c52624ad4cbmr511123366b.39.1796598441317;
 Sun, 06 Dec 2026 15:07:21 -0800 (PST)
Date: Sun, 06 Dec 2026 23:07:20 +0000
In-Reply-To: <axG0Aq0mUmK82OuC@tiehlicka>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <axG0Aq0mUmK82OuC@tiehlicka>
Message-ID: <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: kjeg6jc95mop33k5f7htofonq6jmsutm
X-Rspam-User:
X-Rspamd-Queue-Id: 3E69640011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796598443-610292
X-HE-Meta: U2FsdGVkX19O0z0Uz0YWWNNqxDtEoTtCzO1LCKCIodwjQIPGcDM91xQykCEWJfEgOxQC3t5gLajDT7pwG0SFdL0j9e1z86nOdPgcKqUw8bU3Gl0WtWOzF+3hm6Ld5QSppTw4r+1DUiFsqToRnTHEMnTrW77fNQKpexxFcNUtepP/gGRH+kDcXN39dGnR9VRjI1QxM3NKzE/W9lxrziJtEYOjv02eeC374pHukqWGIP7mt97ExDkxeDTIWvZP7Tp1POTiIn4FYsLRbwYgPAGOP+fEfevWkL9ih3ak2w9fTnt9Q8uKaUokDZAkdx59umgtHEb06ypburr5xKtp1JIDRdeGgfC512iP8TasUw0IG5C7+L7adiWd2Du2+BIFQ26OuF2H2IdhTIu92LK36CoYxIObZm4G7CJGV6ORm7GpTvxnlHqOEwsblOgDi4dY2UaKLm8/Pn5LZkmA9w2H9J67cxtkFg3bjmDe735Z8PX08iJB2+ZDQBzV+qMRv3B7mOiSxmFs1P/lQ/pVfL6plqDDukleXTZ8HLa0omahjGq6IHj2V/jFH9q1Ob95QHChB0El6u+Zaav1dp3IbrmerGFmkQl8Lm8Ai4fZhQMN0X+JzrDgc/XpP/sMDv5n0sWBrQnlxePYRbIPkEbQsC2JYGzzr+1pV4AC/XTIQCA8Dax+YVUCpYpbmv+xw+Ya0Y4d+CpspsXh/RE1EojRzpLOy3KcHX6WSZnioTlrioA3cXqvmMHFpslPy53bUpHGwAke6iHlZwpX0Kpi13mKU5enIu5Hio6+pLllw072bdhrt9dOQfPDWOPcABPTMrF1UqkMp0yghK78oyhjo03JU1nLexBvKv44y74U77Kofs7RRO8Zuc/+OaxlSOT/4i9GEOsq7fARhTv5HDbfclHqzbz7xwYYxJQ1LHnWFDzwVzsMcty4mZADn4ROdOeMNars9cyFAcvWrgjrT62N8FPSxHZcITz
 ilOpN4QC
 eFg8aEZ4TM+TORN93D9LIb5pX9mnV6WHFGMdgP9GGmvzyvMv+E0BJZlwdwu/AtG1aBb4LV25h15bnhIcwbC7J85BLaVHNmijQ0mofe0GxFo6SbiKm5Gb9eWQRWhCZdTCwONN9WuqH2Xb18An4EdWFcaZL2n/j6LwebvvsU9uNjmdFdqxoUUZM/wKB1w/GyI9R30Jt6LrrYwq6jeZ7g3lnuq98KQTIYO4XmSgchIo0Ugvffd7BomuaQTnlxRcX5IjVuPGBeUl8bM1j9Kyax1/qqKlUjkWtepZwe9caHcmFCD9ZoJHDxNd1OZnUqN0lzFwiin8FVxbFvStcpmqpeKl/FVtLGoJpuhmvbnNW79p8GmB8UKX4bcXVTpUPRZVRjG+ZDvyOfPPmk+mRlrU+yDnawgEB4sf5If0gsw7sJ0E6GZdSj+NDSKN384DOs20ZWWqViVFJErSEI/SUhPMVMuCN8dTDlR/KpkJoFv3TCdRbr/PqeaeY/hUJAGzkny9hhabbSZBUQNT2tEL/hm7wUJS+yO5kt8cMmXJXeB9pmeiYtKyNWqETik1nrABPfitvGqhMkcbzNIkAGnIpn6EHsMnNQPoK54iy5ya9fRu1uUR62aZOxfMU0sONgaGX1saFu9v/bKzgruyDrTjBZEy6sRwQv7Mk+qxpprVJ2eU/MFnrVaGKDCBgE0gi/3smIv+XCX1rq2H2s5YpE+aYT72guvkcsgUJviR6/2aCOfw1Lw00q7h31eMCSORvahxz/An2G3C8Ym3BJsqjUVl5FlSZd3v/Hs0wSOnsQXfTQi/wjEzBFtjeLyUifGjJbQNRagwSKzzLZSnw3vzZ9r9InbQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Michal Hocko <mhocko@suse.com> writes:

Hi Michal,

I have tried responding to your both comments in one big comment below.
Please take a look.

> Sorry for cutting your message somehow aggressively but I suspect that
> with the current CMA semantics there is not really much you can do about
> your problem. You have reservations and expect you size them to your
> known users. From that POV you are effectively creating a restricted
> resource (similar to 32b low/high mem situation). You can (ab)use CMA
> ranges for movable allocations as an optimization but at the end of the
> day those need to be migrateable away to preserve the original intention
> for the CMA.
>
> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
>>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
>>    swap-out makes progress), the zone is declared all_unreclaimable and
>>    the OOM killer fires despite large free_cma.
>
> So what happens when you have your real CMA user to request the reserved
> CMA and it is occupied by movable allocation that simply cannot be moved
> because there is no target to move it.
>
> In other words isn't this just moving the problem around?

Not necessarily.

Ther is a CMA user that does not need CMA till the end of kernel
life. They use it only just before kernel performs kexec. This is KHO.
and KHO reserve CMA at the beginning of the boot and this CMA memory
remains till the end of the kernel life.

CMA area currently anyway are used for movable pages. It is just
allocated based on some conditional rules. What I am proposing is to
conditionally enable (which will also be configurable) [0] the migration of
movable pages to CMA area. This will utilize the memory properly and
avoid unnecessary OOM caused by non-movable pages when certain CMA area
never going to be used till the end of the kernel lifetime.

Incase KHO will need CMA just before kexec and can not find the memory
in normal zone to move movable pages out of CMA, there are two cases
that will lead to this and should be acceptable which IMHO are better
than OOM:
1. Before kexec user perform preservation calls to preserve files, and
these calls first pin the memory of these files, So pinning anyway
trigger migration of any file's movable pages in CMA out of CMA, which
might cause reclaim but not OOM [1], and preservation will fail if
migration is not sucessful, then user can make decision on killing
certain process to free memory that user find ok instead of kernel
deciding to kill random process. And again retry preservation.

2. Just before kexec, KHO will try to free CMA area which it has
reserved so it will again trigger the migration and this migration will
trigger the reclaim but not OOM [1], So liveupdate will fail and user
can again make the decision to free memory promptly instead of depedning
on kernel by triggering the OOM on random processes.



[0] I am not yet sure what confugration we can add to control the
migration, but I meant to not trigger migration everytime to occupy all
available CMA instead limit the migration to certain size of CMA and
this size can be configured based by each CMA user what they want, Like
KHO can hint the migration to use its full size, but hugetlb_cma can not
accept this so only 10-20% of its size.
PS: I am yet to go through Frank's RFC to find his design.

[1] Currently, it triggers OOM and I have patch that avoid it by passing
a GFP flags, MAYFAIL. I respectfully invite KHO folks to discuss
this if this change sounds good.

~Tarun

> -- 
> Michal Hocko
> SUSE Labs

