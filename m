Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73EA0606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 05:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eUBXrVI4
Received: by kanga.kvack.org (Postfix)
	id 6CF346B05B6; Fri, 11 Dec 2026 00:22:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A6B36B05B7; Fri, 11 Dec 2026 00:22:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BBEB6B05B8; Fri, 11 Dec 2026 00:22:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 36AC86B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:22:41 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B1F1FA85E2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:22:40 +0000 (UTC)
X-FDA: 85530557280.03.24BC891
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf19.hostedemail.com (Postfix) with ESMTP id 71F4A1A0014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:22:37 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=eUBXrVI4;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796966557;
	b=u0ZX4yDYG6+06t22UVSwJznyu6T68uj2ZjXWfNIV++Fm3K19Eo2uX2Jpx1xJNmcc7ZXLW6
	nwFe0ZQ5bo7CEd8MGciY5p4tWka7wlLPY5qRbGMUFztl373cNXPfdwSQEhkUhCr+aD3izq
	qFlps8xs3xmW1yIrroM2g1CTN1nmNR8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796966557;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MsrtZJrnpRd9GWl+NZRR8jk0HIKOXUqgA7GKj8fMfRs=;
	b=mcP+ZLxqvJHGzy/0PiX/tDZ7S3RQqeBvHK0aaSxFxj0fnLRSxZTdXxPOw2nW6wMDaGnUEc
	J0tyObM8N0tsQyzO2BuKIxJc3txBSeI8dNw0s/U2Rin4RedD3xBARf2UXzJMBOkQHPVNNS
	cFoEGHBs1+T4TbVXdcFLUq0qZY/mY1k=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=eUBXrVI4;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b3402105b9so3921247b3.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796966556; x=1797571356; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MsrtZJrnpRd9GWl+NZRR8jk0HIKOXUqgA7GKj8fMfRs=;
        b=eUBXrVI402bbNvV3rIlqtZXskXFvwofGTk4pSGXiqlNJF5oRYE4xL+Ns299oEyHS0p
         0WgKJdr3Jz2loSdwNGuuZ0YDF0WLvON5dTqjhn1r6H7sGnf1Ow6E3UdHoqEuGOni8OP/
         qbvT5BxtyswSm2+wXkJ02IGXzegamaI/6i0b8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966556; x=1797571356;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsrtZJrnpRd9GWl+NZRR8jk0HIKOXUqgA7GKj8fMfRs=;
        b=wI2vS7DvN2Avyq/+SCTIWSjvXVJMVJt40xuk2XvgyM4jlw/TiOYoZYJ6Iku08IeuzJ
         gpHeon3F8qRzOwg9GQzinAvNL3yGHZJEq7iG0IOZaj4+1qwij8Au8L9JuJbLJEH7K+86
         YOoxarpxQ5r5TgA5brVx6O2P6pSrc7u6OFbLanif3fGnwCsMhvjzIHjKKp+HG2p/beLC
         1XXhG+OhxLW1TdcbIL6J3WK54XeO0sElW13nkPU3O0Zad2IRIelkep8eGqtgcE0hwGxL
         9LqvREge9UbMN7QHbfHxixgaA0hSxO6V4EAQyFgseoVEqcj0gYq9Wc+Nk98akkda8l3C
         +bBQ==
X-Forwarded-Encrypted: i=1; AL+hErGvdKuiLjvb+6cil5aQOBC4lJhqYFfETjWtaR8W9Wu0SgsOkN/iMyw/KTdvj5C1GN8w1CxCcDKwxg==@kvack.org
X-Gm-Message-State: APuU4Z/bP7zJUhJf7o8xlX5VcP8z7MED3C6MpVHwpJN3TIIq/vUaxlpu
	no+r/qU4smLMz0kVPfd2SzLcYJFtmpI8Grsfwq+FVcMZ16ZMiGcuf/jG1VxXfkQzrtw=
X-Gm-Gg: AZFdTZdg4UyhF2wA+diC2V1V/ft8g28IHTf61xvi0gd+e5uSm+ZZqn2Jev6xBY+kdFi
	LNlMhifsl2zt17AcEa1kQMZ3E0GR9pELvVCCQP5Egzwz4JM/IW7XI7VnBu5fqzYcuKaglIhZ1qp
	Yos4FGa5IpAypj4SN6cwKXQwi9FJ/FdzFbelk4tu6xDqvm3E4/0rL1H7QURtVR2nV2RTIxDbx6F
	h3GNy42oJHBxfN8iuCKMjH+wMzxAbdR0ouvFJp2D3JBomFGL9TSr0L7JmKdaM7eEy0XvBJS1SYH
	lwtTbIZHQq78BBd/Y9L+vXGDtDs7DX666uxnGxofpqpy6Vvay0Ga32TD2cSa5VF6BGu1OcXFNb8
	83/t4GP4p0N/7ek9nNWDvRtmniZxAxtj8B09AWVIjZjGkDZ0GAdaSfXeE5MxRjIK5NQXDTNk2DP
	93F0b+Dg1GptvddgmxDjLOOjM5UClqfBzGdBbC9uXZ57JPu0r+NxVhXqo8Xy3RUI4qxO8Giqwm6
	YV4X8SFY/eRCITYUcatn9m1klUs0reZbiTVp1or5eZ8ZpYaOml5GBfoBlFnk0h44ePP//U2PvWW
	aU6nwdmvnr2OITHdbXtDaXJXYT00AplJwR2mhmgVObLWvYx2zcYlIvPeGGtGb79m7MlFffZqECu
	BJjNY6uQE8MWHy2odKzvku7E0f0qqxxCIfYAqrJgESk0+pn1maUsLYUkEAAV8v6CPr/jGnn21Dq
	Mx51bfDpWyl/7ZnWz/SmmN5WT95y0/r4mxjUVlYw52wgfHxfDY7r2coEVc1cC2GQ5DvcaKc1GMq
	RzttEWW5/PuLH7U0EU=
X-Received: by 2002:a05:690c:a41a:10b0:8ae:4420:20ed with SMTP id 00721157ae682-8b75eb01302mr4890967b3.45.1796966556511;
        Thu, 10 Dec 2026 21:22:36 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb683d9sm6008437b3.15.2026.12.10.21.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:22:35 -0800 (PST)
Date: Fri, 11 Dec 2026 00:22:32 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>,
 Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, Balbir Singh <balbirs@nvidia.com>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 5/7] mm/memcontrol: move memory stock to page
 counters
In-Reply-To: <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
Message-ID: <axuImGBdCaML7BMY@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8g4ox8uoxfx6d8dkhdm9ksdna397z94w
X-Rspamd-Queue-Id: 71F4A1A0014
X-HE-Tag: 1796966557-386062
X-HE-Meta: U2FsdGVkX1/PkBGuI92z3wkmh0pqZvq7uCP3/C3O0e8dkcjkBgQedrAstwmEpltKQkHTdnnZ0htNhPZlEPw4mmOms67kaqITmcO62Gh4LVr7pCCPT+mBEw10LyhYF1cmtn7FxWVm2gtG4xZoBQewMLUdTctWRZiZWoBjSXKz+UvPxBFId2njekW2Ga7zSz5a22eNJ7g3MD4ksiYccS9bc5/F9Tx+mK/9eA1GOJHEGFgWzu8gDx1dPnHp8KeRG0ZkP/Wm2S2eRBlTFUt15KYcN5HI5O3qUXxf9E7phEZcuQh9BLqs5mdeD8r/P9+KWcV45KlQ1hy0+3bdFvKOvE+SiZGeSO7aRM6M+WU2rda3+WUcQ72llwoPtNfe+AaiO1Lp1d9baUXupCcgAEgvd6qbFl8ncDzbN+4IgS2/ZzCPlOLitm8naKmkWTZYCkLcJpchtfAucds5cWnq/Cy8z7gsnLRw3CCl2UxkjHA7eY/ikZuIkiEyBtA/aObnq4LJMFip6jD2TJ74ay4t7reHzrBFTJzLT20UIAps1YZElcqQVxYGKL4XbBtUlQqwtbgCPZhafHf2NIXfevyndtj9tDAbwIE1r9tiftHAnYbvq7tZ0dZNPGWs5FH0J/jjGE5tgIjNARaWPFuKGnPWcOAWW2C2QM0aT1rs1umnwogiJjvmhlhhz7pmtBTJQf5rmHt0XWeJ/ARP31le6wusZf6zoU4EngF+4i1ays+T5RdRCe9aBLO6kBmXPrpfQE596RgzcGa1/d49abI19VO4I7h/aMt01AttChoaUlb+jjsz5ioCo1MsOT4d6iDVtFTdjS0yRtVPup71onfR+AvMtnUQr1sU7VRaCBTr+OtMU4uurwsHAa/NP1cl0DZ/RbPxLc+oDG3rMf4cS4T0CIWnjhE1ixam/vU3ITr5Qoluc5wJv+GXNTRKolcH8eHly4tYIpk7hAIBmQPlIboQbFEEn37Vfs2
 OCMD+eQl
 5craz7geFC7nqkE5foKVZgfpu2eZOhah1HOu3fSzQApcYBPaGlyc2C2ABSi2vU6bD1/VczoOo+5e3nIIkpd+c8z+XTJeEOH/Pil4mLjsmbHdr+Q3lzTlcuWAepLSy64v3Ztij1q4eA5HAPVv62DrkB92ziuePBl5/aQCFmNrQ5QzZr0cBzei83RmIy9faPaycFsUJmQFRjmTeIkCUeFwrU63zuTdzrHFK71FZoNln1kKhve0x+QRVnCncFKp1Zdd9EBtWasgfxemxmSV01xcvJrB+qCi81ZcJduBjMME/rUUKv2RxxzqRswMiLDJ/v91a8BZ1zk8eF51z46C+j1q8gfv7gMuBJqY28DfNshM+f37dxAbBgs6gay/mISTOuVFYqw31nwyPAyRkxORXV5X9AFzgkLVxyJOJNbYNExxeZvm/+gQwRTgj3fktTTOtfFeAuquPMk2N8UlbXU9SOO5xygXmXcbxINdyLs9lLuRmya7b0+lMocdV/TcQ9kM3/4wWX3kBiETC+IXIHT/vr+hO6Hp0hHQQgoyofbLRoLFsGqBDTV04XzbxXQkcdeutt+6YiiOwPhPJYaEMVB2yr3ZlKSWqLRcEIwjal/MWHp1S15oBIsaTL5Ko60Xte5Eh2X7RPj/s1o/B/qO8pv41fMazdrsXbSdULmglSsQXVouyte5v+IFUsHzskYvBkLu2XGuJrQYkI4BFlZ0liFf5Rk1eWA1xzSAK1tPf9gC1wIvYY/Rom4g7GyHe23ERrgHnHlOS7KV6X+8/zKbX4r4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joshua,

Joshua Hahn writes:
>+	/*
>+	 * With separate stocks, raw memory can exceed raw memsw, so memory can
>+	 * fail first even when equal limits leave no room for swap. Don't swap
>+	 * in that case, as if memsw had failed.
>+	 */
>+	if (READ_ONCE(memcg->memory.max) >= READ_ONCE(memcg->memsw.max))
>+		return 0;

Not that we care much about cgroup v1 any more, but this is another user
visible v1 change from the separate stocks, so it's probably worth
mentioning in the commit message next to the usage_in_bytes one.

But other than that looks good to me, so:

Reviewed-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris

