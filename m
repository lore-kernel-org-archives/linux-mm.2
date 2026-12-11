Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D90F4606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=f/U3P0I4
Received: by kanga.kvack.org (Postfix)
	id 02A716B0683; Fri, 11 Dec 2026 03:00:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 001516B0685; Fri, 11 Dec 2026 03:00:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E32D46B0686; Fri, 11 Dec 2026 03:00:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AEF3E6B0683
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:45 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 25E6B160920
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:00:45 +0000 (UTC)
X-FDA: 85530955650.21.79A3FD4
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf14.hostedemail.com (Postfix) with ESMTP id 953CE100012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:00:42 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b="f/U3P0I4";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf14.hostedemail.com: domain of "prvs=0805eb1a69=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=0805eb1a69=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796976042;
	b=hIXvLRATCKBzfnqDPZuMgMTRPWihW0dFAXUPalBMZkLioyMjzdvFGDEl8v+K1iB4tA8NEE
	RXlTdVOMw1dCSsr0Y69mFEn46B8lFeEzeydIRGXglS13nf/CbSAxxfE/ymKI0r1XUOQ8hI
	LNFtwohX/M+DyY12a0+GdBblG1Rn0Tw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796976042;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B3Yp7LMp1v+PFXEavrKAYv6ofzuPzFHV99BGJRaUjPc=;
	b=OMBtqRADIA2HdJpAOkIM0qGWfVlA52mH2gN/GkIjUmsTjaaKRr/NyBwQfZG1hLBWljKoKn
	sc2Ti5Lw75FuFYMT0PxsZUJNjSA97INrlwZSo14ENM7/qmHfcXJicN8yLmJZrI9w+NykKh
	pFFfRZNQy8Md/KCL4BceIaNrLP0CLm8=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b="f/U3P0I4";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf14.hostedemail.com: domain of "prvs=0805eb1a69=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=0805eb1a69=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4teJ42320237
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:00:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=B3Yp7LMp1v+PFXEavrKAYv6ofzuPzFHV99BGJ
	RaUjPc=; b=f/U3P0I4yME0f/+waHUuzOLw4+5N4zsu8bsbYrXp2kvfR9vRes5f+
	14WOLLslFIWpmMTWePqfo7wlNLgs696jox/8Fqftuv1Hxuh3M6tvt6YaSnXbduTz
	YU8AxhM3HHX0u/zP379Yk5gDvIYdlS1ukEFi+Z6+frRoDxOOqmUbpED+4LpXOxPN
	83qiWnFk64kNm2sdgczR1nY2Ky1UsY3v5GnfuZq30dxYzFhRg0HWfm1b1vBRv6DH
	EexlLZgHEBlDzALho0J8b3ShZLISukcX8nLAm/jz/B9HMWT2bSk0bcroLtMRrlTy
	SN2o3xqdiwgGtcMkYGvyLmr4vv8bHCfUQ==
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jftm6qg26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:00:41 -0800 (PST)
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6bbe0fb88b4so600152a12.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:00:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976040; cv=none;
        d=google.com; s=arc-20260327;
        b=M7FmK4+WWikRaxg9P8t9STWt/nDOMjnhqyY9OYzp4UC8GzbCl5ZoKQcDhZD+XyvtW9
         oq4ewllHjXXB/kpyG7VUBtvok63XjW63UoCvi7ijYWeNBMLGTh5t5n/cbsWHnH47rxQ5
         UWwzy2WXm+Fb4aJQNKRFFYsYZzmGFmWQNisrzU0y6LAeiF60HyMozV0NcuiljQa6o1rx
         A3eMEqYdTeXcbxOQMkul9ppwOGm5/5TLZ/eW3V10HU+gahbRYWR2qR4EsdHCF7WkAzlu
         95CrvtfCVY6EVLxW+n/F/YFmgAj+5SlljmOwFHPZg+TZIB9DJIU4Ht03rVf7JIU96qRu
         AyFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=STs3jm2EElTwlSjBXI7td8nT1g/eZiNqhZ7ssi88XrI=;
        fh=kPZ2x17X9ebl4nau8iPFS5HbDMbzwRoOWRM/R8drmxE=;
        b=C/QXEoQdFupkL08HRsSMOo4g8sT5FvZl+3eYcngXTkp6J53ykE22ohtyHH22Tdn0an
         RMI8NVizRKsB04SZoO9XuNevwOiE2QJzRy+hb2u+iffQnlDUxegYvGYrAOaEmktbvdgy
         UZjTv0a8qEEOmEh6mpYKP8lkJdbxYeu4CeWXRxkZylosvAq6u3EU6UDGgqZknb6oMMnd
         RjaRoaJqTUnhkmq6dCwnUaJ2plI4jejADPOWMOw9VwKOFEr0FCVWFbmwK1KmZb9T0APH
         9whIdPvXZtP7JFxGsqowRntp4OBHxacjf7E/qdE7RLWDcgC8Dwh1QBaTxLplhbgQBIIr
         HjFA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976040; x=1797580840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STs3jm2EElTwlSjBXI7td8nT1g/eZiNqhZ7ssi88XrI=;
        b=nWXj8NcUOt36SsYYln/BLGBYh1+HNRWCJWvgqYhkqSZ8s5mlJpTPWZz1PRsuW8h67i
         rAm0LDCSV3duP/yA91dDgCo8jg+Lpu//27/A3BFqH8PrXjevsxWTfRRlBiAB7r51nysa
         PZVdmCTvQvSZrSPajXVSQnZNgKNg+Iat+biDwxahBpPoEfDwhEYuIgB+6SW/45oHgV4b
         VWRxu5E9m1gCC426S1lC2AmWjmItwm9KJkDO9glHIzRaJ4Lorp4rrmbTwe8PfloAh7tW
         if196whsDogYJD/n/JsNLZxAG//fp5bNpo2lVruJfK7wkGkI5Gn0WEFfnPbviCxAiUh/
         tYPA==
X-Forwarded-Encrypted: i=1; AL+hErHa6ZOW1D6A1We70qSZ5ydiNo4ghwqQWtQN2d7Y0abMXTGWsCnmotyo2oPMDeseMXvbT5R5aul3Fg==@kvack.org
X-Gm-Message-State: AB4q+uFSq6y8L5B99TGaOqkeNakkBX9AT3gHGhK9BUWpQYUucp8dp65o
	d6eewv4ONvoJuOJmKqH9EARX5YdlD8r01gSR5MFFpddX4xOH0YPN0h/fZewvROFxBIbMU2z6l8/
	N0JkxZv8zelfEq7q+7Rcar/ZvRqLf2M4xCzLmuFiOdAgR84o0Hgxb3D3Cy3/+SgmZ2G0Cfl34fo
	4AIixc4p8iKL9ijpBHmnpnitATsWbY6p5nuJCE
X-Gm-Gg: AZFdTZfpzzXW2BFk4iv0qb/EWOKWZbYJO1evtUF8+ozAcYbpkQY4V3e9g4mduvwgsH3
	xcBJ3gxbR8HTRgSjvG4nkwNgguLADlPodWiZBgXPtWcX7edrUmT6KJtHa397Fh6XUL6JS2l6jW3
	0SlZ0XyMOopPZ3Q17oAyfUVQRtoihEMPKmvMnBDmFKfdyxDTeRoiHuRLOiYp4CVHNKG3Lb3wAjH
	g2+1jWA1lUyyNPrPQ==
X-Received: by 2002:a05:6402:274b:b0:6ba:3738:aa76 with SMTP id 4fb4d7f45d1cf-6c16caa579amr1186292a12.28.1796976039814;
        Fri, 11 Dec 2026 00:00:39 -0800 (PST)
X-Received: by 2002:a05:6402:274b:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6c16caa579amr1186262a12.28.1796976039206; Fri, 11 Dec 2026
 00:00:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
 <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
In-Reply-To: <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Fri, 11 Dec 2026 09:00:28 +0100
X-Gm-Features: Aa3M54qT_8VmwGd1ySl-8JbOTE4jAAoBl_np7Tb92eYZfzFUCn0AfbDkXZ916gE
Message-ID: <CAEmasaWKJ6=Nnfcm2BzVcNxe8jvHo=rUuYR4r9yC34KGGYB4JQ@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>,
        David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: hKUDBe04hwmCXfN7goCKwYC9b0LAnmjh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMSBTYWx0ZWRfXzUFKfnegRAdO
 nI23NE0Bfl+gUXNBKKlM5c4GYQutFTuzeypLR5IayN1RlTI5F2qZXjUNO14pZAA3lJDUWi5rwEa
 yJoHg4Qo1VN4f2iQv7RjnJq1Fh5v4sA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMSBTYWx0ZWRfXwaIQkqyKLtzA
 r0C0+qEzEcTgNpr+OZDgXDA0jNcZvd4V0EBj0hUrGT02P12dwcN2JETyend0nXqJY5NXlsSnn34
 pJfujV6AKpU8jf3AvTiDGuBfLICwVZTovvkEsPqXwM5wvTiUyGoUnELufg22zFqPxUSnVzFwazN
 X2hGZeAPdqaYXPME4Fm/wUalc7Qsr4cjmr8EzeAOnARCK+nXaxZ12rslASql8My8Zxqauf4u0ye
 /XKwS6vbKAy4uSqeSvu3rj2i4BRfbibF/EIOTkTCi6oKQsG0quAIc9+t2Iafft0JXHzurWywD2A
 LkDCoX1A2FtTfeToQqhmQAUj+F2kl49HcZvCjO/v74XefX2PXCQirOg8VHxJ9p0SyZGM/1pgtAJ
 V3FN7+cP6JG7v7sMfjvZS87yvHjTalZVj2bkNdQp7aYP6fGK4G8kAZpLw26kl5Uo8VusDrtNYdr
 Mz459rAekEFGFx3Ze1w==
X-Authority-Analysis: v=2.4 cv=KbpHIgYD c=1 sm=1 tr=0 ts=6b1bada9 cx=c_pps
 a=DTy5UCxgudPLKrSn28m7Kw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=VwQbUJbxAAAA:8 a=4OgE2WNpP8yww339eGMA:9 a=QEXdDO2ut3YA:10
 a=VzYV69SsQLkmnS9OQLw-:22
X-Proofpoint-ORIG-GUID: hKUDBe04hwmCXfN7goCKwYC9b0LAnmjh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Stat-Signature: ctijnq665i65bnchbaj86jyzyme95epu
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 953CE100012
X-Rspamd-Server: rspam01
X-HE-Tag: 1796976042-754194
X-HE-Meta: U2FsdGVkX18yyvCNXNhGy+qy5w7HqqP6RW6YkBzy1nZdXkvAt+u1GjaH+qPyWnW/iq6hB1w4bCNXRFtqZyo5NIi1rn+SCYrdkO4fV0e8J85BFEChg1qD+wXC51ypYv7YyDjwIGox/vpOTz0JQzO9biRJ3V+a9tKglaAshoBCSGeOD+sW2VR4u9eYD8NhKdeEeoyuDyYki1buxID1UPTLbam7s6AFHixmKwfdHih23J+8dhTcNNrfKzSI/5lcsDdrP/dw/buczvb45+gevwLadoQea4z0BNx52iKRnibqdyOncDBVvuuar0dU5UuGmgBS+fQEm+MJVyGALl2Jt52YHVF5tPWvALezYhgUADrgiHIJfP+Xj3xOD4TVmyNJKcAopXpRbNRdrQO5V+iyKfk4HyTs5wMvVPzZ/DW1yST117vLlRuglsHIWd8k4G6llnahNr0Yc1IqvTJbETQp8yRkI8PMsZ+HRIDLhh6sWNKcYtROmwSUC0KSegbdfc5WB1Ps+1QFQ3hYjoCOR3BQcDDZ5swIxt7x8zrvCMNCs1yrgYqugYSUKof/XHyTCCp40UrRNDyb4A4kfJL7yvATTH+5v8DXkw6UV2JgU83/KSP84MvKtG5hV1qVoBiKNNQDsfAJC2Ca1pPyWUOP0+dPemJ0lp9nyU4PJCcTwzpqeHgVVmUBK1Fz3thJd4cYD1dWMzakGp6/8W7+v1pRO1z3m9rcMXRDGBR64S4Lwv8LtUpqqpn6KmmICIDPdfe0S0lT0lwgWIrUUVcmJdAHvb8drBND8WyNFjc8lVZNkVGm2xuRc2fRM2Lu9vpZhYQIoh07inWjgHAJCN4kNxfmEJ/YxyirRc/jJyZKbwZQpl3uEz0yLp5wTw8XLURGVKBW6tA7mjQumQYEC/sYvuq5ZQzF+4cJs7bmysbzD5SKSjjXOV6iZxmctrTHLbvIe370pV957JHoq1W9S+RhrVYcE5vXKjj
 mcflDwAQ
 qUX8PnAclkSI2+jkEJil3hqtKkKGpApnP7pw2Tl41f1Uaz/U16qaRNDQgsj3/THNZLi4zV94jcR/91QHLwL//0kTbeATwPeR9opTqMIO2G70xctJSlqgI8IvkLpDvoUHsm6k0yh4HFMvxqUmkPaZZzGiPbM0GkAZYWzjX/0U+KzkP61uIbFH2dQdDXHZhESZwsBswufznnNnnHymGNAKPVqOZimVfX/nCcFJ4mgzd6SJjBbEVPLIjumGMCEekGPPtOS83dKuYAsmbB+GJCzaWT83Ckiq8JoWWWoYKwQRhgDmm9qlVNpNDs6BRCQ76KEL/C+Kky/0+/3mQPO654XGJ82f99bDP8PCXn4hTP5t587BC/D/5tJgONBi8bj2gqw99H71jOGUjctpuuJ9nFmo/dXRGHg0hNZJhHJJ4HwQFGQdHJEpSc33Eq2vrrnCMuCZPD0rS2LWJggAADfyIwOyaCQsN5PcojubvJStfUjifzNvVuj3sXhY18r1Ln53YVK+qbBE1VI3h1G4okc68J3rpWhTxNzRhC+9zrnb52JOrQYZPgVh9N3eAGv0fjLh+OK+S0Hc9cc+cz3UcCKISGpQ315ygtFpctPTkv1aHLET92PK1baV6UfxDTfutzKSnmfrSZUujWJtcDciKqTo2wg6ZEP3SMaoMKPGBhW0e
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

On Thu, Dec 10, 2026 at 7:14=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> >
> > > diff --git a/mm/zswap.c b/mm/zswap.c
> > > index 811e240d71c8e..75635319314a9 100644
> > > --- a/mm/zswap.c
> > > +++ b/mm/zswap.c
> > > @@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_i=
o_ctx *ctx,
> > >                 return -ENOENT;
> > >
> > >         mpol =3D get_task_policy(current);
> > > -       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(=
0), NULL, mpol,
> > > -                                        NO_INTERLEAVE_INDEX);
> > > +
> > > +       /*
> > > +        * Avoid OOM kills, reclaim will fall back to other memcgs or=
 using disk
> > > +        * swap if possible. Otherwise, an idle cgroup at its limit c=
an be
> > > +        * randomly OOM killed from writeback.
> > > +        */
> >
> > This comment could be a bit clearer by explicitly stating that only
> > non-reclaim paths can cause an OOM, but since that's already in the
> > changelog, it's fine.
>
> Hmm I think the key point here is to avoid "remote" OOM kills. Reclaim
> paths happen to avoid OOMs because of PF_MEMALLOC, but if they didn't,
> I think we'd still want to use __GFP_NORETRY to avoid them here.
> Otherwise, global reclaim can cause the same problem and cause an
> unexpected OOM kill in an idle cgroup. Right?

Yes, I agree, we wouldn't want remote OOMs in the reclaim path either,
so your comment is right.

Thanks,

Alex

>
> >
> > > +       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __G=
FP_NORETRY | __GFP_NOWARN,
> > > +                                        BIT(0), NULL, mpol, NO_INTER=
LEAVE_INDEX);
> > >         put_swap_device(si);
> > >
> > >         /*

