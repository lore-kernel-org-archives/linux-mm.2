Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DC4D606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 06:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HGOdJgBJ
Received: by kanga.kvack.org (Postfix)
	id 5BD556B05C5; Fri, 18 Dec 2026 01:33:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56DBF6B05C7; Fri, 18 Dec 2026 01:33:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 45BE66B05CA; Fri, 18 Dec 2026 01:33:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 217AF6B05C5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:33:09 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 935C8405DC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:33:08 +0000 (UTC)
X-FDA: 85556136456.30.7621C86
Received: from mta0.migadu.com (out-17.mta0.migadu.com [91.218.175.17])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6B1E84000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:33:06 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HGOdJgBJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.17 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797575586;
	b=BcM7V8X3LqzKEkbPi8s8LER5JIUzWDyu70OAUjcK9UcyyW/Ova1RrimeZI0NTrR1gREYDH
	/siif4Ir2x7PNCcA9FmFZlLJgnaAOEsmbGpBmnplDcfl5GipZkOLEJAnoPG/7J7yYmuLva
	qzsr1nos0dLvWgU/jvKfhy4S1/l2bL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797575586;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YH4Z6DftL4SYk4r33FMHmgfxBgQwbKI27B3nZWm6eHg=;
	b=yEQjWYLcX20BwQbKs4ZaGxfeJ1yhlx5atupsVmCRPuxBZrm6OT6zDDy/X4djzGu40S2LU2
	GVvSqDFDz6VABXIx35eRM35HsAfkaxpxAEmNBHKvMDw8UWJTvAYiqPmWr7QPpRQghWMSsc
	iKM2NKCG+Rcid7R6iZIaBn9US+WlBI4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HGOdJgBJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.17 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=URfCt6axNDo2XJfTG9/jW6gS/nJEChNRZKOt6TaHRwU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797575584; v=1; x=1798180384;
 b=HGOdJgBJQzGpFOFJx3sVZersd0TIWdI0yBkavRNfdXIKOUUvO0+dNB1Wq5lCVYhSrT0/bto3
 GCcyORAu6QLWB0LI8NFD/enAwusKsW6OEwZ3i7MzKzBjwpqIa0Qrtc+6oDpY5lY/zshdUyD4ags
 960CYPK0uyV9anw3vt6WR56s=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a6454e95f39e0cd7;
	Fri, 18 Dec 2026 06:33:04 +0000
X-Mizu-Trace-ID: a6454e95f39e0cd7
X-Migadu-Flow: FLOW_OUT
Message-ID: <2e0b40b6-fcbb-4b0a-a285-30918f9ef90a@linux.dev>
Date: Fri, 18 Dec 2026 14:32:53 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: guard the raw PG_referenced helpers
To: Kairui Song <ryncsn@gmail.com>, Barry Song <baohua@kernel.org>
Cc: Zicheng Wang <wangzicheng@honor.com>,
 Andrew Morton <akpm@linux-foundation.org>, Ji Zhang <zhangji1@honor.com>,
 Tao Wang <tao.wangtao@honor.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Hugh Dickins <hughd@google.com>, linux-mm@kvack.org
References: <20261215094233.2328761-1-wangzicheng@honor.com>
 <CAGsJ_4x=+Aas6Q0wv_QCZbtnJD0xDKMwcCvB+_TPsxFAOLk+yA@mail.gmail.com>
 <ayPAIgHwz5mZ7zEY@KASONG-MC4>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <ayPAIgHwz5mZ7zEY@KASONG-MC4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6B1E84000F
X-Stat-Signature: u6of96guwr73eaeg4snj58izg5unsxiq
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797575586-965845
X-HE-Meta: U2FsdGVkX1/17p8IApOecyTDrB/GtlZfBBLujmsn6y7+dseP+4PpUlVkT+3OTeUDjEDwD4UPD7UybrGaY8FetxSapUIHHDWE16Hy1d/3sio0R4tq4t44wQlyXhPQ0mRQmwmpB49ulDPygz2/xg67WDXRpUonl95X4A3acaD/lxTLHeMDilreGyWmS1gaTHfjy7bKMP0NeFK7/o0rkabGnM8O3pUI59Fe2h2/2kpz/5zGHZGGAbR/UozrsD6Ij5pywMpcKv4Y2qjfl/3fBiSq3bhpOIjZO4k4uN3thNBKPASl2jWfvpYdtWibBnzECNZnEHi3VwFP4BsNTQIGltO1Oyv1dCXn7ZjjNtirjYWI0BDyMrLogFv+eQFkqf4iGCi9e1ZdcRsg1mksSzfDc+4LbMT3wpMLU8xDcyfhxwTzj7KPLHuhBBmSls8tMVTMz4Rc1+9TO5K2dAyYIKt/6+uTDfAbp9cAbXtIGxFwGP1nx2p9FK62Os2MHng51UDGokdwCF9/fC5FySvQsOgnKYfzqzArqLAd1RTjt9yYU6aEjXXvUkLF2Ynvpa+ZBXx0RhFS0AZegV/FpaYLMFbwoaABrk3Thr4v6VG10JApeJOtfhwV82th9Ec27gDSC7W2QD7f8MeZN1bIUJNVJ7ysIVvBB+UiLhesDROAJ0mXgrcQHOGiWXvslI5IExrb5S15vdxNL3XOTshCm8O07JcQ8x/1DGChQBkAY+f5ZBiHHDHbgXAsW5rBwBz3LwkhXCI0O2X/YVlrRhVu7/xRbTBbQKxfZv+QXatarnc20k2uT8k1xnk6fFAOnXLwz3uO5X1P9DLAdzQaJ+kZtQhkC4Jt/5bHZtvzIiB94iWSMdVvYkjERRE3MGw7IM0hyygN0ywDbpkhDizklnhrfnC4G0kbsz7h2hvfJhhk9qmiaSPr9rt9mCyAUNwfRigb/EV+xDZegO1J4ufwOrRlNRN796iuvlr
 /CfngG2R
 2xipxYliye8TAv2ddsQjMSCRQx3S5C13I7dCKMepX6E3EAd2xM0t7fAWuOevXUIpiBZIa6g0nzuYBR/3GFJ+7Z4jqDXCa8OKRwJqdoHwgfrCS6XFLGv8n1gwYY6GbRRFZ1AB8r2gNnPp9ptb11Y21Q9IqJjHPKm1n7UFqt4ZaF9KDZmOqJpatz3yoLD+UURmRyKM939zzBGI0GFoK1mRnLSg5Lg01oClt3FKwLVY/1CnzpSU1GQP5hSccyg6x+TTgpfzDCUEfPfSbXvtCFv8u3xd6kQeSpRXMq5fmqrhQWThDyqFXPHO6DKoGxSHbKRzGpNT/9WOss59Tc6VWym3EWoBEZx0vjLUVNcsj7MCyV0snATQrWZ9ZdaVOqwC3T6EfydCqd87kDedsDEL6gKHgkJQX/3sWf5a0gB0Pc2VMWr4LgHR2B0i3Z5PbCByhwdDvGbr9bDAfnO6drw/9vcLOvt+TrYcON636y4dsXFS+sM4P7cDDHYCz4wUu7Qk4ASBJIofoPZBfW9WJR/bbIQcIGz78P5EmxrhPSMgv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 10:42 PM, Kairui Song wrote:
> Hi Barry, Zicheng,
> 
> I remember Ridong once mentioned he is working on splitting out the
> MGLRU & LRU content out of mm_inline.h, that would make things much
> cleaner, let me add Ridong here see if he have any

Hi Kairui,

Thanks for the Cc.

Yes, as I mentioned when reviewing the MGLRU-FG series, the LRU and
MGLRU helpers in include/linux/mm_inline.h can be split out. Most of
them are only used in mm/, so they could move to mm/vmscan.h, as Barry
suggested. The few used outside mm/, like folio_test_lru_refs() and
folio_clear_lru_refs() in fs/proc/task_mmu.c, can stay in include/.

I'll send a patch for it after the upcoming merge window, once the FG
series is in mainline.

Zicheng's v2 now removes the raw setters instead of adding helpers to
mm_inline.h, so it doesn't depend on the split.

-- 
Best regards
Ridong


