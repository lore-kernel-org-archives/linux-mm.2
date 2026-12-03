Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D778606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2KHJte6
Received: by kanga.kvack.org (Postfix)
	id 864E66B05B4; Thu,  3 Dec 2026 04:55:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8158A6B05B6; Thu,  3 Dec 2026 04:55:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DD056B05BA; Thu,  3 Dec 2026 04:55:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3AD6F6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:55:08 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 13078C0646
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:55:07 +0000 (UTC)
X-FDA: 85502213454.11.1658951
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1763A4000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:55:04 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=M2KHJte6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796291705;
	b=HYDBSyzo0aoq2jgIf/ZTfOBlcBfhzD5E6+XaHw//q/B9rESP17wzNVI8vZ+hbgj18ToYgD
	FpnLBf+QldbeIodJOB7A9eKFiu4V6mmQ5kW8SmZItirO6+eB0TdBW1NBidQ61ZnRj8Lobl
	HYqKTfIbDN6n9RIO0rf1TTDZSQvEcho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796291705;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
	b=FTQ9seMQLRY8ucMtjKrWVnZbwfbu47vDK27h+qs0znx/e93YJCAQyZba1uXwFM2qpI1xQv
	a6ZLyr0q5T2H+qTf2zM+pSEs6/B/DBhVjDZXx6q0Arv1fa00+n/LmEQ0zKIcaV/D/QWfYH
	iMq0hBb0QAYpVbbPn/zMJdm4dCnJS9k=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=M2KHJte6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1629030b3a.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 01:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291704; x=1796896504; darn=kvack.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=M2KHJte6JLLarBls8HUgmYue3N4lsSxlfNIOL8BOrKh7y5wBNHapDViPPAk8CKuOJm
         iFgzYlCP3tMow3uC3AGFgVuPIaL0wvR4ZH6BKWzQbZd9B4RFXdW9HpjuxzqNl8YfkhBU
         VDpuG113ygvKaO8UB33t78cFQOfeb32zPNcNNkXCEk7iJXEszYBMsKmjS+APnI/fIMGW
         pV7/yN/FNP9tL9ktFILGfH2WT+pegKRxs55FgUWZyDuYDAdT+l+w5izyWhbHqH/hxyJk
         z1LwujCiVq8cJtRkL1zp6LSjyy5/NwTImql4wD03CpQJDUetJrd9eTYYmH7Oz/R0T+52
         GVVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291704; x=1796896504;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=Bk8lA5MiW7kzmFh71YP0K0+mZcsfUNnA3sutu/nLKqb75AMJwGw2QVNEzWc6C40h/W
         wc9KIw/S0k4fpzNXnvHitJl2TfBObmv33nNBCocI9KZjYrtlOviYb8Cv90IMfnD8qQ1M
         hPwPRIz9dmyxZB3Aec47X4AwZjbmyrkxJQC7mzU0FqaSguX145vtc2hhZLCMvXFxkRo+
         Jwpp5Opnyr6BkVnOcpC9KipwlxTMh0vsK0JK3AkNetu3XwIUot893Spw+qIFUvuWD4EV
         YeysXyS62TuyUpK1YavCL4tJN5TG7SEn7nteFb9nt7ezGMwqH/SbbKd41SbSB3lxNSev
         iREw==
X-Gm-Message-State: APuU4Z/SnWmq6yYX2exShw0GOSs062RWxPP9WyNQKryihd4odURIzLjT
	3pEfuau392cKJS5IuHTRSRSue2MH4MjZpyOl3DnRNuwKloSjc2+f7cyo
X-Gm-Gg: AZFdTZcVq7jg49la1X5z61ek/0aqNkUm3zEc9QVXJCp2N97qIQ6puU5JN9yVilORvTv
	sYJtSJ1+H+QmEBDjeRSn2cEY83ttES3kMn/eMqAfYQ0YqFIMc3vOEvnwwmDbRhhDwRcv0s3LNrN
	hbFExSge6ErtWqEBW3kteBuGWJbFOrMQTmFfITjFYar7esFhoGiceZoNGkvmjI7obeH+BHDKHE6
	L57YEbQwNtPJWgnIcEjawIaUvELIxOHmbjnMCM3qLPy6XqF6M7O+NhG1pJaY6nyiz82xrD6to99
	tGrmOOAunUC2d0p7OKbx/kzgbGGk5+jXcn1iPt8CKSr21VUngLU7Vn/wwtdE6N6gScFEp1aRQ5o
	DH0FPO/3FXqVrnmkBFUIS7MjDBe/G0/5LWusb6o6UNSBMbRwtR1HsKkAxYTenI3rHnqkpB3vttw
	vT8zMRNuX1+0MFroZxOcBRQdW4vZbXeJpOFUv53u3z6Sx+Wu+sgClssRgGES917uj8eGVoN0Nfv
	Vl2D3frHitekczIjXDKHtmh5iP8T+71iVrdCy7EmZpKTeAKuCZ9k5mDk2S2P2HKLK45zh9EIccJ
	0zwQf5mzotKnpYC1S9twSg8l6mZUXH1eMiLzIW8RzMN43d51YOxwpzdPtW41YA==
X-Received: by 2002:a05:6a20:244b:b0:3ed:bbab:9386 with SMTP id adf61e73a8af0-4014d35ab9cmr43413275637.42.1796291703712;
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14888567a12.20.2026.12.03.01.54.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Kairui Song <kasong@tencent.com>
Cc: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Nico Pache <nico.pache@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Zi Yan <ziy@nvidia.com>,
	Gregory Price <gourry@gourry.net>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	SJ Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Yu Zhao <yuzhao@google.com>,
	Vernon Yang <vernon2gm@gmail.com>,
	Zicheng Wang <wangzicheng@honor.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Kairui Song <ryncsn@gmail.com>,
	Xiang Liu <liuxiang.277@bytedance.com>,
	Ehab Ababneh <ehab.ababneh@intel.com>,
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Hui Zhu <hui.zhu@linux.dev>,
	Maxim Muzafarov <maxmuzaf@gmail.com>,
	Tianyi Chen <hi@tychen.cc>,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations for MGLRU
Date: Thu,  3 Dec 2026 17:54:22 +0800
Message-ID: <20261203095442.49295-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: r6yp3uy1dkwnj95m1xbbh4fqrd6b47eh
X-Rspamd-Queue-Id: 1763A4000A
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796291704-198150
X-HE-Meta: U2FsdGVkX18s5VP/iq0L552C/UUsXkWZLEKF+dblAEO5cf5q2V8xPLSjGHvLaEGAz58M99q/6TmXh2XZ/jCcC884etlQgK53RSYZLHqq3c80JkhsOU272js1dwZsZvr5EwXcPnKPdcr+5NekOEtAbAolkFJ3+hCmTwGhCuxOr4v6OlFeR7gXCkWBq3fRIrb7jYYhCdTWitfqEkPHqH+A2oNlg9rlOdZiDnscA+pAw7sB7lbDoDs6/k9q1Sww+Q3GO2jVLzK884On12CXdVb9hjUyf8WQQwsDaceysru+18GLtQ+m2l6yM2E+OyuwDWUKTcTSMRN51tPHb/bJz3w6TxBRD6c6QIId8JA547BpIAXcOT4jAiDAPpyDYhVsPXIIXVhaa0xvWIKHs2XG7/KhmHjl/bxjytTY1QLsDmD66WjefwV8igddJhIQkW0GfdIpKQEZ37gSK2Z9Yd1u6/MUDXi5zJbLpLFdJfZL6S4+IMMaK3Rrz16ta3AUCEBtCYBqOAPvtQtHvp/y8f+YarHIkWuPioNMPCCdnlLkXJcOvM9/YGpyTrYJ4pQF8auB7IEc8JK4Xp6FgeAcv4hf149toHCEFRu0GtjuAzTNjCYmAsYxp03YAzNuQVsSBMy+EFmXoH2D/2yM+zKVihn8zZKzHhWaNudae+H5XqU9ptIZ6W8/8hI92BmrVhOPfubWfZ6GMinkghUmXB+QeebAfYxACBqy51jxLKwIogopEsbUfpZELnJpRMGTCj2qsBihrNpKWPEi0o+WIPMyvKD3AGmNdfCnln8Bl382p9UQ1DBKDflvkT5AsZWhNX3Le++5dusMuu2sLO7CZZkYap5QsQWF4k0TwExqjdMxXnV5tjkpM6ohLILpkvhtKqz7+cmr1kLYNP/dfEyixn2aPo/sBEfiQV5AKEJtgvl6LanAtUNtfx3MkHEQM8n0+QKtUpL1DMG6hzJ6iz2TD3XGPBAGYe1
 ZkWrme+M
 YqKhDDzQyM47oysbSxR0gnZk0BgqlE7B3e2UyTGQnchUDREWm9WRLMBdAIHRDXnwTZ5pFPo0ohRy7gXkCoexjWSS31cboaIS3m5SVth0gS/VDjgf6dz4125/WQwsw1OOwCMBM2YNzAkcGmZqeP+gPbuza5nEhUizoKPXxL3asGS81KUnhO9W6TNqYeV+25VDv6LEIQ6oCL45tvaCCzuxhV9fET+iOhWWPYaI/xHVNJl59HiePGQsaQV2ja+XmXtKXXkpercHt8OREwTt3sXXRHtXzYrNcpJV9rDYGQpfkMVnyhWKbYlgrTUuUbMrRaRi+vvKG9vJgbPACskwRQCtEtI2lNCrr9N25nnQJMTkqU1CWisXTTQwCIbORc3ATAZ+i6T1gMV98qzGUiQIFK6AvqYXHKWihj4O32GB6B1WTiy0Yr7YXb3g3PfB5cOrfSnQkjdcbYAmhLgVz3DlIbLQhZO81va7NLv7abFF/dAIkatpU6WDC1zHhzHZAaZc/KEpNzgY/2sPWT+PsSORVvZDwZWyqlCff7mmA+Fd/vu0T0meDSEJyPMB8sF/s0Kf0hwd76Ex/Ua/WWGMyHL6x+1APa1rhfkyXl3P6wAYwlM671UxdtZBigrjBf9DKCwifhc3QST423v5aJLyFuihtWzN9Qw/F4v2P8GAo6Zltf1ScwY5BaFzgwJHr0+Waq8nT2RPKFdfrIRcw4YFYGq3VvvBZoFZjjzmkNW0iBVotEY+KTmfr5wPoAVPsgijIHw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kairui,

> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

Makes sense. Clearing only PG_referenced can leave a nonzero refs count
under MGLRU. Using folio_clear_lru_refs() resets the full count and keeps
the PG_young clearing. LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>

Thanks,
Lian

