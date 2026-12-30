Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7C8C606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWF3UrMM
Received: by kanga.kvack.org (Postfix)
	id E066E6B05B0; Wed, 30 Dec 2026 03:37:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB7B36B05B1; Wed, 30 Dec 2026 03:37:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7EB86B05B4; Wed, 30 Dec 2026 03:37:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A44776B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:37:52 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1A16B160AAB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:37:52 +0000 (UTC)
X-FDA: 85599996384.21.C404553
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	by imf10.hostedemail.com (Postfix) with ESMTP id 3F26CC0005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:37:50 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wWF3UrMM;
	spf=pass (imf10.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798619870;
	b=k0vtcc/nUkovW6DkancJItZ1zY9CN4x2bb7zC9emNCQchyzM4Qpe3kMxrW+WGRFCKFW8BU
	Zqcnygx111S9NDFpCrbj/GHmhDShX8zlc4jpiPxoRlAot2KEqZL6Imryq8jEOtli8nN9iM
	wjo95LmG804tV4cq9Mo/9Jv/ejS5aLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798619870;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lbQvKwiwXfd8pVMsr8zkq8yjWVphW052x1/5Hgqxc6Y=;
	b=mC9vY9zGQmqwWgQeUMFcjP+UnZln88P2tDe7lHwr2waYTWuSCrGzG/Wuj5GHrsROL1eZz9
	2621mOZRWFrSokuOMAnPkiH6bIdNf8KQKJ9wDe7e8Ue7/OTKiS+lwyBtWhRsPFlp1CIbwI
	yGF6N5zKfSW+fPWn6iQ30NsGSoVEbzg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wWF3UrMM;
	spf=pass (imf10.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so3725243a12.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619869; x=1799224669; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbQvKwiwXfd8pVMsr8zkq8yjWVphW052x1/5Hgqxc6Y=;
        b=wWF3UrMMaqLm46XQXU+ecHw3TQI3AX7nVU75J6uKZSnkBr5MkSczZ4xxXjTmlx9wkw
         hB/ryT1ugfBQec5a647uRk1vQ2VD8gizM6CH71BQbZCZqLR9j8/hUkmVtoBnuwhei4xR
         UjFJseINRLzONObSoLbBnyiCZGd7JQgwPJ5LbWg6rCqOjGc1CAUDX8W68fqNSI0ZHeky
         aCPjDUD3sXnRUwJqG59Ju+YS8G8v4wRaWiIX1lOYzty7iDW4NFFwSdhWFGdeJB3NOErH
         buUG+FKllaQ0LlYxko09g0i7JC/5u7Dp+ZJqlcRlpbtBeKpE3ewUfe6YzEmRqUGlNJ4U
         V4jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619869; x=1799224669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbQvKwiwXfd8pVMsr8zkq8yjWVphW052x1/5Hgqxc6Y=;
        b=vIq0zESglR5cxL3MgXQj+JKDOdqwGccAIdUooaFkJJOibLpQqU9JhwHmXEu4ykAOdc
         AyTPLKUY2/aTEf5ppciggzdX7ETDTv48X+Vq01fYHC8kq/mrO5YE+uBfTq6OPydMQfme
         TRYB8CH3xApGkVSr2kN1HDjrxK1XFP3HOgXyt1sDuOc/ctBnM1oB/Yofe3LlNdQAj3cC
         XA07dYn/1MdLdkV10ko8Lw2INigy148jRsK2icfUHhSxKVsYZiJJ84VnE10IdtxOkX7C
         08ok42NSz5ttQCXMFplSzLE2JcdUfzwTb6MkV3AU7hDl3kUOnrwGDmxnM1v/4Y0KlOw0
         FrQQ==
X-Forwarded-Encrypted: i=1; AL+hErFzGXvxcWOUp2tym7QOP8XTb65B2mIrbMBInCoadcefwMDthcZzKLqhxLApW4uBvjEBHl2US7M7Pw==@kvack.org
X-Gm-Message-State: AB4q+uExmiaLd/CJrNscZ/lQ6lb1YiNRceqin0Vo7xc7iEi/H1jsC3eN
	JfJs9V/HVXlaOD+PvItaJ5VMzfQCUBVS/fyA7dGCGs9uAtGkU6wljKKe
X-Gm-Gg: AZFdTZdPsUNyvt7f/KNrLkVtd2TpIXLCqWQODH6q6/hfxIgmm9dpN8SG2sy6KBFUyFh
	S+um7mW+uqj1A9/Tg91QykqaBYPYMKgJHyDooS2CUdKyZwl2FVgK8SuYoD3jHnwvozrBOohCGq/
	1SWIzi9h/SyaahnmZfvxq0P+sjDvhPVipWuMSXON5p+xRFe7giXTkK/cMOsDQDdNgWnYWIk5lpd
	/Rv4lNORPMo9znoi4CH844J52xLnIBtPSJWnNu+tHOM5P+wY5hZ2HJyTaYQCy/PUFcigHu9sOcv
	R6t1I3losfK13jugx7ioDeqxrtVtfRY8YMz5m2HbXvOGguot3KtHNBEOQs8KaSrgpDp8B//q3I4
	1sJO5H0qb9GcHbmFRmro7IPJk2nnzmGGsIuFNAJbw2IS9FRu7FBNS2KsqcaOIXAaqqnH0jtP3ii
	KO6IM12oCPkVHC3Uh9XUJz17PTyV5JqdyZvAws5ogFa/MpX2fxv35TR/j5ATIBOO7709t80/Q8Q
	zu1uT4aaFOhkdyPf+6YIU9vOuXw+qAA1oSaKktoEx0qoL+kMsN8i/XyBcFIaE8ll1ap9HjA/fQV
	v53eTM6ZlM605uvd1MqhaIfHWErcOUdqpYBmyg+8t1ovoKy7bJF4YBuamOvowX78xUVPhM5ddMz
	9EKMXBuMx0s/khaChQd3PNEYnq7PdqNmE5NUxfIKqMvKb6bjFiXpizEB5JYbr1fAqF/CH5NsxgY
	RlnRjJ40hWflGnceLGvJQUqTCrJVSkULvrK7k=
X-Received: by 2002:a17:90b:4407:b0:3bb:73bb:766b with SMTP id 98e67ed59e1d1-3bbbb7ca330mr19605263a91.65.1798619867558;
        Wed, 30 Dec 2026 00:37:47 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm44463894a91.8.2026.12.30.00.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:37:47 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: chris@chrisdown.name,
	baohua@kernel.org
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its generation
Date: Wed, 30 Dec 2026 16:37:37 +0800
Message-ID: <20261230083737.1124155-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <azPtfWob3Yx-uy2K@chrisdown.name>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-4-matthias.goergens@gmail.com> <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com> <azPiyPY3JBbt9Kwk@chrisdown.name> <azPtfWob3Yx-uy2K@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3F26CC0005
X-Rspam-User:
X-Stat-Signature: tpbre8wx3giwuf1uestcf3zwdoxa14wq
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798619870-115840
X-HE-Meta: U2FsdGVkX1/AhIkygx/w0mYN3gbzUTgReFibAJ/BhbUBsMDwYgTW9bct4WIsI+ntFqItmdNf9qgHWIPE5BrnagWl0BVaGstaDXDkTKidKHjTIiH81BM+2cZiFlL1BaP7ZHJG3pGdyn17ISS3Fr8TJUPFiXnRRfm9Q3AuaSdEsBenRDX3QCjb+03vc9cPOj+DAignSorvHsISFeaeLb6PJ1gwP9pM/3Xvsni42sPjwito8KebPHjgHRN9NqFKkhODwt6JRttO4NEXbPr3woDDY3P6tgnUUbEMk56YnkwrKMoLpdcir26aZkb3YHXJzr5nw9WngG7Y7vL5A2GdFaNkvyw6ptD2xB2Kb24/oZuB93t3TgDhSuvKA+iVOh0hsfqSRxGL3/Jp2OCO2332EdsTIGWuMTsyk/rwXt2Y6bFhwuc+4LVeNlf4Xtx9EnHvCy6OVsE37wyZOVa/bBaAHfmqQ0SrmkpiSkODP9wYJs5cT3KCVoJcNDZIKxqisJbnyHMD4i+S8jay4ckBoMB6fh9chE6wuxwSas7Y14PJOFSEvvvvlXX+8dGOtjIy7lPKrZrjiV/u8vZE7NP0KR+U9RcmfvQMCB2kcyEvkBnjpqJQWGpJJjUS5SeizB2E5dA6P6OB3d7cj3CJalrojebqHPAhwTVu3kxMhdbIv+NXvtR1c4hfXYCLc76o8VQkywiaNGXgl7PtcHuHUFuQjwgSW6WO/Mc8I/YTQ+F/3Q0Hyu5pVVyIej5TWUaj6hHdpDeG/pvGAMDQJnl8FKHMBTt8xtx69RqfCurkWOmfaOmnmaCk0iZfMRKBAhpfl1NoTda98cYJXi4Cmj83D0FV6+lhgfLGqdextsdbveT343E9Dzau4Jd0i2SgqtiyagQhU7PodxLKzx4iatTp4XARIuPQYbuC0glB+d1jOHJ+h05W1uLxXInGqWwIqdR4P/MUg6oR8kJQHNnKgJ3f939ty8CoBOe
 dEGMNQVc
 8RdmDq3mUbjXSVnNTnmdbvxlF5f8GPzKhgsPWb/goxGHHGmpXjfTtZKvIPvicPwS/ghoYf8V5+vhgnWVOdXOiNGUX97xqZTP+a9wWef+of5sxjk2L33pwEzYT92tZMzrO0Hq+k8cYDrsRmV5NLSKbNnsW/BKRR014rX+Ffl6hyvLhb1l5XiYdfdzIbe9hEmhtng7lAEX797yLSVglrDlVyJmCrqBP/ytemBXZuCr1OR7H/1m1USNmECc/urspcZiHV2VnJOmoPkTIeFLdfU6BiH+xn1Oa9xfP+rt/UV6yTvBb8niVECREcRnVi3bEymADxThXCj3g2tH4OmMfTtVT/63Hyix23aoSjnVMWJN9LkELHvppB8tny/JP7DF6K/Mtnk3SC9qYKDHJn8D+cOmI4ddRU0JvIN87FL+GKjylnT++U3JFAkC6eGjTLvf0DpTRD58XsGmwAeGb57sbhiDcBC+BOeW9i2OnYzow/oSEk+Ob7xuInCFiwF28A+FfhKwnE7W85g4N8mLKlKoO+Q9AIBAQ6nO/k5FzI9PaL29OYV4Z5MfZ46TEoB/h04OEOqlfGziVWLc0zCj/N8ODDPlCEv1dVNI+k+9AiYIq3neTFWE0Y3kLHMgp6RrFNhFOxjJSmH9lNVICdfcYZyH5yccIVvHYw4co4zXNPcr+sss8frnioks=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris, hi Barry,

On Tue, 29 Dec 2026, Chris Down wrote:
> Maybe just drop the found check, and always take the lock before the second
> walk?

You're right about the gap, and I'd like to do that in v2, but only at
priority 0, right before reclaim gives up. At higher priorities, reclaim
tries again anyway, so there it would only wait if the walk found no memcg at
all, as in patch 3 as posted. Doing the second walk at every priority took
1.06 times the CPU time without patch 3 in one of my tests.

I tried two versions of the last step under KVM. Both always take the lock:

  A: then walk the next generation, as you suggest
  B: then read memcg_lru.seq again, and walk that generation and the next one

B also finds a memcg that was only moved to another bin of its generation.

My test has a big memcg with memory.low=max next to four small ones, and
Chris's patch 2. All guests also have patches 1 and 2, and 4 vCPUs on one
host CPU. These are the direct reclaims without any progress, per million
(95% confidence intervals in brackets):

                       10 ms delay in every    no delay
                       4th move of the big one
  patch 3 as posted    2208 (1977-2441)        849 (794-907)
  A                     301 (208-400)           32 (22-42)
  B                      73 (36-117)            11 (6-17)

I don't know yet what causes the rest with B.

B isn't free, though. In Chris's case with 8 GB, it reclaimed 0.88 times as
many pages (0.83-0.93) as patch 3 as posted in the same time, and A 0.95
times (0.91-1.00). OOM kills there: 39 of 40 guests without patch 3, and 0 of
120 with each of the three versions. In ordinary loads, I saw no difference
in CPU time for either, to within about 3%.

In loads that can panic, without a delay, 37 of 1080 guests panicked without
patch 3, one with patch 3 as posted, and none with A or B. That one had
plenty of swap free, and I don't know why it happened. In tests where swap
ran out, guests still panicked at times with any of them, as I'd expect.

I'd go with B for v2, because it fails least. But if the 12% matter more to
you, I'm fine with A. What do you think?

Cheers,
Matthias

