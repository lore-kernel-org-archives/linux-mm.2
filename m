Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1389606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 03:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2w9/G/K
Received: by kanga.kvack.org (Postfix)
	id 66FCE6B00EF; Wed, 16 Dec 2026 22:31:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 61F8B6B05B1; Wed, 16 Dec 2026 22:31:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50F3B6B05B2; Wed, 16 Dec 2026 22:31:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 16A3B6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:31:30 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D04DF401CB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:31:28 +0000 (UTC)
X-FDA: 85552049856.21.5BEF58D
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf06.hostedemail.com (Postfix) with ESMTP id D5400180005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:31:26 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="i2w9/G/K";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797478287;
	b=fie/1TM4TB3VKFrz8L+u0or7QYa+gL79885rFU+WDBH55Smq6TopBN5reP1Cry8neOAZPk
	KmC8WCa3t1xVeJBBT4T7IXRrYxJ48EugtsYs4Dvcb+PK6IEXozqRkSAFeUHJn54v9y1m2U
	KGEKjRgoBVckiJ5nD4NQl7oEvST8AlU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797478287;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q8Zrek3w019SqezLx6uz+6UrVBn6zmzfKDNsCagJTEI=;
	b=6+fZER47RxitG257Pcm17+n6znDma9strA6eKRI6C6DVu68tnnRPhV82IKQRRYwuBqIzgI
	OO4ZZwPl+uWT3OiOxy/mpqOSgXjVkqkkbGJGZo28bXpAV5y5sszFzGonLImfelSd8+Der0
	SHUB7JE0WhwEfMhlvIKPxrQrNb2G1q4=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="i2w9/G/K";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so106693f8f.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:31:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478285; cv=none;
        d=google.com; s=arc-20260327;
        b=kSzqLD92AIt5uXLBlSPwWpkFB9DaWHXmAUxm8bsAvxmlVmrYzMiO1SfL42laUYobwT
         frMiq2EK4AF0LUAa9LVfaSpDDM8nqQ9GNc8gJYx2lVEhANmjgWJqycbFDNkOKeDVkdfI
         CYZuuoZe9uOhpIQ04D8IMi1SrR5WMXfI9TQMEGntJJp9/31pj+2hVKjF/oEqLQ5/0Nb1
         yk7Vb1PHTjP6xiYxyUV66lAnJixMYyQKa8rVFdBs6hKsxjByAlssbHiTxDFdEIiArbAE
         wntb1ismBGWTVOenLsuAUa6BUSBG5KaMicm028pOIw7Mvp6UQWgXHHSm1jeFrM9wr9Jj
         Pm+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q8Zrek3w019SqezLx6uz+6UrVBn6zmzfKDNsCagJTEI=;
        fh=SQjjrXhFjw56eZkf9uEgNoBJ+MdA2eFdnjoskqHCS84=;
        b=eYcly3um51oS2q0UZJ6AEv6RcrLKJxyGxU9TWOsUrhBuQsCDRqib7UnIngu8+TT4SG
         VmxsEzWVRYqDmIrStOo/CLjckwi61ANmQwk35fq/Vs0NrDvzwJtL2y82JYnjlV+IlqwE
         1ckBbF+EJQwpTCVncOifXw2iA8HFbJjTwYP7TEGzhSvoCq6Af8UOnmbUq+y1eNaOCuZT
         pfMwgggaYheoCXAY+JNTyzJyUABaljqH4J7tBIHISx+P6qw79ic055UGgtc19svMvgqg
         cmVOyVVlDjRtwSvbtl6Hf4YlTT8Ecn6dmOQnykrr2gA398yS8khr6Dp15lgMFhJ++8Df
         9aEQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797478285; x=1798083085; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q8Zrek3w019SqezLx6uz+6UrVBn6zmzfKDNsCagJTEI=;
        b=i2w9/G/KRFxc3/ySfLWdewA3f5yRlPMXG4xMg/YWqCNla3CopkjyXW/1aycNZ9s3jc
         1zkOQaEB3NRyEqFw1s+B7CmOMWul5v09UEYaoh5SkVBMDeC435aDPFc3o9gCaSHf6o1Y
         3eQBebKkH5ztMmVxunRdkyDe3gxuBjwfeCg5QA6u6t3GqCTtLbgYgdazy88zo+3afamw
         BR+XDHGsltDPxpIVXlaXxNGxH1EcM3iMqV0ZOZBI8hUhf59PvghySLnETjjHPyaueJXS
         PPdaoSMoOqlF8FhE/4L1XlEWTM/eeEB/OrJn8l7oHxPgMgxf/iygEYKXSTKnHYNLE73Y
         XnDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478285; x=1798083085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q8Zrek3w019SqezLx6uz+6UrVBn6zmzfKDNsCagJTEI=;
        b=Hkqs+pRKk/VKuhS/jWstDq85MTPZTckBfd/NkTumg1CTF88U0z64QVnewFP8dSBEYs
         tCJmF8v9T3G5sPe21kXqpKyel5Ku/Z6DrB0H7wSihSx3B2GY2KyOkZE92iRp0Gh3oOZC
         OYY6MDjfFKsoxMSNsMMVoAiixCmDA5WBBplTb8lh1mkqSFclBAhgFForTi6vwjWLLr7U
         5RSZWOkEd+oW0lzt0vA+MKnpgid+eOx5pR0sfYENLGdqclNK4VaaI+TVPD89jmv5sF3y
         SEdM+vOtI6jVoffaQBXnn6U2KLNT1fw9qZros1TjZqOYEZc//t9Hs8bhoFF5Nem7ZPv1
         Tuhw==
X-Forwarded-Encrypted: i=1; AL+hErGq+zMrQOgfCy+D9nrE21Ka0PyVUy93izhtwiQgHhBJGBLzxK8svG6O3XjraGCf02Ieto7DHSZ5Fg==@kvack.org
X-Gm-Message-State: AB4q+uHY3e/tujiaMlV8WHMRoZKVngbMrTQIuoOOgOQ5NXh6E7nMzQHo
	ZuaNKHSSraK3yoEv/UFUMs8HbGqBx/rjuOLKq3FlVqgVSdI60uoZp3XtM7opD0jiGagg9uT6Ebo
	7BPKEJ6uIQuRoUHds7XCPape3TJb2gPA=
X-Gm-Gg: AZFdTZdONpnsHI3JbwCjjAidCYnD481NWdCimQnCvOipRONM3sPpSXn0mXgniLKQS+G
	exYckQzqh3T/hu3Pnrag99JXrvZ6hVYsbHVMBLn97OlOWV6uqpgJAyE8ZcV0qyILCoKoM7ov8il
	MjgpVRBsOR3LYqp6ge9eyczP9UeT/jJMtlbgooBkmWymV1Hky5od5/yoBA+mgZARiMm58sv82dG
	nEX8q99D5EE5WIdXiVAqy09uoFuGuuJ6iaqzfegxm431vi6PkOyvO2VLFUMk4xtDYl0qqyBbdt9
	wznexMI6SdFGgw+YnJp9WKUI+G4DTiqzwQr16pm74Ju+ALfgYafD5rx2VM7Y3owOWoV9YVPvoE5
	pPXcwPweVJNt2To2qpe2qzVRW9NViTRDubpw6Vd1x3eTSOAaxG11U/RTxaWzEKnGfv1fdtqFSWX
	Hoh+k8rPO9a8QD8Xuel5Tcm7BdkfbJjWj7qi19t2rNErzA1CgMrsdoRa1XvhTGHYh33P+nD18NV
	FA=
X-Received: by 2002:a05:6000:2c04:b0:4b7:7db4:2cd8 with SMTP id
 ffacd0b85a97d-4ec1f1ac119mr812635f8f.35.1797478285417; Wed, 16 Dec 2026
 19:31:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAEmasaXtmnpxcP8aWRfrYQ-L1oX=ubD=AbVDtKYCWRXCek-Y6A@mail.gmail.com>
 <20261216201442.3233098-1-usama.arif@linux.dev>
In-Reply-To: <20261216201442.3233098-1-usama.arif@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:31:13 +0700
X-Gm-Features: Aa3M54oFAavVhODXMdAPRJ3Jkg6-NzR9d_Z9BPb-w9c1cQWHJ1m-odgGC3aFi0Q
Message-ID: <CAKEwX=PfqHrt_ZeY5Rze3OO0zwqytHrEPQw7gkLc9pRjhy_peA@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, 
	kasong@tencent.com, shikemeng@huaweicloud.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	yosry@kernel.org, chengming.zhou@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ruw5ae5584jykce7xmnrmuger3dfdxhq
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D5400180005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797478286-175414
X-HE-Meta: U2FsdGVkX1/vveWgTn6TsK8WWQvmjR7bMnf6gMrQkRen4wF1HOmm64wPtLDRC+aaHM407pueonISs3/EiOS65hJjlgQSZtG9TiUpNDy+tbc/eM6OD12SoYiDMqHPvF1qFhr81ckK1qeROT7HjpceVYfjswVQXJdC63q4j38sp8LFSWOzDFo5ne4lBlSb6PcOZlRYxUXEweeSkDsOoZkOjoWUCdlJj9jsPjpXmQTslxv8vAub4yqJLmfNtGsDjLDiUUMAct+7LRxjDY5lCKJRC45jANtJSjpkukvgLqHX2hAlv751EnggbXU+nLSLBY/+aKbZYLiHc+lhAbpcDrJq+8K2x80Mkl786H+DFJkRYDfOG3fUOTMsTLX6yWNiQne/UyC9XXRdnVXQT4W+ChvuDyiskELmZTjgPBBC4bBIXyJhdIs79K65b+QSTrDG5Ev22p8EnmvSNCwnWNzzcrWN/MV3R7v7FGEjYWet6BE5xnRYXbyycmaxVSI5Zt5+fcewQiarsYGgIjToVUzxznvI9WbJ5HHn1YmJhEvDB3FhoXK742o0DrBDX29bEYJtLde0fazCZQrYI+Lk0rlec1YUGPkRLjVr5qGV5DTXJI8LVDYaLtLul43SyvkzqNsJhsIkyOLsU8K1eEKeABIxWZ01C9ssTVCI0OZLslFtsYUFL4AeHHmQiHVXrUIMQP85ch8EWB/0wIcMZG2Bc65NDKtV4XFL3a3wrBopteYytalyWEiGlYKtENPgSLpbm0jQ5Vv401mWirfnQMsrI3wZnw7GINwcUchHgZoLcw8sgV+ZFqGeRkI9AGq6HnxG0h6G/PVMyDEY/dRzM2smT4Bx62lLLCGAkZx6zsUNDj6zAq7t1WBu5UDLsrjczLeRLdiUzFvjZHdFEa63qoKWb1muGcQWRXCeiXHRith6zqkRfw8+OJX/ncKyeUsWS9lBHkYHBaQV/qJwB73k11QoRVEL8/R
 epK/xwMK
 /Nbc5BLjUQKOUVkqC3vdMLwzYX/GXFx4YW5/X7tWbrTgdnimn2RcP35zxUBTtJjzcxc8r4iaFWcgRvrOfmPHWNsrYP8fbm8o8s60GVFqm776/hJUhpd/3gj76UdkjGvzLLmuRO2dgXFr9C+JJrQVlzkEHufzm3GR/frM6gwRzlKm7R7qVcjtSyrtsPquzCPzJfCHgm3Alqj3YjL5ayopQ+TaHCwx4x7D0pPJK6iOHXX894ttAszMFbus0zdbNZZ32mKlpaJ+SwcXvrabmHG6NBTAIpi+DEFKKawHvwRs5IOpVU52tSjlN8degyTGzv9H/VWRVXqzhqpKuKWBB0icUsCdFL/jhBOMsysjd31PkTP+eEvQCj3NV0rYxJdO/pUGA6nBK3OF8D8k7OGCN5HW0kIgg3CG31o5UP+bGRiu1gZ1EC/+NNpUHeLCcpSlMAfOnN3cwXXk1I9bbJga5kyV3hKl25SisC/I3cedUj7U/MvNRsBFDj6EEFs8X6vLFkAbst8WV3YHAzpYw8M/2yzTE5qXUt5U2htjf1haMiGTt2Cb+i/ijZcApJ43N8jieR45f8fjHhMHSQKoZ2KzRDDVra4cbbJOJwcY5y3PicRKwtt2XPiPoRF19b6PzPow/0REX+arV5sxBmVFYBTx3E0wh4Nivvh4PELev+LmvCKa3ZiPYhuM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 3:14=E2=80=AFAM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> On Wed, 9 Dec 2026 10:11:05 +0100 Alexandre Ghiti <alexghiti@meta.com> wr=
ote:
>
> > Hi Usama,
> >
> > On Mon, Dec 7, 2026 at 10:07=E2=80=AFPM Usama Arif <usama.arif@linux.de=
v> wrote:
> > >
> > > >
> > > Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> > > synchronous devices") made the allocator take free clusters before
> > > nonfull ones on non-synchronous devices, so that the slots of a recla=
im
> > > batch are contiguous and their writes can be merged.
> > >
> > > With zswap, swapout normally doesn't write to the device, so there is
> > > nothing to merge. But slots still pin metadata: a cluster keeps its
> > > swap and memcg tables until all 512 of its slots are free, and the
> > > zswap xarray needs a node for every 64-slot range with an entry.
> > > Preferring free clusters spreads long-lived entries across the device=
,
> > > so the metadata grows with the device size rather than with the amoun=
t
> > > of swapped memory.
> > >
> > > On a Meta production host with a 256G swapfile behind zswap, replayin=
g
> > > two hours of swap slot allocations and frees with free-first populate=
s
> > > more than twice as many clusters as nonfull-first, ~180M of extra
> > > metadata, and it is still taking fresh clusters at the end. Left
> > > running, it would populate the whole swapfile, for 640M of swap table=
s
> > > alone.
> > >
> > > Let's treat zswap like a synchronous device and fill nonfull clusters
> > > first when it is enabled. Discard devices keep spreading their writes=
.
> > > The cost is that pages zswap still sends to the device, on a rejected
> > > store or on writeback, may merge less well.
> > >
> > > In a VM with a 768M swapfile and a mix of short- and long-lived swap
> > > entries, free-first ends up with all 384 clusters populated; with thi=
s
> > > patch, 129 are, against the 122 needed.
> > >
> > > zswap_is_enabled() can change at runtime, so evaluate the policy once
> > > per allocation attempt. Otherwise, a toggle between the two checks in
> > > cluster_alloc_swap_entry() could skip the free list entirely.
> > > ---
> > >  mm/swapfile.c | 21 +++++++++++++++------
> > >  1 file changed, 15 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > > index d59fa82208620a..76cae521135cee 100644
> > > --- a/mm/swapfile.c
> > > +++ b/mm/swapfile.c
> > > @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(stru=
ct swap_info_struct *si,
> > >
> > >  /*
> > >   * Prefer a new cluster over a nonfull one if the device needs disca=
rd, to
> > > - * spread out the writes, or if it is not synchronous, to keep the s=
lots
> > > - * of a swapout batch contiguous so that its writes can be merged.
> > > + * spread out the writes, or if swapout writes directly to an asynch=
ronous
> > > + * backing device, to keep the slots of a swapout batch contiguous s=
o that its
> > > + * writes can be merged.  When zswap is enabled, swapout stores page=
s in memory
> > > + * rather than submitting contiguous device writes, so reuse nonfull=
 clusters
> > > + * first to avoid fragmenting swap tables and zswap XArray nodes acr=
oss the
> > > + * entire swapfile.
> > >   */
> > >  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
> > >  {
> > > -       return (si->flags & SWP_PAGE_DISCARD) ||
> > > -              !(si->flags & SWP_SYNCHRONOUS_IO);
> > > +       if (si->flags & SWP_PAGE_DISCARD)
> > > +               return true;
> > > +       if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> > > +               return false;
> > > +       return true;
> > >  }
> > >
> > >  /* Try use a new cluster for current CPU and allocate from it. */
> > > @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(s=
truct swap_info_struct *si,
> > >         struct swap_cluster_info *ci;
> > >         unsigned int order =3D likely(folio) ? folio_order(folio) : 0=
;
> > >         unsigned int offset =3D SWAP_ENTRY_INVALID, found =3D SWAP_EN=
TRY_INVALID;
> > > +       bool prefer_free;
> > >
> > >         /*
> > >          * Swapfile is not block device so unable
> > > @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(s=
truct swap_info_struct *si,
> > >         }
> > >
> > >  new_cluster:
> > > -       if (swap_prefer_free_cluster(si)) {
> > > +       prefer_free =3D swap_prefer_free_cluster(si);
> > > +       if (prefer_free) {
> > >                 found =3D alloc_swap_scan_list(si, &si->free_clusters=
, folio, false);
> > >                 if (found)
> > >                         goto done;
> > > @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(s=
truct swap_info_struct *si,
> > >                         goto done;
> > >         }
> > >
> > > -       if (!swap_prefer_free_cluster(si)) {
> > > +       if (!prefer_free) {
> > >                 found =3D alloc_swap_scan_list(si, &si->free_clusters=
, folio, false);
> > >                 if (found)
> > >                         goto done;
> > > --
> > > 2.53.1-Meta
> > >
> > >
> >
> >   For the record, Nhat suggested the same thing on my patch [1], and I
> >   measured it at the time but never posted the results. That's why my
> >   patch kept free-first for zswap: when the shrinker is enabled, most

Yeah I can see that when shrinker is enabled we can still win with
free-first allocation policy, although I suspect it depends heavily on
access patterns. If we punch holes in the zswap lru I doubt we'd get a
lot of wins.

I was thinking of tenants who only use zswap. They'd be unnecessarily
incurring metadata fragmentation.

> >   stored pages end up on the device anyway, written to the slots
> >   allocated at swapout, and nonfull-first regresses the workload under
> >   iocost.
> >
> >   The test runs mysql/sysbench in a 256M memcg, with zswap and its
> >   shrinker enabled (it wrote back ~90% of the stored pages) and iocost
> >   on an NVMe swap partition. Nonfull-first relative to free-first, 5
> >   runs each:
> >
> >     throughput                              -3%
> >     p95 latency                             +10%
> >     iocost wait                             +9%
> >     device write requests per transaction   +8%
> >     device read requests per transaction    +13%
> >     pages per write request                 -8%
> >     pages per read request                  -12%
>
>
> Thanks for the numbers. Your cgroup has writeback enabled and the pool
> isn't full, what the current version does is fill nonfull clusters
> first even though the shrinker writes most of those pages back.
>
> I could reproduce it in a VM, with a DB-like stand-in for sysbench in a
> 256M memcg, the shrinker writing back ~90% of stored pages, and iocost
> on an emulated NVMe. How much it costs depends on how full swap is. At
> 25% used, nonfull-first needed 1% more write requests and lost about 1%
> of throughput. Once swap was more than half full, so that every swapin
> frees its slot, it needed 14% more write requests and 6% more read
> requests, and lost 6% of throughput (1-4% with iocost off, depending on
> how busy the device was). The memcg size didn't make it smaller: 1G to
> 4G memcgs at the same overcommit gave the same results as 256M. How
> full was swap in your runs?

If I read this right, basically non-full-first always regresses when
shrinker is enabled - just differs on the scale of the regression
depending on how full the swapfile is?


>
> I plan to keep free-first while the shrinker is enabled for the next
> revision. In the same VM it is indistinguishable from free-first.
> With the shrinker off and nothing written back, it still keeps the
> populated clusters at the minimum (254 vs 2445 with free-first), at no co=
st.

Yeah that could be a cheap-ish compromise, if checking cgroup is too annoyi=
ng :)

Once vswap is in, I'll just have us do non-full-first on vswap
allocation, always. For physical swap allocation it will follow the
physical device's rule (which is free-first, most likely, except for
zram). That way we'll get the best of all worlds: virtual swap address
space are tightly packed, and once these entries are written back we'd
favor contiguous physical swap space for IO efficiency.

