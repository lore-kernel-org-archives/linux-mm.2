Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69B4F606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lpnVp2Yn
Received: by kanga.kvack.org (Postfix)
	id D28D16B06B3; Wed,  9 Dec 2026 22:49:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFF646B06B5; Wed,  9 Dec 2026 22:49:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC73D6B06B6; Wed,  9 Dec 2026 22:49:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8104C6B06B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:49:17 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0411B8053A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:49:16 +0000 (UTC)
X-FDA: 85526693154.30.BF01419
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	by imf21.hostedemail.com (Postfix) with ESMTP id 16AC51C0003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:49:14 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lpnVp2Yn;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796874555;
	b=fbf6W3+/tFbiUiMfjkPz8KEI7T57ztFk6oKyuUlNBKxevlWy5gnkIC3IBeiM36X3Cg0vep
	6zFHW+SirNham/VRrBwA7u4OzYwPRebGCavxVyVmQg9AqQZ19DAN19jtB6eqHhHSQqYJlS
	r7VgjqMpwTh0j1XHE20Zot6nZq/imfc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796874555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
	b=5EFhp1ZyGZAHvftHRqaV8CGiJjceJf4SNhMCgPEJC9v7l4EbDcCiK/Bx9hwfTVePjbTojG
	cAgKgKZcWEXwHYwwWfypN3NaPkPvNTrIY8n6DGKHezZWnQ/Eq6p0bAe3rfppcS/SnvRBhe
	1izpbT4NBNetzaEHaVYZoolLKhJtXug=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lpnVp2Yn;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da3d03263so1641094d50.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874554; x=1797479354; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
        b=lpnVp2YnIEGgzk2dFvC6BHQdVK3uL2TngU3iYFyzROiv8FXq+nq3KxcXXtidlo8bkx
         xyTh9bJivK3q72j99jByk/ES28XmaddKuDNuWmdF2JnbZU+jYQWuvvE2P0TtYYefux3Z
         hwnYs7NRjONtGU845IH2bmLqg1Ufxchtnj5x8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874554; x=1797479354;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
        b=NAuywWPMsCgWitRCwBUQzsP+MPDlbEK1q63DRrCAAHiqr7f8VXu831qeDOv+UJKGhG
         T3yAFB4ZgZfmy5ACkFUPyU+RkRji4gC/mXh7ISmWMrPNUcxEkO6h7oRq7zdLLiuS/CMP
         sg5UsiN30tbkzuAtWfSv2GpvG7YrUYB++7Rn3RSd2/dAzh/JeZFJPUpdmLsCVIufSHrZ
         688Vf4MpxUN5Ssm0KBrcNJ2rdO48cIaSvZxkfJcBikMz1bFPc0PBAB0j5BNW5Q0nOW4A
         xYh3q8rgDiSiIhXE/Wa30CRZuWIGD1SqG7/uYySxzbEmcyndF2TMSYbivYNJmsT7L3bV
         KVKg==
X-Forwarded-Encrypted: i=1; AL+hErGH/bviqUIOQxqGeGiEBTM629SOTKOOTHHANAT6sj4yo5z1aye9PfhsOTo6fnsL4+830PROx2QUKQ==@kvack.org
X-Gm-Message-State: APuU4Z9ikYlX8Fl+CUacPrzXMW0H/NXhvScVjFfmmVQEYGRofL2FdKdc
	cr+7i8o0xpQbaec2dPsfZKv7KiCFciJp4r9Z+/1xrUIKBQ04XUzsMc7+x0P+A9VDH2s=
X-Gm-Gg: AZFdTZfTGJTvlNGb30srmK/rtK4u+Nkg4fA7vzesx/9iB12PcxLouRsWaQnfOckPeRG
	iL2nEjtIWwWowWuSoiue18VE0fRUQzGoWZNlHgowpNz2leRrI+ZRu8UREuzZOjIelMmQlGHnz8x
	LhzHBYNO2zmhumQMDgSXwwKTQZU0Ljb7INvzxUJjsSz48Qz8wK0M35uVrqqWzkiYNoXC62Y6f35
	gtMaobdEW6daEP2rPYFw46BzYnKHM2qyHpCAZBWCYsrrCI6nmIFkKsff+wsflPF/LmdedM1H9BW
	BOl+IHuEAzncLsoRLwZj9S+5qRLt1AqlGqRf3eLrKHLe+sNTV7SYRL8Yquta6SQLzaAvttZdWtt
	baGwEOOl5OlRppkCwn8L4hj0HEB7wNq62mBeMBEAVBKVdpqsJ4iehmoAE2vbhQO79Y1eotVZ8Oz
	2M74asvV/b5TMzgEYqoe5ZD86OkDhjNB9lONCtACEMKsYYjpGH1Sldoeuznhevkm1rXrM9ZTMJh
	lxUqi+uPmjyN/swdTwtieQgq9TKgd20c7+vrJ2GDqbeQ4N6UtpWAu1hy4hKKGqYp7HXJBuJZiej
	t8y16t80OcP4S4hiIXexLn/h5O8QZEB4ey0HY4W5+/nmoa2u4lCQl+wR6rnG6Vur9ef6Eq/GaAY
	bUj8LCqKN5jR4wV9rvr57gL47//0tl3TJMLYmA0c6otu9HTPlseQ9EIjptUGGG8vUcFN0wVYpw8
	1+4o94+lvtKiWwOvZSOWtgINe6jE7DyDSsACgjFsAtVITO8vd7exl429m8UMmVDaXSaprRyyzaV
	hxuU0hFKPk7Gf8rdLM=
X-Received: by 2002:a05:690e:4002:b0:67d:b6db:e65e with SMTP id 956f58d0204a3-6802db0e517mr1842367d50.44.1796874554176;
        Wed, 09 Dec 2026 19:49:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364eb5fbsm19260037b3.6.2026.12.09.19.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:13 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Jan Kara <jack@suse.cz>
Cc: Usama Arif <usama.arif@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org,
 tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com,
 ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the
 folio lock
In-Reply-To: <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-3-usama.arif@linux.dev>
 <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
Message-ID: <axohNmbP1Q7wu6CL@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 16AC51C0003
X-Stat-Signature: s7tajsgjwjzhhci4bykwjdyp93mn5ttu
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796874554-103220
X-HE-Meta: U2FsdGVkX18ZI8/BbkX0RGvrOzHLIPxYDGeKUBvJYVUdEpVrShr1fO+ASkQ7wO2DRxnHKm5VdjAWt52+BbEJSdOPOsFiT2do+tZH9qqaMW4EDb6dCY8ac2HQ/DYIs+irqWgrHikmOh0cCdkdCbCM+MfparE3sUbb4rxBBLbsdQ24HS6W4+ZFoYDuWAP2SQxnnCI7oAHhUQ6aBoKA0zMosngFe9xyRLd4YBIvZTi1x6s3hI0dNTeYwwaB6wbBtmSOJDYhi7StPR5jtzFFNYqPsXU06Vat4xuFvOr3balFKGzUnaA4wKLLGR4RTb83/LQe++a5+1xyPbmawfnKJUNahOC0ucsG0Yo6oblVb0IGbIBG5bMcXNd5G+9ESA808ibv2hnrVyEskf1lTjYLDFJ3a+xqaUoZAo9MUkUuZDtcYwWsfzOxijUkYZK7eANABE+VkUwY8kmI9U474rueC/skY8eJ4Ab2S8aMwZENXrK8ETBqE9JZ4Lw7jVL0BDlZDEq9ErcAHy/Ca5Iz/6CApZNuMcXs1e8/UVaRYmapY2WssCdIZYSW+aNVYarYUAoU6ZSdmOPF2XNX4hjbiYqPzW/dikCmPIjISuF1waAQpKNyY2vSBB3PIUJrSpZCizkBSm3tJol7guBRBN3wmseFBBpcI2l6WkmvtHR7hJ9Xm74sM6Ranzh35CR+J+cr/HcAtkXhYs5w/6t6LLKVtQRRgdO8piIwu6zHwFFyj6BgyTd9qhv/sUsq9yqkPX6YaDBx9lY6jHCc1ULea+0DergQL/6uy3OFxROAeyGYkoJBeEe+PcNO5ESFXIp7OWzOiLbrMd1wu9RxJWtVV/mT/K7bhLnftjaf+GIStBDcko+4OXOoJzaLkm4XyzJsf2uXJzEbNbl2RlrmfU+ymnP3UQ/0VEVxldZTlLmhswcskva7aR/enlcQvhr8amELTyZx+WFowq6iIRusMsU+zZSotLHyCs4
 xPDQFHyK
 w6UvIY2C+6FHiec8CCJv32zoicViFJXCj+Vx1YjSsBOwTZmX2718F9TDNrcKkgBM6SD0+x/Ykpx+OqwCDtjSKKlTKbT67m7G7PIrsnTWohupw1l4CaTORgneUrOfkUODlguXZLGZh3TmCvPXMmcBpLA19k8luHDHhZUYaV3OdvLeGRBMLgn6xuDMkJK2tP70V8S7MjRpZWNm3o7qMitfHxmEnSWoO09vnshcva4+RHFqwtPudBJcdolClYq541j8CuNoX4eNDOWlAmQWyEgPvetSM436YUGJ7FpdJviU+8r6grJa4o3GziAfETRJonoEekegJRnqrGlaYNmDYKjcIh8bej05HmlAhLxPC2up4ASXG295UACWMfToHqHo9iqq1Sb11Y8pxrpuZLYhBcn26M5AW0ot65inSIK/+Fz1+YWSplDVNvNPxWWK339fTuozSdWcB+WngQaM7Lxswo/mb+OH69wketyCEReXxqbK1fg0uCsV2I+ikQ36qXuk3S7OUTMnKe5gpOPnjGTNfqIGPJBVWSpl03FagNyP/nUrkPy0i4NyINxwvU0csHh0HTm9SL1gYJmBcgdCCpuLlB6x1P3jOhSM9gGoKWxAvtC5Cp4aNW4/EyuSGTz2NR0pu3U4hb27i8Lu5Hw+Vb2/vg6iGPKNm8q0NfAAbU0jt2/TTIwtHjSYEeYjcBaAvC6R1rXxFk9KncKnDWgtAd2/F2IMeHjCXJ3Y6Qaaq1rD8JhQrzoFGhnc1slHp+DJ7swXXlgPzSbEeohdhGfp6YbISYUM+OhqKvIDyL8tmd2NqfmwEEYroJoabiza4fj49nz5tlSQJE3w2Qv4gVFthGEpae/fi5qM7/onJ/mc71HMdNjQtiKazYS0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jan Kara writes:
>Although I have a nagging feeling I've seen a fix for this somewhere
>already.

I suspect it's probably this one [0], which does something similar.

Chris

[0]: https://lore.kernel.org/all/20261112190911.84702-3-snitzer@kernel.org/

