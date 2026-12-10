Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74E0A606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPh4WxjL
Received: by kanga.kvack.org (Postfix)
	id 26C336B0939; Thu, 10 Dec 2026 14:33:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F4826B093B; Thu, 10 Dec 2026 14:33:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BDBA6B093C; Thu, 10 Dec 2026 14:33:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C99076B0939
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:33:36 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3F582C0850
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:33:36 +0000 (UTC)
X-FDA: 85529072832.03.71D6402
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 415D14000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:33:34 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HPh4WxjL;
	spf=pass (imf17.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796931214;
	b=pXv3i4yCLcJ1uyMM2OAI32JEH2DVhzjoVuPbVRkAiE0PK0eiQEfK6ENoVHf7Q6OosMdcwB
	nh80H/Ab0Yrob1DvmmO9QjHPMIz2fINPJIbOdvMUzZHdiS0HYq4q7T5Ue55kkXMDfLDgf4
	8JbUDjcr6I1JGu9E+Inb0Uc9azsuUaQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796931214;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZcUjpPCNYzBxhF8+Eqe5hv8QXYCID8ZaPrSfQ7uGakc=;
	b=mZkAW0/SY1QnNRmTXh5lBxQ7T7bvr0eAm53oII6epGx0OECaptDlvailvec7ozg44iEtIr
	PpbE5YWniaL/WpxdkJNjeeb/jR14UAwtXrUPRABd9xi7TVI9GNnM1/oSL14Xs5Br+ohMsV
	l1PQmSPG9F4HSfOw8cfxTVPZXU5ngu4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HPh4WxjL;
	spf=pass (imf17.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 91C2146027
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:33:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791A51F00A04
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931212;
	bh=ZcUjpPCNYzBxhF8+Eqe5hv8QXYCID8ZaPrSfQ7uGakc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HPh4WxjLDX8IbKapG5AS46E+vq6sprbqPPpVDeQi61ZYboxFAD1a6QcedokU90Wr8
	 Kl9A/iJDP2HB3Q632tbY5lrEKasu1l3sdDyrydie0S7yMilYXuAFnvvNYFSP5kfb37
	 DpNiFZ7zzu40feVJyUAmpzokbN8ar+UMk/8uFpid+XcwZFXX/3c18HI2jXPYFoHDJd
	 YfgofNOqMKtN1JTWrNtmR8erR3dDUvT3T10lJ3I5mberLl3RyfFMBZkQkXw+ddLED7
	 HHVsE372ijX51HVecv1DLwil///EipJQPvZAP6yijyzB93l/59pFyGBNATMu2LBR1e
	 tlGhksXq/tJ4A==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c52640e8b95so39538766b.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:33:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFjNAHRpfZfvUFi3hRHjAkbp/No/IaU/W8zxaY6Mlew9InEFWKVcZ4BdnAMQoGasb3pEjwKVD9LVA==@kvack.org
X-Gm-Message-State: APuU4Z+pofBEAKO9Xdrf6DYUw21TfuKOTr54gsfb6fAWKWqmYyFZq449
	wdFfftxty8UByng+v1C6uyMvzmhuryKD0vigyseALJ4GkaykX+zSQdKRXOLxqOgU4brcONmtuaW
	MFOh/EhaZMWzXzZHKPYSHysTvr+F9DSg=
X-Received: by 2002:a17:907:7291:b0:c42:2d07:4c38 with SMTP id
 a640c23a62f3a-c55d1165e3bmr16059866b.26.1796931210783; Thu, 10 Dec 2026
 11:33:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin> <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka> <axrlo3Bt1EnMX7gN@gremlin> <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
 <axr09x_uHPbyGMqF@gremlin>
In-Reply-To: <axr09x_uHPbyGMqF@gremlin>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 11:33:17 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
X-Gm-Features: Aa3M54qv1H_jaoqQPr-3qg8-CfztGuGK4jkWokI0cPig3UVWuB2mOLA29V-lt0c
Message-ID: <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: o1hodf9xiqcihw4nc64sz9u7hjak7fra
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 415D14000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796931214-779973
X-HE-Meta: U2FsdGVkX18TLck4atLqfDUQ3PXNxYZ0XInSPklxUFc258NSV1DUZpt1OlySPh//PIg3FoF76EYY+MA8cf+LRssuPg0cyQPLi96F0gZ40n5CWxUzGZQRNzdMc0E6ipz74j3EaWUzMj4HTAQVKzz6arQpOsFcoee+QXeoq0k+yOcxYKOJ2soArX6fX4jZUcXXfKO5oniNqLqiS9dwZQU4+npByqhGOOzEXJrhRhdhk/zJLT+NaQ3zclCRBGX51+bIAPao42JqetAr9FVmNuUT9FwHghauUOaWnR6BNYdM3Yh512+znVva6JdY5LFIX+i86CAYvvOITa0BAm4r6gsCtCLzQoAUIhQRmLHog/Moz5xPjDBO58e7DtRX0wfe/L8IzJr12V7olCvycKfWn26kuxOvzNJPNkkd2qe1HfoYQayrRGTB37OvvKh1ofkkMbZEHrsqzzZu4cnlFVHvqqNylIfrDwPAQ0hpZwpl47gDS3fAMTbwvMBDPHsFQ27D/V0lRoHKw3a+Z0gZ9iD5uiHaF3nKIQ7owC5fmhFAJOOUfZ5ZhFhbQ08eI9Kg+jfYjAq7FMuXgh2wOmhtU5Hv1j2XvLvg6wSkF4uMyDJZxQoPO8OH1Qxoo4duX1tRA6/xI7j2Fc3uvxGLe37iu8r31jDlpNFZWSqot6een6pewEqnMgWhhWB5HsySczju+hAhlBOjlFMM6UeZR0Qk9kKh5I+roo/oQDLK4k4VieuGsk3umaZZ0erdoEbt3iFKAW3+VvyGdL51q5LAent64tUl0TUJcQw12zYf9a3IRXRCbSxSwkNRcTK2//SWo19jVEWCMhCH9EeI9/H8b3TBr8WdWC9Gp+FM3TbWiCcplaaZy1Dtzs9Jt3csclIwvVXOWBZr7CzGjSYZPlifrHRG7Map6Y6WJ/JqMipG9p3ENBUK3Vjc3QnHRhtFs+SUtqGZf4inzL2UxIrmNNzfWEU8ynvM2MP
 rPUoM/qk
 e9k4Itu3dVCxbAOaI/AlCu4qFsxn/ctJD0Sys7OeICUj4FU+jNprZKqHOTd4Xvog3wHE4h/iL7H+hR/eLs61nHERXpKVoMyHsQeYjeGcrMuccmudhaGMNwYVVgwXrmaspJos/iSe6XrsujngTbdh1ZIihAGUgSYCoV8OcKuA/KBX2BylXkYHmj3LTht9SRhAjBX7dFjcTQTI/I94snPFF8SSef7CO+s/2BP1dzOKk3xA/z1LVDp4ZVmPmqAIEsYF2P0ywf06NgsJGRFwLeHH+SnT/Or6FGOnyFP1Yit1wU0qJMevqF8eE289kPlTDmkBSnPk+RmxFHuWWdGuSSJe6qilctTXle64DmRLBHpCiIrtoCNhKqUiEIBtSpHg89gchzF/VFgQqudPFqjKP6Vv24coo4aa5RAh4TuALrFwlLD7gpzfB8qSGJU7YxWYlWNK3CCZnuO4IjGV9YC8RBn03PClgKsvrxCIW8OW8/LOgHeA+4Dj3fTID9DbUbNB/UmfiN2kRBIxPqBhxdpFtsOyRrsYrSvPHkf6ybLBiQ/DaFnvAHJZfGxBkQAXL/DhbtxLLjzUjI5QV+ZjP0pNoQPcQRodFZjZUccK/1zxw1oHrPps9Zak=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:26=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> On Thu, Dec 10, 2026 at 10:24:30AM -0800, Yosry Ahmed wrote:
> > > > That being said, I do back up Roman as a co-maintainer and I am not=
 a
> > > > huge fan of stats based nominations and more imporatantly
> > > > de-nominations. Stats might be good to start discussion but it shou=
ld be
> > > > a personal decision of anybody involved.
> > >
> > > The problem is, if it comes down to personal decision only, that's th=
e same
> > > as saying an M: entry is for life, and at that point it stops being
> > > meaningful.
> > >
> > > I think establishing that maintainers are at least minimally active d=
uring
> > > a year is a sensible minimum, and stats are the fairest way of doing =
that.
> > >
> > > And nothing prevents somebody who finds more bandwidth from being
> > > reinstated as maintainer in any case.
> >
> > FWIW, I agree with Michal here. We can certainly use stats to start a
> > discussion, but I don't think it should be the ultimate decider. It
> > should be the people maintaining/working in the area, who probably
> > have a lot more context about why certain people could be inactive.
> >
> > Yes, maintainers can be reinstated, but it might feel like an uphill
> > battle that isn't worth it for a lot of people. If someone has to step
> > away for a while and then have capacity again, it might be
> > discouraging (or just not worth it) to have to fight their way back.
> > It's easy to lose people this way.
> >
> > Not saying maintainers should be for life, but that people should talk
> > about it and decide, not solely based on the stats.
> >
> > Just my 2c.
>
> My feeling was that over a year you'd even out the totally understandable
> situations in which a maintainer might temporarily not be able to engage.
>
> However, thinking about it more, I think I was wrong to front-loaded thin=
gs
> here for 6 months (I was hoping to get a sort of rough trend that way).
>
> So I will send a v2 which considers only a year without the 6 month
> front-loading.
>
> I think in light of this in particular, that will leave Roman excluded fr=
om
> the series in any case, as it's clear that such an agreement does indeed
> exist between him and his co-maintainers.
>
> Again, to highlight, this is purely a statistical thing + not intended to
> be a negative reflection on anybody whatsoever :)

Thanks for reconsidering, but please see Roman's other response (which
I also whole-heartedly agree with). It's not just about the time
window.

