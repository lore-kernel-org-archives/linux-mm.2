Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C125606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiuQJroo
Received: by kanga.kvack.org (Postfix)
	id 4B0FC6B05B0; Tue,  8 Dec 2026 05:13:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43B7E6B05B1; Tue,  8 Dec 2026 05:13:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3031D6B05B2; Tue,  8 Dec 2026 05:13:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F26306B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:13:25 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0E817A8819
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:13:25 +0000 (UTC)
X-FDA: 85520403570.26.0D0A659
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0E6A6180003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:13:22 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BiuQJroo;
	spf=pass (imf16.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.181 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796724803;
	b=IJ4ye6MM76nongvUxY+jSq8l687UjgovxZWlW2AT6USlpl+yvML+etYJw3JTQ9XS4wQymM
	4H+QSn5YY6/yB6/mnHMfo/8mQmEHe4LFsPU/6kEbpGNIWCN4BLWW5LdewYq823ul5NY0yp
	TNYmQMy2AB8ONg06yUvHYcOaD+ihYGI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796724803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KH51TAvc5Qa8RCgvImj0zX5BJdT2j0AyuCJ8AQQzZNs=;
	b=6yP9hN3YIsaIfPzRVLKkXXNUCW7cKuWMj+j+xo4KmDuSIrCpZ7HcQr2a7iN4OTYUIR+qqi
	bs/A7lNbzN5SmuSw8LQjzwH+TFhZ7G+ptbSZJauXTcLwLLvvd+g08bDmg9tzMztjmZI5m2
	Pj6KIk2ruaB5wNqTLT+t3ZTl4e6pfaU=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BiuQJroo;
	spf=pass (imf16.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.181 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so37347461fa.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 02:13:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724801; cv=none;
        d=google.com; s=arc-20260327;
        b=s4UrwOeIIpdop5IluqaRGB1oNYFdHwKqQvSdLFMQeS48rX51MoZD1yFJyN9A5mSiH8
         YM5Mu3hKQ5fBRzvlpKUoelcQcMEGYtqmIXStUnBgfz0w6NslK9L3kCkh7dNm0+VOD3vG
         C4um/xLC0lyneOFaOsoXGNHhb1rbHmjlnESRueKu0iRZVp9aljDsiFOJcQsRDq+/8yJx
         7yp3Dani97xxUlGTE/V3NWeMN33sOXg7ToiMSBO1jsGHsNJh7qkjC5ueTZBsTqAuzL2G
         IbhtnUDkjMHYSvfBWUYHTsUEnYL33Nvg/Fhw47gSxF2eyoVFAuuYsvQ+BDIg0JvYd5/z
         aiwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KH51TAvc5Qa8RCgvImj0zX5BJdT2j0AyuCJ8AQQzZNs=;
        fh=CrrOCoAu6sbVOnLFkU3fB8ERjI2GgBFrWnkvjwf2fbQ=;
        b=BbssyoqDBFaDB1n71GzzpEsg4c3D2OdOcWY0yATYShy3HNu9gy/zjbycljvV4x++tB
         lJUyhYmFzA9dPHBp35GRlGcXVdft/Y9FGZAvOFKVqc9/R8XnHExD6JyP9POFME65ZpWa
         EFFd3bz3JBGr8VgF8xrRnMCigXhagA3MzWRfWyOBMCJOJYh/HykBiBva8S9U4SQreyd7
         vKFwVUlZjbPkIgcPNLBzxxlb7c01S1744PgFoMB5ZS+E2UWz7XpG48cWGqo/VlcV+sCD
         mW02cAAZihsSkS1RI/obNJYwLtvw5IwiBLolDxoL/nBFnEpAplVZJGJ+uI3Y7POndht9
         qdIA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724801; x=1797329601; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KH51TAvc5Qa8RCgvImj0zX5BJdT2j0AyuCJ8AQQzZNs=;
        b=BiuQJrooqba70H3gfPdVJ3iAwTzB705d6a34rxHV62W0Byyerzg19dkSXMdg7ZqCUe
         qcw8XYK7UYherotINUFyszCeKewxTjISsEUz05SdoaGQCbeaUtNEzMv69HFHggnpLM9S
         /q4biOGOGKQzcI+NBn/1UVSOzw52qi7de+9jstryxGtFYdmMC+ASTTCufiK0jqhjgMp8
         Ex4ASnuL9VpuOypcxBVn+T8vR+lvo6EXbeGMpzxTeNdcf1/wmt81UIC8RZvqoozTQYuP
         csGPqgjRNTcJj9rExtZb4YaUaVV6nhvm19l1kDnEUDDUaOKESMRg8TKb8X55FBJGS3e9
         uzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724801; x=1797329601;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KH51TAvc5Qa8RCgvImj0zX5BJdT2j0AyuCJ8AQQzZNs=;
        b=vUaejFgXU2v+PDEZqnYxXiiRtJqsff5m76ueNBpfEbOpYI9daVKoHJ17OPEaSxTTjd
         /B1n58YTynK5UDcBB5MN2GrXJZwlXcD09Gp389JQSE5sRiSut7P3LfBMp37/lJnBjqMT
         aa/U+i0PSDgJZEfQ5QLewl+TF2LZPqWQzYYUukKpk0Gi0vkOApQgX28Ap3HUmY+41hz6
         Qoz3uIGvuaPgC/fXPVU2peLdXmBGP8voZLs1LJnxaUuOw0Wg8OnUr/SNt/mj1kRJHBqV
         zd0UCgJ/3MbwIY+fnfWdFPB5qZYYKLWGJBUG7M8mADfYoT+lOLum6NKucaSXPK7Z5WDw
         UquA==
X-Forwarded-Encrypted: i=1; AL+hErGgZ9KTCEVSBVkIOqE5w5QI3nNRdeAnZg0jhJIrw1mVqQakwMqhiYfTeWSD0WAuQ8d6lr3FOgJSsw==@kvack.org
X-Gm-Message-State: AB4q+uHfeCxNmiY/9KnHUDmK5zW8dAJXR2dC4nK77Pz5XE9nA5ClECHE
	CriKX9GasATBHg35YZhtYcUPI9kle+2m0S3vqtNYVmwvEDzKv3fkBsBfQOoApnpxLZC3hVeYZzw
	o5/gA6g4GDTFtLGfHLsKyQIhB8m6mD0o=
X-Gm-Gg: AZFdTZf5ipU9egZPtJc46UFMJL7evR9kkwJXlW6G4MZLmkdQMv+7fz8Y66+bbRyinf5
	Ztu3q76jZW0sutqc8KvCHqUBaFVOlmwB9cr90qUrduXiSPEpg/3nR1jEpEPP0ZfYBY/7sxdA/Hb
	wMlkXSHWFqCMp5GAJ3Yk6cALVzugdFGb2JD3OHp29DeptLqiqYO91rNSFUPOYyST0m+euEIUP4f
	xj6qIdDl8wbw+qIUX1dLSzYrW0Il9renVebJs1y5g4ZF2GPPt4E8hG/tH4z4KWmBTsOCnG1KClS
	ZjvSFHnKBpgqKNsKaxro9whsbHnw0Zvv4RbkTM40VSDE++8LcIdUb6VzNmwEIie6/CS2aH+e5sz
	t4vnkOBNUVLc7XlYOzNqaJhKug8AxrjClF23naf40vQaLFgPYE/DVEGkgah8+CZswBcrvcMMJxI
	YQjUHnwo/CcorSMdnRasPBSizrq6q6EEg1WvLYlkUmA4SIpAKA+XHhqA==
X-Received: by 2002:a2e:be29:0:b0:3ae:25c8:dc78 with SMTP id
 38308e7fff4ca-3b00445e098mr29239771fa.22.1796724801268; Tue, 08 Dec 2026
 02:13:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev> <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
In-Reply-To: <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:13:08 +0700
X-Gm-Features: Aa3M54pvWRLatqWfE7ZuorJjN0q2eJAOL1ZGw305H-uQlq4d_Bc4l794nRwuBOc
Message-ID: <CAKEwX=P+TKOw8nm2BY7zR-uEfa3AWkUNmg8EpjDk_Uper=_5UQ@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: qzori9ja3a4q4o3cwutb3zt4e7k7wghh
X-Rspam-User:
X-Rspamd-Queue-Id: 0E6A6180003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796724802-736293
X-HE-Meta: U2FsdGVkX1/4UDpN6i5dkEe5IpDjp4ct218lA8NBT6Ejrd6FDEre2rbdlWQlOMZNnd4XBH6RwnqW5QgzfGDWFH8HeP8LHj8YTI3JxJidHGNVG3EJser0kXgO6VQBRdNZvhIbxzb+Jo3D8zHySK1M4zIap74QEXajyuvF/kzvT75pEPkyI5qtC5W9StJi9YCLCATvyUYrzNv7owIdRjS4b+84R+AAtMyYls/6hfNaS8xGZv+w0BcNayzS5OOeiU4D/fKmM7f3CMSoKyN9GtvWtBz0LhaM02CV65Wt4PnaIhkEkoUHAdWgQBDs7CVBoT0hr43qepElMPL0whYKzyAwUhOIy5ICodkb7g63J/hKVsBWT6o3T2WGmbhipkVIq0eLu/GvJryConnL4VNo5gFGbSat7QQ+ItNFlmVSXvhUOKqd7A39z3MtGYg/v3QInMg9L0FbYwCWzNa25lzWhvSMgRQrL8ode8RlR6H6CGqGC3R5X1LyYFOn+LG62tQMzHqvkLzKGoK41fb6JPBTwdzpBEgm7QuEk+kHIw/ENCmv3YzIAs2inmUSs2je/kyPCGqK95IyLe96FMXxeOfSS2iBHgfjCbzgvZ4liUGcyM8kqqQSSmtq+gzR0TsdfIo8bE/XqiBPFVDSteta46VjgkVrcgnLs4rii7WFT/JjaLC3MFi3wvq24vGL3+aJrQpxoBYIDaD6nQYEUHdbqtsv2rPfr+Rw+Sw7IzNXC060qj4G/ozp2K8vB2Qb4GBiu8tatX/5RJjYjvimpYWhtYc6cLxXxsEpPnWDKhgNlp1n87uxejWf82R93141XHmGmQOO8RDzWroV0A/FaK5+y4k5RV5uFNo89UhjhaXFp1/nPHvVq1/KFKqfiXppfpJ62rdGif4QJtP5MKxy1UDG75UEbzaJlihb9FEL1cv2h3v79oF+QZVjFHeg3earlq2w3aukw8j0uhAEz0ltdL0wIDRRVxw
 vsY0dU3B
 7ZgltZvMScWve+rVx3SRrinIIEKWzsXmD33vEzh6uVfG85uZaqXvVTAM+UONsnntfIVGQ7QmBvz7M22R4jRPE2q0Ax6fVU23FiykcOLHhNDwlvddxLfnLnAn27QUI41x14VaL4DHPH9k11bZ6O/5+muMiu/l3aGBP3/fn2uPY8cJI4Lj9j5lAcOCbNOmdliCoOpWBW387Z7a6sxmSvUh1/yMRtkabPwB93A4EmWKJqWt34/kNeRLtoi4dzD62iTaEJu02DOonjp8JB/2AGC5FufboSQFGTpYuw3Bd2Lz1K+5Qc1iCnXUAxuBMI7V8rzBtPy8jBJ6xAC5lWKIelRNVBqbrvmH35FGroPb3Ozbv+nxjbu4S39kmXbtweqmkb3jcTCnAOIAUzEm55PZjQNVX/T2Mg8El7K40/6gEOmh4eNA3MrCUiIFAQUpEKLxOvn82KLc5EzvdRzAH43EmhmWfpdzoemaTCKPUTdv55vK1BTDdeVedLIu3ArD4YFmYTJ69bs3uvkBggc3A0YkViQW84Dl8KLPCNUKJ2cIpfQoB7PofaIjPOkcXOq7yPe7prqQFsN8Q5ynjmGM3s8PuXC1AxkxuYyg94RtgaGlsyHAZ/+a6wilovFUeqrYXp7/arFzH6nIar0hofWeGpZ6ZBVZOg7Hibkp+uO8F67+NeL7zIl9Oiro=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 5:04=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Tue, Dec 8, 2026 at 4:07=E2=80=AFAM Usama Arif <usama.arif@linux.dev> =
wrote:
> >
> > Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> > synchronous devices") made the allocator take free clusters before
> > nonfull ones on non-synchronous devices, so that the slots of a reclaim
> > batch are contiguous and their writes can be merged.
> >
> > With zswap, swapout normally doesn't write to the device, so there is
> > nothing to merge. But slots still pin metadata: a cluster keeps its
> > swap and memcg tables until all 512 of its slots are free, and the
> > zswap xarray needs a node for every 64-slot range with an entry.
> > Preferring free clusters spreads long-lived entries across the device,
> > so the metadata grows with the device size rather than with the amount
> > of swapped memory.
> >
> > On a Meta production host with a 256G swapfile behind zswap, replaying
> > two hours of swap slot allocations and frees with free-first populates
> > more than twice as many clusters as nonfull-first, ~180M of extra
> > metadata, and it is still taking fresh clusters at the end. Left
> > running, it would populate the whole swapfile, for 640M of swap tables
> > alone.
> >
> > Let's treat zswap like a synchronous device and fill nonfull clusters
> > first when it is enabled. Discard devices keep spreading their writes.
> > The cost is that pages zswap still sends to the device, on a rejected
> > store or on writeback, may merge less well.
>
> Guess who predicted we would need this? ;)
>
> https://lore.kernel.org/all/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAwmEdXusG_EtkDN=
Y8cbLbGtAw@mail.gmail.com/
>
> >
> > In a VM with a 768M swapfile and a mix of short- and long-lived swap
> > entries, free-first ends up with all 384 clusters populated; with this
> > patch, 129 are, against the 122 needed.
> >
> > zswap_is_enabled() can change at runtime, so evaluate the policy once
> > per allocation attempt. Otherwise, a toggle between the two checks in
> > cluster_alloc_swap_entry() could skip the free list entirely.
> > ---
> >  mm/swapfile.c | 21 +++++++++++++++------
> >  1 file changed, 15 insertions(+), 6 deletions(-)
>
> Reviewed-by: Nhat Pham <nphamcs@gmail.com>

Aaaactuallly, on second thought.

Say we have a system where some tenants use disk swap and some tenants
use zswap, relying on cgroup control to select the backend (so
zswap_is_enabled() =3D=3D true).

Would we disable Alex's optimization for the disk swap tenants? Do we want =
that?

I wonder if it's worth it to do a per-cgroup check here? We already
passed the folio to cluster_alloc_swap_entry(), so we might be able to
do some best-effort check here?

(This is indeed getting really annoying to fix without vswap lol).

