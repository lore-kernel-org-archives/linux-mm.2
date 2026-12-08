Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9FD1606A682
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gn4YzKKx
Received: by kanga.kvack.org (Postfix)
	id AF8E56B05B2; Tue,  8 Dec 2026 05:15:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA7E46B05B3; Tue,  8 Dec 2026 05:15:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96F336B05B4; Tue,  8 Dec 2026 05:15:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6BB256B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:15:38 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 86D9640C2D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:15:36 +0000 (UTC)
X-FDA: 85520409072.01.57233C1
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8650FC000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:15:34 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Gn4YzKKx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.171 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796724934;
	b=kcvf2yQ4aIZECxUfsHAbwU9iGwPu/NXys7IPRnNcQTorJJkySvqr09HsWekNK5Y5lX9tOx
	6WXSELli2H0JIyAuyc8SS8ZdBFJN1VXbK2KWtUTGCCXb/u2E3B5RhBfxCiq50fYPUrJqxp
	QUPTQhT7uARVuu/b9baKPRT1iXdOmM0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796724934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dJTnyC61q2W3yLp3yB4R9pU5OOtY/4jF4kTPsp2NHA4=;
	b=Sfd4Vc3fziq5ttfBWAYwD9MycM2P1C220u4IbDvODv8uzYGTqfoOdXMKfsFd5iZQPh1KzM
	yIp18yGXU2F1oe8Q1Z90uAb/ZwSdm8HN6SzSmxosZvThtWPCvLv8ShFOdL01Xv73oVxgBZ
	vAz3HHnvr+GbKz/i1rziWCI+oKB9hE4=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Gn4YzKKx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.171 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so5941691fa.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 02:15:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724933; cv=none;
        d=google.com; s=arc-20260327;
        b=RoPbopQoFLnm42KD82rvpdC0Z3Yentdm5dV9dbBNB9sS0vMCiVZTIFbgGF7n7e/WGj
         H5HXWhYZk4eiU31qGAoeK61DFTR45AQ4Ri+ueE8qaEFeFtvXGaJSRE7FogcbknEF00cZ
         du8pZ9vOHlBt2aFKHwp7LKWsSC1PysAMn/LnWDHFoYj8EUH4QFLpFVa0rHrjOKxUwUHa
         bsrecXmUsu6VMLsnAt8NMX0kYyTANsUoT1EgT9m4kK2Rw3VeR0tL5y0ehUjTm3iPxGX1
         xnyez22KI9Jnm14m0IYTUFeLaaC7/JjlIQuYZRjXKG52k+Fm2PxA9vwtD97jsQqU77RR
         VGBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dJTnyC61q2W3yLp3yB4R9pU5OOtY/4jF4kTPsp2NHA4=;
        fh=SV/UoGKiN+n0+tw1f6P1YsKhWQmjUbUzQ+GxeS7gdEI=;
        b=qMxsqx/Pwr33bxgZSWW5RhBH8HbpMZXcaEdTyzyNYyolSE4XpBKZjuo+T3Xo6n5ymh
         GhwvyFbRuV0E3CKqinAzp8/a8bUYZX0E9oA3f0bYMCft+zs90GnAp9v9wux22ha1X4Td
         mG48cLMDGrCI1OIPWxfXun2DFlYAiOLvAbyD6yk9xhn0+KJxKqdYTUxc6HU207NcQfoS
         KO02W/paBzSkH91GrFoC2UZCL8OcgBhUiAV49JD0LuqzB/jOq0w/kmS0ZjvUpPf4g1pN
         Z17ZF3XYx159XLYz/7xf8d2YIbXmJnEBAEl6Cx6yLYb3nOuljdlKqz+EpQxIcdbr7CmI
         KktQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724933; x=1797329733; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dJTnyC61q2W3yLp3yB4R9pU5OOtY/4jF4kTPsp2NHA4=;
        b=Gn4YzKKx1Kq0XaiuoGfczaOwCYwOnjK5GPVay5HHBsSvs50/r2w3TxfxnCNPi7a5/v
         qeVHjXf+HmBcTp+g0wtLZMh7y48AtcPTeYZjctbL90Lmks8Mt/yNK7VmUCtmULOKhC6q
         FdrDpEjS8sMWJQI5jfmKYKI9TJ3JYV5pgfQ+ndlXZqMDxCvV9IVTSBwsmlPkU3QwTIMV
         9lml2/5sqo49y00PXURoDl2XiphZvADVAgia3T8FRWc6NIMGLde+obfebKlOonWFgRlu
         8o/Ty2FFvl2VnIfTm9jOCSwdzW5PzctezCOErf/j7HUGu4ZDmqs8VDKf2PmvtfN4y0nU
         AVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724933; x=1797329733;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJTnyC61q2W3yLp3yB4R9pU5OOtY/4jF4kTPsp2NHA4=;
        b=ebB0o0L1MDx9+0yDOSho6Pjd72PnZt1Fk3vBhK2bvLg2WVL1lMUUQbfmyGhcJZYFLU
         PiodAalmOGAh67cR/zy80s4mXlvAz4iuV4uNC9ZT+q4Qi0rz4bJkSp7CIDBFa7Ty30KM
         lBZEqwPwgrxQUpHU9O0mUe7x/wADUAllEKhOQiUj5GnIdSyvNM/Rp/19MxcqyVeBuaJ4
         4PXh3VN/qql6U1/u9f3cJn9CEsLm4os/Zf47sf2X0jsv9RkxWQ/iT2isIqxdwGQHonRN
         N4TD6Ujf2O/ezviAtJbP/tHr7A+b8Cm2/A0+7zwteOc/TBd2PXWl6iPoqmhHottM/jJt
         MQcQ==
X-Forwarded-Encrypted: i=1; AL+hErFJbup7jh2rOxa5ihVREsisUXEIJQpmryK3HWtXSNIK3tHat9ukb+DLgznxi6p2qqtEwcmMBCJrTA==@kvack.org
X-Gm-Message-State: AB4q+uEVJ4otB0VesHfGTo7SvWB1npIIG7TPN2EmZhlzrck46Clgr/iZ
	BYmrNDShmdPJZ04rhJunrbEoXY2g4TPst0cRNMJswXlRRfvwYucJ6iTak9U3PdwwfEgAoLZfmU1
	mhKYrlFj8MGu+wA1SvN4Qz2MMGlo5Fsc=
X-Gm-Gg: AZFdTZcuXKgYxguSCdO0VfHowvEzeD+1wSes5mjHD/h9+pjwDHTER+AcN8PjKW+InlD
	XK2iIlPJf5hNyy3zhCqeH/llFaGm2Way4dxKAgj/rd1iYXR2uRU0qSzRTs0HqNWDcdSw+GXpDf+
	DpZkH0KBuRgETF6tc4r0aCHexvNpXKs9NcTj+7BmMxe4rxh4001VRgK1IdE34dPBqzuBS4O41kJ
	VgKM8joIQ6ubBCZ4SER96FIUU8zZQuRnjvV53Il+CHS9JxKi4/BP9/RuFLhq/AalTPiCzMLYzGi
	cIEG0XsHyDFZvDIwXpLhXEdKiMPpHHsnt89c273hd4VzCVbT95770m27isn7JjUrJ0UbTVd68/c
	AtFOxllr1KQZQ1dR/5tIUAztOC1ZZwwbU9mwVtsO0UhCGgGT2y2jYtM7epqia9kU7obv8MOXkqp
	4KSv2lgu+MgWv+GhUIJhT0T+/1X5Q8nPXBUOyDO9jgjvc9yF4XCixMng==
X-Received: by 2002:a05:651c:a1a2:b0:3ac:efb1:6def with SMTP id
 38308e7fff4ca-3b0043fb988mr30544041fa.12.1796724932739; Tue, 08 Dec 2026
 02:15:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com>
 <CAEmasaWiGW5rQdFjs8Oq7N8XNjmwz_ts9o6=K1RFo24hSJdvMQ@mail.gmail.com> <CAMgjq7B+izNFqHHYdEg47HU1QBx6z0tTLCzHidQPB4eR+MCppQ@mail.gmail.com>
In-Reply-To: <CAMgjq7B+izNFqHHYdEg47HU1QBx6z0tTLCzHidQPB4eR+MCppQ@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:15:20 +0700
X-Gm-Features: Aa3M54qXLXje30rFIPM_3MqrvLH32jowDKbXqhuegib6VIrQvZQk9zHySo9ektA
Message-ID: <CAKEwX=Ob2yWLg4S2JS4r3mgJ5uQ-qA09YeOo1s6R4y7xc45d7Q@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Kairui Song <ryncsn@gmail.com>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 5n7m1jgsfnhq4ba61qp5pziedc3tamgh
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8650FC000D
X-HE-Tag: 1796724934-105677
X-HE-Meta: U2FsdGVkX18hCBmOpobamEgxuhajxxc34IL3vWXK+13ZAcTJEvmlmb9AypEsJJDBI8r8z/adoI0a+eYSnGWxxQnQRIYNNchJA2PGSdBBjuDYwi1AHz9ghnJ98fx8TmAuSxYJk03ferCyx0AaVD4J5UwiHZFyConpH8/3OkTBrRq9OSiJIPU7DIIWs/womMBWo8BY3VlfLY+HJlVyjOgTnWIm0B0SpHlM9JQVqr6FT34tHDQ2VrFoFYsWRRoCG6u3F1NfWxQ7WJk+niGm/UINs18QZl81IBTsASQQPz2eH/my7jhgjIL+zkIr8L/ZMWeuODjRFDczr3L2lL0QKmjja08YQ32uGaIjMmjrkUO0ze/FMBqe9Q7LggfHm7eo1fgug+Pmt1oGbvIgHlPKmCnmTBIPkzaMK6MVyOyL6JoSICEdlcjzScQ++uxu59En7d2GlPrSob0ZqnSgT5H7dvQG8IWtI3AkspAz+ZKHzIzFeiVwAhp3f6EdrrmsV9Hf8RQGA9FQKC7jkl/d3oIez2GFaEX6zGWzdK9SrQYUVsNSgzcOOiw/nwEeKXUBrJhKNmnCNIF5vt/QJXz5OanI39ckhdewcYD39AawtjjJVlrqWAnigr6CoVQ2wYeE498VRwoH8cVBNZ8vBo+fGCSrYPgGGgjRSCYZhmOhvXCyVfSYZLTIFq/aLkAgEwjAZgNNJKNm7lugETdIyDIS+op6nUV8QaqF5Fh4grLydiMjHGIzphsm5oMP1ofgEd0i+WMChbAZTudtm/ccaqulWZsfhW5a1zFa8MoH5juk5oeT7j5MngbTXLG0KX+WiTLX8oW8cqzdET91nj6DjT+V1nfwkwrDrcavMe8J+C/FxOoUI2WH+JsEMToUJ3wTLhSFMPjc+oNUojpv70kn/uXIUn4sHbg0sseZleOzvqGuEX0XLyGEYE2V8wEnhX65Jrb/FNh9YzXi7jNG2+VyHAWiTHqUnpC
 /rzJNFwF
 YpH6W4OEeaMRRQhchJQJQgUm+RUO30bZgXou3qNb6ZzQVmlZp0/rSVEVDiLKYI/dv9JIzfL9N/95IXOCmW4tp86m/8X4P7DszzfZ5HLVrYSwkCi2ykIFfNkuPKBZOMEpExweTm3qu0g0qE4zDaCh4vMs3qnhG8W+fX/L8BRkVqqaPofH7xEL1DVz+x3iUck1px03PO2Qh1G6Y/nVlx3o5gSftfRJ4zIlgNfHvuHTX/RyXSl3n+2IKw/CAkfAing+WwAsQCm2B4XhQhkNwti/lK0lc2onXmn5uGot9OYZmpf07TKhES9HIf43gJv7A3CN7bYSZcObrUtRMxsKHhvuO802F6c3gwfyIJ2bfCjSMZ/e4Zz5j+PA7k8yf7mgTaHRVa0sIGLIUTjpVbWFeodeRCAvb0ss+VtA8VI3IL2RkiCVyW1yW+VvakVWbTadNkZHaWy03klBDOOpW5J7vy/RponbzveS+ThGkDpXfPzImcnDsC4YU4zkTIy09J1KR4OTLK7UIImUWSKi1u/3z9xFvxWH/dghThG4WwiGDavl2Kn8zscUVepnHuu4ZKILe/DUSymVmOFny7sjyK5yTSultFgXu7k3ntaFpmKLTsOKx+XbkMLabf1ThGpcwqEi1bgD89l4acslTgShE/OS+PcSnJZ1IPTJEE6G+64cNT5SfKhvsZm5B7Gyuk5oS9cPFf+nr9eeRX4Rk+jdacrY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 12:22=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Mon, Dec 7, 2026 at 7:03=E2=80=AFPM Alexandre Ghiti <alexghiti@meta.co=
m> wrote:
> >
> > Hi Kairui,
> >
> > On Thu, Dec 3, 2026 at 5:32=E2=80=AFPM Kairui Song <ryncsn@gmail.com> w=
rote:
> > >
> > > >
> > > On Wed, Dec 2, 2026 at 1:58=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr=
> wrote:
> > > >
> > > > When an anonymous folio is reclaimed, workingset_eviction() stores =
a
> > > > "shadow" (the eviction cookie) in the swap slot so that a later swa=
p-in
> > > > can be recognised as a refault and, if the refault distance is shor=
t
> > > > enough, the page can be re-activated. This is how anon workingset/r=
efault
> > > > detection has worked since commit aae466b0052e ("mm/swap: implement
> > > > workingset detection for anonymous LRU").
> > > >
> > > > zswap writeback breaks this in two independent ways:
> > > >
> > > >   - Over-count at writeback: the shrinker allocates a buffer folio =
in the
> > > >     swap cache, and the allocation path counts that folio as a refa=
ult.
> > > >
> > > >   - Lost eviction cookie at reclaim: adding the buffer to the swap =
cache
> > > >     overwrites the slot's shadow, so the original cookie is lost; w=
hen the
> > > >     buffer folio is finally reclaimed a fresh, inaccurate cookie is=
 minted
> > > >     in its place.
> > > >
> > > > This series preserves the shadow within zswap itself, without any n=
ew
> > > > swap-table or swap-slot state. At writeback, instead of erasing the=
 freed
> > > > zswap entry, the captured shadow is parked in the zswap tree in its=
 place,
> > > > so it outlives the writeback buffer folio.
> > > >
> > > > Finally, the refault evaluation is moved out of the swap-cache allo=
cator
> > > > into the swap-in callers, so allocating the writeback buffer is no =
longer
> > > > miscounted as a refault.
> > > >
> > > > Results
> > > > -------
> > > >
> > > > Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup=
 sized
> > > > so the dataset and InnoDB buffer pool both overcommit it, with the =
zswap
> > > > shrinker on so entries are continuously written back to an NVMe swa=
p
> > > > device (classic LRU; MGLRU off). Anon workingset counters over each=
 run,
> > > > baseline vs this series, mean +/- stddev over 6 and 8 runs (runs wh=
ere
> > > > mysqld aborted, which happened on both kernels, are left out):
> > > >
> > > >   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M =
  -29%
> > > >   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M =
  -71%
> > > >   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k =
  -79%
> > > >
> > > > Normalised per transaction, the reduction is -34%/-73%/-80%, while =
the
> > > > swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so=
 the
> > > > reduction is not from doing less work. The run-to-run variance of t=
hese
> > > > counters drops as well.
> > > >
> > > > Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- =
94,
> > > > within the run-to-run variance.
> > > >
> > >
> > > Hello Alexandre,
> > >
> > > Sorry I joined the discussion late again :P. was busy with a few othe=
r
> > > things. But as I took a look, this one is really not just a zswap pro=
blem.
> > >
> > > Swap readhead also suffers similiar problem
> >
> > Oh that's interesting, indeed swap readhead folios get "refaulted"
> > during readahead even before they are actually accessed. And if not
> > accessed at all, they get a new eviction cookie when reclaimed.
> >
> > But then it's all about what the cookie means: is it the time of last
> > eviction from memory? Or last access?
>
> It's called refault distane so, refault -> reaccess, I think... And
> readahead doesn't mean the folio is really used or useful.
>
> Same for MGLRU, the refs count means accessed. And I did see
> performance gain from the design I described below at that time.
>
> > > and about 3 years ago I
> > > tried to implemeted something like hold the shadow in page->index
> > > until the folio is added back to the VMA (actual fault) and it worked
> > > internally. Because when the folio is still in swap cache and being
> > > mappingless, it's folio->index is compeletly idle. And given the fact
> > > that folio->index is suppose to mean the offset in the mapping, when
> > > the folio is in swap cache mapping, it's offset is swap entry which i=
s
> > > in folio->private already, folio->index then can be used for somethin=
g
> > > else. IIRC that's not hard to implement, but it might be a bit ugly
> > > unless we find good definitions for helpers and structs and need some
> > > smart tricks to handle a few corner cases. We moved away from that
> > > during the rebase because the gain was trivial for ZRAM, and since we
> > > mostly use ZRAM, we tried pushing that upstream, but it's very
> > > outdated. But will something like that work better? And maybe we can
> > > work on a similar approach? So we can reuse it for both ZSWAP / commo=
n
> > > SWAP readahead.
> >
> > So I implemented this solution and I have to admit that it's much
> > cleaner, requiring fewer zswap additions and less zswap-specific code
> > inside core mm.
> >
> > I can send an RFC and take the temperature if you want.
>
> Thanks! My only concern is that if people think it's a "abuse" of
> folio info, we may do some discussion and RFC on that to figure out if
> there is a cleaner way to do it I think :)

I like the folio->index idea. It's fairly generalizable to other
backend transfer mechanism in the future too.

Can we give it a shot before rearchitecting zswap :)

