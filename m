Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11CCC606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpnPFg0O
Received: by kanga.kvack.org (Postfix)
	id 05CC76B00EF; Fri,  4 Dec 2026 13:31:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00E286B05B5; Fri,  4 Dec 2026 13:31:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E17486B05B6; Fri,  4 Dec 2026 13:31:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A326E6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:31:02 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0C65B403D4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:31:02 +0000 (UTC)
X-FDA: 85507142364.07.D913FC5
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf23.hostedemail.com (Postfix) with ESMTP id 0CE16140009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:30:59 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DpnPFg0O;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796409060;
	b=1WQjR5DxcT3t6PgwBh/Nb4Rcosauz/9Oig75CR0RVXth9eyYW2pSkj/zQFrO3jJ5x9Ezxb
	fdzSnmxx1KoCKHgAyG7Pig5f1NnlmYgexBgpwhZNHpXpGxBbmRcUvMYJ94SS7e+8C9hIcN
	Ah+nx3eEFwfXWS08p3LGpHigjh7mNp0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409060;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
	b=3g80s2B6vb0eGyVaWetF817Lvtz/A9VUJr7y9xmM+pS42dp7opifPboY2v33vNuvOOxy37
	ECD1arfbRPl/HWgNfPF8+cW4iOu1XUWdJGhf8YsXDOfeeZ/xQF9mXmNnJchrEb56NG99GD
	8UcaPUFf5V97JwW1M+XDHr+UXpDye4U=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DpnPFg0O;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo912112f8f.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 10:30:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409058; cv=none;
        d=google.com; s=arc-20260327;
        b=CHkjf1KYx1blFZugWQgubuoBSsZfjzAVjnZmhsfPHJeeDO+CSoVmlJ9qPs3+fqgI/w
         Ve6azs0WN5tTzvQE2MkMruup5JKoYsu7MZFT551AEqD93lOaFvCHrCZ3IDAyOLVYqV7t
         3YW0J0OZWr/Oy/z7p+ud4VOj9FiOwXMYIhETcYBplN5JgSO85rqImc2YDWlcFojgLDqE
         0QkWh/vLf2OV0hTkx0dJAJj1PBt+BkG09wViUItIVh2LPh6uoMllDzTZFx7uUI+xFP5C
         HXBcWV3TAF7yyl0Y312utrbw1Wn1LCLsmsGS9YMES2I3uxh713eKmk+huPzMLIH0mccZ
         odQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
        fh=MwRqaDXbM/KzyV9EyFXb1FX3vNYMT9+Yj59YegAWZ9g=;
        b=rCZX96LNME8ad0bdhybgi1Ue7uo3QbPgC7wvpRnlI1n4J54qtFaiRhGFiX37izOYq3
         AJBqfFCJVeLrpUubxK2/gHNKwaz7YAZAPqHn25R6akbr57OY4MyN+6JRnn2wGCod7mIl
         3UPNRwPhNWhmf/YKX3eIPnIu6/hQRhpW/0gwmJpoU9GLPKm/Gle0oh1PFsmM0+S4WhV/
         XOrgrm1HjqB0BBMBCedHhf0sl/QLONPQ6ooJWxyAt4GvdUdDX0r+sJaebjMzCuTm+CYe
         gJbM/Oh0XLQgkKllD/719I3/DMdgkx9xUIXPIfP7P9LSZtYKZqMX8dN6DLsgCNckZfuB
         HZvg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409058; x=1797013858; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
        b=DpnPFg0OH0kmS/wHtZDqeQzLy9pdGYulkJYBZDCvDDPb40ibQFhHEFxTtqyzxm+ouP
         QutJ54vYV6BZrH2rF1yCwzsm+o+4OzVdgU+UjsdiOi9ihOelHZyI4kqGYfu1KO/TH5AU
         KpviNqS/auoYCqJPXtxqMsvgMH3+hBqBsCbvFrHsmD+QfpF8ZJueLe/eWNj8byzyYRPq
         Yqv0O1v9yzsRPmpszhHL/66+Hph8lBNF9b+MJK0bjM+cmjIrb4PbltGsqgAODkvk0W0+
         3wIV8SDYbwJwi1oTFjWBryHTXeRr4DHDSdOvdqw+Qo61BnWRTFm4qo/f5FAh7XIhyDAF
         dcwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409058; x=1797013858;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
        b=suIJFi+poiNtVuJ6ZWUa2b1+3h4SLQ1CiaYrEofRKm448XjBNMO3cg6OHz65OLran/
         S2P7pPNyWicCWPtcx3yAA03fw0rE4lsb1BE2iTbro0nKSsj1C6xlWHa34HJEFwHUdOnL
         YOk9k2niYFb8bT27KeQg7em987baMXojlKMeV6N6f1tzdyr+3rggPn+H4XhwBAzGjBJb
         GTWGpyotedH1HalPyqwBavDWZrmrvsX3JblvR0Kg0Xj6N9xG6pLido3MjH4olvaD1OzB
         qmjunnPOTwKuSuDtQAygiNXktGc6QaLEIQM4OhTEQ3DeteKYav0Y885bmu1Jevqbdcx0
         pgwQ==
X-Forwarded-Encrypted: i=1; AL+hErHV7kQor88mtzGL8rcv6On80qW55+V71WOVTWlwPo0rZEc4DHr0d+I303Qwf4O7f1mEOnX2rVL3xw==@kvack.org
X-Gm-Message-State: AB4q+uHCePasQen+YHTKwGg98UdWRn6V/70CW0KQLjKB2ghKAfVZQbc5
	P+H7hv0NLD4MQ89V/Wp6A7KT9qMdv9AblUscqFlP6Nkqr+hD7GEz7W1GryRYL0bAcF/kHlL0JF3
	ZBmLEXELATpdsfcyVm7LYBvlhcbr8szI=
X-Gm-Gg: AZFdTZdRgjMwp/k1KJivVu9Rqg/0CNkDnzJ3FVtnEsq0CeDbFsJ5DzHzjw6eDBHofna
	qp+wkOx3j9v1UdG93BTo2YMdkyNca1jv/1nG0xit8rGSqT9tZ1M8vJgbK8k1af/tHlKxEfsK4B6
	2AFbpkgRDcqO5MRSw+CyVq6Hrb48gMwrkY3EcMI8NC5Xaopf5RmDyARYCAiFIM0NzdVFpJGv5Qz
	2RXQFfpdjVLUAk/tbeCrcQxEfsM3gAhhtG3jgQ8RBJGnWeMXrrB73Ofk1PIKwa6EptWcEfEr1bS
	2NVnywaZu0wRDEo7rgAcDoayfEgco8QSZTak4myBw9BTKs5yO02OBX1GunlxCJLwsRD9Rc5gn4f
	v3+ghot+CYPxBay1Gxx9Bkvf3nENCB6JvhdUJz3NlhxnFmhxc00DUAnHbE+a7HS2Xk+P8u3P1gl
	w36ldAQNeNoYx3G06t1pxAw8b/++PS7PFWdi5Kc5qLXsJOkePGhfR/A/FxWeZ+RCqIIb5aqg==
X-Received: by 2002:a05:6000:2dc5:b0:4a8:f1a5:efbb with SMTP id
 ffacd0b85a97d-4d1ea1d26a3mr6632274f8f.12.1796409058271; Fri, 04 Dec 2026
 10:30:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
 <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com> <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
In-Reply-To: <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Fri, 4 Dec 2026 11:30:46 -0700
X-Gm-Features: Aa3M54rUmAZJDWMkl3v8Us2QAIxMOb6eehL9pHO6gvVOXrBI4yBsUF0gSisHHhc
Message-ID: <CAKEwX=MsPkczkkU8HsbOOCC-Ntf5k2wea+u51cgdnpGy4vD-uA@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Chris Li <chrisl@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Baoquan He <baoquan.he@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Barry Song <baohua@kernel.org>, 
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
X-Stat-Signature: hkxsc7jm6wpjegk6zgogn39crcxjb4ta
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0CE16140009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796409059-244431
X-HE-Meta: U2FsdGVkX18mG1Mija2wWF0rdXTXqTET3GD+/DBp5LemB3lPiMtQIEvwMYl2xIKXGjIm9J63UCDfvoajVFFJGHbAwjbnhgFBZgFB9Pikst1CqyPk0CcI6zGBzsJNvDN4ONIWWJkkrPVeSkV4F7jZIUhsjtVpRNUNaTqY/A2SiEnRkCcUAo8CE85aprH1wz04VDnKrj41YIljzCflJ+7OG4naiHfFNrGlpCv4gfnPDz/OX9uRb7ZHz80BaX3Tupu0EKv256ssSPckBADfZPEHKwTsOyRsyzhACB68/k17AJczFLKxci4Leaa4QlOWRs+mZNvZv32LN28tcYg+B77HfmW52Gf2KT/8wybq1O/PS6MZ4+5XRI1QwN8kChFQHRAMF1Lz9u4OUzQT5ZDg2hY5Un7RSHPKes7htIOPtntnIUZGeSzTCODajjD7FcpNigBLGbCI/ShjbYnOFoo30Mg5lnfrehJPnm4b2MfQjbA6kUcBKgFwJKiUML0md9996y4ihMOCTMs2Yz2BhuD4lVI48nfagAOv4VoI3MVIQ+Qb9TfBPlnZImd2JlPgyyQK1K8j3oXJ5FDGI8L8T3U49fgEI7dAkRFtZsyQOwNsRSb6AUjpBc49leQ7ipVdV421vJxX1T54T2ZUckzdhomh0oBOzH1j3EspondOt80pWpD0YxtYe/D2JoZ85/RRWxB4epbctRBt0BJlfTvHi3A41QE2333U6Ct38/6ehGCoQemOvNezG2+e6v6XaYy2AyCssmI3ta5HoAO+D1S5pxj8KWvzrqPRKxAhurrCnlqcNom3wV42NE6xIc0qNRwrwUSo2Q1N13iXF8tjgKU+gdL2yOECY5/OXpFSbG23B+injHuswInH/EAEH7onio3ZEFy/xt/TK1Pv1A6MPfe4L52XH7RlGu51LyLzVcrdx9WTnbmQHKDDVDmahJj3jHIdfb/ZeWYIprChwRO3TnTAo7Ygn5X
 dqNOsME2
 eRBx5HWPEs/YcljbxZ5PRCXtvVKO6Lqnid/4Ck/eyzKJsTkrW3u+ewN88aZm3p7wP3ApGxJ0EItT554yun81pZd1HeRKDSr/0uzzroLQLTqtHq0IPzyc2Dt/+tg+uD4d8E4ePH7PZ9j/n/eCAQGFzJLJ9IvOWV1FkUXQWIaQMXZOKM249rcvT0sigX11oVKJEY5+yiyfEDK/Jr30fhzhFWzvG/v8EzRPwdSA3mMLDYMfVZqK9fV/+WeNLULGlU+rVt7B13VkCQI/P2oQtmUsmpf/OR+TRCD5AeJfT0uxcGIsZs/i54Z4uz+FmwQVrKzZ8BmYEQuhft7eabB/+YlaVFHbj8ITOWAUpvKfj5vdYpf8dHMTL6x2Ndys346d1Hb1HtqI/3fCxT8/vaupXa+4eFrsJK1xUvhti0VFuJoRtvN+0QzLSnKBgQ722A35bMNVkUU/3bl0YP+0/V+0PTNve11SQgN7Ul/eHqjxkRRjdo6v+dD5EDpo4qtId7RKyMr/c2pqr2GJ277GCCBIjeJSo+KUvH97ZZy4vHz8H+jccfMEDB9CTxDuhFJb29Kwe9swdCax6f/PJUusLaZK0WlkzA9aFAGmmIZhWXkH1G8iv/A6fDuIlEYTqYLy57rMtWnVKhqIPa+RavvLW3izyY116gnybB0PvhWOQapfSa8xQHWxS0h6f8l1lr60LC31w6Y/ueQMwo50QTXbH+MYKvLWytPhZ4WmbU8hchxIYX5SsTstJabrAdavHklVNSQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 10:27=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> On Mon, Nov 30, 2026 at 4:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wro=
te:
> > Ah I see. It's logical footprint, but enforced on an allocation/used
> > basis rather than mapping (i.e address space reservation, which
> > existing vm.overcommit modes regulate).
> >
> > I think swap sizing is still the wrong interface for this. IMHO, it's
> > a crude emulation, with some downsides:
> >
> > Say the desired logical memory limit is 4GB. We have 2GB of physical
> > memory limit, so we emulate that by setting swap size to 2GB. Now say
> > I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> > allowed, but you'd thrash prematurely or OOM because you can only
>
> I think you and Kairui have different requirement and assumption in mind.
> You seem to want the maximum compression. (Max memory savings).
> Kairui's usage case cares about the consistency serving quality by
> limiting the total amount of swap (a bounded performance penalty
> caused by swap). My read is that, page faults have a much higher
> access latency than RAM. He is trading less memory saving for more
> consistent run time behavior. The compression ratio is determined by
> the workload, which lacks consistency from a job scheduling
> perspective; he does not want a high compression ratio if it causes
> too many page faults in the worst-case scenario, which would impact
> serving performance. It is OK to OOM there, because if you have too
> much swap, your worst-case performance is trashed anyway. In this case
> the solution is to increase RAM not increase the swap limit.
>
> Both requirements can be valid use cases.

Yes, my personal use case is closer to the second one (maximum
compression), but I'm actually describing both use cases here, and I
think static sizing interface seems wrong for both.

For the first use case, gating phys mem and gating swap size
separately is not the same as gating "logical memory footprint". It's
essentially the equivalent of using memory.max and memory.swap.max to
simulate memsw. It's not quite accurate tbh. That's is my point. The
user is only still using 4GB, logically speaking (1GB file and 3GB of
anon). We're violating that guarantee, because we give the host 2GB of
memory and 2G of offload capability, which fails to serve 4GB because
we incorrectly predict the split.

>
> > offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
> > 1GB of file cache does not fit in that 2GB limit. If we can just
> > compressed a bit more all would be good, but this requires knowing
> > apriori compression ratio to properly set this limit right.
> >
> > It also limits the offloading potential of the system. On a system
>
> Yes, that is the desired behavior for him because you two have
> different constraints.
>
> > that relies on proactive guest-side reclaim to overcommit VMs, we
> > could have offloaded 3GB, but instead had to stop at 2. This adds up.
> >
> > Unironically host-wide memsw is correct semantics here: physical
> > memory usage + anon offloaded ("swap"), but irregardless of split. I
> > think this calls for a new interface. If we're going to design
> > interfaces, why not go for the right one?
>
> I see different usage requirements; there is no right or wrong there.

Ideally we should support both use case. I'm trying to think if there
is a better interface than swap sizing that can work for both.

Anyway, as I've said before - adding interface is easy. Removing
interface (whether because it's the wrong thing to do, or if there's a
better thing to do and that better thing might not be coherent with
the old knob), is way harder. We should be more conservative, and
expose as few knobs as possible in the beginning, then gradually
expose knobs on a careful consideration basis.

