Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF198606A32F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a/f+baWU
Received: by kanga.kvack.org (Postfix)
	id F02FA6B05B8; Wed, 16 Dec 2026 16:31:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8BF06B05B9; Wed, 16 Dec 2026 16:31:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2CD26B05C4; Wed, 16 Dec 2026 16:31:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A46B86B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:31:09 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2AA3E1609B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:31:09 +0000 (UTC)
X-FDA: 85551141858.11.4B20CD7
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf20.hostedemail.com (Postfix) with ESMTP id D01B71C0017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:31:06 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="a/f+baWU";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of stevensd@google.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=stevensd@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797456666;
	b=IgBVwx/yHPXwYD8fNMICkSyXMQzt2W+gBrjKZNMT5JKTQirfTqt+YRzZcgMXJ0+GjOtG0S
	oxbw+357xC5F6Hs2KXNqP8gd0xsxlWixKB1fA1yeY3BN33x3qs8NbUk98GNUipmFq70Ow2
	fHycgxrXdOG1Zi2+YExdC/NRtUPmMlA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797456666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4S0m6/v77LKDRP/TmRNbpH2yNqSmLRD9wSOoMXNPShA=;
	b=S9PaOHNMGcG4lRyRyNag+uv9tG7nTIzmoApQsFbOB0jvEO8w+eRTQj65avKwOjR/+jq274
	iYk1MeBbQwBAhPY8ASUoqC/HfcnaMuiJLXCzKUM9FTMrGO1y2n7FlQHgq1Y5ueUSdICqTL
	7v7RIu4t0rsL0F0dd4aeR2ynwyqMnN0=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="a/f+baWU";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of stevensd@google.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=stevensd@google.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a018493d57so20835e9.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797456665; cv=none;
        d=google.com; s=arc-20260327;
        b=njC1UXmqnacu/U8I20mMzfS7pcHHJIanOmk9nSiij5FzCs9CfZmMq4QE4TJ5cgudyp
         xBA/bZpYhFtyh11CdfxIPqSRSlnfW16d11pRmuQrAyETbctDLSMiCcSApGjtOSYdi8CL
         T2SftxYbQZv9o1h6oScF+6h4R0Me5lGCBh29nJ/ooC/RMXV86dmOgvtWHoWI989gxTcR
         7bz6vc31afS/e4pMzG4J/kdjKZqS1rBnbqUM+CvzlZh+YGqez6M2uAmFaCSwOS5u8H0H
         InTIgs1BOOVee1G63aCbUj0VJrt3WGt2nDd5FlyNeII/XXu/v5RghSiiqcVSLvnmatqZ
         eOpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4S0m6/v77LKDRP/TmRNbpH2yNqSmLRD9wSOoMXNPShA=;
        fh=sScTKFlV7iQyiSayylZ2yxGl8sIFrjQwrx0LqDInk+0=;
        b=fYm5z2oFpgUl8/fM30SYHL36E/0NnQCaSMjf8h77v6Tcs5CKECOBq7I5uMlMNFAp2y
         oxDhhFDJH0zerYKzePaToPbVZmv05B1IUTUEr9D9W3piZZVZ1ZCEnWpwEia6yFE0DInh
         CsIxIRRTnLvF9Df/zLD/vdKHW8QJ37+y9QLTNwEfBjwMJKNxPn4JtQknmjWofe7zWvaJ
         b7VljXKluq9pu0fJJkwYvyK8HIe8NQ4y8mNKcc95vR3/XOHPzREQNnv4n73ukl87FL9B
         rKBXpEZF9tFDOrHFemi+Yn6+syjZxL5nFOnLMy7g+gLc5x90tcG4gFr5LCTZ/XOPdpaO
         S25A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797456665; x=1798061465; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4S0m6/v77LKDRP/TmRNbpH2yNqSmLRD9wSOoMXNPShA=;
        b=a/f+baWUR3mzx9FAiZzWXcTjk73u+vOmZ0iUSFCBr3dBfHUSGge3hZX42ekQqKmnmd
         lCCtU+dzua2hK5Wn5ovQ6lIxex4T/f7/eQ0HgBhfkunLLwv0wZi7w2bZDT3Wu9oXO8n9
         hXj4FTN/TGfhufysvTbfspZtrnCq22kfUOb7De3gSJT6LXBffqXSVmGYEDOgJmaRYVQu
         10HbVVBW/3w81gcIV13CDVmfnfcF1jD/ENP7/OLLLwfAQcXBxKE7TIAUFtmCG65GIXXj
         wfScX5shG3hc+pjQUEeIeQCYZHThsOgig5i+7yRcoYE43vk14oPoJTjt/RACdgqGIWAJ
         ShzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456665; x=1798061465;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4S0m6/v77LKDRP/TmRNbpH2yNqSmLRD9wSOoMXNPShA=;
        b=jos5rz1PrhSI+aqXUQEcUsjfvSwMHQ28vH26I4B06+WfVtJYJqmEiwo7vgJFCkBwFf
         8i+dsBrglU/hmrpQ0FKE4vY24DOAqVIQEYQhTurEVVuCWhhID7bHZJaUS/gA9gSlwMgF
         zShLNr1HTVa4hh4BZVSdYqDZ77oE8fFNwcMmZdzbg2st9OUcsVwwYDIRwsDEwRvhEkpf
         Hcbz/ZWMubPDdRVvz+Oz6cN9ULDY7rrog3x4OJ5qKWsH+VWM6zaozU3XXTBoVkR35nPC
         MOOeBPuGM7VjQiVgN/uKhgC5ZWDLsRtEvAMyBntAgJKPrW5d8fO+N7Ch7PS5kh7Q8mqL
         hOKw==
X-Forwarded-Encrypted: i=1; AL+hErEDN0fYXZjCK3sTUMuJ7OqmVa4OHvK6xEAJ7t+q8UmdrxMXZMqiMfJiUiJm2AroVa7GxSRU8X+FGQ==@kvack.org
X-Gm-Message-State: AB4q+uHgOYWZBzOmvY3AYCfkT0ckS53E9PcsvDVPaRCNLvOnOUr2QGe8
	GilPoDoQd//t1ZtMMMSxebFTwUHFumEaznjwThHJdHJpy8z8IFqGZLy7LkY1Fnedwv1ASOv/lze
	3Fi9rUgsGHBwCDycNVd4zZSRRhOezECVj5zYcXWhD
X-Gm-Gg: AZFdTZekgtj0Ok9YwogXcpFuLD0Smk53+jV4ndSQnvqaj9aNp6gWHO5gvqalO7wxuUZ
	AZ4qKiiwWE13l/jZbq3U6PShNg2hai+Ze/ugc2Hy3U2QDrRwm4HxGoZMJ2yZdpUv74LWQVFNx/b
	UZ0Ke3nbHqeaK9fdZzRiGDQXAFhUR/UeG+78Nk+pFKEaZ7ebcYgqS7ohZ9nN7gkoZe1X7fGMdjM
	p9UIXB4INeTP8ujY4ZfEactWmY2MDtFjE8E3RQqPW07mjpdReRIE/1dFFXac/nkjWutejILlmj6
	evkn3U1oxg9NLOJN0F1PXjDKbXXky7EmpYQYV1QrsTZpH03Y5Swz4GY9QeG5onzg6EiDD7c1fRt
	LHxXOKDHANTZuicUfFDC5Tpt4kdL1Zimunp+JMzaNgTbHKevEobomkjVTCxaEL484KYKm9TGDUF
	GF45woJBK9p9g5cB9D2UlqQoMylNxc93jsyNd0gpkeNq7Jtz1NUm24AGXr9bODmgDTeMCc9PR0a
	Ea2S6TQ7jfl0zCObpMaFWQkxxFZvmsBdYO6S5DzuG8iAZJNm3Vxm/0=
X-Received: by 2002:a05:600c:c115:b0:4a1:e7d5:5132 with SMTP id
 5b1f17b1804b1-4bd9a28685fmr80045e9.3.1797456664888; Wed, 16 Dec 2026 13:31:04
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
 <20261208-fix-kswapd-v1-2-21028518d649@google.com> <179687996541.3270528.1077325900897376131.b4-reply@b4>
In-Reply-To: <179687996541.3270528.1077325900897376131.b4-reply@b4>
From: David Stevens <stevensd@google.com>
Date: Wed, 16 Dec 2026 13:30:52 -0800
X-Gm-Features: Aa3M54rqixyBskY9axHdN7oq9xeuh5bfETwPOXv_KMGj1t-LaqLeyc_Aup98GyE
Message-ID: <CAOiLmNHLEJ_rgXZdomoc8rNjNLi2xMDF4iZGFzFLa-veagNtCQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] mm/vmscan: reset kswapd hopeless in root reclaim
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 4udjtkwuwa77tr8gndhfehfeusy7erhg
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D01B71C0017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797456666-858699
X-HE-Meta: U2FsdGVkX19kaxFQZ+bsCsWfHwvnAJCEZVBa4qYl5HxR3w3AjQP1zoAwswyO7Hik8xUK2PocEEkQCFF+pWKgwlsBjhRsJQxNqpwAMIj61NxJTZppy2Bb/VYa+e3xE1uxS/ucP+rXkulA//EN/6KzSs/HE06HJ9RtJOv/pD9Q7Xzr03zps9L+okNXdD58/kGURYCle/MNBW7d/NB7M2Rwzk18HofvExgFgKSpUEFKidf4av+F3+odZdoLhWL8Bpdfntmsqmo+nHcpjaejjX8kkkgkfgfsTdUJ4vLae8iAHajbv/91O21txK2M7LOAe0eD+eI5zPixCSKjRLJ8pcB0UC1XSB/WBHjl/nz4cXwvMRQatkjcv+vM2Q35VBun3sFuP5OFUEDi3efq/7DJbHeS6a15v4XIlLOBadoIscT5pGEEclvfAPJq9hE7S9w/jaXgVeNdd147F43JRGOSO2qdeQM2MbELutDTah2VV8B/n5P9MoRPzd9YwqW17hn5qPGBmbVDCM8UtN/BFrdszF78MrwSC0fAoaLrpip9Zk1JAGOmAMFtwJCR7cM6UMmb0GzLirOm0Xh8/QQCGYvoBBweSbO0AkuLnAK+yC64L2HOSDklBLea/v6oHTjPMrkh6NyATJQXGPJn26K971Orsu2MJd6W0qxbxsehb4PS87QgjhYEfayQf7GxRGSo1ljel0ETyfUbnAEQh2GOznyLQx66hx9KJ/+JlhFLqeordCPoFy7hnlcBPjouFmoLjU+yUn9YeIM9d0vQysTkHkxg/XrTThMSR1ffJCJ1JGYm0rL/HEyoFMnAINTEY5Yq6RcVswCd4olholgPYEOv2hbSV1B2mMZSj2vEH9co00K5Ytxo+z8ZUBnLXkCvSwfZqa/vCPmymShKgacQJaYjdz15JyG/WwHaijBwv2LXafhpwOSdTa7IF388yAgvYt0DfdBYBIfladuHTuMGIlRMT+ATspf
 Dt+XoA/J
 H+ziIgroK1aK27yWc9hWUatv47L2RsjVdfrI7EVYYB/Wqt+dbHsgVkj+tMjSurzVMEP4cEv9Ch/2XzQYSuBx20Wrn55S0dlVuvYtrTfMyZ/VgUPT7nA8DN0TunLcGuZSe/5r/WtAptvZaTAjrmlKYS1evZlOhquTjj2EM7gf5CEpyF6JDlZTad+rd6g+bublPC86ct09c8oMiljI3X5lkRnChKWTp59wL3wWegWieMQIeKvYKeINU5DXNs6b9GA68Y7gXHS3y8LpuV2zINtOYqrGQbTjS3/as1zMODbQRne1omCObJDI79yjsNkAOHkY3KP5Iqno0v0L24PAvWCKhWfAZPU5uYWTvExVJEw5+pkQIm93DXsfXVoy2osYIpAyc3IUr4SjgXu6Xefb7DTDcS0zrF52owtcoWt7RjGprAbkI5ZIFcs121pyzMXkLurJ/1abHwhKvr+Fxn1BesnAwrOZX8nLHwzONMbMTQF2bEPkuJ5BvpniWjPE+wQMTqdMbNrQdLqn3SHuu9KwQEqiRO4W9oUbRALg/wAIygG1IWX6QsGk8TxaF2AuwEcO4ykUxkiNN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 9:19=E2=80=AFPM Gregory Price (Meta) <gourry@gourry.=
net> wrote:
>
> On 2026-12-08 20:45 -0800, David Stevens wrote:
> > Commit dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures rese=
t
> > from direct reclaim") made it so that reclaim does not reset kswapd
> > failures unless the node is balanced. For a workload where the working
> > set exceeds available memory, this may not happen while the workload is
> > active. Sporadic reclaim failures can accumulate over time until kswapd
> > stops, after which system performance will suffer due to needing to fal=
l
> > back to higher overhead direct reclaim.
> >
> > Reset the kswapd failure count on successful reclaim in the root
> > context. This preserves the fix of preventing memcg driven direct
> > reclaim from waking up kswapd.
> >
> > Fixes: dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures rese=
t from direct reclaim")
> > Cc: <stable@vger.kernel.org>
> > Signed-off-by: David Stevens <stevensd@google.com>
> > ---
> ... snip ...
> > -void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
> > -                            unsigned int order, int highest_zoneidx)
> > +static void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
> > +                                   struct scan_control *sc)
>
> please split out the refactor work (dropping highest_zoneidx in factor
> of collecting it from sc->reclaim_idx) as a separate patch so that it's
> a little clearer the only relevant change here is the addition of
> root_reclaim(sc) below)

Will do. I'll send out v2 shortly.

-David

