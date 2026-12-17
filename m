Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA75F606A6AB
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QzrUrjxk
Received: by kanga.kvack.org (Postfix)
	id 746756B05BF; Thu, 17 Dec 2026 13:59:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EFB86B05FA; Thu, 17 Dec 2026 13:59:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DDA96B05FB; Thu, 17 Dec 2026 13:59:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2F9D26B05BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:59:15 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3729D16030D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:59:14 +0000 (UTC)
X-FDA: 85554387828.05.8787A84
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	by imf29.hostedemail.com (Postfix) with ESMTP id 487D4120013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:59:12 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=QzrUrjxk;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797533952;
	b=kt2pGNYdf6ugHezkqo868fCRpqEtDgFU7kypOe2Ksd0bZyf6Wt+cNBZq0w+qqmXclsWaJy
	oj697o/2Vs90ADtNmKQtn3hQ9DVy8xJHYsGV+O/xVcSOEmnRTY2G3m57BO4Tc8GSZwUhzq
	T3GYJLW2on6YVB4rXkiFArdNCfGdj5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797533952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
	b=2iglTpLpVu1k7QS7t1Yjule8yoMW97jYf3obuMvG1CaGmBAe6iyPLTrTSpIp4F5Z49APLh
	L6P2gJ/t6hwDQxawlA9AXsP3Sc2eM8FuuEMt1TCcM/hHSOPLQxVjfKwIGEWjvv2InLkRwI
	97cEYBsISn+s5KZkP6guHTK2UhtiiWw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=QzrUrjxk;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-923e8083cc7so8376126d6.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797533951; x=1798138751; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
        b=QzrUrjxkAJ7Eclyo8TSPMYBa7rhSBRa9JJi9JF8FMyBQoiSIMgTNdx4MYNtQWEEeCL
         NFBdXQJ5JeGcmLDAMrOE1rj1x9PWUr351WXg569qB1x1y5VX181zTx2sxvydhseTuLlo
         AIJifZGHomGp0kwsRUG3gZt7rWmDvZta/qGikhm6YfoO29WZckfCWxC5qLDL0AtlEdGW
         IkCNviowOw4bo1txqx/io2tJ7RaXf4ETOvoqhlQTxXB5vJVK6XFmaKlHw+HTPBOiOe2z
         g/Qzqum2OkI+P/R3AHk2zQ9/FH6NZ5jSEuUeNlzr48GcTBM48JvMSeL39ahytmb8RXUA
         82ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533951; x=1798138751;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
        b=zjlpojsb3n83Ea34Sb7O1RXb8Orh7spkpxeWHsuXETQy1sS7W15OYiL49BrdQjUWN1
         v/6Xj2p0OzziD0QsYQsIcxCWO9zHSCAOfTIpISdyzuSba5w1nbS0EtHCCGZ5/Z4uN5RR
         j7vdU4ctIn6l3sOE5ahAjf2FZ7tbX/d4pooxUCTk5GcNKJ9BYFHWEGdbs4ANR4Gpd82E
         r/s/F8U3KnEWXmbpFUx+DroLQbD02SjiJpm+UYOERtlgOU9WpKzT8XKgqr0lMjDj1eLG
         BHTb89v62Dls8Y3JnSxMidDAnhXUHnT/XTAtXzBIZ+wW3gr8pBz1REwqcjQY5NhC1QxP
         YGzQ==
X-Forwarded-Encrypted: i=1; AL+hErFo7X6RHTbtF5SeWIEWt1Ls0BWBh/yB09PFgVO9ddVa6rgunf4d1SAoTa7cTzUnEAPTtkKOmurcHw==@kvack.org
X-Gm-Message-State: AB4q+uGyaZZtJSRjWOGn/E30sWnqIkA2lCgu1mO0M+v5Wfe3nYg8IKet
	AXIx05STiysKwmTZ39Z9ChR45CHxghTF9NnnHnkuwvJVoI5RVJ39J8j4ITcqPFmf6xQ=
X-Gm-Gg: AZFdTZfPs/Yzcvm8vphr0hVpbY9hsbe/zV3hfdHlyykWSbIh3nRT6+ciaBUmN6G8xFk
	/pPoIkjvdmj/b/UXRzoFlnbtyMdQCdoSb1OiyH2hFD2C3D8qT3Xm1MJkF9IENE9G/huI+3TJWgX
	PVP6ExvWXmhYYDWc3LPWRtJB8/f1r/jN4b5qPW1gqTjpHqiQiXHTMaEa39Xcl5c5/IcmYs4D6Qx
	RjzQ5+jjCbeOujGUHAUpLH/pCdaScEipF4Ek8bLbqlg9TFbmg6DsnWj21po2cwUwMchi3tbOZAd
	ji2vml7xmDzDIGbV6WzqhZ39GIcb3NZ5K26Xkshba+FOK1KjBgVBIeKBhJsOL/lyFQnpF43ISUh
	7S4uMvGqgyF5s49Kg4CQjtsgdUYov8cSO67ahPp5nwogwW97SnUqMqa6jUt8o/bH8bqKHsFjUCf
	TcvWjyxTRX3ftNW3JC4l2pf/sKm3xFgdBI1lgwIgQE34cY+hlBn8+WyRhW6HSo+JeSzQMWzM3gL
	+IIUjZYPhgSceYIeaoClR+bZuZw+gMz87Q/G4zaUAo26r88JbNd5lmBG6Cxpgbc9h/CbUblIdam
	F2IDXUaS2RPmoZUSYYmaMsZjVONQ25HcG6dZwJ6Ewyf6oNPdfoH12kEgO0K3gTYApN7qVwXSTS9
	1EXxKevsbQtObgnQKOvK/5rkuUgQ=
X-Received: by 2002:ad4:5ce7:0:b0:924:51c9:dbee with SMTP id 6a1803df08f44-924535fe240mr55923776d6.47.1797533951347;
        Thu, 17 Dec 2026 10:59:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm51488666d6.11.2026.12.17.10.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:59:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/6] mm/mempolicy: preserve the user mask when
 rebinding preferred policies
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261217124227.500509-11-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
 <20261217124227.500509-11-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 13:59:09 -0500
Message-Id: <179753394975.2329398.4308574667562335915.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 487D4120013
X-Stat-Signature: 5s6pnxrztodxkrn6q7fizxnz7g7ycq8c
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797533952-231168
X-HE-Meta: U2FsdGVkX18N01NpR5H91BKmQflb/gGWa4aJl3m8Cpx/OTXwAA0cpuOesFH+PT9QrXWa8tuMSnLZ5dD/K/pzvPR8MtBFpwNz7vLj05g057He4eobCwIiWVIC/iysqOUC8JX+Pt3Wm7Owy95qBmMQY/xvAyf76xU4B/6FwR+BcBl+1+EC+TfdxGEFVtW8ggc8Cw1J07bvCYpTynSxj3vfwuj01tEKd7y+e/ySdNw8mGTNQexSt879WXvHWFm3UTv60/Z5n/ahjrAh3rimPNmWuMibGUQy40yEoZ0r6aElcMhQsuz5q/wJljjbrrXC0l1R9MaViJJl4Z/7RoqAN9ei8HgzC/1OAWlSggc08L5pOML/7WNvPVKXKEqhSfmhbt7eeODRPqV95p6+ERdyLdo4UKbEPtAOnDUuPzy0OIZZJV1PJI8ij87pEugTuHwESv+C+8kr2K7fYD9cF5fBCZWFX9MqszqnfOMAvoX95w/lPvPDQGuQVqBnP8NxSaC+6/PSTSVjsUpBCiir4rNvq0ir7iS/wkCvfDkOpRQsIX7ImNlm/vJPnIYgkTW53UF3iEUmH+SFMgJ1zJPi+Cbo9Y5k9XsB9cdusxfO2ycD/CYCymc/0Wi41+MMRFuXbTpII6TPrDHcG7rX6h3Pi9CNke2nGHsepU2yeIdvF+Gd/IlVwXkm0BtJ0i3Bn/eYtmDTLDh+X+s5QaE849khhrEODrJ5xYKreO1womyjmZYb0p9K+NRido8PjQ6ZwQy8sjy1qsN9HKe3kLd6EgJp5wBHhEl1cvQn6WyGNMUwjBE+zItmvw0xrtJi2QM+VNsUZ0anlhocm0BtdJZ6j5LczUYuBDQWSqbfH6VhUJShny104xKfa+WF3mzJFNi9SBffkqiASYupPIZRcnLzsQORfL6UKsErWEyE6MbQ6tpOiceVhFTLy/s/L8Lc9pTSA3nU8FB4f6ad9i4h6lDTSeKnCnSeQP0
 ZEnagEYS
 ZLK+QgZwd9zzRHvTgtggBwOyO7Chgtjcut6JoCydffF5/fnZqyyUYbeTGogFm+t0+d+quPdahYHLWFlI25JxD4CSVvY0W1HNsKMj5ZLMZHvX1qPfDdjh1OAuqc5TDqnUPW3ysEX78ifhFwEqZOLPZlgW+dsk6au8iPd2RGYynHlU1RzhxgT+E7WhS94GllYtxk7hlj507lB+lu8/wuRt7eYyHC4WIoNtuXFzqeRFUIOHE5XnX3NjtDkJNlQdhcwhXdVzt1dIQdMr6fh0emuu2sBg5cBpjF5b7rmiAXVzU4WK6Mkte0JCrgPqIw4jB0DFvcAGGdHcBjlcmoUjTWlXgLhtUHjjs5+RWwXAHQLNd5UmrUCrpZR35MC9EyzlphER1dOVfOSUiHInyX3Y21O2hC/zQNVxtSHoa6f62i5RUiZuHUGLYQuloI2PtSpfWChmbOAXPY24yPz+15U+6ufZuV2QigAUBp/lU1bP81Q4ox26xj7tuKh5tMnPD9p4i5c/2p7I+ycxJn8nieSSXxvwFU7fyQSO6JMKo04r1LcA1VVYDFNLmorX/HRMoQUqLxNbJpW64
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 04:43 -0800, Joshua Hahn wrote:
> On Fri, Dec 11, 2026 at 11:38:38AM -0500, Gregory Price (Meta) wrote:
> > After cpuset.mems changes, get_mempolicy() returns the cpuset mask
> > instead of the application's saved mask for MPOL_PREFERRED and
> > MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
> > Rebinding overwrites the union containing that saved mask.
> 
> Wow, compared to the other fixes this ones seems to be pretty easy to
> reproduce and also dangerous.
>

eh, i wouldn't say particularly dangerous.

annoying enough for stable, but it's a pretty narrow bug that just
causes some unintended imbalances / data outside the assigned set.

But this already happens with pagecache, so it's kind of just an
inaccuracy more than anything.

-- 
Gregory Price (Meta) <gourry@gourry.net>

