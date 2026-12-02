Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E91A7606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EtXQlmf9
Received: by kanga.kvack.org (Postfix)
	id DC1DC6B05B4; Wed,  2 Dec 2026 16:51:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D99576B05B5; Wed,  2 Dec 2026 16:51:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C88586B05B7; Wed,  2 Dec 2026 16:51:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9EECB6B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:51:01 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 260A9A0502
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:51:01 +0000 (UTC)
X-FDA: 85500388722.09.3DFA298
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	by imf12.hostedemail.com (Postfix) with ESMTP id 3E80A40010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:50:59 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=EtXQlmf9;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.48 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248259;
	b=gpKfAe8m0KCmXVy4yKqaMs2Rw4MpIJmu+RzAdC4xKP8Kxmbo5IqcMlbAGXehiEuty2uLgF
	fgR0LxyXF68p+mzNvXGSOnDe3x0PWQHMddLloAXoXszhDuekLYVgENj8acTrx+VyPtkv7h
	jm+ksw8KQXi0KyYj9WUuJ4hRhH5th/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
	b=KB2qXDwA3ibp20sxeGh1oAqHWELQY1eMUz3j8FhfxyvpJFt/1GZ1FESK9Tsw9gZDRvRXtE
	ZkE+DXWpOUW3zZGK5+woYJ4STRsdaFkrMy+pryh2w0HRveJJ2jby7evdpTM1vJlPsg56+J
	xf9t7zABATr66VImgy0hObiia+TvtaE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=EtXQlmf9;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.48 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91ebf4cd218so119222106d6.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248258; x=1796853058; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
        b=EtXQlmf95tq9OySineUdiWGrn7ie6Wy8iHTLUqS2xX9U56w8Qvv6L/VL1jtEfFwU4L
         GOrEgC+x503tPbFVYegWzgDTanMVeezrpoGum0zw7miKrCJXTzPIfM0YYi/EZvRVHi2I
         yyv5ORLN/SJfofX8LDRQYMbG4ceeyenqYg7vgi1bmxb7UDegdAZeNeKxnaBC4nJlHRx0
         c+PWEwdL0xXFBTwgA/lHlzYb6AjLm80gxIrf7AvF4mrL+eFL4CzSgvZCeNrIUlcC4+8C
         HXLWwlsLkvQVbKcB2CNOghy7ESCUE/L149+UwDb6loCM7Q2gMrG2/AlDB/xcBqsNiRok
         s5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248258; x=1796853058;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
        b=cW4Dh5ouBH9LVfGvKZwmxZyd6VD7frIf5D43kJ5k4Bqsetm6VHHWS/lRWqArjRg6kq
         mJEUOBKwQj52gWyTsjZLh4Ps9KRmUxD5epBNSRAgsGOag2eoAHUvT6erws4atBJVoW+G
         2Ni5hCaegYvXFMP0bweM9s1lv6A95AB3oygWVqCH+ixWH5KsNHOjsNIuW8mPWP8N6Yt2
         LNUcwyFUgonmGFvtfWQUkDMr4koRwM3ZXpydzWo/9pbaGNGo0RqnBvwQxyyefBemiKag
         bAReLUd5ivhAVhpkcJBFKzg9zCGnyKajKhOJ/K2e8krFAw/FPPqO8aLNOPZ5I3JrSrLd
         ZwBw==
X-Forwarded-Encrypted: i=1; AL+hErFaOmKLi3uTrAfw57+6KP2JKk7O2NhXJWis/VMG1t1xftua417ehu1kNru2WJN8IGjtYTOTR2vSpw==@kvack.org
X-Gm-Message-State: APuU4Z8IGYck+pipn2GTSXHeHKvH61+jonNfNOkhOyDJlz6lAFGKUx8s
	bwrAGbmf4RaPE4VVzpKt8YsU81ckzfXa+CQK/+0WD4TIj1veWwTi7WHSwATPh7uM6rQ=
X-Gm-Gg: AZFdTZcad8W0tvbAcrK9Ami/ttIE/1Dul7msNG42CckvuhA8RxwY8iRzei5UOX4XUpr
	82QLUpFUzaoyF5HmQOX3DmEgXMkeMmv2xm4wBuYK+ubQrlwm3cr4oWApn5dO+bI4mXBdtEp6IkE
	tlAQiT6Yk+aiU7ElMFR/X3CWyvSylL6JbhD/94WoTVE/yRviboZ3HtCgdS6D/TLmAbxEb51Bs9S
	kPJJrhvF8clE3hsasKiPteVRrDqEn8Wz2+bGSYi11L7CMEw4R3cyjYmRBTgeZ/yLRJv1GuRjOMD
	ROdESh7gsh4t+PFC+U6Z9ieD2+oLkF5wE9qeI8Lg9o9AoytTpx0K86jvW6PQl1fiwjF2xPYdmui
	PVYD2e6Z4ypBdZIPzaICZrtQOOQy00V0iVNOloYXf64jfwrhxOdgfEtRwMWIX6QbEWu8jJxRuAy
	jmKGHX5AV/AQn0S6Z3da95d/wqxTEcwHpwc1XQhufFAzmR5F9eSWVsmCFaWKKo5Lkf07D70FUS0
	Q0RaWEgUT5eWiZNx3AM1PbSN49k3NxklV3ksViyQpM4xMF8qEFVEYRXXQVs6UOGeAKvBzgz1ECI
	NjwEUQ8YXRzIpjVbOWyHbE+MPMK8qK98Ow6EtP7Mfn2ZsVWpvgDV3D0OQk4jvZdJfgyAKNMzbCm
	jId8hekE=
X-Received: by 2002:a05:6214:8622:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-9217b0344e2mr468044586d6.55.1796248258347;
        Wed, 02 Dec 2026 13:50:58 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm364754306d6.10.2026.12.02.13.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:50:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 26/32] mm/ksm: look up the folio again in
 cmp_and_merge_page()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:50:56 -0500
Message-Id: <179624825614.2841792.5165852931013364924.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 3E80A40010
X-Stat-Signature: g9mesmmgeo18aeai4g7gx6js93yic918
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796248259-885028
X-HE-Meta: U2FsdGVkX183cLSp6/YwBVi3ZhKiBDSU5cxA7bsQAsQDtfLDOXf/Gl3THW3Mbz9+xTCKRypJncQwCA05vktma5mDFYBC340NuvdCQrXM+7WmMsSbGdPK7JOHZrl/ibBdWdvuJXx3iiFPI8CZcLzsny4FCqZ9TqiIGpoVSN8WwNeV5cl32Q3EVuvNF8l818C1OJh+tHdZR8yPDp6lMnFMNLt7pb6IXl/Evem3O9DmnyAa/cW7Y24i/F/I17l/vBZ33/v6CxM47b0NOOOr6NUhsMFFMj+hpoGRyWTmC4jxCX47nyTPw4vXN870mtmfwkfAlbKPrpKLuVN9RQUGgSfE9Ep9M8dEF7ie+m2jyhj+0p+XIcPHuTlBMSNHQzpdubTVw8QIyb09uicazd5L4iFyGj6Sy7lqvNfUZch7Hc9TxKwS0Eb38f+nQyVzpKJGy66nwc4BiiQdK7NfW4w1s7eG3kcL0aAK3qF/uy745bNMeUDw/ET5RWPNYJMIuh7nZdZqEzmbo1/xgN8fcIV4OMu7E62KPi0laN0L2mx7LP/ZYJ63OdRNuU/MvfQ16+kfygN0w2soA57GHzjZbZ+DtKYc38mWgOwe3C9YlhmPO+QUPJ9FD5CTawTHnUsgonf7+qfceNNIyFXhxgBn11xUVcksgbMwr1CtHVycX/pchn/Uvzo1CFbn0Ru22Qip0d0Ig53Hh+xHQ7FzEp/vSC1VoKlDZcRSQg6nwt31uADGoNng7XfUk3EIhtdtPNnOrn1K2Dp1Qk5NfwoEsHXH0ndxxEh8kj4uB4pZCAD+dsQpQVvKxUGJCvpPTrA7wgC26do+IQWtcnLKXLPDUyDmF9ZwW4il/PqAkvxMt4VwKWl4f1KI/MlUHb2mANwz9MoE3zzjjcEs+0W5hOyrNi0jwQ+ql7tDMzQwnToJhNqDXuGsi1fMKz5uD0cYYlaaRIKtZFN9izrhMdnnYdSSeaA3uYXimal
 htQ2k/pf
 QfO+FQTLWxRyASMUvx44tM6sMe9ez7qv4aKEbCDxQIU/LwtJ+ozoxzuQaBw0ffQLQd0iGO/1QiXulrNIV8pA7n6BhUeUWpIGhNw2+i1mWZxEkn76sIOnPAkJVU5fGmK/MMu7JzH2KXpgrgw4vkdk+OVDil9aHuHGV5rgbgwB/6zPCKsW1a+W+jQK4rkkZv4cWVFmkbFRXp4GNY9sJCSMBIPBAiG48wyRu4XvAsTkfKjQO6pbACUTyhOABBG1Jo7zi6FrufMXqZuroOM+jQwxHAazPTBVtyiRWncTUQpgUdcDo2KZE0KMgSVlLdxzcmlUnO/CnGXYrmVTOZ5oe9+pu2wAtsNsyuOBpFIRrVI584ctLsu3La8ndDLV3XOl69XKE/ewo0+Augfho9uv8iPMR/yEgIMB+3F+4d/OlAR9ht7FSBQUhyUhjbcn24nA0HryXQxBUctEyDb8CuN/cpAlbnPZOInfmv6SKXoItIZzRo86WNFqMIaSxd4KxOItTe7kiGU8M+mKseXpZ2d2JSnbnrzuzU59zErR0lWOmb2U3vvG/EhyKAsltaYWNqDLO9/tRBy+OYPlJ0xXg0B+qsQnEbc189v5SYaqeeX655N0YoF79KIJ1lPzNyhYwAY55Pk0Zbhujp7sq9zPbO08=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
> 
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").
> 
> Consequently, we can end up locking a folio we hold no reference on and
> never unlocking it, but unlocking another folio that someone else might
> have locked instead.
> 
> Let's fix it by looking up the folio after calling
> try_to_merge_two_pages().
> 
> This has medium urgency, as ksmd can leave a folio locked.
> 
> Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

was able to prove and observe the folio changing with a race
and showed this fixed it.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


