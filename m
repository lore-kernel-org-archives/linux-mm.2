Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46D66606A684
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdBB8BQ+
Received: by kanga.kvack.org (Postfix)
	id 3F1666B05B1; Fri, 11 Dec 2026 12:50:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C93D6B05B2; Fri, 11 Dec 2026 12:50:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B82A6B05B4; Fri, 11 Dec 2026 12:50:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9693B6B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:50:57 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E474AC0B00
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:50:56 +0000 (UTC)
X-FDA: 85532442912.21.5C81022
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf22.hostedemail.com (Postfix) with ESMTP id E3898C000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:50:54 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hdBB8BQ+;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf22.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797011455;
	b=iGHpR2bBI9/WLcE86igZq12pAy8WMUM+r8XGJ0kYb3APSH8lUDhI+scNmxtc2vt0MOcjFm
	VTeI1dzO5A3CTpkFJiuahN7V4/KrgC13EzGWx4TbG5/DFuqPeiqZcM3ParP2d4azQV8033
	ThBh8tfez4M+nLm0wGQRdr73gPgE0b0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797011455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
	b=4yUKWd35bak4fT2t4Idmz9VI2kHiDGdVaridrTLplzjiKO29BVTabcHB96B7+Vw+JBtPJE
	PSePatuKVIcQiUxnQdGRvPjb99olXhg0iZNSkvob1zXpUdhE/PItwY6NvTkEVExWfHrg3s
	lPHvJyD0L+pLQMUheZfHZ3Q/YvXg2OE=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hdBB8BQ+;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf22.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1050500b3a.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:50:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797011454; cv=none;
        d=google.com; s=arc-20260327;
        b=Bbn+fYDr8ULFZ7Yi2sZuKDc08i9moauvWK2Lp4d88v+2acPkCvqSw9ybVRPtbbHm/E
         zh65PbcuuNdbkAE2dBkMC/ueC4soGDjo/m7gcWj7Gam8aQp17oJib0eSL7j6/4cgdxqC
         CqQPmse/buYFGZLPuKziWThC0a+kKY2svvBRg/zn3up+CtzdgrMoctt8RYOogJBMWLMH
         DVdMuLK+PuSoU5CgLT8Ka8+ar6dWvdRqiLPlRWdryA9FbUE+UXJM3UwQ6oqoxnT3DfM5
         xQjefk1nfVBKndwGp7weTJBpkt4taFEky8WHjbgRwl8W/g3M0+nyyqKUrC1T6GEohDdv
         rhsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
        fh=nbQZU/PnA6lWFtaygO+UPRn88KP+q3lCb0kzKc4XHWg=;
        b=iuJEHMNwVgpOF/3Y8cRDtt8lO11GQMtxM6Mh6OVXSnVEp7sVeEmKXnGT0r5xGlUaIk
         FQCVcd/B6GPd5CoEVfd60gdveR3FP/2NenOAU3dNN+NPBigfbeqkqAxvDAvs0ukaoMDC
         gjPCbhKUcp5k//e6Q4az+Uq55R6WuATeEyg6GRzvcXpFq5zC2L3H2lRzU3x5CuUsHzBO
         N5kzMZywASuSF3sqS38zzk2vjEeAY3dZSNWT5AVb4mYV6KknEp5lJ+YD38WlaW1p0DOT
         C1Vyiu4VXAdMDfjx9cjd6ibovMaO7oxxPgJjtGrioRwudd8J1OsYbd035CwAXvU0AWm5
         XbZw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011454; x=1797616254; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
        b=hdBB8BQ+Ab+ILbW/aIRfQY/bLfg1SAHP35ZQ6K25czHfbc8AGbx9KAq3EFuixksY2s
         E2L3hHF9DXmJh4a/AjbdnB0S00lclrZmJCaiy5Aqz26ib/LpwJaHAoexjdOpAkLXRamj
         GZSo27gZAQEY8zUapCcwyO6R5Cp2BSd18REWFT/Hkuw4twROHdB0RkkD5vFXDZvBOxG+
         n3RFT/MNTzb2zqI+gd5dxU719HYAbNMVD3cea1Ceq/c3vZMMRaF2410hvhO4NyYtmkzX
         ZORZTD07AI8AwRMc3AHsk/vKPTy2AQjG2xdTTfDzQUZdIqKvRuCJLhAyCQdLIDlIA/1k
         fHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011454; x=1797616254;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
        b=yICqbma2yWDG82tzVB0K0U3vmNLS0dG8/CTNmW1u73Jy0TDc80sh3cepg+sQr1jkzU
         Pu6hd0+AAutGDwXTJWlcqB5RbZO5ntB2Go2WQdOq2EMhLMGJYuGzAA77iyhC2OtyXlh/
         LFojsUzSxj9Skc2aNdyyxKEt59+jInI5s9ZrWo4HLI26MGLCtCE9a/1gOvsrMC0m+CbA
         yZ4PbHk7xxB0sS/GLzM9fZZEG5i5R7+OmfjvrnTT7gUYYSuyNONI6OLl29KI4cPmuzM1
         FVyd9hEu98ZLvYizpDV3eitJ/5c2oN0+T5MVaCnkzL7hV77dYMY7zmU3cjbv6+T/D77p
         9Miw==
X-Forwarded-Encrypted: i=1; AL+hErH+7jmHOj22pdkfngyBtt+JQUqRJpdcbWdrPB6egJUkZqnhWm0mRDMnfM5H6AHH//KcUC+eqySOiQ==@kvack.org
X-Gm-Message-State: AB4q+uGBZQpXlg3IU95f8Lw+YFde9J1Ga8lCFz7M7qIC8uYLLhsPQml1
	zjyWK5U0FveUlNpzwu0ZkhpeWaWi7ITdYQ42B56xHGb3jeiXOkkOznz9hHsrSjnUHjSB1k0WRgu
	QKJIJaK/RD4yWQsb//rvVAX3WAhjozbM=
X-Gm-Gg: AZFdTZd2ejjXEsn7DGaqYxuuFCOwiN1i5P383b0OW5ifv50FgP4U9oelC19cHUeQmEp
	UZpfZM6JJRT4dMUNftqi9yOgsukBt8VIsaZCndZZtG1Z2RBCjKyVNVfAxrMPZEzuxMhtirB2K0+
	6DDPoDWFiTETounM96q7HqCuthqBxZ3r3L/fU/Ali/0se8SuFCLLZ3LwOxQpKbKAU44VzxP5Ekw
	rzirypDdmHSD2LMEB6+yjR4A2koWGdoIijsE905MwJP+A+Fo+P+88AuXO/xVZrvLt50udgodkYD
	DbSxjbaTUHwfzNSKdFKcGCrhK5EjlY+Ih7gsHdU3ouaylOR5Vr/f3pX0Vh1h5S3MaihnMtZT6Gi
	a2qegvoGgq8KtXAbEZvYxDjM20sryjH4rqj3Fj2jPvbvxPVeZXaNG2zYRVwqvYNeKpb4NBVMHG3
	BMeAevyVslfUX52X9FcgvQ8RXhuGQBDQg92wEWoUIM69wGKy8=
X-Received: by 2002:a17:90b:1e47:b0:3b4:1a5f:8664 with SMTP id
 98e67ed59e1d1-3b8ba8a6ee2mr2793012a91.65.1797011453541; Fri, 11 Dec 2026
 09:50:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Sat, 12 Dec 2026 02:50:40 +0900
X-Gm-Features: Aa3M54qdXU9wQwsQNphAtyv_08FmT5A65RXKeR1aowuQ_83iPHm8r4wDlrlg08s
Message-ID: <CABFDxMEFnPLzk+soZMcXReaMmTqRJ128hF9-UvxFMFDQYUbdvg@mail.gmail.com>
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: kernel-team@meta.com, stable@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>, 
	Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: E3898C000D
X-Rspamd-Server: rspam03
X-Stat-Signature: fj6de6m6hxreyzpbu71he9fst7fzsu1n
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797011454-38723
X-HE-Meta: U2FsdGVkX1+Z4iY0l3MzUfHq3fu845sb0bSAS6dyE7opjWNqtEwUTO4pY0BdnMMU5kadGX1fVlF+MYtDnDhnAXQdw+vux0ukCR2cSMd0NL7bJx/LTK22XpWvGIwT53vjJHlM2EfUNfMdCdT93af91jOlp8AbipmpoOngGqS2p2sAsyTbLZYAJxaOqrNqwkA/oErJDGQTrlh+0XJ0Yfnn8joarbCRCapsFNY+vqnDlWBe0SyeolhHatTRU2dwLjSilYe6KQNL1+HsNB4bj+ejQ/a3Mpxr2EH4+UHvWIMcwGgLlnDRHIIOa31bUeaU4aVAdOc3WLrRD4yvP9LJpryKsO+6klQf5Zs2MpWSRMMfXS4MjGn3ODFbqyC6Yz1cfJkyM4nBPSzPlBjZoczooLIpI98K+gRhPmNBXGsYpmT7winh8VB1h3A0a2Y7IpAMRbKc/Slr4Y8FtbLADW3wtEVREPpdSAVpGvQzRgVGA2v8b634cpAEEtG8H9jrFDN+N/RkCSL8AAhRlmnWT5qEhkFDyG9dvmm0ZMxk93qHeaEzS0zNsuyazbgbsqX0ETl9axHU/uebv3yhseoD6TwTcsjaM7YWMGHdIvTBCBt1xv9pCEGXwSiNF49dUwt2s1mfteICT6OmArWRD3wAZpkDa6n+cBhdy5khRG0JV5jJ3SHKN5LEVREYvz392A3/vDbTUDPYV8Yv08CKnerem61ClvNXVoxX2kb+9d3UC085g41Uk4/1A/sBlI0PjkkYBgXeeTevXJYqFTzfTRaJ3IFOowuVHfgIqFvuq9Q8Z67meeL3YaF1R7pIXmWWtfH73Z+vD/ZWzYi09/aXJ5h+qyK+7Znz87ZFCBHzejnDSyD4q+ndxL8Xm7aJpK/nEW4qi98mt/7VUVB67zWnqvAKikKEyyb8WazDb1z3/gNI6HNbLK7neglGSqEtaE7BvysTUVFZlvYVGFJwynVgiFWfG2BQreW
 KxvdsSA2
 RxTINorvx7vMxApCH6f5NDPgwLzwQriraU+l1Vcrl0HooWs5Un38XMe7Xthy6qVGvJ2kZ1LU84Mt3RRREkHUhDYm27kmyDvu7NMAbAsk1S2eD0lJm8jpajH5SHlmEWWDkfMOuOWmhtDKcp4iEn4OS+F8yKqBNEbEksmMWZ4Aax6lWXaAKYtb3drAYNziSGP4lux1YZ2pdhJEwmZQf3yMsxJUFGdCj4/jF75IxiNF3kCFXOB/6UK28oCFRx2C5ERWkfWlWhv0vIAmbRLVfqqFG4NQ1nxtq91Ge7IFI7ecuoHYw5D8Bv5ZibnhuHU7ghuSsaIX6geYcUExcf39HlEmcfY5MiYzZeDWuCeoCrFtP2dDzcO/kRpmfHdJP9yR6gGl6jQD1NcOPmBiRM0m94dMDOE1AJj4/51iVLxwrWmWZ7R+vryq1X2JpmYoolAlMT7chyAExVViR4/DJO92ErPB8pRdb0m7Ku/1HRO2t1z4XdxIoJ7Ph/LFx0DKthGR722FcqQqwqZ2O0Lgwd1JW6jZx5VlYerg3LV+C87NAnb+wytGuZ7IhZhcKVO4pPsDsZbJZ4Gsh+c5Nuwl/Fbb7Jtf8Nmorj5NtKgXuCA7I+yp1B7Zlsl6VS5nqSyyDB8B5SglC3o2SHOIenAG4UpwLG8vZ8yLvoHfbsyC0bhEYNSf4CsJR9h7ig80mcC11qYDC6zEqd/0fGQUUH3pO9b9EkYER8Nl5CtkTYIW1V7ccvW2+saSjyzk5t41FcmgnDosbB3MZ2JLSLwom+UWyQnoYPwdT3J1C8hkC7IixvC6vOsCzfUryPd7qwQTMrwMIUCLcIfN6UW8F+leIXPTAzKyxNTlW6b3dearlDVRQSv9fDjrP6KEmkSkncMCudyWiWtT47JTaLR3YXdPGDThTEDUXggO/73Y4+tf3kOptlKEStEGyw9mjLLXuyshpoC/YDm7sH/ksDQ+4QvS6gWPxCFTs53v8LBde4/8n
 UCbotKZX
 aAEfu973Nie8srUyry89CRvKiK4RV+6s5DUfAMTj7gVEiZDylujtYapaIGXys/7P0eXCdQ911DbK2zAcoNsfddtA3gHWmnCv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

2026=EB=85=84 12=EC=9B=94 12=EC=9D=BC (=ED=86=A0) =EC=98=A4=EC=A0=84 2:03, =
Harry Yoo (Meta) <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:

>
> From: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
>
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
>
> So copy only the requested size instead, like krealloc() already does.
>
> Cc: stable@vger.kernel.org
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
> [ harry: use page_size() instead of ksize() for large kmalloc. ]
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> Changes in v2:
> - use page_size() instead of ksize() for large kmalloc.
> - Link to v1: https://patch.msgid.link/20261201165256.1286791-4-ekffu2000=
98@gmail.com
>
> To: Vlastimil Babka <vbabka@kernel.org>
> To: Harry Yoo <harry@kernel.org>
> To: Sang-Heon Jeon <ekffu200098@gmail.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: Hao Li <hao.li@linux.dev>
> To: Christoph Lameter <cl@gentwo.org>
> To: David Rientjes <rientjes@google.com>
> To: Roman Gushchin <roman.gushchin@linux.dev>
> To: Michal Hocko <mhocko@suse.com>
> To: Danilo Krummrich <dakr@kernel.org>
> Cc: kernel-team@meta.com
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  mm/slub.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/mm/slub.c b/mm/slub.c
> index d4a5985e8356..e27a3f00a295 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, =
DECL_TOKEN_PARAMS(size, token),
>                 if (!n)
>                         return NULL;
>
> -               if (p) {
> +               if (!ZERO_OR_NULL_PTR(p)) {
> +                       struct page *page =3D virt_to_page(p);
> +                       struct slab *slab =3D virt_to_slab(p);
> +                       size_t old_size;
> +
> +                       if (!slab)
> +                               old_size =3D page_size(page);
> +                       else
> +                               old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);

Thanks for the quick patch, Harry.

In v6.12, get_orig_size() does not handle kfence objects. So do we
also need to send 9ef8568bd7cd ("mm/slub: Consider kfence case for
get_orig_size()") as a separate patch for 6.12.y?

>                         /* We already know that `p` is not a vmalloc addr=
ess. */
>                         kasan_disable_current();
> -                       memcpy(n, kasan_reset_tag(p), min(size, ksize(p))=
);
> +                       memcpy(n, kasan_reset_tag(p), min(size, old_size)=
);
>                         kasan_enable_current();
>
>                         kfree(p);
>
> ---
> base-commit: 4eee01b1742414277e0b4ff1049f2402bdddfd54
> change-id: 20261211-krealloc-fix-f41f4f290c0f
>
> Best regards,
> --
> Cheers,
> Harry / Hyeonggon
>

Best regards,
Sang-Heon Jeon

