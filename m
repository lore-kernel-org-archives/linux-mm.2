Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0779F606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkrhMy9L
Received: by kanga.kvack.org (Postfix)
	id 1FBD66B05B2; Fri,  4 Dec 2026 13:58:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1868A6B05B4; Fri,  4 Dec 2026 13:58:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04AEF6B05B6; Fri,  4 Dec 2026 13:58:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C68BC6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:58:52 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6152814010E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:58:52 +0000 (UTC)
X-FDA: 85507212504.01.9310CCC
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6681BC0007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:58:50 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fkrhMy9L;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796410730;
	b=xYlK0Kz4tohtSKCQkqc2JKEi3nT8AwfMx+Bl1xFlBYTs+WAvRHqUd9m165BIz1/MF0aVDl
	U7gcl+J6rw0F4YrTQM9BbSpQaDd5nOIJGa2c0cuLseGDB+Rvdhv/Ioce+0JIdw7HQG3cJN
	/HWms8CtY6QuXvnprgHYe7qlWT66nss=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796410730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
	b=N+SsqwDfZoyERSh8yAVkzI1KPfvmDwyuSpP2hDxuTolAfzFMOjdYrqMlIfJNQPh7Fa0liS
	uPca+nFanVoDM+19rs4T8+haP2JkbpdWuu3CLAbyLEbUUDRwA7GW3/0sR/vRjPDyrAZpOc
	0c7FgyPUsOUxJYc53THgMXR0rc7Zo0g=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fkrhMy9L;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so771502f8f.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 10:58:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410729; cv=none;
        d=google.com; s=arc-20260327;
        b=ezdIBTXCxIpbZGnimK+5296Mg9kKNs38+GDCDwqq93kgrkOm1qMqEt6zYDN4G+j+BZ
         bgFU/JUCzNVTL+/yWNcGF1pNwgohg2fJ2sPXQNlpfh10pW4RyD7cOY8fuc4k0+vIp/Ph
         647cY1Dx/JgTKmf7pgl+KXjsUTzSGiSIyZgu9Ef8Fuwse1tD04fBPchOuyaOBfYvnqqN
         tYxPWHtl8FPcZSryDm4t2ynDvMCPgRjI21QSLAyDHHGEYdZK96uiTEhGSpWVx1pFoM/0
         yvhL5+xn9aM4kCUivcUDTNGxZ1TO7wFCDu2DA4ezuiYG/P8eMYG95T+C0uqPrCu52YMb
         ED/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
        fh=OnVU6bgRa4MWvULNj2z9rxywZBE4cylh0YGwt6wRZ+A=;
        b=KA3PA6OHq5MJs1Ux/V0FJgI/R92zkRdL0mV9XU0qH2mYmhQlTLCCxthAbP6MC9OkC5
         uI3hl+tJu807j/2u3VcwcFZde8rOK2MdsU6dRsV3eRextYcCkwooa1JE4f5UhRDB8NqO
         tNK35zJj4wU9rhxKYTpAr16LQFuu4tnZMot405LZDNi6FI2YWkTgGzeYfV1OOZtj8HGs
         fPDmmxysevbqnxpIV7AI0j+Q8wdWqV9pEX0w5h7U6QMJzryTNgDS+xsZ4rDSyMa5tSAx
         8pDkTjq5tS/Js3gVkgwuKQnCSRWET3XUChcouJ4Pcdnp1jPzC4wEJ5n4occ1AzBwjC39
         12OQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410729; x=1797015529; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
        b=fkrhMy9LTIjFT5OmubHxoE9kKIxI96dtykBORb3dXHawMGUP4bwcC9ebMpg3JhXnMG
         z4smXeelbDPABz6WjYHibpIpAJJy+xlHUk2lYkIOQrE88oUFB9pyxpRU3OS4jX1nm2hZ
         mscnb20bQw9v323s/4RDBWdEufmbq9QJH/f2xaZA2xpruuCCdEgz1nl1mUr+U0IBRafO
         jFSMlMzBGcGPh7XgeDNWq8WI58pfRDO8UPMzSVnRjwMAwnA3Sx9aHHAvzXnfWXHqciLU
         J89ez1xGaEMoqZeUr7dO/kVbXSyIgUV2AZknPcDnqlb1fqorzlHaMepgJCSBGOCzjdM1
         yo8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410729; x=1797015529;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
        b=2DZuJHYviJhk7yEiBtWcBlTWwmFxcFctczdxMFPm8XRjyAZdvAUWumc6iaP9goZWfr
         GdsYlPo7ooJKsPuUZRNCRPQmhtXRDKaD7AiLNh1dqHZftM0VN67Gx1kny2qp3ubFIIpH
         Vz3ALeAWPxZ2CxLZUX+mfnXE94anoApvFRGaYWbgThFjVrVpCdvf76mmVD76DdvuoL3j
         RfuWfrQ35dfdSkKOyzT4gv2cCUtqSg7Bd6DW0oQKWJH0APMWybuy1cITWXs9BZJNE7/U
         zxT1CeuK/r3DZp+6AN+2MbzdS65bhmRufNcY1oesXktcoGtnS9zCJRXsnYm+f83lPfZJ
         sZCg==
X-Forwarded-Encrypted: i=1; AL+hErHqxPbu1wOBgAeBgk9XoD9BU6vFUeKJeAr2YRbja0JFVS4R3clj+owstjNJ3OzbYP51gpfyUjLYwQ==@kvack.org
X-Gm-Message-State: APuU4Z+g5sx/rmklRQb85Vr3nYjwC8YHBeeRrlRfHPup1MvcgmZ9QQ2y
	ypdjWfsSaJpLUCb2nkUi/wsDtkz6E2K8bLdn9oaiPRgwE+f9REgUMVZT8tcXzKM/nCDOhHGg7B0
	CsnmPcFkzRln+7hNbgB6/A2c+3Y9JHos=
X-Gm-Gg: AZFdTZdwnaczgTxxHrkhWIBkuRY5210F1JmDhR2F1uJxOpUcwLxgh7EWKhu9kMBxRpJ
	6/4XKHtpStlh7qVtmKdSRV51KWyrdu+yMCMB0JeMnETh7SmiZzhzfSqV0WYiojODIBZRgAmNsrR
	w8kaq+Nnmdsb+jMm+MOCJjNXE1qCUmq+IpBEMwTKVryZ19nwVGwqJaaaTyVtz+VESBefPsjX8kN
	ssX6fUawnc92J4P3DkLKh9rhHRAQjlfsAv9oFydJB9pZpwVVXtb5esMx2JCaiei/g5H4IDIW1XP
	z6ZCgGpldNXnbm/TJSBghIfkZ+NAG4Ibwvt5GvqfrkPa2yomKqgxOhMf/W7wg3vrNMCl30Cxc3V
	JKTtGYGa9cVqOt78tZCrqBv3hLwuVIgbKp2MxSqQRbQF6jNiMPrSqiNcmCSQEENyjU99brSkkBg
	uo5AiNrjHWCWjJX96MH4LurNXFzJ9jGK+dwSAULTgIz8oi/E7Qdp2gFjjOTgtzXxYvU6Vvzg==
X-Received: by 2002:a05:600c:2307:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bbeb8eb2a0mr40824925e9.26.1796410728634; Fri, 04 Dec 2026
 10:58:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
 <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com> <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
In-Reply-To: <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Fri, 4 Dec 2026 11:58:36 -0700
X-Gm-Features: Aa3M54qfCr_sJpgpZG_YqrITQ0MLcPnEwAMj3KwKmEMtpiOefzieuqkWlWrkZmg
Message-ID: <CAKEwX=MK-YxFNhmTB2j=LtKq+DLyPiMpPvAjTD2YBAAnYsaw3w@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Chris Li <chrisl@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 6681BC0007
X-Stat-Signature: hjyomimgaemwtdno19u3a53tyiirztaz
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796410730-60625
X-HE-Meta: U2FsdGVkX1+nwQJ8oSELQlK9nUlo6DSIFGe9p75l9AFntFt8ZJJ7GYS3XK4dgCEc7lQvjBPDlSk4SsjhLJmlsBJ+ERiiraIHnh4bbR2kHNzaEmgTkHTWUNmZYAcVYFHfdorlRblM383rX1shdVG5txiL2PM1INC2m4Z6LJJ7jV98BAeOHQ9PtwrYxZ+z8/J5Vczvr8LWqf/TnxuuXkJyWQ/Y4zMmw+79axBDY0kegyD0DdaDY0pvxt6VCnhZXZeu34/2C7codnPQ4plk9XPvBJDkeJPQcAc0maI1wuG9BIzrhA0FKd0yup8ougJhlt2uEph250UYTv99VUnnKHRoTUn29Zt3jtMonaXEzU244uxcv/7K4318VZnSKmQMr5pPV5DbwOSKRY0mOyx/d3F0n9SmZf0xuKMgqMkr9QZgOroxwbqHkKanS1fBQ5OjMafpCyTdiwAfmSeXXT6Y/2lLqVfsDcBRbUxG1UjQ1SaqvBhEtkYVChlLAJkmLuO9n7hwJfl87E5VsvJyqaRzknNFLgXjwkmvvvzip/sBodfs2+WOxjNfx0TUDNthCpgTOgHPwL6yYAUXhq8tAiXmJfMqHvg7qaGMe9BXSvdFvGmL27zbeTEzWmvuDpxVzWajUtVBp7AWC9Wcv8lzAyJbwoq6zaba2ErNc1nw/NC6Upw6bkpmBGtSsLJq/NZLZfR3ttHExvGrxgbegN44TxGthRzJ+v+xX0balZgf/tfUjF9HbYeoYfG3c14+wPxzTRwGZ3Cnow36lo68l+orjdGY9tLyFkRxxSNZSn14/xuuATHV6LAPUoM1ChcKYNiOEOcKq1uwumsOUlnCBss45x1o88JCKVBpSTpvK3EsACMBd7ewv/ZYzqoSx2VE7cqfgLH5yA/RnFcaZXbhZT2Bj7jSdPpFFSoP0LL/FqUhEN0bcGA0aJeb/WJMi25BDSHS6V4GQQc85v/zKAbaaXIr1x7SiJj
 Gh9k2MW5
 NBNiiPTbg4roGs78JTHEm7367FL01qduHYj+GZWW6FM4b8dTKmiE7A5ABkl3zQCO1ho8ve83aCWs0x2fnWfyyHyVr5VSJxM2YFADxM/9oyYGxIIXOUHRNa56b6LVPmYlpNAo7ZUIMzuYf2gDhl+6oOpbhZeZB6/aO4F5Gsox+unaggbatQSfx2pLnf8aFU4un7YBo0ONoI45xDZATv4AmqD0PGWQ0WvC4wW+dUHA9TPDOyZF/0twwIhLqYF9iOw8ZMI7sdq/TqmTUfWf90oLAnMnmfRUbI/O36XWOUAVjZXv4MzhmOSgRf7TqvhQftoXsFSD97a0Rwc2zJgpdFL0lhRAZalhjvoIdWByHbZCaBaxVCAah+vkoOgywFYmB1mVudbLgQCJ04pgKxrlzeYJsN9gnNVhvT1QVfPXdv88HenooiLFS08rUjau3E+cT91sAOd0rnd8GuOdMTrWKGsOp0otsuPpNovkTtLYWplDUCKXk/agSan5tkdMWp/ONEo7qoaXnvGWtoP+U5RQq7pmE2Ic0ut7eV1oIxXd4bu5Hw6rZ8KUanwwT9ltOT5XGd10nv37uWfP7GpGTmXXKY2mTKdfEAOjXh8GFZyRuLzpLlQ+tc+9rSXcZ2zlxyAu3rT+oMlwKqe0h/2Ylawyz+pj/GkHBMQqzcrSgKRvnMn56BX8tUVGz0DOI908bav7CoGuEJ4vBa1f9AgmlMa11Gl4Nh7ebYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:47=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
>
> First of all, I want to apologize for the spamming created by the
> repeated event invite. Bad idea. Never again.
>
> For tomorrow's discussion agenda:
>
> Chris & Kairui: SEE principle:
> 1) Simple: Keep things as simple as possible
> 2) Enablement: Enable and serve more real-world use cases.
> 3) Efficient: If everything else is equal, faster execution and lower
> memory usage are better.

Hi folks, thanks for showing up yesterday, and thanks Chris for hosting.

Regarding our resolution yesterday to come up with a list of core
usecases and feature - I'll reach out to Baoquan to see if we can
build a consensus on the core set of features first, or at least the
non-controversial ones :)

I think my earlier proposal (the phase I stuff, which contains no
design or implementation enforcement) is a good starting point for a
core list of feature:

>     - Decoupled zswap: Let zswap operate without reserving disk swap
> for every virtual entry.

(or decoupled backend, more generally).

>     - Physical backing and writeback: Keep disk swap available as a
> backend, including when zswap cannot store a page or an entry needs
> writeback.
>     - Charging: Retain memsw charging for virtual entries; keep
> virtual-slot usage out of memory.swap.max. Actual physical swap usage
> keeps its resource charging.
>     - Usage counter: Expose vswap usage so users can monitor
> virtual-space consumption separately from physical swap usage.
> Essentially this gives you a method to estimate the logical footprint
> (memory.current - swapcached + vswap).

