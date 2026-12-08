Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15751606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=V75Fsu48
Received: by kanga.kvack.org (Postfix)
	id 22B706B05B0; Mon,  7 Dec 2026 22:14:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 201D46B05B4; Mon,  7 Dec 2026 22:14:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 118306B05BA; Mon,  7 Dec 2026 22:14:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D2BEE6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:14:38 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6CD291A0A7B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:14:38 +0000 (UTC)
X-FDA: 85519348236.24.3ECF92E
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf12.hostedemail.com (Postfix) with ESMTP id 7E17640009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:14:36 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=V75Fsu48;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796699676;
	b=yf8fVd0jBjIiOpFxlQ5wB1uWTwiMot4FXSp/+RCl8znsE1SAWZ11SBMN/LyWAuYDWY/L58
	MoMEjRbJ9enxfyROdMdZ3/N6fnFIZ4lZL0viLMdvZhSorXjyIMukxkVS1nXaxgKXQ8F54C
	2LC9QqH0yEp9rjty3OHB9lNGzTxq710=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796699676;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AdBQ3g4wkY+5oAXRUJLt4J8E4etFQsCL+6nOypE/nSw=;
	b=tj3jSPE2lSy+FdT+7789Dh30UGEBBpX76Zb4P1IenJSJVE2scDiFuhvSsWtYG9mXw9rX/g
	xguRwdCBDzgQpqZ3XLaVjDIEFZtnjpMKrrW33WxMbuu6AbLX9phFCMOXF3CP2Yn4tL+Ri7
	XcxLmJBfiVO38Vvtrw+MPPznzb3yt7A=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=V75Fsu48;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2707256f8f.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796699675; x=1797304475; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AdBQ3g4wkY+5oAXRUJLt4J8E4etFQsCL+6nOypE/nSw=;
        b=V75Fsu48AHyKvXpWTfifUMCJgiyt1z2+qhaGc0uQaB8xw2FoHbNglAb3Y4z5Zyxgd7
         M3hrw3hjQNf6LKQFAOQ/F1UjriWViAF1C/iCtgyW6kTj/tQ8/LRHZpHOBIUDjze4R2YM
         l8QE2Xp8i++sTG20uNy/P13FbpjDy2k7utAew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699675; x=1797304475;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdBQ3g4wkY+5oAXRUJLt4J8E4etFQsCL+6nOypE/nSw=;
        b=Axt5yj4efELIN2anFUaDrPg+5msWeMrCs3VnxYz+KxQMt6qm0Q1Wj6uBMo+W4Ytqdv
         YElhLhIDL1yf/e1ZcwtWFpBC1kf0N0/H2KNGcp25JI7AwUlIhv17haAiFMeM3eKKEb4T
         5a61Qdu9M9dmLePKQPUhqPChIjhMc/RwNmCL/qrALXisY0ckHkOdWV9FZ7jPl0f3KtC5
         RzDwGJgzDitB0fdu8RcoIew8udPKbMvxg6+vAoxc6BEwszutDTRqFiF++oc1sYu35Hkj
         sEgc2AuZlpI9NXzP1nAPwzfyB2tqGrILhb/HhvaUs7+79Xg8m+CYNG6QX+B7aXQj9MxE
         AGcQ==
X-Forwarded-Encrypted: i=1; AL+hErG2JGPWDKhvEgtjUjpTf8+vtyLrsB+IbKKcCZ5JQENZrirOUSzUUNSdrEOjAjv8rXx4xaM4R2YKSA==@kvack.org
X-Gm-Message-State: AB4q+uHV5fY/gpuPsJV6g9ktHjcKArOyWbwk9OLC28l3bUUzg2Zg9E1S
	Kj3VIeuo8wfyvaYToKr5lpcFugmUvHAXNe5AKLYer4RdCMnvuAcZC6wkJT0ImsxjOLs=
X-Gm-Gg: AZFdTZc9eBrBPkSPvGt1YpfzEPqGd7DkuPygbbYVZq8VKi65UfQoEAB+QKwOSPeLlw9
	7m+FihEYrRNeKmU5yA74evCU9upQI8y3j6PNVk1sVdgwIUTUqK5QfSrUGoz0T23ONxWgv3APHYF
	jMzpfIhuhKH3SI26rVl/GCXQQfUl4j0JoCzamNKQxEmPsJzGiVmuqZA4PeHiS3pZIUBP0mnZCnb
	L7VS0A6Am0Nyxg93zHhz9dPoZXAKFeTPc0RXFfdOCqKuba+pluvsqeivwUDinUKLCKKNEciWxFj
	G/0peRF0fnREVSfkw9BUYN0XK0qa4ZORrWzXWqoNsfip4SLTSCi/D3r3Zrp9josMPr1asGb9AQN
	TOEMY66uR6Wy/KHw84bp5gm66ayqMrtrs4lAX569A2lFWvgvxb3Z0XNT+IIsA3QGgT/SyN2VcnU
	WvWtBNN2pra5J0z5sPuWoZggAJtOnUOQlIeEYeUL/qepufGm3dV/P1NwL3X4mm/bf5Q2g8EtYz2
	oxCLhZEm/uPNFXpyBaH+eiM2wjN46nywkHFezeKBLNnvdDA/dr5woEXBlXWicnHm6dhcwMkgvpU
	xWvGXQ5+SZDTNRpVDcPJz5S2Np7VIFTMQw3gelNh/j7obTucBGEs9+N4vFAkvuP/lroiwcSFAiX
	DdkY84uJRjnCKf8EO+UNmM86K7ZAP8PpvqzR/7WkOVkl8Elh7zPaGUIhNLThiTzAA8ZX963QxFb
	Ax23c4/al6JVfmMjxwaBOKmeR9C7dwp+TL9DS2Ae82OPAx5l2pANyScPbbyg0I
X-Received: by 2002:a05:6000:2003:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4d1e9b20846mr24371442f8f.15.1796699674872;
        Mon, 07 Dec 2026 19:14:34 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm27679015f8f.49.2026.12.07.19.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:14:34 -0800 (PST)
Date: Mon, 07 Dec 2026 19:14:28 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org, Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>,
	Tarun Sahu <tarunsahu@google.com>, Samiullah Khawaja <skhawaja@google.com>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
In-Reply-To: <sashiko-outbox-255195@kernel.org>
References: <cover.1796592593.git.chris@chrisdown.name>
	<34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
	<sashiko-outbox-255195@kernel.org>
Message-ID: <axd2FNBrnj0e2zS3@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7E17640009
X-Stat-Signature: re6ecgqap6udt5xxmgtg4x7yqtfpmwfq
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796699676-171160
X-HE-Meta: U2FsdGVkX18h9FPa1z8Rpr0YOy3KvPjI1Dr5ue6ibovvLpcSuUaejV/3fxYU0l8QOl4Bhkt3+0ErjTGQ2+ubxgddbl0tdTApJpKqHDGjeUIHhBTalOYCdIOAC+1Dise+dYgnLsEnnsdESPotAO79Hba5esjMJGj4Zx8ZTpf53p2GbB37zAERekPlciCjNdpmfcCY777xdjxG9jByNLHs6gsxnTPXslbP7VVOo9IKMGKYpdJaSd3JlHizYPH+UOoJ+lvIsC89LUFOGwk8LGmwPEkgV0OFAzsdvpMkPM5M5BmUyqWtwfu4RNuWVF/XM341aKbwn1BqILCCKEjLZkhy9tvH7XCS0tleX0dmehc0ITf2PfRimbNtl+xJx7j8iKxNxTXSArHY3QHdCObx4YzM1hveoTV4eLmHfiZKzpn5tLjcx1JrNOtyZSy4/6dSIPczlUSXV72eu6FmFWH1yWBoxFVuxfj/ScjEf/Y8InPMTjLafjyeQqgbP4DDzC5cMHzW2d3FEZvvNQlReM7ECF8/7khNwxZfa9zL0ukxHsjOxg6QkVSGrZEZoig6hwS1AmHsYGjENwXugCwI1ZdAuA0t2asrnv3KXugj+1JudXNn3F+V0UMzLv2gnOM9wGvt0kNgXSqY30WUVqtOTZFCJFKg21bbn20rsaTdBU5jInKWMI12Zj55+6pGn8qOWzWufmkacu8dLvS75o3Bk1PslgWrRRQF0kpgjt71UL6Cums3wcDz8YBeChEXlqEz1KqCZQT3PqIPofh46jRv/EWlJO7jUcZQRLnc1kmx3VpGlwEDzoGanKmgaBowNqqZw0REcSHvhjbCslu8GfthumMULD59J2/f26l+TyqZp15e6zChx0aDVwKLxqzanc6izuBKwv7Gk205gBT0ehN1Lfjq0OZjBP0khX4BwwAvK2DUibxG5S6ENiWru19JWMVCSntbCeWbJiPr3BB7T9qemVfkfKc
 wObQq8T1
 skWRaEHoVZxDtwpXEdy7bmJDwsudK5AhL3gPkiGDd1u2k4ZLBTFwd5O5KcGccXiJ/INXoTpmnjSx9h+XA4wsoGufhdeGXDK/L+GSuSGfEEXJvD9FZyz/M2FESOXPj9NgZqW3FNnvmYYpwh3iNnKyRAMGY7PGSosBC4ciA1j0KF1tvVxL7fdNFk/v7jAnjdaR+/m9JzhXmSlTa+f679wJyLqhKjr6kjWhr/gG0W+IIXkm2b2JVkDTfnsvEkgt+W5wkABmQ2zdmgYhYZlQGktmfQaAFVjKi/4bQ7nhVKYPdmUhvZCAVWI3dBfzGwSNsle4CO7XvPFH1AguSEdLnl4W6cE2Up5PX5EtuAS2s7vmHxcA03GAWqxNwbfjjkyWtAFlxAF3CDhk0WYg62H4/32dAdrTmRzpIjKNIOhRv2qW0yAqxCeB23xHXm8N34BfVxfmHMoJ1jaUJApMr6yqSGID11K20vAbbJvs6Xau51oeDiV8+/f4d2qPaVKkLjv1oex26POmZnhSP57CBHq0l17QknsWILWwpPT+R1fwH5FOxIYkWNZZnaYuEKJj3ooLkJB5lh7xVm5OzhOl8u1GwC5j032CsQUCD8Wezw25CT1WE8z+36Y3NfZAuY42PDfclSmsTrEV51E++lJ1TCASf6HH2VQxQwKfN2mKf4/s5iI3dglFQ+BVh7bNZMawTBAIvt3dHb/iAr3UEjnlwSIkS/jArhJ58P7AvHJDoZHVIPG9QwazC+gX1Tap4SWM1tPkYldOG/6fwiD9qsj6dZ1w0mhS2wzcwlbtetT7tZwk7FbfBbRUG+z2Wssiu5R5f8FavGNsXC8kvOOndPhcdoWV2SlZZzmWdX1C57GyiHTnZAftSHkuSau/kn6pI+IYzhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>For hugetlb_cma, cma_alloc_mem() searches bottom-up from SZ_4G with size
>covering the whole per-node CMA area (tens to hundreds of GiB) and align
>as small as 32 MiB on arm64 4K without PUD section support, which can
>result in over ten thousand full memblock rescans per node at boot.

Unless I'm misunderstanding, that doesn't sound right. arm64 with 4K pages
always has PUD sections, and on both architectures that support KHO the
gigantic page size that hugetlb_cma aligns to is at least 1 GiB. So it's
about one retry per GiB of the area and the bootmem it overlaps, which I
don't think is worth changing kho_bootmem_overlap() to return the area it
found. Or what am I missing?

>Also, both the comment above and the commit message state that retries
>scale with the overlap or bootmem size divided by align, whereas they
>actually scale with (size + bootmem_size) / align.

This one is right though.

