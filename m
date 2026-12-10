Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55D67606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlMcDn/h
Received: by kanga.kvack.org (Postfix)
	id 1D55E6B0923; Thu, 10 Dec 2026 13:27:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AC7F6B0925; Thu, 10 Dec 2026 13:27:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C26F6B0926; Thu, 10 Dec 2026 13:27:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8B2FD6B0923
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:27:45 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 19FEAC0834
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:27:45 +0000 (UTC)
X-FDA: 85528906890.30.26B6877
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf24.hostedemail.com (Postfix) with ESMTP id 19EBE180008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:27:42 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="QlMcDn/h";
	spf=pass (imf24.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796927263;
	b=CkMSSkKXpGoVqcrj7OPtDi+FcFjpACqfnje/cIaSt/5zdqYE1TOg7vpx2rhIEwovViycEk
	+X3fNi363WJluiu1gzkB/bK1cRVhA4B/MKnrUxNFFPlKC6kJDgxJrH/8aEEBOXYh4zX/hs
	AS7RUY4CCt+MY5TrhKdonJSXp+eWCg8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796927263;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
	b=4fDHQbsqW0Sh3HHOp3WYCzbdzoCLUeSD4vOGE0McDkxORbjQjI+ARobRm5wGezL4rvTugv
	Mywhl142HOJ9gOXYu9IA7R9oVHRZnATCzsdNQqOmPNDmnUSYB/EwlWLw/cx11u3ZTFFhFW
	kSICBqCZAZkGbXzFG9Amd7Gu4u8TVqI=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="QlMcDn/h";
	spf=pass (imf24.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so1153546b3a.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:27:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927262; cv=none;
        d=google.com; s=arc-20260327;
        b=MhwNzwIf2fayovkHktFbseTelPVVejI4mwF6WuGix1eTbWzkO1SbWg4/yIt4S/hlva
         iJoFfLWRObkeBbm6nD7bMVhynAuIcB68BdXrYuC+S7SrcB3yq0LNisggqPD+C6B04Xn9
         Ehm/46u2RD1csthH+cEzxPyzUsTCBqRCskUKsj5GZl5+BuE0VdgzMP7gQJwj0H65LmGB
         h0KRAzMcPlpZ/xLX1O3B13iqaAfK0ebpP9lVM1Oq+5DCboDoCXb5RdyOQ8M71NY2X72F
         nRy35xJPbNb2cJ5JJbCN7VpMWwwooLgUZNB9HICJqzImHICR7bvCF1takcfIHrNsLGqM
         3DMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
        fh=GadtVwH/lYb8lp3eMgdrdWVFJZ4XPS5x0UDkYy4mhkg=;
        b=P3VYIr3xqbprqiraeyXF+42xSivc2sfBAsndJtF/aryBz7U4r5CM2J75c90Cqaozxe
         Nv1YSuldxqIfGo2Bsv6zghuuvSxlmTcY5NbF9Gy/Fn3M7FAwUUIJSowp2qMyQY3uCrER
         GAH4+NKaRGGwuh/kdi/jmhPgAP3akGVNC90HMb57nkqU+3ky7RxWZLa2ZF1n/wNBFmgf
         3yrk4LzWsT8iuQf96vGhMJDNTUdhFO36qNEHoW/AN3WtszHNwpZNdNLj8d7Go94+/V8e
         XdsjNWrbHRIRbAb7YbqNBLA4Dea/ymvqMOo8k2/h3esCh+oauzHsCXzmziGb6vYCX8fE
         G9lA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927262; x=1797532062; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
        b=QlMcDn/h+PE8SEVpr8TwFgSHnHXefy49hfMi0LvlVe0rBQgwjzBv1+dPFEnYLcgoIA
         fRqhJb1IvZOWwhjUEW+VKiSDTT0Bm80VdSR1ALWfUgaRBUBscItGs1RIdb/m7OK953Hb
         n+SwHhA25h1tM5pKr4mYVKGr1Neo2TTlNd4H4QvDPZrXEVRcIRS/TpWUJtwOxrPbJswP
         bRZmfsPkFZnYB9R10zuTVYm7RohwqkQBVK8rVxSJ43Gv+VryZO3gzaZAOj6R7rLo/hyz
         uNvNmJBzNzoZfapSGQNZEyod/+j6gyaKjrYtGPuUPLbeDUTEyYxCOC6WpaQbAXcA2O9O
         YMIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927262; x=1797532062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
        b=fDRF84p/QXTP4wJgwmoAQTMex1VjBAo/+eEDxyKIcxAUohvxxB7IRppXVLfvcfmDSN
         uiffAKS7BJpvL0/NYJT5WolCfERbQaM14BB9+kAcY2yt7SQaI/VC7RG61/eidKnaEGAb
         5wdQ7Lso2/irVf6+T6CH1daxFrlAOZS10UnmH4YEQxzyMA84JTHOEzjojIExwHmCl44z
         Zud/uT+uydXK5v3OJEa/bkuaCJCBAg2Vy5WHlq1rCunZTZREqoqs+NhilpXG8OJ3TlxQ
         Q/zWgHeh7cEeseXNAfK6vA8vgdZWGkmdHaBhwX0yIKnZd9Il4I/MW5zlTesaZx6U5Kq+
         TrIQ==
X-Forwarded-Encrypted: i=1; AL+hErF9xR2JEIUKUQDzLYEDm1BLq6VR+7Mi2SHNo0uttv6UvNgeml8EXVHykY2L20V2AcHFM7hAiO2Qyw==@kvack.org
X-Gm-Message-State: AB4q+uGsld23TEh4sQa8cnu+7zUTmukJ1KlzE3Eux/h7tCmEMj41cDSw
	2tZxGsYtLCH7wYUmAd1hKJBAc3b75UbrWWVZP1EnE3U2RcSmIcPYsM6hj8Ya+MblxH3SSldWd1p
	1BaaG6q3/6vkWxh8KPUXYpv50nUpBDIM=
X-Gm-Gg: AZFdTZc4iG4t+vJYri/2zyvrbds3mq+BmpzNVWcmtIpXjdDrYWVM3hytVSQNCvrpC57
	WeGYjtNaqeWscZDVutMfC5TOjRs6K4AGUNyx7r7scpAq2Pkmk3FuVqPYAqo6JbNDPcQXOLQDXlM
	B9LFgKgEEdXbEUdF/z/EKpRpqjM1PRa/qqz7mexphj1jmqGIwdTp5/CGvlwcZXDDyfR4ZwiunfX
	w+b20XRYVPCdKLqeuzpIyDl0ZxiTqqhyfWW5tibX+b/gPYQRuh5vH1bSmYxNEQBJAZW+5XNxzjO
	YGSnKaQH4eES/rO5E92mk1vzIfz4e9B4AwnJU7v8WcSxo/dp84easDmIdoJajVfrmGioGyzT3LU
	AeiwFr0/DTPyUJy4A1TMo1G0JAnNrj74C6Fh+SmZhPb9M/a0B7EQOewdyXGdT0SwfDLpfew==
X-Received: by 2002:a05:6a00:4f81:b0:8e1:6fcb:ebfc with SMTP id
 d2e1a72fcca58-8e7c8c51130mr348517b3a.60.1796927261778; Thu, 10 Dec 2026
 10:27:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
In-Reply-To: <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 11 Dec 2026 02:27:03 +0800
X-Gm-Features: Aa3M54oCPKtGGoYkbl-Xlg1yCNgG74NYVspLfXcKbBKpkvplVGdfag_HAUw3CnQ
Message-ID: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
To: "David Hildenbrand (Arm)" <david@kernel.org>, Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Mike Rapoport <rppt@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Wei Xu <weixugc@google.com>, damon@lists.linux.dev, 
	Suleiman Souhlal <suleiman@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Michal Hocko <mhocko@suse.com>, Yu Zhao <yuzhao@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, SJ Park <sj@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, linux-kernel@vger.kernel.org, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Steven Barrett <steven@liquorix.net>, Vlastimil Babka <vbabka@kernel.org>, Barry Song <baohua@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: nstgdmg7qn14i8kntikjyigagdn4k4fs
X-Rspam-User:
X-Rspamd-Queue-Id: 19EBE180008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796927262-589789
X-HE-Meta: U2FsdGVkX1/bBLRvy7Fo2Npxay+wIBKaNE0uJYDv8rTMVlMXyRzm09c1UjVgUPU8GnIkd5kjSQ8R7+QQ2qCMd+jXjAekxM9wWmWaYB9NzyT9wb0SpFkSKG65u6m5l+bYzfdv6Ix+Nr/WY43XUr9jkbiANb3p5DXh/ssKkTK8Vc/iJ81T4uJBEf8SScIZ5VlgT7HslgDFx9+jhInCrngQEjODvnf3HFQMiJflZJUgMugZZvu/EqVhiVAMC6YJ7PE7QJcniQACmulmgDV23gCjWthR1Gj07HjpWIkC+B00wFHQSbv0Af5Zf0RgLunCZWWGoLY9Lvl3HufjlyXD9ZGj2KCwr2GSSVFQhSnALBiMi2+WdFM5EO3MVVD3a0xuwdtjbfSnpe4jE/89IScJVKDuIGVCLQbpRH9Y1PH+cJMzBKECGUo5/gMqmwIP5dOPScI5lFokBEk2JlX76nwY2jPzprCWL/tKi9B3bHlGHueKpvhXfLMjGQgSrFVJwgvJvl5kSvnXIK4BJMuBjkx/c9hhdivkqeJ+WIur46NtbiPTjVRUytdVfgedRbSlGCwtDCGU7IkwGJHCwEIPmwQo7kHGGLUR7obCrIDn4woDUfkHHrF2R/CqTbyB0b/kL61Plb8zV0dq5TA+D+ESensG38Oblv3VF6C+TRpgwt3ULrExDglft2vLMPZGig+vrsT7iO6iRDQUSoGggpEM606UjOipTjtod3fIL9kow4NYtNN9AFjAIYecQI0HKzB8rLzvPJNn2KQR2Gcromc6P1/sCKylKHZttrz8JINEhJ3gdxtCLF7F/wZ7DFfYuwIdeibo4im8jUTRloZDiPfUHDgzIQuhjqjGVxBDOrmbKDAUQFmSEH9XEn7t1Ax7dOX9kViIpK6Riyx/hqrfqqKM+WkerNUxQ4NX/TsdGblIxwcmvmQCTFvdY8xR56t2GFQra8Jg23gqm4bvEiYyzo0731Wpsod
 gk6BSxJa
 jbCLXs/K2cXz4/HB5tPzlKack/Yqq1IQ5IBqdkx3CEBG/+kNyT2/AqrxMsG/JrqFqEVeIiWfklkhfFfNsJY+do2984u5cI53hGHPr8OZbZSm+nH83bXo9Sn5vLEiMAu1CYelCVU298HV8Qb9yc9oDq2Qm8UhxwGNl3G8OE9BTLsqHZbnHm8mn0yVx0H+w4cgYZnQr9ejos4SKMsOUxhr6g+Zyx6SqVnomqb4RcsAvAue1xrKqNgBCYsmYUd0+p5/XSn14uBlkspB/ys8bam8iXYaDiXrdvjwOFwKzqjyN+34JuWYfiU2MrDDNjbgERxNb+Qo4NLHJQcM4660YftklDMMU17jJnnRFWaCurKaWXsHmRB5dAM/nrB3hmxpmZcd3p72fliC+NKWXfmPGQn4Rw/R5TVIpBd3KPNpuCZeZUBX5OKNkyK4v1o2B1DLJP97Ushk9qeiGQwkfUaWDILNIizQbC4Jk4THJTUcYlXgp5cPIAuOYtf2R9Qn0umWkwSkTOCMOlIsL0aou2C09Ua7P5WuBUAHFXpjchLzTE1SVAGtWnP704hhIrt44PYwOuXB/FVdJNZL/f5fPkDMMfbnJizX3Zth+RafjqIQd8zxMrJNRvSx0ovDzbyq4OZ2RGuVi50pdI/sC7gVifuFh4BCE8U/61mAMvb8LBLbZRiGv7ohEaPoHCpDqNI/kgA/EwdkcZd2Lgf4Wicx4YGbDMXFYKX/pGxqiPrzp5csC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 1:45=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 18:10, Aveline Noir wrote:
> > With MGLRU, folio_mark_accessed() returns right after updating the LRU
> > refs and never clears the idle flag. A buffered read of an unmapped
> > file folio leaves no young PTE either, so page idle tracking and DAMON
> > paddr monitoring miss the access.
> >
> > Fall through to the existing idle clear for MGLRU as well.
> >
> > Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> > Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> > ---
> > Depends on MGLRU-FG v9 in mm-unstable.
>
> In that case it should be squashed into the relevant commit. Usually we r=
eply to
> the relevant patch set.

I think it's not related, it's patching a 4 years old commit.

Someone posted a similar patch years ago and got refused:
https://lore.kernel.org/linux-mm/951fb7edab535cf522def4f5f2613947ed7b7d28.1=
701853894.git.henry.hj@antgroup.com/

And with the FG helpers I think we can do it in a much cleaner way now.

Hi, Aveline, I think we might still have missed the page table walking
part? Maybe folio_inc_lru_refs* can handle these, but adding too many
idle flag cleaner/setter looks kind of ugly. I'm thinking that with
FG, will we be able to simply get rid of the idle bit, set idle will
be just a folio_inc_lru_refs with a special flag as parameter (lazy
promote that folio directly), just an idea, will that work?

