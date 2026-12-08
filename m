Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BE66606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G063EHVB
Received: by kanga.kvack.org (Postfix)
	id B4D0D6B05B0; Tue,  8 Dec 2026 05:01:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFDFC6B05B1; Tue,  8 Dec 2026 05:01:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ED1F6B05B2; Tue,  8 Dec 2026 05:01:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 258796B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:01:04 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9ECCE16085A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:01:03 +0000 (UTC)
X-FDA: 85520372406.04.93FCDEA
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf08.hostedemail.com (Postfix) with ESMTP id A457A16000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:01:01 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G063EHVB;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796724061;
	b=yucuIiwnlHk6xCziQhIbZIR/YgtDUstU0YDqDQqIWNpKYdiIxBCCoVVW5N+/uL9sXzRXZj
	SJV+9HVp6XZcKklF11bcLENhPDjPq6xUr1zr3C+6THoa7UVYpTdoBmxgyL52+Lfb/M4fIe
	svQQm1h0eGYH+NjJKozev+t/QFaAGZM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796724061;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=grDhphZe/ujFsb8OCYgArxUheHXcQdq3Oag01aIA5ys=;
	b=lcR/UxSV1kaWTUaC3eELBtFyqGLaQj/bESk4nEUXXdcu0RayPqFBQIDbspt6aPElDy2QaX
	/+S4OWs/x6MBrMA4/VAUOZrT6RXkpE9DiRRNk9YVoFLUwRD9u+dNaDOtaLuZfidlMFnjEy
	3TqO1NPVNDlue/LxmVO3vNHhrCG6xZI=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G063EHVB;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so2409424f8f.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 02:01:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724060; cv=none;
        d=google.com; s=arc-20260327;
        b=Y4zcg2qExT3diqGk9rugOirOMN0PZPxlH9EAkeeE0MB5E2KWAfGfgd4VcOZagdFQ4y
         qJw9TSWQmIw9tRosTu561LZ66HX2yHIjwu/iCy6BICwxCr24Nu+W3uipLRZRDi66q7yD
         NH6uXOH76k+UHMS2mluFMxNoXmLOInaNhDUtaKqR9EWVv52MCl5yV4qQRJrps9BwYUWB
         61Y3VsZRtzfSeJvvudNLNQ3qG8gLCq3XZTKIbk0Ni9R9MHW6jY0fSg6ZZ3SiykNvE8ZM
         gCt0O/dJMBFDxEmByqlTrBKpygYo9+lhESWLOiyRE/2iTWJSjsfXGHIu0Z5pbaBa+PvB
         DfuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=grDhphZe/ujFsb8OCYgArxUheHXcQdq3Oag01aIA5ys=;
        fh=tcmwI2XkzbBtYSEKkVpgxzEV6qtw5edz+rq3Zl2TqaU=;
        b=dvo0745F9oLuV19QDls8T1vav8brZ5/btPvaif5YwQMsWKZOX8bKV1YajCmBzDIwFI
         h426bSe5YilN6WoNuHbZbckqa/4Ricup/cVk6plMl+g8qBaZsP9GWHeN6+OS96Pp1ClZ
         cL2tmYtt7FwoFS/r8gClqJKotQ4rZcpul2QeAzvl3sXbzAfrlhqxXuygKlG+HdPzq6s6
         JIBV6JQvcgP2C1gz8Us+IkC7Bxo+/N/2J/K5QU+vipVzhuTxkYAoBwx+Ng85ueEXdc0b
         NJi5LZgeQVosQfQA7cKzKv5/I4+XHOgLjj+Rh0Sh767lSXrRRCeQyYuLvA0bBuGRifLK
         VWCw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724060; x=1797328860; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=grDhphZe/ujFsb8OCYgArxUheHXcQdq3Oag01aIA5ys=;
        b=G063EHVBIYEcf5/S1zQS8Kh2JWIiVukuT3Df0IMttpTH+eZ89auNsS+qgsE1dSyDnL
         6o3sY9O2+afpfMSn2UAsmvhXKKh8fJof5cgiYuL1AbJ9mYRsThcxiCVUyoPTLwB/hbXV
         Sd70ISKBnUlqmaERryF4zoeiLKmgdPhafGFSs0ipw3B//syi/ojaqfxTaXp+bCEUjS5d
         XLFph29wpReLOGe17sFGpf2m9+KVDU8nMh8k6aNOYfoGxHf0h2jtN/T/ACyaejR1hW1b
         S8IMwp2ZmmQrPlplWHCIc1YoflGdWxZNJb/6XDgrBTpHanNZ5ZubsOKs2wvxdfa7UMqX
         ZbYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724060; x=1797328860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grDhphZe/ujFsb8OCYgArxUheHXcQdq3Oag01aIA5ys=;
        b=bz3cv3JGMr1/SNXb1L2pvkDNphgdnFY580LLPEc5pg4FK7mBV3x2RJ/xQZYUmYJz6N
         5qUipl57T2lOTRJhN4EP7j5dyfAngq9u8jpst6qJsVHT7yPe73zoucye6mm0JYHtu0+a
         x4+zfehkS6ei95b08tj9p8pMrfYKWj9AUEB3vWahRqhuv03sj4Gvp0njzhq7fr+p8bES
         hQC1FVpvN6mCdFpOx2SAvQwCm8cDsCjjddL1IqSK4T/P84MBFhKfvpyFQI51nVcpUyuT
         PZmDKmKyL4NEdnuXHbG04fWHNAOxjj8uabZdFZjuS1aHcGl4d7Ff2qeakaA18Dar7pse
         mJHA==
X-Forwarded-Encrypted: i=1; AL+hErEtNk93kNNiQZKZUr7kJB+ACd0jtZVJaWxfrryM/oE9zYqjKOnz7H7kdnu8ybQDwMPhqBgTMFM0dg==@kvack.org
X-Gm-Message-State: AB4q+uFd94bUPNPAdanx7bkOUm5yXFZkUSQx375+U15MwDxnVKo7MDZw
	KbIG4ApL4n+b6eCqOk/KYwDqaoUJ5Pm1SkhpYegJp8s8GxAhcg/cE1w3kj0/HoG7tXMEE3dnVDD
	jyfeOYBF2/frSRh/sodMwGYtg4yJsnC0=
X-Gm-Gg: AZFdTZf/gYCAb1kd1nx+6ld6zPJ5pnuOv8oeHnBsU1pc/xEf37BEyaAPOD98oyuh/mJ
	Y+ac8LrLDP6qqF+LsW0cZpVy/bWqaF18heSMeHfPRhrqSe5TZKYK8GogkksFrunktHX2TkQ9+dx
	p9GIvd4LG4gW/p8wUsfvJbgl2VgkqkAQKvcngRJ6/6r6MQui2COQBzCV+7gLuo+3wuENUkbJBzc
	l5vk85Nz0pIh3XIm2FIskTQlPa61kAEEVmtoysVFp1uDmm1IN5GofRPDdyj0SjIchNPye8HcYpk
	MlPCvqbh1kt2Mtlkx5rwP3wk/B8MftHy8I0LOynyTUGBy775Quct8MVKtmnb6t6t+4MNuqjk0zS
	iIZaQh4y9+DXoo2oWt+JdE3UqZNtDh++Rj42L03+4rDxqHTvm6Y47ZB40qaZFdC37v/0/fMnJe0
	xOn6XCCNyx87jIHNr0cXMYyCu+nlp2B+jAzIM1I6dQGweJa3p5EMgOwg==
X-Received: by 2002:a05:6000:2904:b0:48e:d7c:4bc8 with SMTP id
 ffacd0b85a97d-4d1e291e0a9mr27788320f8f.7.1796724059977; Tue, 08 Dec 2026
 02:00:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com> <d170c41d98620f40ccfdf7c59ac577eb520bcc94.1796703590.git.baolin.wang@linux.alibaba.com>
In-Reply-To: <d170c41d98620f40ccfdf7c59ac577eb520bcc94.1796703590.git.baolin.wang@linux.alibaba.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:00:47 +0700
X-Gm-Features: Aa3M54pSFQGrEt4ZcVV4CGzgEP0QT6Ns3Cy9gDSFkfYNNm_IDUe3V8eI9ujdaB4
Message-ID: <CAKEwX=OOPv_Xdf6XmOotfivpHa4jhpzDh8LxnrJHcU_9bS_Liw@mail.gmail.com>
Subject: Re: [PATCH 1/4] mm: shmem: exclude swapin-error markers from swap usage
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hughd@google.com, 
	chrisl@kernel.org, kasong@tencent.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: A457A16000F
X-Rspamd-Server: rspam03
X-Stat-Signature: pnrwfn4uwg6fr4xifq7jt6rwjco3y8om
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796724061-682128
X-HE-Meta: U2FsdGVkX19dIpFnf4dunSUGQrK3Oj5XHL66r2KraeNHZdhdUZEqiTMoXSV/CA4UU3Ht5Su0E6vwENTv1et8wnhsbndRfJDuDMYjjXe+3tKEeUPrYfirs4EeoLZPm8wWR5CrLGAjo3osef9ZIUatcBSVe0PRxR4qBAB/8I9k5LctV0A4HjwkAX7/LtxmCW54fBElGYgT+gKQsm7/gGK6Cy7LAuH1iZ/sOQNLv4XMRv42tXdmpvfYJ569piWKH5NwuUPRewxWhMY3ndnuFd7wxlndoyGCBuaeMeIQCYp3dOpMH9gIe4H4oQ1PUPFjQ8CJTRWn8/gojhikl66doTsaCdqkuJ6mNLZfOgHR6ORT0QqpgELWhdIUpTtkc9noCqL93FRq3q3i6NC4V62yVwDaV/Y8rGrdsuSkME2xU50n7bjFg+b9eSJh60JZrOXpes1xMVbrVZYGkUGkhKYqLo9oPFYHkZmuCD+Pvl16XDApfMn8XKAvvSdXfKRhkM+yS8VlfDF9qcIB9XsDetOkrBjGbMAXkCW5LMHwck8Th2JOQ+296kAP021c+oRlmbrlnBSU3SJZfivuudlbG4AqYDc8nrbOIntVksdpDxdEiYWMasivaKEOZ0LronbaWWVuQDluYcinc+v1Ryzqc37ITokJ04W7Ymz1HyE9+Nl0S0I85g4XfTOGo5Qx/LXhk6d7uCss5FOunz+g4UdDFx5HsD9FzbLAmlOJyU3ngJ3VCoA4vUng/dTGpUmsAM63jZofetoDXZwR7/dMGMh/oC38hv6B0RhrpUJHCS/G9t0Ki2QIWzGguHRr35yVX6MarfeWAkGU0Ln3qsS9KB57EdAFRPhm3bhvxzUXoybL746vWdR8GYv1mzvDSG+FTsCNe2ucl3pJzxSxza8/9kMVk9LWMngC9eGQdcjyJwHIQ5Jc4YSS+pij8oneowcIIIqRWAVi26gqRfrG4MDtVoO3nis3JIK
 cVhc5bF6
 Oz0bQ5F2LBG097uIfd6eMmjGJDQEyfmUlafsw684D4ohcX38hj0rH4rzu7F85OI3jPbapYWzHzWAh8Fvct7Zf1ceL7XhB7hIUEZvMyu61C1+L3etHqMtiYd/8HOv/JRQ2fzVFxr4aeSxDLv7rLU8cQXblBhp+3Lfs1WU1cXyqD9tF5l0We4Knbb1Uw9Mw6mbqeVH40re2kCZ0IEXP23SWz9rUvrlrhGh5R2DSMqTfz9U5hbyJnt1DB4S/kQEx6r5TGTJfNY+rehHLPgqilNYa0OPK1A53Capyh9a1y1T0Pn2o8kgR5ohrQWN3G+62XfsFWmlovWr49UyOt6zmkEVts3fTggVJmLZaE5JVAWX7CeIBmIbpfYpe5si3MLNgWgO5ojL7rRhFgINSmX9zDsT5ShhTVZA80xwcjHdIr4vtP6jZhdWd5n9bL8zFSBmMFBNlkuVUWAVIt5SulJNjxMF/QYyVmYUvzdv/1buHkzno+EBZBPBDRSLqu4lj2wOM0eCpQUjj5AUNzCZHyW8H7coYA21IEskMKIaDkv1MYqqtZNz7n3kij22a+Gh3PjtROASAV+60vk0ZELmUQzmARkx/K+GYTxsGd/P3DQVz6CHtNhC2PsAnEYBbjter3Ta0tmCyxgZCIgWG4kuKGrffeuuP1/PexIdaxt+EfroYFLHwHbp+m6CA23euCssEguW1W/OOnujEHy3TjwNKrNgF7F6ppI9nghLpT3iQ7IaZiWIueVusANuF/BJC7CgOCQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 12:30=E2=80=AFPM Baolin Wang
<baolin.wang@linux.alibaba.com> wrote:
>
> shmem_partial_swap_usage() counts all XArray value entries as swapped
> pages. This includes swapin-error markers, whose swap slots have already
> been freed, inflating the swap usage reported by smaps and smaps_rollup.
>
> Count only values representing real swap entries with softleaf_is_swap().
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-4cc5f131-bf0e-4e62-ba50-77624c312=
f3b
> Fixes: 6cec2b95dadf ("mm/shmem: fix infinite loop when swap in shmem erro=
r at swapoff time")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

