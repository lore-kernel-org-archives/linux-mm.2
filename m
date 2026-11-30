Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 524D4606A33C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvPjES2r
Received: by kanga.kvack.org (Postfix)
	id 6BD706B05B0; Mon, 30 Nov 2026 13:02:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 694D16B05B1; Mon, 30 Nov 2026 13:02:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 583D66B05B2; Mon, 30 Nov 2026 13:02:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 302406B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:02:33 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AEBBB140B89
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:02:32 +0000 (UTC)
X-FDA: 85492555344.26.54290D3
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	by imf13.hostedemail.com (Postfix) with ESMTP id B4B2120002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:02:30 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UvPjES2r;
	spf=pass (imf13.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.43 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796061750;
	b=kXAKl525iwUO5/COc16Qw8jlko6ikRXEWxVWhfabe4/xu65tWaI5Qi1+wygs+tbgTNXPzV
	Nz8oV4mzYYyxceNjvMqCJ4oNVkthVQJNW3m8SiTANmKl5k3XxezemUkrNvbayQkxNFfXdh
	+tX9WIRInrZ0nq/091tCsrwH8H4sJVI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796061750;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
	b=ra5g2djwDAF6y2ZxMxD7IvhsI3vmtJ7FWY2+RaUULAJNa1MKni714ez24/bmsCqmAbD7SL
	Pu6BZGpKAnWJzIrrusFc/I8MZCTROl/Mp9aEfKXtUe3lAqr//aOUX/BCFKKi7MirBmUllO
	qYfANZFnbTNWuhGRVyIJ+qQ/X9Q/g+k=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UvPjES2r;
	spf=pass (imf13.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.43 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1789280366b.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:02:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061749; cv=none;
        d=google.com; s=arc-20260327;
        b=Eoou872PK4vnFSHcErkSo6WEmwyAlP8c/k86YDP+2ndzUnnKgpS23p3tQRFJJofwDt
         M6C228Onxv6qLRIoT229u2Wpx0jcEtu6kpV2K0dkuH/gryEv6VoeiVWk/3i+q8gKX7Rb
         DgkJbChGcGqY+Ty81Z2S18KJrgGpl3FAf+gB4p4VySakMZ9PAMH8U/EHk9pySQPJq+BM
         TDJCWz8t0TOsgHt4JdZUkSlP2t5XaOKu4LkvGHdIhTRhctKHbL1lyJBw2t3XQdiFZDLU
         njbqQ76Rfpql4B6Et707TGqUP8PoMHBFlZKvQ8pg4Bzh2qNFXSOD8Eor8P7YsSUeNgKH
         GXRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
        fh=7UoxDPMg8bh7Hp/dTUpZxThXxjnX3tUaafkSIsTIeJ8=;
        b=f+r9IoDhBkbB6OzZ67jRcNWmtz9e506AiZ7/YVJjUzZWhUTETDtvQeCuZ6cgkDDjwN
         qQn7zVjW8xi4/HH6kJwhqrlDheYXCvKpVgYJJd0eZhVEDTgXXhKKEIYxGfTMf1bbld4a
         LqEwYTfDITlFXnMen4kCUQnhZTDs8vDPX2W+pgIB9G6BwvEEzVmyovxBe1QCBpfzm9pS
         pO3TYgnAxSKArj1PJYF8j+BEdQhfiXolZcLVHHPdu0QLYcqQEdRQNw4BYDQUH39z5zte
         DVRldWZdVj3ZiXPOyJLvRSCqhrgYSdKlr7SHCpPOgRu7dtQei5XxqdehdUJXMxd1U6Ko
         Ud7w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061749; x=1796666549; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
        b=UvPjES2r7rUMiEDmrYS+dIFmGhycAiF4v5ElM+Z6aY7TKQoTFNjETQb+7bLLTAtGC3
         mEoB0qUal6z+y8kv2L2JJA4dhw4xf+RH38h+UB4xZ2oize1b8bhAQUlSjaaBSaywoQ/z
         bDFXrHecJiO2jS2FXkpaDJTAbLSESVEBP40KNW7Az13gR7BwikTixymvXxvd+QJQ5HiL
         KJRt1Fdop1VfG3wljnsqDV8D8AlHLzCrlk07fy2SEopXIH5EBW6LxR3GUdbYAVIC9sWR
         5HVZ/YgTol6Z6V+1I1OK9Emx13G6odcufDcL12a9CRzuxQjzQ0VI2LpQm66ORHUBupZx
         2X0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061749; x=1796666549;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PjI5XzG7hao2m65PsFja2767DpdwF48Q9n/eRuYBQb8=;
        b=hq9DcEULenxY7DNa1g0ga4Q1ut9q3GaWE7vOJ1z9akF7gN7ZP6UVZf+0lj/cJ3wZr6
         991102Fa4H3/6Q2EXjLI05lxWJEDWYVV1ZUlhnt25XhmrQqh86t9H9ob1z0L5U/ClDFa
         cH0hWTy77LNzrNFdiDDOtkZArIpI1PoBsumJdvgaRWtjBDYergrgzAYyxDo+FfQwTE1B
         /t8aoXtlCz4opY9yKi3qHWOxLQV4n2tz/P55zWiOxTqIzjVKJd3KpSlJGtgdAcU0NIu6
         SGpyWDhFXnaQu6Qn04twdWqq65B3V3uPGt4QtagYgxy7zag4JAmLUay0k6ISIgC4yH+g
         n5dg==
X-Gm-Message-State: APuU4Z/6BvScbignGmeQPOJdICr7GtFqZSzXvFfcmEHHKbCa/k8/NfR9
	7g3oSAFT0bZEE4rAHPY7Jk4h8WDKtn15gb0jhph1fDUKzwbsyp5teZAXGAoW1CGBT3NJWwoYc+i
	ks2mQeiQmvceoWv4Bbqt9JxplDiChXcQ=
X-Gm-Gg: AZFdTZehmXDkrqhmTztxBMwsej31KRig8NR8tn7/LiW6FXZXw8U1n1ERrMwK68mBZmv
	PHW474FYjaLVajk3xF5SaBe7HhReCPHBKvWOKDWPxJZmwoXHir1545rILtXArcXwCZ/FUl2Th6r
	oA8E/LL27bgOKuAGeOy5hZq7V6TNIwWvFOFWmS3wSeRd+lzBSQleVGySkTht0mvDDXG5TsDu7+B
	MrgTYGaLAXLrTwFV7Udq1UUJPY4Qup2qFNRHbUFr+ZLx2R9vgYSacmjbgnkw/xD1IKiGYwnuQBF
	HCRTdufmsIuQapx48Vxu3w1qG70oYkhPQiqbAcI54R2+30pREatr4EgH3Op9kzIWpjygOdsUbks
	9M1yA1T66VPCyOgjvzHko1E+5BwGRmqrUrsFkqc3Iq8sdj6eeSRs0RPpFt1lOwp7KAhaGsQ==
X-Received: by 2002:a17:906:1553:b0:c50:576f:b39e with SMTP id
 a640c23a62f3a-c513ab0cf13mr1915326066b.26.1796061748703; Mon, 30 Nov 2026
 10:02:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-17-8ffea39934a6@tencent.com> <CAGsJ_4zuAmNt9xYJdU1dmc06PRsCnDc8H+hV=5vU6oRAyWsSCA@mail.gmail.com>
In-Reply-To: <CAGsJ_4zuAmNt9xYJdU1dmc06PRsCnDc8H+hV=5vU6oRAyWsSCA@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 1 Dec 2026 02:01:50 +0800
X-Gm-Features: Aa3M54r9FNifyaYwFQGYPGZ2Kiva6GpJVv19L4IQB_JBLceAkSEBg8OPIgQSdG0
Message-ID: <CAMgjq7BL8b6acm_y-0gK5pn+v2g-UQ8s1t-7NTd6ho0iGkJnLQ@mail.gmail.com>
Subject: Re: [PATCH v6 17/18] mm/mglru: folio LRU refs based active/inactive
 number accounting
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: B4B2120002
X-Stat-Signature: du1nzm54xwrt1hft8e3ixypx8f6b9d9t
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796061750-306945
X-HE-Meta: U2FsdGVkX1+nQOnHgq1m6sD56eCK2Ikk6NzJJz02wTUc+eMjkwxNkKwOxph5N8brchlk5OIKl9IykQoMlD9JpBiZAFI4dLO1ILGs+oANtp15echrmw0RizZsLr45kEDZKYcjjrL+qnGMTWu62mG3kg/YPQ/G6N7hpBdWDbx8BBj1HiIaw20MUNbOFcxg1Egf6v//ZrVWr7zzU2omLFv5H9jDZPHhnBVD2GsDmTq/UtSfSJ3nPW64W6mhe4OxhRvnxi3mIJ/+/PVkecSY5ryap2ByLaSODYL38A33P32fufnnST2e4l8UW5LiguDfdl/P8f65Cu1/fw5vClVqIQbWMPQIBnT/tXOkUGbd2mwHbuOPMI7A4jGS3bi5VByYXL6hkycY/FB/yfjrBarXU1pz43DHiRf5O37KQbdz6oAAX6CqM+Hp+qof9QInKm/uqx7whiIeLPzEueJCxgydATeIDuingflsKTqAVu57/rXFWb7AVFy7XDLlnt5Uj/jZTMi4syHxkDfJFzU5rXOrqpdCuvCBcr+PBqwq1WTRWadyuYxWNCVVBlbB5Lioa97pGjxRwLWgafejlQnUjMBF2cPXGNYsCok+9TtRUbwV1Oy+XxQAGqaRFq2nzNOVcMzAdQWswq9cdScnJGGDaoYFQCwThuU/nsPzAdwMHl09ZzyV8J2x0ZYLHVu/qtfrNS5YSZT0wB9+AHKV0GV+3EUE59/zQWMiM/kXJe9Kwug61ax9rehHc8Lgj/Syvu+Mo+7G1s1H3aVKtnB+I3ENia7j57NPgxL6NN1w+JLfGr+O8s22atsiSBXRCpGFm7QFFZUwIIsqMoMl22K8ydywDoLU3HHQCbMXB8EQhLA0+06MiD2PznvFHiG5Kkk5tFz1iN1F1l/zha/GvDEjNgsWFR3zssO14fHXKImDHZiZZu8QIDbkq742WbajA/ptiaB4d3t39sWPf97JjlYKZeCX2/dt6yj
 ElAejxCx
 Ufk/DDIdcoQhWncAIWO3jWmcHES+yLRel1eaprS5DsK7yhlamDyG4A4O5Cxx6VcQctojMoiycQKXH7pCYVQ5KLlFnVFkAKPNaty3VSFNDiqZWN8AMfrsnOZVdOe+XDFWNsImnKNpaMKmpFmQW9ewVmVRsu5JR1CfQouZEp80dntw+PEs3mnxm088c4sCiDjK6ADCoFzQ2tHLcwYa7PUWyaPac0j+C+SonaRfFSc9zhF2JJG3JoqI0tLagunzWVWrbB4oSlyfeRlKX4JOby6x7ur7T8v0dhT3SBzCwRetng/JjvspQIK+0QE+jw5xzqBb8eYRMtCtF3vuAAyxE/eypaDX+egaZmGkG8DM86Lxr4cCH+jOk0sBo2l8MumXfYD79gvaartlgtLs4+pzVnWGS6nRJ8xYVk7Ic2SomtkYbU2qTRETAGAcZqQHHQWCoJ55l9Tqq1EzPm/7N4xyNyhjCuS7cEMnbyXB9g9ZlzvLnLZSyvFmgBPeHayv0zZL4oaRpc426cnwMVsNrphAz0TUShJfWHf3qUcpdc00kohUKPZsnZv1tM3tntd9YG8rVR3Qem/DlDiU27G4szcVJBeWGZ4VJLzdx50zCtnzY6JsDSivWXsZ00fzpqLv6WBf0YeY7z/2EY1wYPx7Xu2TLn+p+Uk8SwFvymuie2AtAqJ8TGMiHT4LY5FYYMADY2jUnFEeTjKVirUWmDlHUTFCxhTux6yP6wuM6Ck8KJGAzNXJdWj9x/ysIM5Raj3dz5w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 6:03=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Tue, Nov 24, 2026 at 2:53=E2=80=AFAM Kairui Song via B4 Relay
> <devnull+kasong.tencent.com@kernel.org> wrote:
> >
> > From: Kairui Song <kasong@tencent.com>
> >
> > Currently the active/inactive LRU sizes exported through /proc/vmstat
> > and memory.stat are derived from the generation window: folios in the
> > two newest generations are accounted as active, the rest as inactive.
> > This causes several problems:
> >
> > - Unmapped file folios can stay in older gens despite repeated use,
> >   so active files can be under-reported, unlike classical LRU.
> >
> > - The reading is jumpy: on aging, the second-newest gen, previously
> >   active, becomes inactive all at once, causing a huge drop of active
> >   folios without any change in use.
> >
> > - The reading is reversed on swapless machines. When swapping is
> >   disabled or unavailable, MGLRU ages anon by moving the gens directly
> >   without walking or touching any folio, to reduce the overhead. So
> >   inactive anon folios can suddenly count as active, or vice versa,
> >   despite no change in their hotness.
> >
> > With frequency guided promotion, hotness is already tracked per folio b=
y
> > its referenced count, so we can do folio level accounting instead: a
> > folio is active once its refs reach LRU_REFS_ACTIVATED (currently
> > LRU_REFS_PROTECTED).
> >
> > On reaching this threshold, folios are accounted to the active part.
> > On forced per-folio aging or PID protection, refs are capped at
> > LRU_REFS_WORKINGSET, dropping active folios to the inactive part.
> > Note that on swapless machines anon refs are not reset by aging (the
> > shortcut skips the per-folio walk), but the counts no longer oscillate
> > as the generation indices wrap.
> >
> > The accounting is now per folio and lruvec independent, so no size
> > adjustment is needed when reparenting a dying memcg: the hierarchical
> > stats keep the counts in the parent automatically.
>
> I'm still struggling to understand whether the local LRU accounting
> is correct here. But if there is a bug, it wasn't introduced by
> this patch.
>
> [...]
>
> > @@ -4743,7 +4823,6 @@ static void __lru_gen_reparent_memcg(struct lruve=
c *child_lruvec, struct lruvec
> >                                      int zone, int type)
> >  {
> >         struct lru_gen_folio *child_lrugen, *parent_lrugen;
> > -       enum lru_list lru =3D type * LRU_INACTIVE_FILE;
> >         int gen;
> >
> >         child_lrugen =3D &child_lruvec->lrugen;
> > @@ -4756,8 +4835,6 @@ static void __lru_gen_reparent_memcg(struct lruve=
c *child_lruvec, struct lruvec
> >          */
> >         for (gen =3D 0; gen < MAX_NR_GENS; gen++) {
> >                 long nr_pages =3D atomic_long_read(&child_lrugen->nr_pa=
ges[gen][type][zone]);
> > -               int child_lru_active =3D lru_gen_is_active(child_lruvec=
, gen) ? LRU_ACTIVE : 0;
> > -               int parent_lru_active =3D lru_gen_is_active(parent_lruv=
ec, gen) ? LRU_ACTIVE : 0;
> >
> >                 /* Assuming that child pages are colder than parent pag=
es */
> >                 list_splice_tail_init(&child_lrugen->folios[gen][type][=
zone],
> > @@ -4765,11 +4842,6 @@ static void __lru_gen_reparent_memcg(struct lruv=
ec *child_lruvec, struct lruvec
> >
> >                 atomic_long_set(&child_lrugen->nr_pages[gen][type][zone=
], 0);
> >                 atomic_long_add(nr_pages, &parent_lrugen->nr_pages[gen]=
[type][zone]);
> > -
> > -               if (lru_gen_is_active(child_lruvec, gen) !=3D lru_gen_i=
s_active(parent_lruvec, gen)) {
> > -                       __update_lru_size(child_lruvec, lru + child_lru=
_active, zone, -nr_pages);
> > -                       __update_lru_size(parent_lruvec, lru + parent_l=
ru_active, zone, nr_pages);
> > -               }
> >         }
> >  }
> >
>
> The old code also skips updating the local stats when
> lru_gen_is_active(child_lruvec, gen) =3D=3D
> lru_gen_is_active(parent_lruvec, gen), as we skip
> __update_lru_size() in that case.
>
> But we do have some code in mm/workingset.c that relies on the
> local stats:
>
>         if (sc->memcg && shadow_nodes.memcg_aware) {
>                 struct lruvec *lruvec;
>                 int i;
>
>                 mem_cgroup_flush_stats_ratelimited(sc->memcg);
>                 lruvec =3D mem_cgroup_lruvec(sc->memcg, NODE_DATA(sc->nid=
));
>                 for (pages =3D 0, i =3D 0; i < NR_LRU_LISTS; i++)
>                         pages +=3D lruvec_page_state_local(lruvec,
>                                                          NR_LRU_BASE + i)=
;
>                 pages +=3D lruvec_page_state_local(
>                         lruvec, NR_SLAB_RECLAIMABLE_B) >> PAGE_SHIFT;
>                 pages +=3D lruvec_page_state_local(
>                         lruvec, NR_SLAB_UNRECLAIMABLE_B) >> PAGE_SHIFT;
>         }
>
> So unless the local stats are transferred elsewhere during memcg
> reparenting, this seems to be a pre-existing bug.
>
> It would be relatively straightforward to fix in the old code.
> With the new code, would we need to account for active/inactive
> pages on a folio-by-folio basis during reparenting, or is there
> still a way to transfer the stats in bulk?

Hi Barry,

The local stats do move in bulk, and they're moved after the lists:
memcg_reparent_objcgs() does the per-node lru_gen_reparent_memcg(),
then reparent_state_local(). reparent_v2_lruvec_state_local(), which
reparents NR_LRU_BASE + i for every LRU list (plus the two slab items)
via reparent_memcg_lruvec_state_local(); v1 does the same through
reparent_memcg1_lruvec_state_local(). I also added a fix for that in
this series, and the comment above that function addresses exactly
your case, without it "the ancestor would only receive the negative
deltas ... and its local stats would permanently underflow".

The reparenting race might look ugly before this series, but there
will no longer be any race after this commit as the generation number
is no longer bound to active/inactive counting.

The old conditional __update_lru_size() pair wasn't moving totals, it
only re-bucketed pages whose active/inactive meaning differed between
the child's and the parent's gen windows. With refs-based accounting
the bucket is a property of the folio, not of the lruvec, so it no
longer changes when the folio moves to the parent, the child's local
counter already holds the right bucket and bulk transfer is enough.
Nothing needs to be worried or walked per folio.

And here for the lockless updater: it resolves the live ancestor under
RCU, so its -inactive/+active pair lands on the parent while the
child's counter still holds the folio, and the later bulk transfer
cancels it exactly. That's what patch 3's raw signed read keeps
honest.

I'll send a v7 shortly and add some comment or commit message on these
too. Thanks for the review!

