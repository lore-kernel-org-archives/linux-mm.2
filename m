Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02382606A334
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I4/3vyUt
Received: by kanga.kvack.org (Postfix)
	id 2754C6B05B1; Sat, 28 Nov 2026 17:53:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2257F6B05B2; Sat, 28 Nov 2026 17:53:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 11A186B05B3; Sat, 28 Nov 2026 17:53:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E4AEA6B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:53:55 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 77ECB16077B
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:53:55 +0000 (UTC)
X-FDA: 85486032030.25.C1B6940
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by imf21.hostedemail.com (Postfix) with ESMTP id D3F801C0004
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:53:53 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="I4/3vyUt";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of rientjes@google.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=rientjes@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795906434;
	b=ThahVJk+jTVkGwdjhWcXrE7WLaXXFW6TvLjXim6G/XQg3x/dKHZiyrw3mshaOBlj9qiYU/
	x40lySkrKtaKSZPu3T1qgNobX4iFKnh89tDt84NxyEoEKARGv1W7QQSi0A8b301lP+F9yP
	myK3t9SyZbgWlmwyk8Nfknw0YlMNuJ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795906433;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=QhXunFCg9nMi5sJyXFrJ7QAHA8XTjj0+Bgp9JM1pETY=;
	b=6e+txiViXQgpQpohwuQuwIwLfKw9RkO77aHBAgKW4xDlYLE+tRHQ5Dlny3v+S1Agj1l/i4
	97+qgr8qxZd0dN4JJ8mmRJpRTzf9LJ6JV57FxMqxUKZc8hShmOxA/xzr2vFeTFZxjUrCXz
	cUgpg/gGZSWpIkkS0+uZKUCrUK82dfE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="I4/3vyUt";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of rientjes@google.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=rientjes@google.com
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so180685ad.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795906433; x=1796511233; darn=kvack.org;
        h=content-type:mime-version:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhXunFCg9nMi5sJyXFrJ7QAHA8XTjj0+Bgp9JM1pETY=;
        b=I4/3vyUt6Ea+Q8L6oCuMYtA7lvfZkRM1eo2El7YVYRceJfkjki3t3lff1jd+nLdwfC
         o9/I9pONh6Cj8z9u1aVtelzEXkL9+eDzPLLeaABCLssg49sln2vL8axJqTXt2GT+cEDd
         eSJ30Uti8cJqOmvnMBfZ3RwPzLnZ40MP0C3VATVz8rgfACle6WAhtGfFMAKbbJZiq2pv
         9IAlolqnpXDaY5owkbDi1VFOPddZbEMH25yduvXGoA22A65Wka/E6np2L6rkRGPyY1/1
         1pzKYZF6PC3dhTom0x+dJeN5/CQnSaMiL2s3enB6r6T7K/MwHXspzCu6I+Xc7UY+RS9U
         olYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795906433; x=1796511233;
        h=content-type:mime-version:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QhXunFCg9nMi5sJyXFrJ7QAHA8XTjj0+Bgp9JM1pETY=;
        b=ME1vO1HUd084peXFLmVn0KIy9hhJBQxXLdBvUd38tVGWWJlDZtyJvVNzh6XVLG7k3u
         153EI6ESVTIEdHr2P4Z5VkZP0nxyLW1VbSt4gSxpQw8pJ60a+fiGn6ja2H9h8V+GP/Py
         EjUSJs6OQ6foIr463VyoTigi1RwhYs/+Y/sAwjWLg19My19jfqR3LVyaqfFuA+oRDc+A
         71kQcRVV8ESMsJb0JdZRnzyVVbz7wfe6L3lnDiInZoygEMpVZn9KE7BCcieYgAQ2Vb5T
         r/QIojVIDtbm+DvybeHeEbkhP6YfrEddjtawefxN2/x5REZWUePQNnd3o/hFKDFtxdAn
         FMeg==
X-Forwarded-Encrypted: i=1; AL+hErGaJcWaymn0DZ3nvmGLPZRGtCaJFCM7H4crQ47OV6do0B7UqH54HpHZB2RCAMtUKUTCp+FNlsDXjA==@kvack.org
X-Gm-Message-State: APuU4Z+udInbyh9YEaC2PZqTiPqaStQ3YOhYbVPq5SOD4EHnLKE9YkBk
	9OY/Af6boGJawirsKHNLQ0DHZgbju2+Q0wfyPq8L0LSbhhTrG1RsgddU5NQ2ZHBK/A==
X-Gm-Gg: AZFdTZfszlq0Xa338Hg5Nzp1HZiPkQMF+fTYi3s+luzgdikpuD2ITWqWb0Y4B61by84
	UI8QhuM4DQ3w9Zl8HBcZyw8GLK0ornQ5lgfrDBwW80O3l7LZ/0K0vG9ukIS+/jQTJDrKrFF3FLv
	bMtyM4TdxhxTGUYFdDKvBNjwQTeC4P4HlT88dA0vBia1yEB3RhRBJTPKPMwL5no7l+7dRk1C9VN
	OLSTB4SCXiG5g0/ss3/sbGXMHQW/Co2CmkyRuqBuNBxnQ45BhaTwDvcuELztzpnCv1wudDHUWr0
	W1pSTw9AIzdUdHnChzWYvmfJra8P6IPoAJ6G8WgVhWJRrgRrbs0yo/1yHPfWvfoEURUZ66QLVmJ
	IxXWTM9ZQrvDQbMw10rO9Ys8kZP8UMfJ3RAJPDlJI3pPRDqHHM3kw5g2nIsW9A33ifx/+SZD9fr
	M/xk7op7ya5WJqJg4JFd25NWmALry9vEk3gBScZDiudNPboVV2IBRVno5YSZysUY6AaRfcpqCR1
	Z4QqKjRCKiLE+91cbV+988St+yuDba+gU5AdiHSp3JJeo4k8gDue7AEDvLble4vzd6tYJnaMlQj
	qn3ium8pqiwavP3638vg9N0sPLZ5e7wHIppVvGRDTNtqp37D5RkPeyEi696i1tQLv8X7oJyM+09
	MgBvb1jYQWMbs3tnPgTd4u6nAdrUEbiGvdmtkREn8b+WEhQV7qkzHW/CksamOEyG0du1dPTvxoW
	YG1boTzOB2pbwQB02Iyyt3CExbA1w1y2HEobvpOTM4naOMg49wRaiJJ+73Y0RdUjLvQsw=
X-Received: by 2002:a17:903:ace:b0:2f0:18e:8fe4 with SMTP id d9443c01a7336-2f0666f7f86mr25231115ad.15.1795906432029;
        Sat, 28 Nov 2026 14:53:52 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705] ([2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e457d1sm14495701b3a.30.2026.11.28.14.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:53:51 -0800 (PST)
Date: Sat, 28 Nov 2026 14:53:50 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
    "David Hildenbrand (Arm)" <david@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>
cc: Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: [patch resend 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
Message-ID: <1a4f2c62-5e7d-e8db-792c-94da59486b35@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Queue-Id: D3F801C0004
X-Stat-Signature: rbuujsf7w56i8w5jjspfru7fm1c1n7rt
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795906433-337412
X-HE-Meta: U2FsdGVkX1/tMMXOjaCLNHNP3Ly60pXYQ6dg0VKLBV4J9uxNhYfNICmozwLhrrjctqHH2qb6MPFQ+q6IJSTKHT2ji4G7LgolZ8iAn3fBvkh/bFnymrde22CSNqmszwUwKA9b5hl169k4WX4v4AJ2nm1q1UbfirDlSDL1Z3kQYCPGWW8qu9z1nuqc44S2BDD5BBUV9zxC96LZduDG49jCafaCCgI24RuaXSyfmtQ7XttfvHjw13XxRe/wHQoR+6t+BEVd7QT2emxwUqHfBEfjuMic5nXj1OoxcWWOLUIBjleum+O+bARo+GIXG6K6gLBn5856lx3f0tL8lziGor3rZS69irEjnOfMrAAPdiv8vva4UMtNTAEYkZeTsKR34XqWd37Lmt94PrgMKikvKbV7skOLG1lwyXcCCxJMwrKyu51ryGui51JisV7vTnmI0NuWjU+iN6nz6EnD6LrkLKc9y8foNPIUsVaWx8KlOLT+RA61pSfmHwpnRdKXwVBcZGyx9yXpSTPT2aosdJx2nmdMGXK+iXDXNHDmt+xcbFZvJ/oMa07YfdTkxkjJeYJ77YOs6mRBawQfBMJEMPATDrbOlEkQ51mJ5kXot2O+9G25npJDvlFS23ZKMMq/P2VJ9phl2QHTeelduyzzX9vyPOcmQTPuEYq+NWGADhDCC7ckKiMF0kcBS+niux91tr+xncpg+Hln4N6WNsbF4GU1ewiEOQIq51BtGsfPheTob/1HLfniYs54icJQaHMjE2NDxSVqCo0Pc7ueDNXsinUV7wL/Cwys+G5Ai7t3etw/YNvNOodyuMtCdHD2SwutmhEA48bsWUaEOhro9qy9Yl0eX9RQKhiny+igVJ9yAL7Z9gDhNiAkeMg5u17qMKUOKydyN1PfQAUAUkVmXjINq0VDZ1XiIRxhI41NmwB4cs0tngJ3QyNFSFk61xypxNHgcF5q6zmhTftMLv5lkyMcNRNA0oH
 PCBuTMNx
 c10rp83meyzB/oOQbK7BROsnCIE75Tq9K4Yv2p8gmzx9qJs/Tn5NSR8DxGjb1sQzYF9Q3gUU7JhnSp7up906/VArOxqBzVynz/RpPA+fK1tGV1TJ+6mkeOr0HE07u2DmeCfbHfdxmDJ9c76ExvuJ+azwhfprl/ts1+3ZqFrMoAZVjC1tzh+6MjRm2KSQNBsoI9Z5IFsIUSZrD5cXUcDCQrIOIge9FlGWZP0+tT162X65pS/Q3im1s9T9hnWdQhtzysLC4RDGNN9FI8Rw1/w+CHayvJEDqUZ1R7j1Vh+kcq/KEjjAgybQGnwtcKtPw2lM+7Pwy3F5fO/HT7UXWKU7PHE7jwtjJNwgRqUak6aY9T97pNsGqa+OMbDkDcV2NGa37EpOqzdESs/LqUtkCxJWoUkyabPCmXZAc5QNGpeWQceMnlXYgXKgBPNyF48wEFAT00wRzZTEdBrhwSEd3hl/smX/5hKiiZ0NP8m6owsqmDcUVEtrHPF0rA2RQFrnftgHoCb706WXCdyXFgianoHqwhdcjyWLtQAK2xysi6ezYPQiiEa+LYdzzXp3LH1fB/XcNg82fSQ9wIJFmMBrfM57HyRNSqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
staged in mm-unstable.

These are two additional tests from 2009 that we've been carrying
internally since then.  They were converted to use KUnit just like the
vmstat variant.
---
Resending with email threading.

 MAINTAINERS                 |    2 
 mm/Kconfig                  |   26 ++++++
 mm/Makefile                 |    2 
 mm/tests/page_alloc_kunit.c |  490 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 mm/tests/slab_kunit.c       |  614 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 1134 insertions(+)

