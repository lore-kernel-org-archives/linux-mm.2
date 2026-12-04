Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95CAA606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=CmuKGswc
Received: by kanga.kvack.org (Postfix)
	id EB76E6B05B1; Fri,  4 Dec 2026 05:39:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E680C6B05B2; Fri,  4 Dec 2026 05:39:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D58456B05B5; Fri,  4 Dec 2026 05:39:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id ADE1E6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:39:03 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2DD39A0229
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:39:03 +0000 (UTC)
X-FDA: 85505952966.17.8EFD827
Received: from mta20.hihonor.com (mta20.honor.com [81.70.206.69])
	by imf25.hostedemail.com (Postfix) with ESMTP id A8D99A000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:39:00 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=CmuKGswc;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf25.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796380741;
	b=7IC+LRlyUOKSvCZxui4PnvY91f22/t4eDgja3dG/AOTIXwq0gpQrPabcuDr1q+5fLTu6z1
	zyl3lEpKm6MjRvTQaPE4xAOEoI/t6jHeHfQjSMoCeTHNpNbAeRadOn+ut3dXb0EmeGccsB
	sVTu98OCZHqz1uZnKlBMDQYRlkBTnFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796380741;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tjh9bHGVZMxJbjczA8CxXjZmJ/oDL9ndk89y4frIoNY=;
	b=AXuItsJ4RX0MwkJcS+0YFeW/j4pOwTF1x32VTaR5YHaH2LYXpv7mhDBBvryoa9jJJGp5Z1
	XZhGr9l9OnRd8Sz6aaN4v9mpWXfejFZxqX35ghmXu4bLQAouYiyT3xilB28kNWwU1x5FwI
	nykgJapiap/cDKLy6XoviZ+/6GGOX/Q=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=CmuKGswc;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf25.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=tjh9bHGVZMxJbjczA8CxXjZmJ/oDL9ndk89y4frIoNY=;
	b=CmuKGswcUW1GMksfBS31xUYresZR7JhBUosg369GAtJQlswOmkFJS0TgHTW2KASTXrxJizXtz
	fQKkl6Urb2imPwI5qOjkR75E7cRpXlrYg8NiGHJK0aQPMVgWQ4IQt/LW52UefMndCZKGo+LJjUe
	c75/JHsAtcdZgSn4sdqbfzA=
Received: from TW003.hihonor.com (unknown [10.77.199.161])
	by mta20.hihonor.com (SkyGuard) with ESMTPS id 4jgnzP0rkgzYmnQk;
	Fri,  4 Dec 2026 18:38:57 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW003.hihonor.com
 (10.77.199.161) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 18:38:54 +0800
Received: from localhost.localdomain (10.144.5.36) by TA012-1.hihonor.com
 (10.77.199.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 18:38:48 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: Chuanhua Han <hanchuanhua802@gmail.com>, Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, Andrew Morton
	<akpm@linux-foundation.org>, <linux-mm@kvack.org>
CC: <tao.wangtao@honor.com>, <zhangji1@honor.com>, Yu Zhao
	<yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>, Kairui Song
	<kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng
	<qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
	<axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu
	<weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>,
	<liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
	<rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Pedro Falcato
	<pfalcato@suse.de>, Jann Horn <jannh@google.com>, Johannes Weiner
	<hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	<linux-doc@vger.kernel.org>, Matthew Wilcox <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
Date: Fri, 4 Dec 2026 18:38:56 +0800
Message-ID: <20261204103856.71027-1-wangzicheng@honor.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TW002-1.hihonor.com (10.72.0.137) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspamd-Queue-Id: A8D99A000B
X-Stat-Signature: 9ywn7ux3siqwtztghci8n7inbz5rsgyj
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796380740-771578
X-HE-Meta: U2FsdGVkX198eUudm23rzZ6BW64rjuh2Yhz0KsQsETDsKkbsjbWubJjNsb3edTjY8JlDipY57N2c0iFzGyplq8nxmjsdk5ubeX5sOC9yQcnjvI85MXs8uYohnE1tozzuKnX5jrb/qTGRRk/Yqmud/iYvAVuxpawEEso0XdM38hX/mRpQtFtodOewzuf5CfZq64zgovQDG7S/obMjk32lqcz+lZLKjrlB+2jGnlYwblV63brHPCpNPpwejrlUTNbHmLtZv+ymwnhq4GQvXn85WzRiJNERAOzkoyTiyWHLbjgmsw6nUaIXtrCAk6oIoy57PhT0s1VIhcs73SB8hFtRBYZJ/kIy63aQ6YWUH3q2DrjA3LUKts1u+vNWRheqVLU7AQ/GId81wTwvAw7NBH5t0rOVEgFkopplhFYGwmZWrbzmfvQRLq6nvkVsGAsUGMJxHBVFsxotDrjfA/qUbuMogENpTu5YvBwwOvwsZGUJX0rNPojBsH8+dqZF4e5DUrPE5HrmhrV8SYz43FeXp3hELff9wjW+JS1TQM6JbQd+ft3A3TUcwENTii31IzLnWoX56sX/+gCLRoutBDKUMj8TPdV9V/8PRL21jVdaYrdyLq3D6AkFHwjWu/SAO/Pww8cXZbgkvQnS9NjthJvbDEiDOGeUEPbFOP6pvVG4Xxy3biTgreqjNCU1C0Ig+cUl00uetK7yrucTg8Ml2fsHBC+vKiQvm83NJzsLIvuFb09MiiTeFdMfaBAgUSqVZhTfLOsofIEVgzGG5HcQ2U7ksAdYq5QKvWQfwhA9yWsCBlR7O/QLl2UX4WDSIDjHaf9GNpUAgskxpD4f6SbPAdJsPfdDRAIcbgPT6a8hW/eAuH99MKYfqNPXlmVJvg13i8hc2rBs0zwXJSUqkgHAdvN8HA/XE578fWpMrImNvvqLTC7776WUJQmvAxvh98aKyz5DI/Avwh6lQyd33Zet0F//q71
 HEmobojm
 zHkaE99A3A6xjHSdAwlTIkqIpLgmW8suXHW6zUzTI1ssuDCyzG7kQHoeVAtxf5Iq0rGgq5i7Ca4VSorbhn6cF+MMbfqS5duw5icYWaRbYlPsDaTJbp1i7BW6MmDEqBvJ7Pb0iDf8iqaAf97tZoFiPQ044wmOMhzdnKqlNK01GNGoDo8VY25/CmvGyO+p/S0on70F6JXxklRx9e4XKiUMpCYye5mFAJgpMfXOiSwMRdpetUZm1mDk1o2QW74oBnd4ROhAh3j6GqDhcSp+TjS7agFQPeTtPv836DCrZD4Stsq4vs7i/rEb4gpf39toEihX8/Gk1bBx+6Hbr9rEY7UBCMM8hbBSM36IiSWmZCTPSNarwlAcOBoTFMQK0IVbehiv0fhvW7EpMEvs4o2pgnRVgJiSek0aC+Ah/poOEIov6bsPDRAji6kZSiLpLH8DVqvSsvTb7KaIm3UKefxzHFK4IewY1Y0si8k0MX7gh57MjcbrrfNFygOSSp3X2+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suren, Chuanhua, Lorenzo,

We hit the same stalls (140-250ms mmap/munmap/mprotect waits on
SurfaceFlinger and Launcher) and have a measurement that may be
relevant to the try_lock_next_vma() direction.

In 3 dogfood user traces we picked for this problem, each with janky
frames over 500ms, a direct reclaim task doing the aging walk holds
mmap_lock for 140-250ms. Over 99% of that hold is spent runnable,
waiting to be scheduled; the aging walk itself runs for less than 1ms.
Each trace has thousands of direct reclaim events inside the jank window.

A finer lock narrows who waits, but not how long. The walker runs with
preemption enabled while holding the lock, so a round can be preempted
mid-way and the lock is then held for the whole scheduling delay.

Since the aging walk itself is already fast (<1ms), could we simply
disable preemption during the walk's lock-hold window instead of
changing the lock? We are testing a ~60-line prototype (no new lock or API)
and will send the patch and data separately—mainly wondering whether
you would prefer bounding that non-preemptible window at PUD or PMD
granularity.

Polished-by: LLM :)

Thanks,
Zicheng

