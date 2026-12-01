Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7647606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ejc2raZ+
Received: by kanga.kvack.org (Postfix)
	id D89736B05F5; Tue,  1 Dec 2026 14:37:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D61D76B0641; Tue,  1 Dec 2026 14:37:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C777B6B0661; Tue,  1 Dec 2026 14:37:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9CDF26B05F5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:37:15 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1E9FBC1063
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:37:15 +0000 (UTC)
X-FDA: 85496422830.04.C7F64C3
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	by imf24.hostedemail.com (Postfix) with ESMTP id 502E1180007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:37:13 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ejc2raZ+;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of rientjes@google.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=rientjes@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796153833;
	b=I3E9UnPoNciXle3j4cAh3vZFchUPJ2yZ+M3oThgxjN2205ze8UjpX263tIkGsP6DK8KYbU
	nJ/DMRVc/PAyZ5xWrO4x7Ueq5NIPI9lbZqCXwyjvugqfercJ5px4zbCnskdUIhZzeDA4Ll
	Kppwjplx18siq3Cv7eYnU6PASlLDJXw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796153833;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KSFefIR8qpYuYHNZnyxRlrQghrN69dnpeXdvtXTeYZs=;
	b=0RGwn0jJkkelKU6Fp2TAXZy7yy9C+W3yDqjR6Gu0MCU+X11UVhfbDGLFamu+BeUGLTI3ul
	7h3GETdQjiwDlAI6o+qibo47YYVrL8R+IoPumdZ7UhYf1zOCyBz8u4zH8VAi+vG1buOMEP
	/brmH2fNh+lHzRPf36ZTaVIkkJyRam8=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ejc2raZ+;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of rientjes@google.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=rientjes@google.com
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so8245ad.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 11:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796153832; x=1796758632; darn=kvack.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSFefIR8qpYuYHNZnyxRlrQghrN69dnpeXdvtXTeYZs=;
        b=Ejc2raZ+ljRbHKKMWid2LhK5CqloikKvMzfipNjgV4qGbG6lT3HwyR1aQHhuX0Ixxy
         rZ9prBsZ5ZCPif3ma2YcXI1RmdXh8NaspIoA7JGM+M9R9lTpNFqVzjQy1wpJTblXYcq8
         gFl8s8x4tuLeGTLmmOeXUr6JeApOM04uEVTxpvYj42O3WpXsr55zISinKx7uaWAZiuXK
         bNDfU3yhxeOGQHzfcsvGEh4DudSK6Z35jRRLr6hOfPBi5TfYGYGwKoGyoBt/WxjFxFI/
         12LUhVuUyiecJowsWh4j0d1gTw+AKOXNN+pAs7eKF3+9qhSjN9qhA1pQ6NXwqxoYs7Ex
         Ow4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153832; x=1796758632;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSFefIR8qpYuYHNZnyxRlrQghrN69dnpeXdvtXTeYZs=;
        b=SDmEGqhy0zVNCBgqKd38ItEyQVlouIVt3oQKPq34+tJRVt5zDDtB6UqVmUuYQ67iRh
         Z54cNWSHyD5hH+55Gle1esLGVpVyqo7Nnn87J5bvjjMsYaGgNU2I6ckGcvtLY+nG/JCl
         bdd3gBVTg+K12OxnJ6WgcFwZRcPjceBg1eC2lIk5lsfx/nF0/XO5fSo/MEiquS7T/m2f
         s9Izm8AUmvZvtYJTN7oMI+v7r5i8pYNgiShsX26I5B1bZNrlV+WqMfjS7hs+8va6hAee
         yGekckoHwp+JlpNmPsIv/goHuQmzn108bfjK1rbZugBYuIf8oI6QQ8HgK8TlTrXgr4B9
         xMMg==
X-Forwarded-Encrypted: i=1; AL+hErGWXV4JD9QgLgk5fOrNPZ5JNHbeNViPKPv9Dr4fGjW2VAp9AA/C9jVSvvnCSSAaFP7GbxHwGDN+TA==@kvack.org
X-Gm-Message-State: APuU4Z9kaEkol2hbVwQXz/7u+JGV19vqes3lKqq5YcJxcddjCMQ3sbBe
	5nlJjacFPk/D4HXECqQLBUN9xZXYyWVxPF9LppF/a7EjEufDdS1d5uhPNRxbgrg0Ww==
X-Gm-Gg: AZFdTZcPOYmfl5hpyRoDBxDhVKaGoCB5kXOyF+wjWU5TSsIpM09fsurLTlWvOgiXNwP
	okduNYDkojv+hjwyhC3KiDiqB6BN8fawPNCCRUf1rqrl04VA+0kamWzQ0i2W056OOdUB3MlZRWN
	R38MxzZoGQUFXD1MLgtl07BtZ9qohdV5c5cZDaGQVD3DjglyKqy/Zeut+zkrPFfvx6Ig5PkfwkQ
	Uyfdt9eAlbVfFR20xzd6iESiNKEqyRLEcA8qvuNGorcLMp6ZmZtBTuM8valzdr+5ddssQf9bnhW
	tiY5L1zjBLgPAebjrWG/j+vLr99844CqKGXMheBplk8giN1yMQ8qrzRBBo4+/pMkVXATIQp7V/p
	vIw/OekiLyeD6N60khn4BkjtOnudE3sTlzQLlaDd+u367FM9ChH2w31W2zk9N36zAShr+qp/4Wo
	6GLxirSBxYPczlwm08y3f8VanVRXjBIyfx2LpwsHLLc7kdk8zlQB0mdK4lzOWipRYQamcxbecAs
	INjwRqLE0T0YEHosQUTUhovlhSYnBurtyswwd7soIdxlv/h0nPuATKOQ0E8QBpcJz+Y0hmCdik3
	2sA47Iy5JiULMTYHQ5vqgL6xfgSPAMsMzyU/LQuXEtN4l3IW/oiMaLilxEuriqj4IMNjw67IgZh
	sHBNu7VN7udsUDcFHQyQ4CfFKsK7tjImBeRJQi24/NT6raoYetQwTvlOwH8W398wcw2u7dyUD6z
	H15qSN8xoDeQozXWRW0YThvQY5ggLsYKJ9VWiHIJ+Gq3hNNreAWRvFI3GH4DJzyTyzng==
X-Received: by 2002:a17:903:906:b0:2e7:e742:8bb5 with SMTP id d9443c01a7336-2f1619a4216mr6404685ad.14.1796153831414;
        Tue, 01 Dec 2026 11:37:11 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:b6d2:bb1e:4b3d:3798] ([2a00:79e0:2eb4:9:b6d2:bb1e:4b3d:3798])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285ccf4sm19751654b3a.12.2026.12.01.11.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:37:10 -0800 (PST)
Date: Tue, 1 Dec 2026 11:37:10 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
cc: Andrew Morton <akpm@linux-foundation.org>, 
    Miaohe Lin <linmiaohe@huawei.com>, 
    Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
    Pasha Tatashin <pasha.tatashin@soleen.com>, 
    Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
    David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
    Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
    Chengming Zhou <chengming.zhou@linux.dev>, 
    Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
    Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
    Axel Rasmussen <axelrasmussen@google.com>, 
    Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
    Baoquan He <baoquan.he@linux.dev>, 
    Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
    Matthew Brost <matthew.brost@intel.com>, 
    Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
    Gregory Price <gourry@gourry.net>, 
    Ying Huang <ying.huang@linux.alibaba.com>, 
    Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
    Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
    Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
    Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
    Youngjun Park <youngjun.park@lge.com>, 
    "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
    Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
    Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
    Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
    Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
    Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
    Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
    Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
    Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
Message-ID: <971d25c6-b398-3f63-1306-3525c38da7ad@google.com>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org> <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Queue-Id: 502E1180007
X-Stat-Signature: xecxowspwx9x91687f1cksxu9xin45wi
X-Spam-Status: No, score=-28.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796153833-969807
X-HE-Meta: U2FsdGVkX1/OgPry3/qLUUyA8O0wZBmULHJ0z1mlmw6AOM2N5BGjExcGF8ErCLBhPY/okjvP8BU4XAz4YFHuT3TWUQ9Y7mGU+ezF51z/Mrrr8XS9BlV1vVn/rVvLQB7zmDPJpPQOhs37lq5hw8rsQJvET3y0u6s9rGRnZ3cPFk8dUtcXH0D/ct0Dn5YauhmrRzj1I8NIUgVMgybRNcXpZ7C9gqG3Iym63HWtxB97zj5gRnZrIbyQdIV3yr7uhqt7m6sQywvTdGJQm5yEFdkS1liUGrCW1zss174uw8uxBvXJfl8zYMveCSYU6gKnAH4AqPf0J6q8YgR20COvWSwwdBHoo9SPVqM53qUuLtMzEe/HRkydWPuSnO+A0JNA1GPc+PjAye3f9WTdYRjjdXn1qEUZSvOuDEbnJshntKQuBP6F1tLF6JokwmTHmt2V740Z9dQwHE8dN7u/va/EY1GbEswBJ/XvklmyG3sXdebEO3TWQbh2YLiew4wJKWZlRXc2N6KAsP/XrE6rBTCglFYExnoY7Q2bq9Y3KghuC6/8KdO7mzYWSpZ2kXq6RV6bCDYcSoohWx8hvaTjGHAru4CpOYFvDXA4Fyqo5RAwski7k1d3239f/9g5cSujqmTb4D4YF0jabE7YZW1OSHPPsb9caspKtKsJV4eQXm/i+BPPwIcbsPU2zMyLI1TnI7EeVexCQiYXx8bKSFQ6wXEihgWNoEedNMcMCulynym2qQzAfp9xKMJLFQiFRHirt6fKeI7MQ1RnZJ7RSlm2r/m6C/I1mCWeTos6AhoQ5VC7+WTfH8DlYwrgQNq4u7P/CqyPMk7gyxJs+luj6+7BIcJl7UZhP0uF39kMelrc+ui9zE1Ahwa68zV4OkG4GDU+nB67emhxPglf3/rAHNqTlwbF3MGxv+5V+FLNfUL3zWFNbssmxLj+Fo1f88yxX39pBrVrZ++2o9KwUfX3RrEeGX2L62S
 TgkDGWVq
 jDTN6qogtuKOfui8C9guqDHh/PMQelAa0ekJu+kKqNVeZcC2lvwqoXpNw/dlI2pX93MNpFOhbKH5wfAwLja8g+uGBoVT5bK0PdrFAykhD2nvoNS1ikSAFDROO2lP4EiBIVtwJ0fPAAIyUXFVhfjYIX0eit2aQcajqsLicjnxkATM9cd+4sZuFoCcIaSNIFPlkv/Qsxm5sS85j8gosa/FM2eZ7bKgAdYSNx9QxAEdbhDyVitdAwTaZHonu7nPeKBt7eUvqaCADrCoTmQb52jD6W/RFGMu9zLW4q2Ta/sEGjdivcnagPGA9xFoxJ78reKYXIFtfKJHfgRTpwUoiBnSUpeeMg1izAyqF2wiNCQ/IZs0E0bF8Fd6uUGSl1tpzp/kh9msxEMW47bQAUYnjd8mrQseU81v9Db1WGecheYQS2qvLHZMmg3PnOApkg2Dvyb2CHsG8hA7Le/PPEuVVhy+1KT+4waWACGrR3DFoEjWI4NyYCMbkpr3Roa0lQrn/8SPqJXc4hMjW/N4rL3skZoIqo8NxWjYO9hET3DQi/ejo0pqV8FPaKSvXr1MrWY2z03JxOm4DvJXLUzd7XfM930hDg5JWGGKl5DzZjNzXHGYqNj5w2+dq3RWCxUVA67jIuMemxHlrrH4KfUBVcPupuG0dwkcLI5VUHCJ6epJ95XLWWss4GKDx4oHky+Ua9gfqmTI2tq/eBwF/TswFQbw2UZ6GSk/o7oqjPRWmroZmX7EUJa8ckORnIurrCuqUOP8QSigPzZ2/k8+NEq2rM0ZguVCARgWiYLThQMx/yzvfu33s8invQMg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026, Lorenzo Stoakes (ARM) wrote:

> Over the past 12 months 333 series touched the slab entry, drawing 1,487
> replies.
> 
> Roman Gushchin - 2 replies.
> Christoph Lameter - 7 replies.
> David Rientjes - 5 replies.
> 
> Remove all three as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index a4843d383a39..739c3c142c63 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17844,9 +17844,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
>  M:	Vlastimil Babka <vbabka@kernel.org>
>  M:	Harry Yoo <harry@kernel.org>
>  R:	Hao Li <hao.li@linux.dev>
> -R:	Christoph Lameter <cl@gentwo.org>
> -R:	David Rientjes <rientjes@google.com>
> -R:	Roman Gushchin <roman.gushchin@linux.dev>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next
> 

I wish there was more time in the day :)

Acked-by: David Rientjes <rientjes@google.com>

