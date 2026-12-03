Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6464C606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXRT1sl9
Received: by kanga.kvack.org (Postfix)
	id 6A6786B05B7; Thu,  3 Dec 2026 06:14:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 658406B05B8; Thu,  3 Dec 2026 06:14:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51F356B05B9; Thu,  3 Dec 2026 06:14:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 29A856B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:14:26 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8B74EA05F4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:14:24 +0000 (UTC)
X-FDA: 85502413248.24.12E27B8
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8EC5C1A000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:14:22 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eXRT1sl9;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf19.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.45 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796296462;
	b=H3Ucl0TMV+y/bCs4RoTkq3ETFsTMBeF1B4yxY7OcRJLIWVJXx/96UyFjGhBdoo90aY1xxb
	E1rQdPCJMyU8vvIhyaQNF08q0H7/oJAL5gov45pd55XSE6emVYnqM9DliJj3aNyAQ0d/VD
	Y6EnYzjK3TgD7vXUrOpD/McwgC5vAMU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796296462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pB4pkVLQNWazZUYENLV4N0+ALA0YC3h7uHX1V0SvbqQ=;
	b=cJgkX2FCWevnI192FeXhXZU/SOMNiJMwdMaRge0BI2K0HUPyyn6PCINVjQ5nHVePeAun6W
	hY4DzG6D+TcJLlVGm0LwUbOUitUC7eDNEVNKmnOSL48KoQW2eLus3TNSygOCHCYztjg2fV
	Ej2lB87FuCJFm+eJ7gc3d4B+9uNp+mA=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eXRT1sl9;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf19.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.45 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4322d310e7so1443779166b.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 03:14:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796296461; cv=none;
        d=google.com; s=arc-20260327;
        b=aH6raRspfUxjb/HvRdlFKA9EAFui5NNuBeVwZ2QT0vNPCKtUGk8ixvYdodK9WidEJT
         4bYV83Kjn60LZjszX3C7j49DRUuAgTyG6A8TpjjiNXb6aKmjJMY90lIxLu7VDD0a2iXh
         /bd4ryNVteglkAiTCfZOfpJNW/+i/D4bK31gkVBsPfinpjYup0xMOI/YB4ZyK/j/Cq69
         I8WlRMjS4QmFOPeOWnC0FE0QNbkoFktmW9Ms6SfadG2zuhpXO5fl+L8FW/mTuMvi/h8p
         NuiUb5IkfNa83Pm4hYEM4MI0hgidFS802wvDeq6PcQYQy6bDc0LTxpTVxK3iwFqNiH7g
         bSJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pB4pkVLQNWazZUYENLV4N0+ALA0YC3h7uHX1V0SvbqQ=;
        fh=O01nQqhxLCBpfauJq3j2I9cVqHMrwFb3ElK1hu3PfNk=;
        b=ZOCydnITLF9f1J3NKlBvO2uh9BkG3eVLargm/o72xbIeXn9gJL4ZoH/4rxXjtSgXDQ
         WNNWluyrRWVdFkPOM38pVgbURwEIGTepXjCu6MrSRPKU8m7Wqw9TBf8tl8R4cVafrqty
         l7I7WUH44BxQifq4702HOiMN4C7FeSvANN4lY+gls++CcKOc6sq+hntukzddhWIIGewl
         fe9hvhkNDnqYTKJTlYxDV499ECZZk4BzHbjfs9T2pfgBk9FsYAkfKIe8dkanqSRWX+nm
         pGRSe3NLwk3nbebebABFL93Sn9EsNXxhVaNevzVDQICe+VpoEkSv7EXtVZqMBA9ntFAp
         hV8A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296461; x=1796901261; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pB4pkVLQNWazZUYENLV4N0+ALA0YC3h7uHX1V0SvbqQ=;
        b=eXRT1sl9VG3Ab8QKA6fwTl+UQ30lZeDZb61kov5lzb3MqxzDJy2z6N5gvGOQFiYx+y
         8UZ4ABW1bmrLtpUbfvnw7JAgpYbu+suAXO5C4XChMhWm0fArnJKfQilGlzL3bljAZXmX
         GItoKXZ/m+SRO9TWUjrudRzi2EqrG/6D0Y8Sx0AuLKRc61VQibdDKChyLz3+LXwC5JpB
         gjVKLrzTvS3vWCrmxfTZCicRHdMmBywgQ5u7rmed6QFVxwjczd3dPvRr6xQzoCQ6AN9T
         ayejLwxWp3QPX3rzkqha8KKb58Ht/r1iDU7V9DooDn2xp3qIN05MKzxWDuG/Az3UGoO6
         tXYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296461; x=1796901261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pB4pkVLQNWazZUYENLV4N0+ALA0YC3h7uHX1V0SvbqQ=;
        b=anah/XGn0NW04SAYbzCgZLlVySYCiKVocC9qBu93RrFWLZ6fGpjqwg9710s6rBhTNB
         1ZxP8soNd1x6pp7UujlE/RntvBiuZDFhZuVEd8X1H/v3WobUEjhjOsRjeGpUNaKLeTQk
         9jEsB7ESUZe6HZ2o13H7HYf2UT8VKI3tPCHjuJXkAfM9iBOe5b8bbjz/uptZaBKulX1/
         LYsZFLgFeUvnG0eyv7Zj6su2pOL7A/DxET1Yf1waXic+RbtjQIHYSMMR+4gf1bZQI0pA
         +ol1fWNlOTYXKbZpaBs/eHNcq10jJ4xTyd1AUUgkny3n3i8+od2Z+gTzc29qfKi3mySp
         0UVA==
X-Gm-Message-State: APuU4Z+KpUGwZUDicAHEVE5ktqiMoH89GrZ6eqTsnIZGySuDIi073Z+e
	vpquStCENrnCWFoNoQRtW37hI271TpRgokHZ5vW642y7lKEfbSs8/1AuWjp+C5onsCqNMs6hipp
	+AO9yEkeDkF+N5Os1TBWsVV5T0nXVK+w=
X-Gm-Gg: AZFdTZd6s3zqsS3hCoUo6yHQoVcXSBQ7SGDqP+Tr9iI3zTYN0nQ21WAlB5Jjai5/OSQ
	ub20p3q/4EvpDiU58DOEbilPaX4Nh/NriwtYIUhvXUyLpp7PgKiR3Nqvh6eOPRa/2siBHnxr1ZZ
	UGqgXeefaIT5l7RyevqilY0qC8lv6jPZTQ1ysxzEmsAfIAksHR9iPaAxr2bfszviAbfiY1P7F+o
	R4ZcENDJUsfxJT4AyRkvXwxx5uPbjRsmIpxC8kkoV1XWOt+/RIQYeI3L+K2j7NGlr+a1dyh+kK5
	+m5r7+ZDHhXMzPyG+dNInsgeRAEXlD20WKfeHzzm3Eu9Zj9jLTr4PkMW/whXKax4t/7fnXFJdFT
	tYMBKfpjeCzRGaPVm5o2fRlosXjj3x4evaS/8QAVsYQW+uVky0A6NvDLTvudtIqx2bkPVvIffin
	f6I7tWI7MgZpJjN5v3
X-Received: by 2002:a17:906:1310:b0:c31:8984:7fad with SMTP id
 a640c23a62f3a-c513a999e32mr2797200166b.15.1796296460704; Thu, 03 Dec 2026
 03:14:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org>
 <aw-9rUJdAUxHUOG1@KASONG-MC4> <20261202152744.180bf9f8e34d55a88868f3be@linux-foundation.org>
In-Reply-To: <20261202152744.180bf9f8e34d55a88868f3be@linux-foundation.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Thu, 3 Dec 2026 19:13:43 +0800
X-Gm-Features: Aa3M54p6mwIvxokFplqCLjemEdrh93-ZTIUNgdrpvJhS0pOsJru28KQoXNDTboE
Message-ID: <CAMgjq7Deg+VT8SuGArC-BFF43E2_tKbrvsf=pbdaJBR3RAqp8Q@mail.gmail.com>
Subject: Re: [PATCH v7 00/19] mm/mglru: frequency guided promotion (MGLRU-FG)
 and flag cleanup
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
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
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 8EC5C1A000D
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: 7j8xzm1dm7qxc3z5o7arew3o1ogoyuq7
X-HE-Tag: 1796296462-217307
X-HE-Meta: U2FsdGVkX19fVsVS8kgKiMRTUe7ulnw7cluHJWfSYjsySaqhe29ho1XXANqS80n3JcitFX7S0e8cifPKUbzCmREciV51r1ClRzBZH7HHd8tBzCkWR/QzJ+z7Hwu4dn+ikBhIOZr9czMrunvzm4vTcURMEI83ZVcomEsqfjavxl3mnqCxlSZs2PlFp6urdLgERku+jt9Ndr9XOaLaqkb8VNfDPPja9Bko+XfN7YosIsmqNOPzBB9koX9LvpSY+BN3QYRSgBJ5Hwi/ZHyFal9m3AlF7BUdQuChFbVChuBvu1txw2Okady0tVcZuBo833iA1AmcB2loLNG+F4JX5h/3AlqqRWIT0zPcZWwOPAyt2haTU70SLpW6vtMhOEWsyYgnsxyKa5vFUvPgv5BY3ZVORz3mLjX9IWa7FRAToY5XrfAF/vXmhimeKTO/6FlFFyXnWMlx36QUQNZPjJk8Vo58sv58+zJEOJeY+mDpc7fAe7cKRVH1HXu5Xsu07LVpSNHu5P+pMVvpS05l/2ouCXVENLawnktmy1ugEDHtzLtpzCaESdSl/RpSJkIioTv33jk6kKFRa6GKDS9WcuKaHM+Q3KuZa77kfoJgeu0uCgUTSxWwYmGABRRjL1+4X43urGTxCZ0vH57Er1aAAYSIwKREfp/ZnS4D3n5QWR7VhTy8423inT0vYis6xbENIAQr+3T/zbV4ANC91igvWtDwmFMLi+Yx/8HYtvEjYox5l5ogclh9DAh175sQo3USnKNSwSdrEXY41522w+IJK7EuCCWH3s3kvKk6RlWJDSdulp2yL7DjV+to6lvTZRKjpkLgf8OWdgPN/fAx64/MMy9OJptWFCmqWYCBhk+rJhZ6aWZf6lA8yzh2NPjsdsOMLamU7s5nD+mZRKg+Ns4jCfAU9ecH1yCFv9mXa1Ac3hpdsuuL7zF/k22+tg71oeVaYrrY49OJoHljWiHXuEGb/wkl3v3
 +gNUUOBK
 4heu2vS38pZ/l+x+HUkkPs81IgEf16TrlJKJJceZ63hQ43uQV6lmzbqi0wS7dZ8nH8SJSCcaJCESICI8LB5gd78ywVa4J1qTknG6g2g37G2t6wQjJrqQiMZH+wNEOg6JhFVoDxxPV9zJztwF6jK5Gjgfln+cwKbYXu+Q+2zqzV2udLYqPmjgGnVwbovVBHRJ9VLOL/8J2VUcqwp6YH9dBbci+amanwhCU/UK4CdL9mVdYsPxcnIDpUUlBxue1SpL0AVKre/gsY+Fhxpl6SdOJKkqK88FCTDZY7wYCHBIg5EXP7JQgpfHk7E4/hnHc1Grhrd2gh+oJBhkeH5HDE5n6JvhdQSNDG8Nf546xn46R1/+TpaDiMkJmzCywH94ZfoEMS6sQzq2xoHP4NDDRhz+Otz4aiUjHK9/8kT10jaLBIIq0U2ugtrhL/z7uOtU/3NJPkawmMRNUI3AzOjo6ni4Itu2P64eW44sswZFbf1IBIoqn+N1qjAgcS4shZs0YJWiALLsuRw3oUwXnMAOTSWKrkFehYb5RWOlHbcNtTwc4eXJIv9T0/TEO1Xe4KbhEER7+bxcdjgr97tBvfLxvBIUjj8Lqtczo/pdOa5YeiLadeqq2VBX/6cpTFXAPMVDD1DAq9/LeI6WfFXA1rdF5O6ZwYVHGo6QGjD6YXoV+8M/+XeIz0/KCjRC33w0RmqY3zRAjOWwrfSayE6xajhoV+mlezPmcbZlV9L2C7zNm5q1LrWF8zJeqf8plNUBz9LDSiNTMWmgpgcbujQ7IuTNM99x8Owq07FE+a+R1gx7Q3TbMP4aDiwc7c2P68uwojHjZ9tHwZ1/BtNR0bcsqNRUpxkgya9s0dDs0NZzimfBOo/ZG8yauge6/7+AJCmNUhw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 7:27=E2=80=AFAM Andrew Morton <akpm@linux-foundation=
.org> wrote:
>
> On Thu, 3 Dec 2026 01:25:14 +0800 Kairui Song <ryncsn@gmail.com> wrote:
>
> > On Tue, Dec 01, 2026 at 07:22:18PM +0800, Andrew Morton wrote:
> > > On Wed, 02 Dec 2026 04:18:40 +0800 Kairui Song <kasong@tencent.com> w=
rote:
> > >
> > > > This series implements MGLRU-FG following the idea proposed at LSF/=
MM/BPF
> > > > this year [1], based on current mm-new. Depending on the workload, =
it
> > > > improves the performance or reduces IO by roughly 10% to over 50%,
> > > > fixes multiple long-standing issues with MGLRU metrics, and drops o=
ne
> > > > page flag.
> > > >
> > >
> > > I gave this a 2-hour workout on 64 vCPU QEMU.  Everything checks out.
> > > It might have found one thing:
> > >
> > > : The test gives a 128 MiB cgroup a 4 MiB file that it reads repeated=
ly
> > > : and a 512 MiB file whose reads force reclaim.  The 4 MiB file is th=
e
> > > : hotset: 1,024 pages we expect to survive the cold-file scans.
> > > :
> > > : With three hot-file reads per scan, the kernel before the series (A=
)
> > > : kept all 1,024 pages after warmup.  The 19-patch kernel (B) sometim=
es
> > > : evicted every one: in 6 of 10 cycles in one run and 3 of 10 in anot=
her.
> > > : Reading the hot file then took about 2.4-3.2 ms on B versus about 1=
.3
> > > : ms on A.  B also scanned more pages.
> > > :
> > > : The result depends on access rate: with one hot-file read per scan,=
 B
> > > : kept the pages and A mostly lost them.  So the series helped one
> > > : workload but regressed this more frequently read one.  The trace po=
ints
> > > : to hot pages being selected for eviction, but the run did not estab=
lish
> > > : a safe correction or isolate which of the 19 patches causes it.
> >
> > Ah I see, this is the typical hot cache pollution vs code cache
> > pollution issue. Here it's trying to fit 512MB + 4MB in a 128MB
> > cgroup, so clearly it won't fit and if the 512MB is the cold part,
> > it will turns the memcg LRU over about 4 times.
> >
> > Still TLDR (as LRU related things are always complex to explain):
> > It's a trade off and I consider it a good one, and the problem will
> > be fully covered by refault distance with no regression.
> >
> > I'm not sure how the agent actually conducted it, and maybe in the test
> > env LRU_REFS_WIDTH is shrunk?
>
> I asked.  I'm just playing middle-man here ;)
>
> : The test used the v7 patch's one-bit LRU_REFS_WIDTH.  It was not
> ; reduced further by the guest configuration.  The 512 MiB file was read
> : once per cycle, so I agree it became a repeatedly refaulted set rather
> : than a cold scan.
>
> >
> > See this table which I collected from my VM (30 rounds):
> >
> > setup    | 512M warm + 4M hot (3 reads)        | 64M hot (3 reads) -> 7=
2M hot (loop)
> > baseline | keeps the 4M (27/30)                | keeps 64M, FAILS to ca=
che 72M (fd)
> > FG       | LOSES 4M (14/30) try cache the 512M | keeps 64M, fully cache=
s 72M
> > FG+RD    | keeps the 4M (30/30)                | keeps 64M, fully cache=
s 72M
> >
> > The 64+72 column is to demostrate the stall-LRU problem: 64M is scanned
> > 3 times, then it loops on the 72M set. Mainline over protects the old
> > 64M set, so the new 72M only gets 64M cached and thrashes every scan
> > (cost ~473ms per scan).  FG demotes the old set and caches 72M fully
> > (only 5-7ms per scan now). The stall LRU issue is harder to handler
> > as it could get stuck there forever.
> >
> > Clearly for the 512M / 4M case we should not try cache the 512M part at
> > all since it won't fit anyway. To solve that properly we can use refaul=
t
> > distance, which is described in the cover letter (refault distance
> > can help the workingset shift go faster too in some case, in this
> > case is can help to prevent invalid shift). This RD code is also
> > what I posted previously:
> >
> > https://lore.kernel.org/linux-mm/avd5bI-b9y1nKWw5@KASONG-MC4/
> >
> > Also results on Maxim case here:
> > https://lore.kernel.org/linux-mm/CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-B=
RrNM_bwsKPZnQ@mail.gmail.com/
> >
> > With the above refault distance adaption, FG + RD behaves better
> > in all rounds.
>
> The tested v7 series doesn't contain RD, and the May RFC may differ
> from what I tested.  Once that's ready I can redo some testing if
> that's useful.
>
> > > And it proposed a little GUP speedup:
> > >
> >
> > This one looks good to me, thanks!
>
> Cool, please do whatever you like with it.
> (are you sure that function should be inlined?  It's pretty large, has
> several callsites).

Seems not that large? Just 10 LOC ignoring the kdoc and the sanity
check. But right, we'd better change the __always_inline to plain
inline: it has 4 callsites, and the compiler is free to not inline it
if it decides that's better.

> I had it prepare and test a userspace repro for the possible issue
> which it reported.  Hopefully useful.
>
>
> : I reran the attached C program using the attached guest shell script in
> : fresh x86-64 QEMU guests (64 vCPUs, two NUMA nodes, 16 GiB). A ended
> : before the 19 MGLRU-FG v7 patches; B ended after all 19. Both used the
> : same effective .config, with later queue patches excluded. Each run
> : used ext4 files, a 4 MiB hot file read three times per cycle, a
> : 512 MiB file read once per cycle, and a 128 MiB memory cgroup.
> :
> : The A/B/B/A runs each completed ten cycles. After the first cycle,
> : both A runs retained all 1,024 hot pages after every large-file scan.
> : B retained none after six scans in its first run and four in its
> : second. Mean hot-file read time over cycles 1-9 was 1.52/1.53 ms on
> : A and 2.48/2.13 ms on B. B scanned 1.75 million pages per run,
> : versus 1.28 million on A. There were no OOM events. The shell script
> : and C source hashes matched in every guest, and all guests shut down.
> :
> : The whole v7 series again loses the hot file in this workload. The
> : 512 MiB file is reread each cycle, so its pages repeatedly refault.
> : This comparison does not identify an individual patch responsible or
> : test the proposed refault-distance changes.
>
>
> #!/usr/bin/env bash
> # Run as root in a disposable guest. Keep mglru-fg-hotset.c alongside thi=
s
> # script, or pass the C file as its sole argument. Reboot between A/B run=
s.
> set -e
>
> src=3D${1:-mglru-fg-hotset.c}
> cg=3D/sys/fs/cgroup/mglru-hotset
>
> cc -O2 -Wall -Wextra -o mglru-hotset "$src"
> dd if=3D/dev/zero of=3D/root/hot bs=3D1M count=3D4 conv=3Dfdatasync statu=
s=3Dnone
> dd if=3D/dev/zero of=3D/root/cold bs=3D1M count=3D512 conv=3Dfdatasync st=
atus=3Dnone
> sync
> echo 3 > /proc/sys/vm/drop_caches
> echo 0x0007 > /sys/kernel/mm/lru_gen/enabled
> cat /sys/kernel/mm/lru_gen/enabled
> mkdir "$cg"
> test -e "$cg/memory.max"
> echo 134217728 > "$cg/memory.max"
> sh -c 'echo $$ > "$1/cgroup.procs"; exec "$2" "$3" "$4"' \
>     sh "$cg" ./mglru-hotset /root/hot /root/cold
> cat "$cg/memory.events"
> grep -E '^(workingset_refault_file|pgscan|pgsteal|file) ' "$cg/memory.sta=
t"
> rmdir "$cg"
>
>
> /*
>  * MGLRU-FG hot-file eviction reproducer
>  *
>  * Compare A (without the 19 MGLRU-FG v7 patches) with B (all 19 patches)=
.
>  * Use the same effective kernel configuration and a fresh boot for each
>  * run. The reported case used a 64-vCPU, two-node, 16-GiB x86-64 guest;
>  * the 128-MiB memory cgroup, not guest RAM, provides the pressure.
>  *
>  * The companion run-mglru-fg-hotset.sh script performs all guest setup,
>  * runs this program, prints the cgroup counters and removes what it
>  * created. Put both files in one directory; inside each guest run:
>  *
>  *   chmod +x run-mglru-fg-hotset.sh
>  *   ./run-mglru-fg-hotset.sh | tee /root/hotset-run.log
>  *
>  * Run once per fresh boot in A/B/B/A order. The script does not build or
>  * select a kernel; boot the chosen A or B kernel before invoking it.
>  * These are the script's guest operations, shown here for inspection.
>  * Run the commands below as root inside each disposable guest. Use a
>  * disk-backed filesystem with at least 516 MiB free for the input files;
>  * /root on an ext4 guest root works. Do not put the files on tmpfs. The
>  * guest needs 4096-byte pages, cgroup v2 with its memory controller, and
>  * CONFIG_LRU_GEN=3Dy. Prepare the files outside the constrained cgroup.
>  * CONFIG_LRU_GEN_ENABLED need not be set: enable MGLRU at runtime below.
>  * Check the guest before running: the commands below must print cgroup2f=
s,
>  * 4096, memory, and at least 516 MiB of available disk space, respective=
ly.
>  *
>  *   stat -fc %T /sys/fs/cgroup
>  *   getconf PAGESIZE
>  *   grep -w memory /sys/fs/cgroup/cgroup.controllers
>  *   df -BM /root
>  *
>  * The memory controller must be enabled for children of the root cgroup:
>  * after mkdir below, check that "$cg/memory.max" exists. If it does not,
>  * enable +memory in the parent's cgroup.subtree_control in a guest with
>  * a suitable cgroup hierarchy, then recreate the child and check again.
>  * Stop if any prerequisite fails; an unbounded run is not comparable.
>  *
>  *   cc -O2 -Wall -Wextra -o mglru-fg-hotset mglru-fg-hotset.c
>  *   dd if=3D/dev/zero of=3D/root/hot bs=3D1M count=3D4 \
>  *      conv=3Dfdatasync status=3Dnone
>  *   dd if=3D/dev/zero of=3D/root/cold bs=3D1M count=3D512 \
>  *      conv=3Dfdatasync status=3Dnone
>  *   sync
>  *   echo 3 > /proc/sys/vm/drop_caches
>  *   echo 0x0007 > /sys/kernel/mm/lru_gen/enabled
>  *   cat /sys/kernel/mm/lru_gen/enabled
>  *   cg=3D/sys/fs/cgroup/mglru-hotset
>  *   mkdir "$cg"
>  *   test -e "$cg/memory.max"
>  *   echo 134217728 > "$cg/memory.max"
>  *   sh -c 'echo $$ > "$1/cgroup.procs"; exec "$2" "$3" "$4"' \
>  *      sh "$cg" ./mglru-fg-hotset /root/hot /root/cold
>  *   cat "$cg/memory.events"
>  *   grep -E '^(workingset_refault_file|pgscan|pgsteal|file) ' \
>  *      "$cg/memory.stat"
>  *   rmdir "$cg"
>  *
>  * The drop_caches command discards the guest's page cache, including
>  * unrelated cached files: run it only in the disposable guest. Verify
>  * that lru_gen/enabled reads back as 0x0007 and memory.events shows no
>  * oom or oom_kill. Create a fresh cgroup for each run. Repeat with fresh
>  * boots in A/B/B/A order to see whether results vary between runs.
>  * Check that each run prints exactly ten cycle lines and exits with 0;
>  * retain its source checksum, boot ID, output and cgroup counters. A
>  * missing controller, OOM kill, or failed read invalidates that run.
>  *
>  * Each cycle reads every page of the 4-MiB file three times with pread,
>  * reads every page of the 512-MiB file once, and uses mincore on a
>  * never-touched mapping of the hot file to count its cached pages. There
>  * are ten cycles. The 512-MiB file is reread on each cycle: later scans
>  * refault pages from this file, so it is not a one-time cold scan.
>  *
>  * hot_resident reports the hot pages present immediately after that
>  * cycle's large-file scan, out of 1024 possible pages. hot_ms measures
>  * the three hot-file reads BEFORE the large-file scan in that cycle.
>  * Eviction reported at the end of cycle N can therefore slow the hot
>  * reads in cycle N+1. The observed A runs retained 1024/1024 after
>  * warmup; B sometimes retained 0/1024. Compare paired run counts and
>  * timings, not one cycle alone. mincore observes page-cache residency;
>  * this program does not measure refault distance or establish why the
>  * pages were selected for eviction.
>  */
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <sys/mman.h>
> #include <sys/stat.h>
> #include <time.h>
> #include <unistd.h>
>
> enum { PAGE_BYTES =3D 4096, HOT_BYTES =3D 4 * 1024 * 1024,
>        COLD_BYTES =3D 512 * 1024 * 1024, CYCLES =3D 10 };
>
> static double seconds(void)
> {
>         struct timespec ts;
>
>         if (clock_gettime(CLOCK_MONOTONIC, &ts)) {
>                 perror("clock_gettime");
>                 exit(1);
>         }
>         return ts.tv_sec + ts.tv_nsec / 1e9;
> }
>
> static void read_pages(int fd, size_t bytes, int passes)
> {
>         char buf[PAGE_BYTES];
>
>         for (int pass =3D 0; pass < passes; pass++) {
>                 for (size_t offset =3D 0; offset < bytes; offset +=3D siz=
eof(buf)) {
>                         ssize_t n =3D pread(fd, buf, sizeof(buf), (off_t)=
offset);
>
>                         if (n !=3D sizeof(buf)) {
>                                 if (n < 0)
>                                         perror("pread");
>                                 else
>                                         fprintf(stderr, "short pread at o=
ffset %zu\n", offset);
>                                 exit(1);
>                         }
>                 }
>         }
> }
>
> static int open_file(const char *path, off_t min_size)
> {
>         struct stat st;
>         int fd =3D open(path, O_RDONLY);
>
>         if (fd < 0 || fstat(fd, &st)) {
>                 perror(path);
>                 exit(1);
>         }
>         if (!S_ISREG(st.st_mode) || st.st_size < min_size) {
>                 fprintf(stderr, "%s must be a regular file of at least %l=
ld bytes\n",
>                         path, (long long)min_size);
>                 exit(1);
>         }
>         return fd;
> }
>
> int main(int argc, char **argv)
> {
>         unsigned char present[HOT_BYTES / PAGE_BYTES];
>         double start, hot_ms, cold_ms;
>         void *mapping;
>         int hot, cold;
>
>         if (argc !=3D 3) {
>                 fprintf(stderr, "usage: %s HOT_FILE COLD_FILE\n", argv[0]=
);
>                 return 2;
>         }
>         if (sysconf(_SC_PAGESIZE) !=3D PAGE_BYTES) {
>                 fprintf(stderr, "this test needs 4096-byte pages\n");
>                 return 2;
>         }
>         hot =3D open_file(argv[1], HOT_BYTES);
>         cold =3D open_file(argv[2], COLD_BYTES);
>         mapping =3D mmap(NULL, HOT_BYTES, PROT_READ, MAP_SHARED, hot, 0);
>         if (mapping =3D=3D MAP_FAILED) {
>                 perror("mmap");
>                 return 1;
>         }
>         for (int cycle =3D 0; cycle < CYCLES; cycle++) {
>                 size_t resident =3D 0;
>
>                 start =3D seconds();
>                 read_pages(hot, HOT_BYTES, 3);
>                 hot_ms =3D (seconds() - start) * 1000;
>                 start =3D seconds();
>                 read_pages(cold, COLD_BYTES, 1);
>                 cold_ms =3D (seconds() - start) * 1000;
>                 if (mincore(mapping, HOT_BYTES, present)) {
>                         perror("mincore");
>                         return 1;
>                 }
>                 for (size_t i =3D 0; i < sizeof(present); i++)
>                         resident +=3D !!(present[i] & 1);
>                 printf("cycle=3D%d hot_ms=3D%.2f cold_ms=3D%.2f "
>                        "hot_resident=3D%zu/1024\n",
>                        cycle, hot_ms, cold_ms, resident);
>                 fflush(stdout);
>         }
>         munmap(mapping, HOT_BYTES);
>         close(cold);
>         close(hot);
>         return 0;
> }

Thanks, that's a neat reproducer. I tested the refault distance idea
with it, using the version I posted previously for Maxim's case:

  baseline: loses the hot set in 1/10 cycles
  FG:       loses the hot set in 4/10 cycles
  FG + RD:  never loses the hot set

Worth noting FG is just a bit too aggressive on workingset shift
here: the "cold" part is actually "warm" because of the shadow entries,
its pages are refaulted, not freshly accessed. So they get promoted.
With a genuinely cold scan (a fresh file every cycle by dropping shadow),
no LRU variant loses the hot set. And baseline suffers the LRU stall
issue.

I'll keep this covered too in the follow-ups.

