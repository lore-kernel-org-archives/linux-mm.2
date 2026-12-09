Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACD05606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kg43Zq3T
Received: by kanga.kvack.org (Postfix)
	id AA1A16B05B8; Tue,  8 Dec 2026 23:47:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A79946B05B9; Tue,  8 Dec 2026 23:47:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98F9D6B05BA; Tue,  8 Dec 2026 23:47:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 769446B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:47:32 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F3F3A802E7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:47:29 +0000 (UTC)
X-FDA: 85523211018.24.5EFDB64
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1FFBE10000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:47:27 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kg43Zq3T;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3Xt0YawgKCNsPQBSBKPADLLDIB.9LJIFKRU-JJHS79H.LOD@flex--stevensd.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3Xt0YawgKCNsPQBSBKPADLLDIB.9LJIFKRU-JJHS79H.LOD@flex--stevensd.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796791648;
	b=eojjectcP8TklkUIbA7rb6YQKzJeGY2WzfQVcV6iMUzjRou90mzIMgvCKLh2HDGmsonP4y
	wsxortvzZv3wInXQfbEe73OlUfJrVYU5s9b+rJLL9M8GurSA1pyNkwFeq1dN6+n5PL0fn6
	FKUcT9FKH77kIObUN+JNjrGO7cP8G/8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796791648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ZL9dwtP3ekpydQQVttc01npVMjvnR1vVTcA1ymDcbIw=;
	b=EUgodOdj9rTeIvxU2931XgZPaluDd2YlV9v0YsrzwVkKOCKbPRvfV4T+IkhwZIBSzeCOD6
	EpRw6lZ645o30fWCJ9HBunhkFJ2xcdWomjKGjnH59nYj5bDErGgr0hUagjpYjaBA+GMCsY
	WtW222TGNAPPD9+O9lGdIedLCJgG+Lk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kg43Zq3T;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3Xt0YawgKCNsPQBSBKPADLLDIB.9LJIFKRU-JJHS79H.LOD@flex--stevensd.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3Xt0YawgKCNsPQBSBKPADLLDIB.9LJIFKRU-JJHS79H.LOD@flex--stevensd.bounces.google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387504b29bfso1662833eec.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791646; x=1797396446; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZL9dwtP3ekpydQQVttc01npVMjvnR1vVTcA1ymDcbIw=;
        b=kg43Zq3TrBh4WhZsW8D+lLzA73D8/XxUhR39d0c6meWmUMw5BHCz7P71oeNULFQ3GX
         u7mcWu1zuVOqOOR1D56erdnVQHskVb1y6wSU/16/Qx83AOcia2n6oNGOe4UmNZBVoOKa
         whHNO2BfK1l21AlSL28QD9JhP3sO9Namvxmoz27Z33zl8LfTBnqO6NzhZY/zqkcgbiw8
         x/AHuSolvBqMfnzSYMGp4rRot02OSl09jjqijTwvPk2H4nnIWDMdn7auohKIaw0vmz4N
         P7RFWKiW874/MO6o17Qa102OScZxC8j3J17tgwbsZAG+GGZzJovtUX5bfbGc/poXHYfl
         txBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791646; x=1797396446;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZL9dwtP3ekpydQQVttc01npVMjvnR1vVTcA1ymDcbIw=;
        b=M1Y5RQJWIPC6rnS7RDRVw07WzkTKEJ4fdGLgpCqXBv1LTpvDqR/OJrdGpOBb7ZFCI3
         ZyyTUSNp9MdKLNCU5wXSJVe19tWE3twoMFecOex/eiS8S0uw2ncBYwc1/F9TP3iN6k/P
         YE72IzOmLQLkA7HvFIdYB0yQNYwnyDuby7fRl021qsNKpZYaUoWGIyzVjq5zP7dMJZk/
         36XNuO9TBNm3PcBFxX53+PyDKD/5Kj8m+mwXLnP9AgYyl/yQvgylcvzgXeM/09qNFsJv
         dU8/lJz0b/3XE30e/+s7zu3XECB525xvSdqDP4h5+8d1O7sRCAhHFb0V6L7Kb9KWtDHr
         1QLA==
X-Forwarded-Encrypted: i=1; AL+hErEkHEUn1SN0NQ4rDMZC8JUaG5/IIGBiCmnsQQcB1OOPVsh1GXsPazF/2COqijr4itO2tYCKm5pLww==@kvack.org
X-Gm-Message-State: AB4q+uEXAm21EIcgWHDLoHqIycqnFarnvXSvkpmWYmGOL1f58tEvE1PS
	5sefDVow91ryNJonC2egj+DFUhyJ0hR7wOHIJ4tsebhpX0awLj0yc2cbqbEmq9tTHYn3StZV1kU
	OQGRCNA3tRaRyYQ==
X-Received: from dyboy14.prod.google.com ([2002:a05:7300:ed0e:b0:386:b9bf:ecab])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:ea8e:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-389bc391f75mr1500418eec.32.1796791646238;
 Tue, 08 Dec 2026 20:47:26 -0800 (PST)
Date: Tue, 08 Dec 2026 20:47:09 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAE3dGGsC/x3LQQqAIBBA0avErBtQSamuEi3MJhsoC6UIpLsnL
 R+fnyFRZErQVxki3Zz4CAWyrsCtNnhCnotBCWWkEi3ufosXWs/B48IPJZRGN5OW2nXaQfnOSH8 o2zC+7wdH4fb4YwAAAA==
X-Change-Id: 20261208-mglru-aging-fixes-1654b515c95c
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791644; l=1235;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=EkHH+XZIOc9uzNakf/qP1Qti3FEfy0PEPT2GN+CVpGc=; b=PpQav7CuTWAwDbYSLpzKA1ivv47iipIaEc5/rRAJWAlb0X+1ezVt92iQbfYcoAuvYaJq2Nf5k
 x+UZ8a/IR/sANv5LGp1W9wphYghxi79xyH99T6PBXh5Ec60zCBd6mDz
X-Mailer: b4 0.14.3
Message-ID: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
Subject: [PATCH 0/3] mm/mglru: fix cases where the memcg LRU stalls
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org
Cc: Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, "T.J. Mercier" <tjmercier@google.com>, 
	David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Rspamd-Queue-Id: 1FFBE10000C
X-Stat-Signature: 5jbyyau3d3fpgc3wr9t9owjrcog9kfzj
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796791647-22594
X-HE-Meta: U2FsdGVkX1/Fqo2HcMLGGYmR2lGjmejf2RKJNNLb5ziUYwOEBy9U/rTs/BQAzG+iUolCPq2m7iVlvEATAPFi/P4sn6F+c+qmZgVuT4qgw+pS9+or2TqcrVLPLCqcCmLqH+hcjxNuXd1X2KI8eHB/mF6ta8yuhA7BqX2WUs/fLfCVYbjkJxz20PIw9HsXA09S/D2OEI42ozYmmdIcE9nt66OrAsReafp8/TlpDsKXmZY7AXoDuEuX/eT1jQyk9spU00T7xS1Zyknj8Xa3LgcT5V1xAxNuxbSGku/AN9zmg6tQ88eJdP1O3h6BjRlYSNyJ+7N3CtvI8FMVkDr7FoGo/LoXyjZng1cgDyLcjE+7ctm1Uz5JtSbmGAh3Aeg3uEKi1qNvkJXAInaWHZauZrCoFokRGgfWQps6D1ySfH73eiXM1ddgXOkCHWbGAlAI+pwlUogTd40RjD5lZid60TxByFyYXeEeVOJ/LUbhcBJLw2N/RbmJf96mwcEWMlB57cRA1cnPBkUQyS/j5ah35LKURx/l8rawUPTeoPci79s3w2M5Hby0ZG1H+glvY9bcwZyuA/K0F4EsquHeYhxegiWpTADES23rzcNO8gjFA2kRXy/Qnr2xdDU1gW1fDZu1eXQRBTIjzDd3k6H+WYGhAt5XlOJShclrHJ2xrNLC6fzri9lAYo2Zv2REY8KUhqflkj00s6eOMQwwAFWVFs/CF6T8WCfZj783YrRpHUhJihLpjsVsxlF26jg3CjAkZaKT7V4JcnIzkzYyVLiDK6y7K9RH4lJ3QfJ6Kw3u3O+YY/foUiTpi8Gg/zNNYEnAXbhcgHm9LpnPuBQtB/N2yJQF4280yZxOhlAPiNdyKENiHEX3D0dvJ5BQ2RFQ9L6FU6DT9txxYyDLSZcmbeGYyhFleVC+PmTtZL4qOqFIYOWmFCEEHxF74CRHnm8AKM/QJwg2IVjwVtp7nxB+3G53b7zmM8Q
 R8Q2Hio7
 VsATtEWRyT2uhXh8Yj5hbdRLftzQTGeKcxRTd7YSn30TQ376veedarZKRVV11lK1ycKcZyIrHt3ysuo+2Ob5subudB5wlQmJ3atvh1CreXVwWCE+/EjFQWAfxlZ6ijmoB1TRilrAjGb6LL5Mzk6eiMqJSyYQZPnOFACyRqHmfuIu6eNWh/6fOp0ZhxGuMF4o51QI93/MIRR4LfFoz6IZ5ArEn6bk3rH3LbfTSfMxqRiq3UV96rRnSwTdmKsQHzslRjV5362wm794yvVcawKOlkgo5TdEmOYhtmJed7ltoUI/vydOb4FbiWriGWtZCh6vLLUIQDCRJ0DFZPk3ShQF5yIEmWyaYcehx+hxJzXu3huN9NmujXkYKr/bx1qy7CJgNAXg5KCZP5WewIkXYVSpqrkM7mRPTl4iR1ZEM1LpmsTcVa5ja/6iXzKQlKkpti1/0gpIZY09hBBalOP/cdlepDueK9B9pLxKYDRaKy/v0LXH7y10nCxKbQR6TIhpeBK4mFdSPHnyzKPhlhIsWDKSB2vGttYnaA4ycx6vc0jHC6Wt+OdCGuDowSCPaa+mYItJCkpnkHz4CMQB1RY+G18rI+kcyxqzywZXBH40xY+pQ1yBKImgP4NXTtRHlW1UtxZK4gNvTfBk5fiXnFemynza+ZQs64+dUIgpB11ChkEutm70xQBV1olZ8dEAtvElKigpBt2ol+Tk65kkIWKbKOKTrvFw9mNd1CmK8s6Kk2FWaDCJQlUVtmGPJK/apEDhU/jvpOhXCNZROnrqdrvXzEehL3M4ZCA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since MGLRU only scans memcgs in the old generation of the memcg LRU,
reclaim can stall if the memcgs left in the old generation cannot be
adequately scanned. This issue has become especially acute on recent
kernels where kswapd has become very sensitive to failure. Under
sustained heavy browser workloads, on my system with many memcgs and
MGLRU, kswapd ends up giving up very frequently.

I have a separate patch series to walk back some of the increases in
kswapd sensitivity, but some of the issues in MGLRU are also worth
addressing.

This series is based on mm-unstable as of 2026-12-08, on commit
6e0881316159 percpu: skip sidelined slot in pcpu_balance_populated()

Signed-off-by: David Stevens <stevensd@google.com>
---
David Stevens (3):
      mm/mglru: rotate memcgs as soon as aging is observed
      mm/vmscan: don't let protection increase the scan target
      mm/mglru: apply protection in lruvec_is_sizable()

 mm/vmscan.c | 43 +++++++++++++++++++++++++------------------
 1 file changed, 25 insertions(+), 18 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261208-mglru-aging-fixes-1654b515c95c

Best regards,
-- 
David Stevens <stevensd@google.com>


