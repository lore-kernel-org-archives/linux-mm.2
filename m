Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51D77606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=qy7pFI4Z
Received: by kanga.kvack.org (Postfix)
	id 745AC6B05BE; Wed,  9 Dec 2026 18:54:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F6A36B05BF; Wed,  9 Dec 2026 18:54:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E4506B05C0; Wed,  9 Dec 2026 18:54:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3E2C76B05BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:54:21 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CCD3314059C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:54:20 +0000 (UTC)
X-FDA: 85526101080.15.406EFA1
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf03.hostedemail.com (Postfix) with ESMTP id EECAF20003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:54:18 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=qy7pFI4Z;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796860459;
	b=Nq7Bp90Pxu6dJ6/4NVrsm0zwzWJZlVcYrkmo5+P2GvwcpeuuoXFohidaQi1w0P2ym5PXLQ
	F3NlYKKF9xQ7EAv5UectFm4OJlkedptbEGJUS+kQbE4QQttE5wIS19bmQOQ7vaP1QxT7a3
	d3rvMSqISy4IKNQLER8+wgVLUKOghtA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796860459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yuh7gT2gYdDAy1JSk1yXEjRfJAvtgEoOZfB8bGUXwp8=;
	b=iVSQAXNPxOqbvYbxo8tC6VNfPIv1VN2hzYEBP/9OcAcV0HpN3PllZjJvycQzfzy9Hdm17e
	1r1tp28bWpfdkNBvxt9mF+m+73Uv6PR+bpPRfNHCkLHhX7y3ayayqWMlO2OCLD5icc/VjR
	5U8A6z5WrliiZ7cuOCtws2LKdetjmlQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=qy7pFI4Z;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d6deecef6so14773831cf.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 15:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796860458; x=1797465258; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yuh7gT2gYdDAy1JSk1yXEjRfJAvtgEoOZfB8bGUXwp8=;
        b=qy7pFI4ZVPE7R1lHZWlTsnrpUhQSiMa2fMQI8tqMVIZIthblpO07ULZ7sUVATSNcub
         WIuRf8roRuEEetkcQ1xIJg9XDbmezMslG4UFnjVtAHkbrdc75oZkateEDZuqd8P+IQjK
         Kvb4jNYmHxFBqEjxb+2lmTmLzvJ7uo7fNb9EGqSJg5DWvA8+ob9qZv4/8WStVkVQskx8
         IjioJo7EhqCSpG0aiIQz8s7S3uK/uZm8JGnfYX0weKy357F2BlJbOC8fNy9xtbI6/PJB
         qexhd3A2TPDX5ehOMeO1titcxL9GNrZZJQRV+togUmurFACmI/fTT/mrEy7HXhbgH2gb
         nt3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860458; x=1797465258;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuh7gT2gYdDAy1JSk1yXEjRfJAvtgEoOZfB8bGUXwp8=;
        b=2qoyeLy7UFwjyPRcLJW3GXDbzScSEOl0DxhLkSQBXe3LC11J4mZRf0Jrw+ekVQxrik
         2M2o/XgIuLGjfPtVADwtPaF/QOIw2NZWPJQD/XIsV/cmgLLBrmzcICxJDD1QrPyLOb6s
         IR2Ohw6pfO9A+nlIeiDfIO+MN8OK8Fti6haFzW1CW4cOYEox6cBFf2nszIE2iyOY5G8M
         wDcRM9G0JtDL8G4VpeKtdiacxLvVYwscL+6p86JUe2FFb32+MU+Wa3DYWkt2sAx8Ztpk
         IYsoDEnQ+G5q+SqdOxx9pDqCSkuIRmBQqA7sUpk0N7RKqu5X/ZG5OV2NXJEo+C0n391u
         E6ng==
X-Forwarded-Encrypted: i=1; AL+hErF7r4ycyOm9ZptojXjHrMTknKvIIZKuttT4wL+Q70tAC047/6bwWTeJkvQsVvjdR7rj0kbAsbvcuQ==@kvack.org
X-Gm-Message-State: APuU4Z/tHwcrR9xL1wOcDxMLHJiXRxDUwix8a6zVoi/F0Jwfte0wQkwF
	sfSZb7MzM2aWTecQ7fq8fVKEMxWG84VPt94V0MpxgI+4dukLJUB52jYeTX3Rll15d8c=
X-Gm-Gg: AZFdTZfPdoXTTVeTUYvDlLAOLwmEGaXyT88zJqhVpPjri4BgeZffcZT+TycOoLnfLW0
	w0SC5Cfp/zR/0Tz2L87qoIkqsFWXH/KiXQmkLnbQ2HQ6dxnIEJ20ac0BGKq/taJl3wuiQbPX8ZO
	nzeC0CbgAXA0sZWlibCyPFq8NLxAq6f6BEG/W7n3h5c4nBrULv3wcKwCSvMsNoq0N+IEi1pK/Kt
	VhnAn0SVFOq1V2ZyGekGSX8CPqmcjV29Mtlgc0ERUV8j1FKiyUkVJpe8rzF9yW7nwTrycJJ5FRc
	m8zV7xmfxHA4k7nxq8DsGHXpHT641mRUthGA/lZ88hFffxV9te43k1EhXCF64sk+HLb0wsUj3h8
	J3d8BrA6dbfNegVWDBLCvSR3bg/axi478dhrIyNHaaw4n1MjBOxapeqw42o5k9vGCDLtSmXj9II
	0zmr9tr7edORxEA2F4hNJGE6l42qOJKjmrrI2fTpxVTv39C7UaYUHqMpOoU8BJTx2xR+lp2vlbC
	OLyyGFpuzWN5RzPC400MMi+IQY2bh5PfeyZirIu2kiFKYGbQg+B1ThDENK35J7KTtJplt0+vZGr
	JR4o4Gm4aUHseMfNBmwE0s0k0Yyoqs4pRbnS/n4/qej4Ub9RauGHfO2GgoqyVeIn5xF7hMU1PiG
	TcS2mN7jN3grK0nL6m3m8YYwCQ2ep
X-Received: by 2002:ac8:5d08:0:b0:55d:34ae:987 with SMTP id d75a77b69052e-55e7da09317mr65300601cf.55.1796860457893;
        Wed, 09 Dec 2026 15:54:17 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c48e87asm33505091cf.23.2026.12.09.15.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:54:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/mempolicy: use the untagged address for the home
 node VMA walk
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: akpm@linux-foundation.org, david@kernel.org, gourry@gourry.net, 
 ziy@nvidia.com, ying.huang@linux.alibaba.com, rakie.kim@sk.com, 
 joshua.hahnjy@gmail.com, Liam.Howlett@oracle.com, willy@infradead.org, 
 linux-mm@kvack.org
In-Reply-To: <20261209221723.84723-1-dennylin0707@gmail.com>
References: <20261209221723.84723-1-dennylin0707@gmail.com>
Date: Wed, 09 Dec 2026 18:54:15 -0500
Message-Id: <179686045560.3270528.6045977613635388495.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: EECAF20003
X-Rspamd-Server: rspam03
X-Stat-Signature: 7rq59egwti877pgz3chkcawoepkqqmnu
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796860458-864262
X-HE-Meta: U2FsdGVkX18s+c2HcInWC2tlNZmDn6bi7p+DNVh9Rh2P1qdpO6DrkgUGUaB+Cq+CNY9ZdeefSzQgvkX/BgdLmNcOVmi0zERfv0UEdrG9CsxHGfEwmpsI+cfeNdxqIDObCGaPJVMbRzz8fD3NKp8mrFl/KnoEN8EeFTjwYjJT3EiRuyjfv5qP83FHUztgJ0mAW6OYUjOhqA8MjV7HczkMUHmPOq6u/fwCgGQ/IVpXNm1lR8izBta+Jfo7bzxMDEpilW8i8kss4yq+8V2SHtAGXeLAF5usVn6wCpatp46Hi+/2o0GFivyNJCYzj0Wm1VcqNV9iiinM4kmPzC8AIfXxkD5wKj1xAy6TUBFT9NoM4ZTrgjBH6tQPj88QFQwDXsr5r5DiT7wVklX6IaLHeAxiEgmROGClJ6WQ5e4N1BvJJcX8//ls+ReO/CuYRLHXcoZt0Np/cEdSUcn/NaEX9RM873DzcruAAbN+UHBWOIQQi2bpBb55wJPi/gwpVkkAUuXbPYSe9oDXFbjUxnxRyja0x+mfHPGnxbzsW+9HrQNAG7vYpE4NtVy6RFuVuz7jc1Hkawyzw7GOFnsAVghsAjc6y8ZGCX8IF5TKFu1jHAynIhZVtzvyHCP3Fu0K3/toGIidTJmX1B2SGdboM/FHSDHmdMyG1N1WKb+8m/RRbDzXbf1p+YVwgvvZ3MGAGIuqBYE6TU2e7i/gBp6sGfIKIwBa3qg/XL1eTTq69CjLt+8GU62828j62FBgC0vNfaI7an/BoaQJPSgmdQdII0QFoxbEoT58y69zfZDxtiBbOR9I18EewIIMt9aeb36VS85PqvrGoVi0a50Gevk7umqtFWNVseuUjB1ovsaA2BvpGLV+jVVnUinWVGh1URWqX8BbDYgzcOMZ5ve8oeARraKIJRrcepSCUAqyi3iO3BJ8WW8XtjWltwtnhAojUg1H6al9GkLbWWQd4vrBO9wWTZdUOc6
 Oej47QyJ
 RgfnjknO5Tg2CqUNNsBhcj0zX852USwxlmM4dHZ1MN5cCtYo/2ixaho+Lp2NDcEGRkYt0s5BLr/Mq4hE9qJrp+Mx/xd4ukUC+n9r0HZCh2yVZDeRwxiTlZA/OTll/v7rDvlHT2up4r/Y6Q+oeJxgPAoVcSIp7ei0SzTVYd4GEERO+SbyAwmpFqh40Y0coPnYLWLzJB+B4nQ0G26MPnbvwa8kxf01PZygw5DXGVj1rOIj6j7eTXBttQVkmYSRYyAqXB2m1lfksFfCqur04w5IpMlDv0sVA13L0GilkjH3Q0UV+MtyA3RsqzQYxGA1Um/6SfwDA0Ch31hOgOI2Bmvgoj7uQd3E6ZrotxU3T2I7wLLiAzhnCumxjSKm7H6Zqj/c8GdsxvlGC28o7iG0lgHs2WSB7JO4i8OGe/gGmkQTpl/6BqACwpAmzQCzBrYblXIZpG5R4Ky8gjc/+DEJ8DgO+s2TZjPUwnn6L+DN0oL2vAYnG9DhhOjb74AsTYmwp5ZN/7PpP3XEsDEUXdARxSSq8w793BeAiyC0n0uXxJkfdOZ23SgUanu1yNtcxk2vUY55TFl6V9rrLw0DrPCz0nAOmEDpoZy0UZqdIamJRemA3GH4gVpcy29ddbJENAxelkRzOFSWe88aHLeibIl8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 22:17 +0000, Hungyu Lin wrote:
> set_mempolicy_home_node() sets up its VMA iterator with VMA_ITERATOR()
> before start is passed through untagged_addr(). A valid tagged address
> therefore starts the walk above every VMA, no VMA in the range is found,
> and the call fails with -ENOENT, while mbind() accepts the same pointer
> for the same range.
> 
> The tagged address ABI permits these pointers, and the alignment check
> and the end of the range already use the untagged address. Initialize
> the iterator with the untagged address under the mmap write lock, as
> do_mbind() does.
> 
> Fixes: 66850be55e8e ("mm/mempolicy: use vma iterator & maple state instead of vma linked list")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

not sure how stable worthy this is, but eh

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


