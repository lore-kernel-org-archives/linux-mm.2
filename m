Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E9E2606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=a3zgXgkf
Received: by kanga.kvack.org (Postfix)
	id 613E76B05B2; Tue, 29 Dec 2026 11:41:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C4C56B05B3; Tue, 29 Dec 2026 11:41:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B3DF6B05B4; Tue, 29 Dec 2026 11:41:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1D9776B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:41:56 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 78C991404C6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:41:55 +0000 (UTC)
X-FDA: 85597587390.15.028AD9D
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf06.hostedemail.com (Postfix) with ESMTP id 997FD180004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:41:53 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=a3zgXgkf;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798562513;
	b=h/DRBbJnSC9byzOR4Gb5ey/f173qSa7g6/qgZC0/h4PoMKWCGqmH4iadjIChE7yo6Plund
	2H1v522N65oo05KXMwo4RYFvJmKKh8sNVwFh/kz5UkWpI4jpKnfoG5cMhz2RJVO4Y7Zyga
	1ECfQYrd3oIJQSRDExtJ5ZAkCHQeCQY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798562513;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KcA9LJ07h1hSRy/uCSrE21pokl/oF7V0pyjIKncmc5Q=;
	b=ZatSlj98yku5xufRTVKvPDK+Ga5Un6KLMIzYlxtNYrlvEaP8ociwhDCQFg5ukgD12Ca1VJ
	lI7ZKnvyoQQpTVsU9VqHwS4HeJ6cpsO0FsTaUdQRNydBbaFP2/w9D2k6HEtA9dTj7uKUjD
	2NXM9FbrgFaJtqFHS05Fy/+3c4JDVYs=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=a3zgXgkf;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so39606935e9.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798562512; x=1799167312; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KcA9LJ07h1hSRy/uCSrE21pokl/oF7V0pyjIKncmc5Q=;
        b=a3zgXgkfF7vpLTBDSXZtIr0vwfwsqoarZqLN6FSrjbm+526t0tY+AXTIOLKz5JMGpO
         RPcMxNZXvxac9cjVdGlO1QjwMVPgqAvmsTYDPislkRwbDJpjAGeLPjr8Vg9n1ZbMKC1p
         lrbRo1ZixWYYbsgVLe3XcKxcNp6E2fB7ZbTUY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562512; x=1799167312;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcA9LJ07h1hSRy/uCSrE21pokl/oF7V0pyjIKncmc5Q=;
        b=Q1L5SBWVIzWcOIIDpUztgynESvTeov9UOMYbSF8c3hRn2wlgG8C2RjcGv92mTHKlpm
         9Xqo04dV+Oy8dayEjp9xHNvxeGbz3yAjoErv/m8tF5L/7DcURrydhTwxofl9jhPNMXV4
         3fjHmMfhcJIGrSB6jfgCQVrY4hlf4xXBLvTyyw7HAfT89A5kEwaDrtvAjH6KMjCoFUgi
         Ctl4SguCcVKbR2YhjxJ4kjGFGqNBA5sQyfpsl3nzDztqXW7A+nXvf4OcyMamJZF2NIS3
         Gy3+8olNcyvkczUf98Cfhg7rAsUoSQCh/ardSy0hDLUmnvUjB1yZKXgLSt2SodhCy5ED
         4yvQ==
X-Forwarded-Encrypted: i=1; AL+hErH4xRHdKTOLUj6F5hlwPUvqm7SMzxnGrvlKaKueldNoK54g9dqEkdN5NGV8dhte2V/nnK1y6DtwLg==@kvack.org
X-Gm-Message-State: AB4q+uEb3GeBXW5ReKxMJZnMmW7ybBDH4ls1qbxT3DdijCwfOpXztr6h
	zk14X5W2Tm6v9IQ/r/Wf7wTqSxge1aCm1pHJugor83SqtRQX2bMr8/kJHjq6I5/Ko6g=
X-Gm-Gg: AZFdTZeqNIvkg2fi7tWspLav8NJAqObcTLONSxqJuLrhCNeE/pMfkp5ETYlzoGkInXK
	a0p79e4XrHavb/NzQFsstU6X/RNwi19wSbOcSajTGY+J6qNSob/T7DlMiDsH5GKor1wIX6a6nKT
	6E+7uIRR2mPj4rwIZiDnbuwSe6XubHpo6BhwB73LUvxbv7F0sI2BxmFbpEG9RDNqaZSfe8bs5bf
	rfgu58TE5umJGKT/491e/5RvPOpM5LLf4X0ESbdFgTWCExdLc1AeRzRFlolFAfdwZMZ4g2a1azk
	nkNZuKtmp2km+7/GoWEK3CNqtsynoQOla2JrK/DXqofA+Cd7Fu2of+opQea5l89sQ4aem/Ft9HH
	dN/X38VB40g3ZfEBbj6X0kCUunM8hLFQBI2zhqrzmOXR95iBgoPYGi3nrVDgJlKxFM985BY7R3J
	8lHw0DuyJpoy/izfVtfvihjZw7miPhHQpDKJA+7bmobdNLAIoKCgU6hTTANGfMz4thcnAtgvmMX
	2Hu17F8t3QQgasx4wvc2ErHMFdrefOaJyMqznwKd2QQRoanZZxY5My5Km2qnK7046IsFYvEeBJv
	UoLPSozBgks6li01TggSdp7s/UVgtEK3FD5MyIZAchGiVpUKLiGEQRTo6cmxyczzQ7Le/Pi/rqo
	TbBsObKKujQIK8+0vT7bh6D5y+/Uv1RpXCk2Z3U4lOoG8j/zflZc8cqT48WeBe3TS9bEMN2HCNC
	fJ+YxDlODtd3BeMgElQyOYpM5AG2Up1RW5igoxGDxvRSyD21ZTQ86OrAb3lP7euYjUdd6gOcuA3
	GNttEhY
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr369250545e9.0.1798562512205;
        Tue, 29 Dec 2026 08:41:52 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a06::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm452776235e9.4.2026.12.29.08.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:41:51 -0800 (PST)
Date: Tue, 29 Dec 2026 16:41:44 +0000
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: Matthias Goergens <matthias.goergens@gmail.com>,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its
 generation
Message-ID: <azPiyPY3JBbt9Kwk@chrisdown.name>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-4-matthias.goergens@gmail.com>
 <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 3bg4i6rgcjtbqsnhf5qxk3zw9joddghh
X-Rspamd-Queue-Id: 997FD180004
X-HE-Tag: 1798562513-577908
X-HE-Meta: U2FsdGVkX18KYGTx3EuFajZ86/Y0O8KwkFt7pB7SSPRBsPQ1kgOtov+inuuamNo08dUOJWB6TA7AegGPiUSVGEylqayfox3vlHLKtACrgQwxWMqDB7d+h/uE6mrwuHH2gDwiuiIXlaXLVl8+5N4FA2yzBr1rvnidqYKwSNplKXAUCPsjI3EI04UAonH+4bpneoMpYEcbfzZ75Xfc8hIov99RFUlUyzOyqVv1jiyge6M2E4F51gOHJd0XOg98KdlqyQoQ5eogAtLdOnqjjo6j7sdzkC31scO9xp5Rv1Mtr0Oev9oR7/g4ZjRcR0X/IX6l3dWCRYu1716uuG4Ew6CqqfonbVu9+awttRGygYAa1dj9x3hQAwmW9528ajmpkROqo4A2NMFT20gtTQb6C/vyH8yEKZu7SA3W0/yLyrbd/RpdNzLtfsW63ejYtpDJvUeW2eM95s/siJvjyQRgVKX468eS0zYUayuhI5LJUqdEBt9wNAiGQNhWyPi1IJfD6C0jU3wJY0+TGoQ+9+SkYFcIZRn/UNit3dCEqq5VGU6XmXxTgzs5pEfvnsvQ/7skp0AvAl7dvmJp+pId3eZRqZr+2Y6ADdf+5R6j2LD0XdqnRxqxuK+9Xg3wHKBnEjrdXDIh6NEAH3vFgtXA+HfN8+oI7wdAD8mNn4AXKb2PugauJYThM+RBygIChjWVGq3cpvEFKQqS2eDYatlWpU7XDxN9T1CiKLIDMkV0i0P8RSR7YLCyyqPZ5tJVKFZxppfP8GiPpz+1QPJEid+pJYEkFGhNbLHEcIN07e5WTL8MRyJ9l/k37g3qAS4v5Rci8A2NGc4vr96d8Hd9lSY27kXdt3F3O9/Lt8Pt/I05B8hLwKMwzy9wVYDy9NaFuOypUAYrS149lx2eEHH4lIDLDlQP340TQNj7BwtWCuXit3hybaYRYbmYcUEhSPst6yaVg8tOAuGGZw7/r7JdhDfHMKamh87
 cfSFgWdF
 veXHIJgLmgrd7mqp+tc1qz955lEjc8rPVpGVh3NZjGhNXjGFSkqYkyhF0ZH3Qb6+gTXJC0U8kzaIP8Db0LNR/I+I0Us1F0GGVF8F+7YU1XmKDqR4Ql0weaVKi5KiHPsVPdcZHrBw5fFLByTWfd6MtSG66XUBH2JaLOFEutXp2p9CVKvIx18l2Hdw6h8/pfyFsUa8p3QuJcSPa7KMFFyTXX7klykUHeS6vz6XEpX1RAmvyzGjIFhnIKAXTpWNyqX+1CuFnQUAxVdtGyVoFmZB/jqmslDQLRexa1u2IjWCNzGBlM9Rwe2qKH4KAcEULffQyJfHkcyI0J020ucB1S+G6X/CiYG5aPL57Tafm1ChBc76DK/TjcRtjBhRMn3qc4BPeLEXVwD5m+Qhsd2WgR0wCT8Uzp/Nxg6bcZCbUrLxja/6ZiS9h7aRNcZHjv8BckpXD7UeCcq3HPqHWsvANVOmgrrxxFi7US3zDp9JS/g/+BA6H+Elw2uHKJ2oVxL2L7agaz8gX34Uiwhg3MmRKuynjxu9lhZcg50YhZ9bUt/KTJWVl0mqYAw8nhgu5MmSuMbKw2mZApoQbEoTVU8+kP83kSvnvbhssAOxfQq7GBUt7PtScGgQc5fRFt5Xy7dr0nM21Xg+OczTc87KaVJyJ1X0ZhZFj7JETvh8Wgag8Hd93kraocznpPkrdg3KEglqjBb8U/D3XwdMTA3x33mot5A7zSNKfv1iXgF6yT8K9hJQacCu8hg5/AWNtttjWjMSgnxxJPDsEB6qtnjPcoR+4OIFV8AFI1AkP/XoYE9xFdzCII4iud9w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

Barry Song writes:
>Hi Chris, do you think this could also explain the remaining OOM
>issue you were seeing?

To some degree, it certainly helps.

Matthias, re what you mentioned, doing both makes sense to me. The number
of cgroups might explain our different results.

In v2 any memcg sets and if the one we want is then taken off its list, we
can miss it on both walks. Maybe just take the lock if the first walk
reclaimed nothing?

What memcg_full_walk needs for memory.low is a separate question.

Thanks,

Chris

