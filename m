Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3AC5606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 17:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDWrYr3g
Received: by kanga.kvack.org (Postfix)
	id CB0BD6B05B0; Sun, 29 Nov 2026 12:25:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C61286B05B1; Sun, 29 Nov 2026 12:25:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B28CE6B05B2; Sun, 29 Nov 2026 12:25:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 17FF16B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:25:53 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 84E5114086C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:25:52 +0000 (UTC)
X-FDA: 85488834144.08.DCAC409
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8ED744000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:25:50 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZDWrYr3g;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795973150;
	b=MpJTSL33T3eCdT24ZG41bhE16y4I7AIWwbeFUac8rmYy8BAIUn549ntvQZ4liCKGG9bzc7
	915FuJX5tKvCC5905M12gv/N3Jo8ICwYrFgalVnHHwryI3ld87SQwpWgg+YGfe8pMTYByR
	nocHU3zg51QmTwOYy85GlYGmZxsxSY8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795973150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
	b=43vfgo1FPfhTv4pTTF+ZnDxWAjnua0p2tyVDBUiqw8kWtGUPVVpiPBGBu1NJUXov6ZU67A
	D7pspfvQ3CzDKrHvgrDz6s5YAdSLQIUifc+7mo8xkZHW/Xbi2TBDbH04+Vzh6lB+jHdCo8
	OXR84NX3NygGpepSjxS5VU7O4x1j06A=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZDWrYr3g;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so1810629166b.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:25:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795973149; cv=none;
        d=google.com; s=arc-20260327;
        b=KiwG2QyOd3qCZuDEgYJJ61R13pJfFAVlHKyLRgaITtCi1a8fA7vXDZCJMZo9rA9zXF
         Dy0ytIl5/kFZu4p/YaSbxGPtUMPG5j6PL3hfSFo1uBIHiB+ORyOJA6IyJuVVceo4Ia3l
         aAO1hFfw0dP+TayebwwUEeNF5xNDlRtvMlMB+Nkc6SxqeAfshZAKephaX4xBZqY8cWGp
         3vnPQeYSHJdcJb1qAFQgwAfUv+mVdTQ3i8i/tnRWU1udgUkuFvHj1u56tumnDBYRZbmh
         2ESYR5a8ah8eH1tN+j0u0d4S57x5L5HpVxlHajn4PTolERv8A1AIFeXw6fIcoHUlnZDw
         JQ4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
        fh=iKZj8NzjdsdrkWGWMtY+MBb89RUVgqmo4H7Ng28r/cI=;
        b=HDPyPkI32dA66NKXHDjnCbh5QTHDJX8pTj+pVI7pN8toNuzZXMZofODXVIflIYdUBI
         X6tW97dS26BSJfRn1DNVNulc8Xhd5arxU6p6hH38sdEzaTsEO5oUmb6K8sREHumf81El
         gQ+HSPKOBZYEKzde3f5PqRUOhRBhe9UW0WNEyzQV80ApaXT9WKzIbyDG1X+VX/L394hI
         pu5aDIaytRxTmTaWijjP0sj4nZnNTxo4hvf02qY9In8BcBvqV1FhSGvZlffWhEzYxBaw
         m0LiuTGOMH5HQzd/8Evw4JwNI73IkcoOAkLFa5WCD+mAUw7YzBLT1piul+gOG29l9672
         1Oow==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795973149; x=1796577949; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
        b=ZDWrYr3gKykJpWPFw23bPL+CwwFU+E3qCgjeiX2jOmhVn+EaSxWj4BADwh1nYlsbDB
         vWD6mn4ab2r4Rihp1dg+YzXZZhjWLjJES3aSAZh+mXsJSm2nL50dnE9G9Zennz6CEYGe
         wXWsV8ww1GDJUvjJgo7jr+bkvZ9LYnNIftyTbDAEywXshc+BrqZU/HKQSuJtr3D+T8Eq
         ZpnmDFPNGIRZBkEqiHhTca5UOOkQcKtKMhbwORcOb9yPOmbK2b4A1GmKV1TXz90LP87n
         LXjJMTnJReebQGuWb6SliTYjxqAjXzwaU6R1fBeLFUWj2wHmRhDAgLcRtQE9AYWDvbhL
         jEIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795973149; x=1796577949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
        b=QxEo4MYmZUzDNBr4k8RXqIoOebVtjw68bQ2uuStMsNFViuJHoJS/YzA34PPli3ibdb
         K6jbCXma/RXwsQgbA6BpjDXfYsTzmgKVQ02kpqYmnK2842VKqBiHcmtk6tL4bioH8UK5
         zVnCUVrDZogjQJd1AoxDHcp5VBxSgEbKLijvnU9qQJn8MkasJg3FX7L02d7jtJvA897i
         GaSTjHcyNqMfD1z4Zr8GmEHbLuHHzLD+KnDlNbxStZ6/L9RyX40MsLkpfSVr3QiDtdUn
         MYyMNdFA9M5HdJZlOmReF+PtCKuzBHFTtqU6H4Ve1zAsy6EpBmbWP/UyjGO1eufCE9eI
         UJDg==
X-Forwarded-Encrypted: i=1; AL+hErHcVP5fIul3Loee5WaaTv7LIm28xBQy94NRIJRExgP6pa6aWG+d97hdMdI8iam07ihm1P02WW8cyQ==@kvack.org
X-Gm-Message-State: APuU4Z9f/sLFJToE62Tz/KcYXooMuM940mCCTmsmeyVhprYikS1Wm2mp
	OuPpzVN+5NcDlK2cxZlyOQTwponiPXju4NJmZlsGP+KID82Ihk0grYIRf0qptA08PZH5KtgYezv
	ye9VE625veelOzZKSVQFSJW026RefUHk=
X-Gm-Gg: AZFdTZfRFrzM8qRrmnnqUSF0TanqGX21/oq76d1NyH6CH94G3aY1nRzklbX66yguJDF
	segb2GVpTIB3fvFEdQ/zmbdGL3frUatk05DPCt2AaYOOjDFybvjmtJ6H0MJG0XZ2nkchTJHDS8g
	gH7MBphPQCuLFArnbnil1sMO+lgY4RVTG66MPkNjNGZyODCY1wXho0AAJC4rUUT3RzFRQNMZzXm
	tB66EudPJDIACOYwnkTzIbvaWupe9JqipBYouanfeYwilSMZIVEeSCfaPuhZaEXl+1mYP63sN/e
	ucAAPaalSHr21Hib1UiqDNFgzZPz9KiAWTH376meNR6UHZKX4qMnde1JF1pSRgUCOqUvUhiHA/k
	iZMAngZnfOa616YhO/01hurAixfo77Lz33wzmjA6iFVUj1xCner+AHjznIECTcQvAmcW2pFes5L
	j4WZkoHCfFXe3RAx0K
X-Received: by 2002:a17:907:8745:b0:c2e:7fe7:2898 with SMTP id
 a640c23a62f3a-c513a82fa27mr2272432166b.12.1795973149045; Sun, 29 Nov 2026
 09:25:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
In-Reply-To: <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 01:25:12 +0800
X-Gm-Features: Aa3M54qTZ90ox8-Vzz8q6tqquBl-YHIcCJJs6R4KWXbxoXsCrGlTI4k6IPahK3E
Message-ID: <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Nhat Pham <nphamcs@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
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
X-Rspamd-Queue-Id: 8ED744000C
X-Stat-Signature: d16gx3uxm3x767incsfsj6r6de9o97ox
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795973150-202523
X-HE-Meta: U2FsdGVkX1+hkkpsuBpQkkoGy2K2kQGmokoqXDbSp/A2ukH8sASIYZGKAxMNbVc++/xJkWBfXzqLmOBcM+44yuHp2YeL/5/D7WgimSCEGkwc2fiJo9BWlABHeVuTIKUHDtDAInAEuzSjVhao/0ktpdHJCZMvvaGGMrmIiTLX+XpA8cGVxD6Hkuu2P7+AgoUnsjPSaoRfh2wejSqx0sk+cuXTYTIIrYQlImDXAqp+rfMFAAXXjmh4z+YumYUSIo22Y0w6RqhM4O3WGU1vFzlhS/GUHGWv4bQzc9nfCgG8iDzK1lz0eUCUS7tgdRyfzVfkwDmrDvBLwwV9IwVShd8uZiPTARA8DJv11tqBqFnfZXld4Ct5uu4u9+uN3u/Ld1/+KofxQcYEQtiq2UQW74p3beOTin9XecwXkn81hZsJJGRaglh3fskOIzv8iS1gk6etOZaPnj/mYbI4w5rpe7N+Vtw/sqx7E/Z/+1ahrWInU0bSui51LxGxou45itdsTHlfnIBvhZRWc5I5AjRTGRVUFnIAoo9unoiUyTIaMf3unK5OP1laFfH0HPK61W4bqT/Xm8fUjTo6C5geOON2y4LLF1MGUWFa6J8HTD+CwcKuySj+Neu9A+Ttme+Mi3/jlE1OIuL1+TsdJfxCfeDfW1WBS0IeH8Z0XVQreiltt+HQrBskTU+88N97OKf6hsF0pmuZupMOY+GV27DGcrlDb402vMF4o7zjXg3LEaJMtL09n2UVsMMfsuA9df14SE7kwmZG6sTHujg7ZP4OI+58olH3OCjTCtoQToj4K+81H78LHV4WUe463I50iwwMsmuoS7wm1nECKXKwng+qgPJL9wgP1ezb7CoGIE3k9E8TFKlvjMyS5BsdjWQJVgExRQG1GzWsxia9ZpJFq2KNe4lJ/Q0rlymEdZWfqlT+O9lGmmbgHHqm/TU31yId6WyR4k3Nzvr3vT11D+Vm9DHSozGQDzZ
 5wzgxGhu
 j4dyeljn8qQ/JVBmUcF+0hlYIqVO+wzRyeNKrR+wKlyFo3MSh+OxVSv7MHwzevd9eDrfzWKbAPedk7CHmt2zw/Dncs4iCTilPERW98QMFweLqpPWL+vJscrtIq1Lbg5a96nyY7A19rG7VrV5P4sNaBHnP7EbBanhZoFOr+rU7+YYZj7AhdgGhhszv+8a14iCbwDi2EB+UuxjmQ404jvJ3cxGaqhTjV7iNduxkGDFHuslftPpV/r/hHcoWJK0brEBURtdlbvSe1b3wt8WrHStU/GezDxsxLCE2x6GaHfeKRK7DK31tksQGFZMBynjoUfBGwsd9VTVXyHNxDUvo1oRUIXk5k8nq65jeSgU3i4zq5N7U20Wy+4lNC7eCM4CrxttDRU6XEMp9htnroa6etQFL1XSdsXx+J+lB5CiXvo1Jlm5VG81QyS2KWNP+6CJ5Npnq7tyR3d4ZztR1zUqqYf9Ng6MPV6MGLtAIQQSiUYRDHdd3MQbCCFoW4DsRLqQtsBIIywDkXzl69WbQl4QO+p8pyDh+khlXz8ZhTdD0aXQQHwBrGtSalG5nYa35TsMw3U8T7BihqMdbbC1ofVUvxHkW33go30r0vP394dsDSSBMLqJrfIP5oODgA9ElQ+jw/FZyo+yxWNa23736Xlnll90xVCaV56wLYmA3dXwslIX5mUky5nEV1ogLI2Fi5ZmmfUMit3CS0Hqf4pwJP/RwSfJJGBgb1uHWXqh5R+/nOfIyfsj/3mQshNZZFnPAHKEvgoBvJCPST+W6xq+OljU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 1:30=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Wed, Nov 25, 2026 at 11:03=E2=80=AFPM Baoquan He <baoquan.he@linux.dev=
> wrote:
> >
> > On 11/22/26 at 08:31am, Nhat Pham wrote:
> > >   - Orthogonal use cases and concerns:
> > >     - Cgroup-level logical memory limits in cgroupv2 (memsw?) - swap
> > > developers will follow up with memcg maintainers.
> > >     - Static sizing: Define the host-sizing formula and decide whethe=
r
> > > another interface is needed.
> > >     - Swap tiering for cgroups: Explore backend selection when a
> > > concrete workload needs it.
> >
> > Youngjun's swap tier comes from concrete use case of his company, it's
> > been v11, he presented this in LSF and LPC.
> >
> > [RFC PATCH v11 0/4] mm/swap: priority-based swap tiers with per-cgroup =
selection
> > https://lore.kernel.org/all/20260916183437.2946306-1-youngjun.park@lge.=
com/T/#u
> >
> > This is xswap road map I shared with you when we discussed about workin=
g
> > together. I also mentioned swap tier in road map because Swap tier is a
> > very important feature we swap developers plan to add.
> >
> > https://lore.kernel.org/all/al8ohWshSSZ64AtT@MiWiFi-R3L-srv/
> >
> > I thought you had read them.
>
> I put this as "orthogonal" because I don't think swap tiering should
> block virtual swap development. It's probably the other way around -
> swap tiering makes a lot less sense without a virtual swap layer.
>
> If you want my opinions on swap tiering, you could search on lore :)
>
> https://lore.kernel.org/linux-mm/CAKEwX=3DO-_OZ8x0UC96a_k+0eZfAE+mWMWDdn6=
8uy1LHRq=3DJC0w@mail.gmail.com/
> https://lore.kernel.org/linux-mm/CAKEwX=3DN2XcMHN1jatppOk6wnmz-Shab5XMtTt=
zgYOzRvU_6YFw@mail.gmail.com/
> https://lore.kernel.org/all/CAKEwX=3DNfSy0XiD_UMsDOHGCwpE7sYmBmhV4Y9vk_cb=
nnr6J6PQ@mail.gmail.com/
> https://lore.kernel.org/all/CAKEwX=3DNfSy0XiD_UMsDOHGCwpE7sYmBmhV4Y9vk_cb=
nnr6J6PQ@mail.gmail.com/
>
> I did review Youngjun's code, pointing out some deficiencies we needed
> to fix eventually, but I did not nack anything.
>
> The problem with that series is that the memcg maintainers are not
> satisfied with the proposed interface, and the lack of writeback
> support (i.e data transfer between tier).
>
> I also raised a similar concern in one of those comments. And it's not
> just a nice-to-have either. We can get into LRU inversion scenario
> because of it.
>
> FWIW, virtual swap IS a step to resolve that problem. It provides an
> indirection layer that allow you to change the backend without having
> to do PT walk to update the backend, or repeating the logic at every
> backend level. The "V" in VFS, so to speak.
>
> Similar with the other items on the list - memsw for e.g. I made a
> best effort attempt at least to make vswap work with memsw, but memsw
> in cgroupv2 is its own conversation.
>
> >
> > I don't know why I couldn't join meeting last time, I tried at 8:05am a=
t
> > my side, kept waiting for people to approve me until 8:30am I was
> > added. Not sure if you guys also talked about this.
>
> Hmm maybe I missed that notifications? Apologies if that's the case -
> I do remember letting you in but I wasn't sure at which time. But you
> were eventually in right? I remember you commenting on some
> overcommiting stuff.

TBH It's unfortunate that Baoquan missed about half of the meeting :(
, a lot of shared context was lost there. We can have another sync to
get everyone back on the same page.

On the tiering topic, we've recently seen an increasing growing demand
for swap tiering, due to LLM sandboxes. This is fairly new to me too,
I mean the underlying tech stack itself is nothing new, but the
requirements are quite different, and tiering fits really well there.

I do hope we can collaborate better on this.

