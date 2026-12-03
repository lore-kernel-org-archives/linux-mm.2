Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB02A606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzUfNEhu
Received: by kanga.kvack.org (Postfix)
	id AC0926B05C1; Thu,  3 Dec 2026 11:58:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A70A46B05C3; Thu,  3 Dec 2026 11:58:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95F7E6B05C5; Thu,  3 Dec 2026 11:58:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6E71B6B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:58:08 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 82EC0C073C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:58:07 +0000 (UTC)
X-FDA: 85503279414.25.C434F0C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id A1D231C000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:58:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mzUfNEhu;
	spf=pass (imf21.hostedemail.com: domain of chrisl@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796317085;
	b=fxNXvTqaGOCok5infsnNyGxFn9/mMApcG2kFaPKa4ldBcGOMo6xrtDyNRgvlJT7MUkmDDJ
	FxryvnSs8ffSNr9NN9Il77mY7hS+8IwXLXKxb/JHJanGFn8Uo509cto4a506j77WSGB79e
	B/Kx53Bd/C8YHDz8pa0IjVQTDT+GscU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317085;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fjd1E3psXY27kdV5IMjP1mI2u+uURfct+oSgxOeg8wo=;
	b=YWdBlCptSPUdpkQUV0xFLjSM/HWb77Jbv1eYJ6ZNyVNcMdQe8Fgl5jQv1Fuc9NB6kVPvMH
	lOK5PIKQncPUSfyueTG0ns7Qiyq6oeWq+47QRf3vx165XGSLkf1zCbKAZeYHoZLdC3GJo2
	pOa9YlJ4hJRo8dN0W8wsv6gOYt9X5fs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mzUfNEhu;
	spf=pass (imf21.hostedemail.com: domain of chrisl@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E0CF862BF9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:58:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D1E1F0089C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317084;
	bh=Fjd1E3psXY27kdV5IMjP1mI2u+uURfct+oSgxOeg8wo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mzUfNEhuhGytp7orMGr5PFsbM4NJkL4Dwnvl48JHD7yr9Q329G7BYn/sOke5JHVw3
	 4cy6b48qpBqbQxwQJfO5hS4YM4de5a5JdSVCD0SyLfv7LoZfrsiqXMCiIAt6dqzrOz
	 d2dlt4+7dwrKhcVvyj6nCI5Do+MtoNhaTgPCdT9yqYpnAHeMIGD2XZuy8Wu59O8tUu
	 HwRSyIwfqavQC/3xSOqAm3BfZxuyvA0XKBfGhRMfZIDdGjnW5H5c/SOHhDmuNDwxLS
	 vGuU8Weo42ejxr0Ic1/wcvukbOq6RwZ7dtmFQcSGA2u2xdg/divLgcOpaQWAzNHLVu
	 GdWhgnzofvHGA==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so1805627a12.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:58:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEnnkWyWXfia8Ee3BWqgR7rjxSkr8el/ow/t8v4o8SoehX+9CTMMWNganN656oprgYNY2ITnZGAQw==@kvack.org
X-Gm-Message-State: APuU4Z/mEdc/Enxl1SPWDBvLO1iVEU6DPo8rLSUTQfOEaNGTO+80ED/C
	/WH08Du2yHrdcg8fIhcdZHDVVAQWnY0YbqwAG5oz9qOwRjJOJh8LCBSH92WeC6Rbxak8CyhDuUG
	oTRrHuPynNL0gEeWZ8kJyM6anQ6/yPPVlGh2y7W4CvA==
X-Received: by 2002:a17:907:9348:b0:c3e:2224:1b86 with SMTP id
 a640c23a62f3a-c5248f48396mr242785966b.2.1796317083547; Thu, 03 Dec 2026
 08:58:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
 <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com> <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
In-Reply-To: <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Thu, 3 Dec 2026 08:57:51 -0800
X-Gmail-Original-Message-ID: <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com>
X-Gm-Features: Aa3M54rXnbhj6T-PPJlkaKE5OJ3gjlmjhLhVnUWyssmrLiKIe6v3wvoRoT9q_nU
Message-ID: <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: fi9ehnihwkkxbiohxoqoxt61w4bsy1mj
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: A1D231C000C
X-Rspam-User:
X-HE-Tag: 1796317085-956258
X-HE-Meta: U2FsdGVkX18Z0beAxcr5xD56hXwb2iHoyuzMYMeYeAQpNQfjFw9UOzfdNueJgIVmZxlz0aSz2c/PYMNZlyQGjKjw8eIZK8hKNkR92QLjNHEwzxhnaJUfD0W2Bdk7K1/9Riwpk74YmTswQ+ayuS14ma1KZcXuVY147XC4/D4O7M9bJLmXESJXOfeZTCt9xijdssT3aFvEPWEt5LovIWE7Hs9IXUVJOymBYj3ilyxGadeUtIXTnsMmu83ZYJo/LzQLz2D+peJWGwCjHDVQVPmEDeKUJQA+NVjAW1GRggEz0+7GA9JOYyiP6GPLLiKUx3dd3nMFKRwOjORVTqeJ3sgtH7UQUyEkxB9xdV87rRD0LdSedPgFFJOw8ftKQsRYCYj6ssX3+O3dv8ZWSHFMI1AlnfqzaY4JmHDynE4dkW5dM15DB61m7peRolYgdQEA8OBBpcN3/NrKauumm5+Z0xlNJY1etSHib/YfAuwGo5O8YYUd4Z5xlmNLnQpyFHVgWHlqQjvmuRbGaz1uVNEz+8z0Em9cSuRP1MTWVW4cQw1eQBml/4Z5KycvsfcaU/FU8oyRN+UCWeR9Yl5TZlw7QCKhgrtc/JR3Cy+uGPmeUtKguIlwHOlSlJvtZOD2dwUNbakP5dA6cnDnjRKGawEWKukX+tgGuNy3S/7/D/kZWmy0M6u8UY6K/ujSyto6a4z+2liKMj899X0z6rK7uZFllZaoJoxBiQLYQkM8JaAorum3SUTXFhmHQVJ6RzXbiV7RTR4wvldjxZg0qnKmpWia7a//p2jpmuJqZt0LSgcIPdkrrO9VMZFt14MV1z4sWOJQ8+vc/0Db5mw5VUOIWGH3aOf0hUrt9b/6Dk6UR7eT4f3/3sFjL1m0x7TrYOyZMK+DcOftPugL2CqPdwsYFJ0iuxcQsjpABH1/klW62zJRNjvAkGPqmbay+d6gnhBoYK4Kmff7solb2CWjJc7vXnHiBiy
 3FNYj5Ww
 uQAG2KLGfTzVoSx66xPVmZinsrcOZIVJIpikBP4kitpelI0rGoiz2Z93pgr5PWkvHBgGaNWRZGYwKT+NrZy5763z3J44/Op5E+HpFxXWuLjI052caNjNQcpgu1Ofk4lUbAKE4iUogWfOQtR+j3x7OrDQTBf7HR+O7jFtdomhpFPCIMXKn3xjSCGb9AHNVHQTsagYCdxs3+ZHQCgeiL/EsBUEQtMFBaKgA8VpChqSplQiQymr8v/5QLyonsU6XQ0xKC8wZ9BKPA/PmoVgOYNZbrZJwXhdAvZEA8HEpyZdHVuPWP6gz2ME2H/tJ95Zt/JyALJtxhnxaEvDsI5wFRMXflji+FVcKyYv7eIfDYYkwMkrOvC3KnZfcyf1SVNPoyCOweRAl7kdcF9q1CtCD3d6ZyVmEXoVZ8juQS14wVYTZtraEMIE6v+NxTS2e5qnlduNbRRsDB5689SxJyJWrkBtaO+TH1Vc19cfoQq7Jw4Cg29LRL1kzgUL1kc2fI9IEksLkbfY/mvNUBJD7W2lO7ww0lOqyKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 8:25=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> > > Thanks for checking and raising the swapoff case, that is a good
> > > point. I am thinking zswap writeback can just add a reference count t=
o
> > > the swap entry for the writeback and release it when done. That
> > > ensures the swap entry will not be freed during writeback. Then most
> > > of the races you mention for swap entry shouldn't need special
> > > handling.  Swap off is different, draining the page table is not goin=
g
> > > to free those swap count own by the write back. Because swapoff is
> > > very slow and writeback is very fast in comparison. Mark the swap
> > > device as not in use then wait for outstanding writes to complete
> > > before trying to unmap the swap entry, we should be good? Can you
> > > check on that?
> >
> > I prototyped your approach with my favourite llm to see what it takes,
> > and three things stand out:
> >
> > - the zswap entry has to stay until the write completes, so every
> > writeback now holds both the compressed and the decompressed data at
> > the same time. Since writeback is called under memory pressure, this
> > is to me the major negative point.
> > - struct zswap_entry needs a refcount (a racing swapin must not
> > decompress from an entry the completion frees) which makes the struct
> > grows from 48 to 56 bytes
>
> Increasing the size of zswap_entry has to have a *very* strong reason
> behind it. 8 extra bytes is 0.2% of the uncompressed size of pages in
> zswap. If pages compress 3x, that's an extra 0.6% memory overhead on
> the compressed pool, which could be gigabytes of memory on a large
> host.

First of all, it is likely we don't need to bump the zswap entry size.

Previously, I suggested reducing the zswap entry size -8 by indexing
the pool handle or something similar. The idea is being pursued by
someone else but the review got stalled. So if you want to save space
there are other low-hanging fruit opportunities.

Chrus

