Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7FB8606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 13:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMyXspEg
Received: by kanga.kvack.org (Postfix)
	id D43856B05B2; Tue, 29 Dec 2026 08:14:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF4446B05B3; Tue, 29 Dec 2026 08:14:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBBDF6B05B4; Tue, 29 Dec 2026 08:14:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 567086B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:14:10 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B2F55C0977
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:14:09 +0000 (UTC)
X-FDA: 85597063818.03.519224E
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf10.hostedemail.com (Postfix) with ESMTP id CD876C001F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:14:07 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zMyXspEg;
	spf=pass (imf10.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798550047;
	b=i/hCHL2P2h1vpI0PgJ1oLvPeWxqXn+kjAbQ+nIlI0MMTSwKO3s58H/aTc3YEUJJO840Wn/
	wxjEBXl/Pl/KqKe7OprbTVYOP76KVbschscEosGb+BP/XUh5YyN5Q+mZEzY0Mb9yCfp0Eb
	vWSdQhDfnw/UDxHxldFOpyuUeIC2Ops=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798550047;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vP1ti1PB6QcPn5izerSn8C7f68DG9yHp1CH6zqn28+c=;
	b=RbtaN02ofKpKnRf2K+XgelwZ0py7C7A4kQga9Ca7QSkq91gqRyO4rC7Qh4dix7tueaqx5g
	EY1BIOQufY73op4UR2cw1PXjtAHaJFG4fKLObwEFjjqtDoj0PVADa4TQeeMUGJNB+UaycU
	Yc9AFJKDhPxGWmyT3eiSFwj5/JWGL04=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zMyXspEg;
	spf=pass (imf10.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f59f770a06so35053995ad.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798550046; x=1799154846; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vP1ti1PB6QcPn5izerSn8C7f68DG9yHp1CH6zqn28+c=;
        b=zMyXspEgAMTR4lNDeZD2MkwYKcTYSBtPZ2oCZJ4MIBQwDY82U0Jgrg+aVk3IuyNKc0
         9xONqfn5JlGfBC72Ud0KXjT9coYclPX/2A2c8Eo1s0nFwWH6xBsSDDbOOP65mhnQf8dZ
         DXsu/oZACiTOtylv+4AjucUdHRTvD4j4uuRxCCO4UdPenXhCy38nv0Up4yuii2fRwLeF
         7WNGo6oxic9zFvefLVUc3cEO398wkoGMpIsykFMBF5dF3trQ3K+D63hmYR8NIqBvmkSt
         +a2Bv6jYEBmlqYrdO7KUtlg/6hPkW6+yHUJrbqBw2iyElF9zuMtxj5E4UPRxj9FJ1wLU
         dMaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550046; x=1799154846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vP1ti1PB6QcPn5izerSn8C7f68DG9yHp1CH6zqn28+c=;
        b=ms+WCWd+WyBNWnPUq0/Xe4026wjHE3luU/lo/kjr/GxVIbMhF4VANnfEiMRJxLduGG
         D/niNJ1w1j0BkVVVSu6/sr4YM871KpY8bhGeC8mUJHWEb9qtGOR/AhtjB63k2ddl77gZ
         h+Bl1axCQea54x63uvOWpyoW/GISrc1BbqisJc7/OyQzfX1uII4K26tUVqvJ+7dal53d
         vwOVxY3Z/iBSlqhYZ3BW6iyK0yZGW1ybHb9K9WK4Nq3gf3Kgg3V85WlL24+BVCAOXepI
         wSb71+6uFp1J4Dx7wzANVwvkM4iSakGqHhoLMs6Mr8h8KYf8mKMGA6c5UsSJxjNS9+lI
         pYCw==
X-Forwarded-Encrypted: i=1; AL+hErFSHs+mew79WTE+wFLCH3PMK1Jx1t1cF3ZOwPjQpnAOxM5+vcfkZy9tmLcBR6Fdlcxha/sNOdw0EA==@kvack.org
X-Gm-Message-State: AB4q+uENXIflYHwLtb1y7HAR+QAwNuLnjukZQCLNSaNFSVn1tYEmBswL
	wnp/MsFeaMUhDOHjH8bIv7BuwRqLOw+u53mxE/elIvzobLBhxA7zwZbC
X-Gm-Gg: AZFdTZcgkbn9PLBexxvEvW0B+tRVag5G05dPjVApb0AXupiT66pkr8DvUA8+9arX/bG
	XvG2OQkNZPOGUehO1qoqnjvLZX19x8nHZV7MEa9o+B01/1CSvwZcAPDNTQzxUKT28R2jWCyDXOB
	DBH89ECGuDyjIK6dS+ouA8sqr+XRlrsd1nUwcrcZDBSmvenJYvbgjj91oMjZ4edkAhuWHGWQj3K
	Q+PWYrYbeAWSmdfuSbasUc4bcvQGOO8fZlibvJpFhBZpHtmPkt9tHPB6xCbXO7XaeqJZ7hjDPA8
	tQYW5VBtWUOIaJ1ubCLYSFk92NoDDXKBAuZzhytrf8X2rEYmM0T4nQKpJyS5aCQzPDmLQvqSRTD
	PR18jWl9KNajz+4YVHAlTNvmv3vQYemXQYl6Pa5eF+MvIFi58dqr4LLBG7IZdKeTKMlsbS38Bvd
	jdPF6fehJLrVQNhW/fBN70EWhcOCDAoanBugIKZf+4bQ7+BJlHaoM66q/xBPKylQHaspQWxZeLN
	jPuyuBiwKFKqaVxlYyRjRkIlZm1JRwOP3hgdLmAaHuTVByEO05iQMgVUGBkcQBsDtj8pBik44YK
	c4hmiYaIIYu7382GrzHcdpaAEQRh1z/D3DtXo4uParnlddA7Lpy5KuIUxR9wAQlrRqCTnbE8l2b
	vWxDeVg+sIvXwPLXOK6IBwyxdilNKXGxc/Di9Pc4p2bCySZ7hdPr/K++qbXf1WcMud41XOsTOiZ
	24kseYT06nQoBEc43UJ8I4B/6xsw/PqJEdVJQ=
X-Received: by 2002:a17:902:ce8d:b0:2f7:31f2:4815 with SMTP id d9443c01a7336-2f772159a1dmr178338025ad.51.1798550046296;
        Tue, 29 Dec 2026 05:14:06 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm209083585ad.19.2026.12.29.05.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:14:05 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: baohua@kernel.org,
	chris@chrisdown.name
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
Date: Tue, 29 Dec 2026 21:13:57 +0800
Message-ID: <20261229131357.540658-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229115703.295309-1-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-4-matthias.goergens@gmail.com> <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com> <20261229115703.295309-1-matthias.goergens@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CD876C001F
X-Stat-Signature: t4fbtykr7yh55e58bdbi1xfti6qn363m
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798550047-225070
X-HE-Meta: U2FsdGVkX1+uUCPoIu4MpEBeJR3p89aaXp7GaIIDTdAG3kmah2MQCLH8xql+91RQvgr7sI31Pvk/c2uuiP7gSsamnN9rnr9RUBHFpV/laPFuKeyOtMYBrEZNCZhEp/+XMpUCXSOrcTpVa5miNnKYfJhwVYmNrR1KrlVUiFiT4eOw/TMNtWeWSWiSUvY+QkfdIK3Sz5FFgbPPRDgIXUNZ0MksMlhmkpRmsUR6NRJax5G6Zyy3BvacDKqzgICdSVJxZqGtZB2gWpsoatsN6+FRj8YeUlSWJA/lHHUBiWl2lH9zoR86IrGHa3q9qUcmFRPo6fwjDfYBpmqsYs6HBYdbUVzmmW9tNHis53u85tngJeeQO1R/FjfS/CpkEZ5Z+aYsh5aeMWaTXTBs5FrjcXp3YW/Jt8h6fmq/JRg4WAsEgmCg5JUlXYHVIZguFnpi6qLXMB7Y5/HGftgtaN6cY8boEKVmRg5T1ncVbh7Fgi/U1j/kEqdd4F2LR8hmyz532UQ9ZrY+DQuQQbG5dSFm9FS3SE9mmqYIAFM8fMpg/7mpRGeGSQDrzvTEM5yoEXmhKaZlM1KH2/PmDewym9gwPd/223EF0MYWF2SahS+nCNe6XX/jw5iLWZwk2k1ylZuOmigFUzHTcYLRZASUcqjZ72w2z+5Wgzg/1/7aYN8VTLXBHAEzoOVWOrwlKBltnykqliBmJHs/DFFXxnhuuvsbDO0yvetZVoCSKRMaZRO43Gvbim3YWO144yeRoiYvQckFzs8RrzprJMNgsdTnFQwIm/QLAofDGxaUDn0V+JV+JCiS2NZ+ARhzeI9MnqEVWBFgeMhY97MQKHCHBND814kS1OJNALk07eKDdwLiIUdsd+OZaYH4/DPYcMIoLDRVOtLt/28ByZftia1d8vtAI1b39Iqs0/0YxsPEFHx+rjw0v8OMzG9FuaML5ljZgmhNq14QHsWhA1qWzTp/W4pzjEdqRfx
 wDEY3lJh
 V9NT9xf5DltjfAALxp1NYcxvwRKb+/QHY5SA4Y2R7dzwylEV0Tpmu/DGXomOHFGT9xzyiYYqCWf3fSY1InirfsKQhq3AMt/TxkwPr+uBVdQeL3RgFTlk5xrucRi0yabp+HT/fj6NyRu+Xx1tf2tCKrLeMMOk0aRKSVuyGCqcbQhaOZNbFZ7Ocv27l/910tkHLF0NR4ctvCFEqHJ8W5GQnT5/Z7LtxWFVOuPBE0LN2fa8+ucSvulQzJFbPLvoJ5J9tAMH1SfECv7nHecEtJUPEB/KVu5g8/ngqnktPY3u9wYVLYD+LxzLWOYKmBouhRGiyTHqT25rwr4SiLhwVPXDCksd370rQgYMDTd/G6HPdxvzO48Mxw9p6wnHH9g5DxzLGx9sSqp88E/4oG/etEwqXW330KCVApIGqEAjKyCKLT/gG+N3VksZS5O8fyI0fMpfhoq1EyYMYBt8zTYhObfRFfm7a61nSrtI8fZDkykQF4qUI3dDyzAXrQXdw2UlL34Nrr5k7lMxmtAbRkTvVHdUSe9Rax7hXa6S7uigaS+RgoEHYQePxFBvTUx8I1FOoagwyvKmMS37Ro3y/R3+9IYWfFez/3/5HgnFyvTmq3AA61Fxm7ZMIofbDIcFkoPQF22GF93Q+pJ8rM1vADZiirUu1DSlFig78rmUyF3bDwGKIOHLqlUM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry, hi Chris,

On Tue, 29 Dec 2026, Matthias Goergens wrote:
> I'd rather
> change patch 3 to what Barry suggested than keep it as it is.

I have to take that back. On its own, Barry's idea doesn't fix the problem
that patch 3 is for. I'd like to do both.

lru_gen_rotate_memcg() takes the memcg off one list before it adds it to the
other. If the vCPU gets preempted in between, the memcg is in neither
generation, so walking the young one doesn't find it either. My test of
Chris's case didn't show that, because it had no delay there.

I now added a delay of 10 ms at that point, in every fourth move, in an
emulated guest with 4 vCPUs and only the root memcg. Guests that panicked
within a minute:

  without patch 3                  4 of 4
  only walk the young generation   8 of 8
  my patch 3                       0 of 4
  my patch 3 and the young one     0 of 4
  the version below                0 of 6

This is what I have in mind for v2, at the end of shrink_many(), where seq
and reclaimed are memcg_lru.seq and sc->nr_reclaimed from its start:

	if (!retried && sc->nr_reclaimed == reclaimed) {
		retried = true;
		if (!found) {
			spin_lock_irq(&pgdat->memcg_lru.lock);
			spin_unlock_irq(&pgdat->memcg_lru.lock);
		}
		gen = get_memcg_gen(seq + 1);
		goto restart;
	}

If the first walk reclaimed nothing, it walks the young generation as well.
It only waits for the lock if the first walk found no memcg at all.

I haven't run this version under KVM yet, and I haven't measured what the
second walk costs. Does it look OK to you?

Matthias

