Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E8FA606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ieGWxfFn
Received: by kanga.kvack.org (Postfix)
	id 2FA886B05B2; Fri, 11 Dec 2026 10:08:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D1AA6B05B5; Fri, 11 Dec 2026 10:08:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E7E66B05B6; Fri, 11 Dec 2026 10:08:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E46716B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:08:33 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D881B40A96
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:08:32 +0000 (UTC)
X-FDA: 85532033664.28.A01E7CA
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	by imf09.hostedemail.com (Postfix) with ESMTP id C391A14000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:08:30 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ieGWxfFn;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of glider@google.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797001710;
	b=nSigxAlrkuFJ/MLFpgZ/ndI9mHXqaaT7+3Ri333QFZGHwyas5Mt+Y515oRLw/yh3QaVA7o
	xHuKz6tg0GHcQVRUqRj9y9kowbbHHWcTY/FIpqNUN7vsEqVTo80FFl56PG5XDpEIzXSdK5
	3fCsxJvFwVfGMhQWpsN+FZW6JAJfkO4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797001710;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
	b=JrS5lnTCBo8YjvtGapuzR5Z2PltQ8ZRW/8fPKVQjVij0WrLShpZ6hw4NqjVCBNQW40T6La
	M8tMS4NSdpm1Y+anr1G6slhDxdUO8cceQSF+rgTQq2QlAE9SUeYzN8Ce6X5Gv1nYFmWXJe
	2GVIyBxVJPojux24b/2wlMe71LlwPQs=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ieGWxfFn;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of glider@google.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1049012c88.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:08:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001709; cv=none;
        d=google.com; s=arc-20260327;
        b=Z+dI4kB6/lYo2GPmZwvSiLpNPlhMx6dEvdwuj+qHwE/DbLQL+2SmQ+2xdp70jwuGJF
         s2yWMyUSslAKsuPFdr12eGeXjhVweE6SCnhb4N+8dTwdRAyvHo+7IJQ0fySf5Lc8m8kE
         wCUDFB3fQrgNvF42PETcQaTzNhkaNnxayCJFQbCMWQCEG7N/syqOtMq1vFrQBldN8fq0
         zvkQwcN+7WHto/3ivfpv32gllEFE7J7HQrpdGH9upFBiQ3cN1+nLN5nu7Ht/LyamQ7Ga
         virZnnEbnXrPG/5HNbPQpMtYn3Ldiro5wiYhpOa38uLB118kcZbHTho0q/5ZpdMAK37Y
         r11A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        fh=xCmfZO2ywXfQpNHMo1FFpqK1aYsFZc0a1PRx/ntlvqo=;
        b=Xnz9oMF3oc2x62EiUSrR89V04ZeDgKUlf9+IT+DsSGvtjuRflJIUKP4XnHP7X9c9up
         HxEwF67uo/OCQ/y65Ytmi1uBDvre8amsgwCHRFrPL9ZcNC1NRPxaltjludVM0ddCozmW
         BAUGSCuH133I23Psrx+w0N/JVxc+PbEB+i/TLGJ3MnEo3FD06R6VglAZeclgxQMujsdh
         W3tCKy2+uNBG+tIoKZk55K+YHpX4KZaYzQCx+dCpA7or61KofY3WR2VBSUYp5nudJiWQ
         CyCdjl7AOFTGsyTckxe9uS2XqS5dQTwAsYuFjTT96iZEUlgk0RjLr9qENdWUoeTQxPkZ
         YVuA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797001709; x=1797606509; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        b=ieGWxfFnbFusTkcH7gozGlon3NeiueDPtCzymqqOjR/LK58rseWUKXrpVHjl5Q5clB
         BDlGR3+Ukuwt+lCBJulYR0QeQyYOzgFw7wqmeJ1HrKB4QeWqadUnYAUi1H+udqfWTTS/
         BaqGICYyQPvbZISM+LY8euCx3oMBP3RhJ0l1B+50AIEDs1Ef8qxK5NIvM9O31b/fA6yY
         oUPzbs57C07g2kv+6O3IU1SuC6wJVGs4zP7jlrRt0FImT/OHoJ8mWpBafcoqTyq1jEuF
         kf4+mvFWVIhol9S6kMeftmKeQeXLpcRBwQ+ld+On8lG88dwEOfVb8Vbfhys670gYCu2X
         GLdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001709; x=1797606509;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        b=XPQn1MgyZuzAuAlqf4KZvXRmjSTayg+SCCE2oj0tQrg+cj5MVaw3gsCY0N+xPupbxI
         K3zQRQoWhVgF6NrEUDBm+qBA+Zgg9agkpqBhT2OiDMZbbjqUI7eGiT99Mt2HFbjbuQ7F
         FffbdlqgIIr4yj8qO1coj9/ZGMKe1cF4sFh7Pj4J7aQv/8Khr4fuv45wOY1+2IKbUpz3
         rvYQPwnp3Wj96dXt59PNE0dnxYXn7MCC44I1nPo2JojEcokRq+xX7IVii+2Pjcktm+oX
         cbBjWPpkBnfIyT49xIqQA5g9NB5CBe1oaEDSSuXaWhI6n6sUpw79zJPtepIQRQNRv/8m
         C0+A==
X-Forwarded-Encrypted: i=1; AL+hErHN9QL98BCD2pUTdo79fQwNWsQV1uztEVtMX7JKanNnRKtUMI/eRt1OT4HdQwrH/FEZDrXdP6JlAw==@kvack.org
X-Gm-Message-State: APuU4Z8c40zfLCCAMrvzKa9nSjjI7RRm3QAxVxkXK2FO49Fu7Xy2RZ75
	o6vtXajOgCPhLz6xavL81I2UfIkvHjo6aM3jjiwIl5fZorMYJndnzLbe1F+UDHxc48JyTUZUn53
	Z5E9kvOQ9Y5vdbBLbSfQXNE6U0FbIHhx5EryuKZQ2
X-Gm-Gg: AZFdTZfLOAkfnm3r1kqb6NuHFX2W3zqEawD+Mmu6ChbpWm/alL9buwzxT9SwVaHvIpY
	jffMdKfDcQo0IvMqdsj2gAoxm+VJxyJJS2gS0t0UrQdwa/RB4ObJbb97mjYoltW+K6xWj5DsxWJ
	cIF8V1aY7GurJhA0NExmATCq/4pnvfAUnS/VSHfRWJn1/8K9o8ADNs7dpfpqQSTyvege+8rc34J
	YtSVjM8kWs3oyATw/lPd7cjZJUduQBtSpWWIDTGcG3VxUeW/c44+undZqksGKbnsq+cwpp/Ebcz
	a84erAC6RPYjda0Xj4uleNLSEpUcTsAXiy6ChrglXHQY+Z42P6PvtLFKRMC+txLUOetzS8lyEIH
	I52BG6d/F/Arr/kPRY+hCVWbaBgay4J6j/TwNccF+5W/aNFRsYqwBRiG8HtumM/jPPkFblw7cHd
	ExP3USg6PbJSgdVQ==
X-Received: by 2002:a05:701b:424f:20b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b614ea1e45mr2595603c88.16.1797001708596; Fri, 11 Dec 2026
 07:08:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-8-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-8-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 16:07:51 +0100
X-Gm-Features: Aa3M54rZ_1OoxIk9tHfX8pE5_d8JKnLLWeVFzYDyfsWKTtI8JLoBKj5QoEkCVfQ
Message-ID: <CAG_fn=Waaf+z=CRWn_PRMtFEWzLBLX74qCq=ZXeCYsXPgP=g9w@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] kmsan: fix metadata loss during HugeTLB struct
 page reinitialization
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C391A14000E
X-Rspam-User:
X-Stat-Signature: dmght5nj4zxehozoc19iug3rad6ctebz
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797001710-60807
X-HE-Meta: U2FsdGVkX19vzZsfihFwaI14XJnHLOf6nkvj0XdJKyeitfkj9NsvsbkjjdqLc5RYq2F7IgaaYR+J4+vdRrtI82dIFfyHU/TFVPlpt+Crh4z3P19FJZ9k7oR0HBshy6M2ZsBFqHyXzWmfco+9dbF1H3lK8kymC3nMZk6Ap10G87r0So+mj+18+4wAHOlNWOtq+TIN4a7kkXcrnaer2MdEuMLeKtBdIrTgWjJOPVEOPoytfzIoloGmyK8rTNkyiD+p11fRRPySLM2/zpothtaCZfDjUxo4f51lqEFQCkAvrMKg92z09kQl38rblY7MZmvEPfmbxMGwGxMNc1zEu44hZiJ4CHB9riHzJznYwVl+tmFgFvouvyW/QknHflf7RYJXS7KGTq4QzA4ZPiPBLeIqHI9O21j63YkqEQrKoiOMWnr80DHy0AOHRt2ZjwktMJxBl/EhowbOp5wsty9nV3GwB+45qpIJg7eC6z1rz7m9DoAL+l6tLq/F0EvUsizVHxA4Q/PEcPY7emIqHKB3BBBUIrKkMqjgFJi1Ievc4/uWDja916kiiKiuCiCMIs+aXLp58/kkKIx7RJA1Z7GKW5rBFmbTlCK54cC2Px/T+DjVUNI4D5tP2xKRKvcVsfCMJnxi090dCJQORyVRcXCn7zrLz4E6JfOLFzwQwLM+x/Gj/LbhGdj9WBl0IKRfOWkPWmjH9hu/nOLm0kcD5c7e2t1UKjaMP/xPKXEuUNDrSndPJibkaMndXWNy6kVOj3q9ula8ksZ8xy5F5Y0+q65SnyDLnhEsq3N0vkmBMo+R5g/6bHnhjP6mlVScn00inBzDMW8FhTI0du2h8pdyPZgw+PzlHA/IUU2p70kRd2Ygu0M1lInwAUL9E17JdAaCRONmdMFbLI73sbKwoO1fsQ8VNQ21pQMZ6zF8JKIyEFTDZg8xPkD4e8NxCC20k9sBXQ3D4IIy1L+YHhp7SZad/3nB9gH
 1AWTcgr2
 lv/Tpl3dZ8j9xNmRRGujf8O95kDlDCNtOYw1tY0sVx0asdbEqfNJKZfriV4s26XKB7L3Cc04ib3sIzexhUKWc/xEZJYKZWDgUhKWPTgTHr193Mvx1F4p/20CCxmSsVo7loUPZ+SiB35AoUyQZ31aPkMSN8IZWUJuNeqEE/xEakQq47634bdLJCpdMiau1d4j6CbFWF3P+eoHQ2NzCM8HYS0dTIXGC1lPf078ZrH7temSr2h+mmCc36oQEZqcrX0gNWj/TOrxZb4NiUTdNOy5NWzgSPxkoSBYfP0ciQncLiOgwylgbibDS3rx5GGolSroyzsclw5pvw1K9SeGmp9YjU0J1sE5xQN7quxV+LkSyyQFevvqE45CDFIRHQPMoBSZq+NpB2K0roSr+15E/cUq1uZHdXYbdhJQHPfrhqZZsyBGFIvguNHup0HLieDN3cB3e560Mr2NCEAOL6Rj1WIvs4Z7e2XdFdN2VGuejCEb+trxOLIU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> KMSAN stores each page's shadow and origin pointers in struct page.
> Boot-time gigantic HugeTLB pages are reinitialized after
> kmsan_init_shadow() installs these pointers, dropping the mappings and
> leaving the allocated metadata pages unreachable.
>
> Move the pointers to page_ext, whose boot-time storage is available
> before kmsan_init_shadow() and survives struct page reinitialization.
> Use the inline unchecked lookup under notrace preemption so metadata
> lookup cannot recurse through instrumented hooks.
>
> This shrinks struct page from 80 to 64 bytes on x86-64 KMSAN builds,
> making its size a power of two and allowing HugeTLB Vmemmap Optimization
> with KMSAN.

I haven't managed to reproduce it yet, but enabling HVO might break KMSAN.
KMSAN assumes that every block returned by alloc_pages(order) has
contiguous shadow and origin: kmsan_alloc_page() only looks up
metadata for the first page and memsets PAGE_SIZE << order bytes from
there.

HVO frees memblock-allocated boot vmemmap pages into the buddy
allocator via free_reserved_page(). Their metadata comes from
kmsan_init_alloc_meta_for_range() and is separate from the metadata of
neighboring free memory, so if those pages merge across a
memblock-reserved/free boundary into a higher-order block, a
subsequent high-order allocation can overwrite unrelated memory past
the end of shadow/origin.

Can you please keep HVO disabled under CONFIG_KMSAN (e.g.
!IS_ENABLED(CONFIG_KMSAN) in vmemmap-optimization.h or "depends on
!KMSAN" in Kconfig), and drop the HVO sentence from the changelog and
cover letter? Making KMSAN and HVO play together can be done as a
separate series.

>
> Fixes: fde1c4ecf916 ("mm: hugetlb: skip initialization of gigantic tail s=
truct pages if freed by HVO")

Will this work if other patches in the series do not have the Fixes: tag?


> diff --git a/Documentation/dev-tools/kmsan.rst b/Documentation/dev-tools/=
kmsan.rst
> index 0dc668b183f6..5330d21d141d 100644
> --- a/Documentation/dev-tools/kmsan.rst
> +++ b/Documentation/dev-tools/kmsan.rst
> @@ -376,13 +376,11 @@ Metadata allocation
>
>  There are several places in the kernel for which the metadata is stored.
>
> -1. Each ``struct page`` instance contains two pointers to its shadow and
> -origin pages::
> +1. Each page frame has a corresponding ``struct page_metadata`` entry co=
ntaining
> +two pointers to its shadow and origin pages::

Please mention somewhere that page_metadata is stored in page_ext.


>         unsigned long *_pp =3D (void *)page;
>
> -        /* Check that struct page is either 56, 64, 72, 80, 88 or 96 byt=
es */
> +       /* Check that struct page is either 56, 64, 72 or 80 bytes */

Nit: Should this go to the patch description?


> +struct page_ext_operations kmsan_ops =3D {
> +       .size   =3D sizeof(struct page_metadata),
> +       .need   =3D need_page_metadata,
> +};

Nit: perhaps name it page_kmsan_ops to match other page_ext clients?

