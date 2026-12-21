Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F54F606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QmBPkKYm
Received: by kanga.kvack.org (Postfix)
	id 27E1B6B05B5; Mon, 21 Dec 2026 09:43:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 256206B05B6; Mon, 21 Dec 2026 09:43:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16C3C6B05B7; Mon, 21 Dec 2026 09:43:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EA8146B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:43:00 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 614FF1C5246
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:43:00 +0000 (UTC)
X-FDA: 85568257320.04.7473736
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf08.hostedemail.com (Postfix) with ESMTP id 84E8716000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:42:58 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=QmBPkKYm;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797864178;
	b=BxPtPvAnbhUhMFu6f+bQBF+/iJ55TXksLGGgwZCPL4xzVKc7/KNRsxeOeYqraGdviKc3ox
	pdnPsxedBZF1Cs9HCbIBWejhoVRN0Qh5/+Gse9FQeVPS7aBhFgEvzC7RqWQ9q1itdGRFxe
	R/wvBPyLhImLdoE2uhWlgyslUP26s7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797864178;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FDyvu2YOmcQX+rfNMhcS3qL/EPDEEu964smOBTdcdFc=;
	b=pvh/Pkz5WFK7bVoD94jtynH2ZdNAp0pk+KQ5POUcIkQ/yJoZ7HYM9FlnEFReqfl4W5dHiY
	pEU3HiKfvDqvewBKt5LbE0sHlrdvs4w0gq4mXVRMKjVEk1dAWpZkmD0CXAWUGp08uD/SSz
	LJtYYR0L6GxCVUgag3nIsoVwxyasHOw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=QmBPkKYm;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24759475e9.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864177; x=1798468977; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FDyvu2YOmcQX+rfNMhcS3qL/EPDEEu964smOBTdcdFc=;
        b=QmBPkKYm+AoP9X3vAhouGJ/alhbNSx2QLraqOugmUkLg230F83seRi8Rczxg6AQsfl
         v6mVs9fw342pfCSpktFQJCgc2X/Nd3bDv9XtqZE76y8w34kgvm3pUVw85RdAHVMlScZN
         aHUZJx2YyUV3SX7rNFTfqlX4+D7Zgk8W9deYw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864177; x=1798468977;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDyvu2YOmcQX+rfNMhcS3qL/EPDEEu964smOBTdcdFc=;
        b=YQW2uTsanttG2/6ePpAh1oQ7NnuXat+YupzWNR3FrDh3ULbuu6P8BUHVc7EZG+Xn0V
         e74RauJ+wXL52OuZiW90qtpwFVF9tTSfbu/axa94+MEg4LvRFfCxiMFXoypsY+8fI/mZ
         KnYDnkvaCnVPrNMBUZkXtcwXYSEzwhjub2azwVbGGZs3l7kGC8RD85Sk7L7mZIejk9sy
         /UT7WuI9KAev5XDbsYl6McXDhZ+BGUSj504psuv2Scb9OswWfT8YcdZAJJik0teSzFRa
         KJhALCHnXf9CLoQSrLoLU9uiP8EudFq038LbQgcLlhmZFOCXlPwyKrODCHHMzVuknLfh
         8jgQ==
X-Forwarded-Encrypted: i=1; AL+hErH7NKSh118ommEW0LogNuNYNcb1fXD94jI4+F3iPnYJNH/rFnjnh7XxaDOBNvGLYbKCjFCpR9gURw==@kvack.org
X-Gm-Message-State: AB4q+uHnxmzZ7RZIfq2YHn3g9/jfSlup+Ag34NxMxoGVUCnyxDd83bId
	yUR5yGY9SaQcAh09Vx84whRuSumk1wgJalZA/VFZX1m34tJwP9z3IJ1Cfe9VUU6BE74=
X-Gm-Gg: AZFdTZdtWlv7abO1rhqBoAPbwtTinpY5vbZvCqfcMfwAzrNQVy6A23Ms2hzsfdwqOmQ
	LXz+usWYJVbTYSwSaDw5BDWgGUe2OcaevzyL+8/o+pyo1EzK6vS3QTpSCFCyD39gy86Q+/GWOjm
	Hi8dmEngayKANzWoqOdc2r3QHKnq5wxx20MfL5HNIJkRo6p52z2oNYb7mJ1vTFnBbjMdBbq9J7B
	ZKN6fejwdVfAhoDkUZklDTEvkOfRDVgW/IaGA0gSqA0tJJsQWZ2zRnR5DO0zus6d7C9Tm4Z1MQW
	eSv92k4clvqMmdvgqcijhVgnlm57RgE+xWmNL8jOJ3AmYyt7LytNBazJcsw9RG35HDyaZDYiiVj
	XXf9cb54oqGK0+qCA3dnTy3GiAhMMFgeFGVQ7YKznu0h9YG+CX6EQ2LRDMH9NRlkV+CjRWbhc/+
	jetRlB5tIsxtCRN7RwhPVKfFE0DKcVm3ZN/6JAv+chrpUFpHaSofywyS0F4ch3Qzt5JNt9bLJum
	7SCUhIaDJw4R49UB6PODlmfg5fr/YHCSwmIZWlJn7bGct3oyyvoRYCEYdeCV16yoORjIomeVZLT
	y6CHoss+4eACQC4E1BCSs1IyfITddL2uB7epvdMrmI57nvaXlQyxzlJ26qoPFl1ewSfDyOHKv9I
	JA/zr+Uo4xh9A5NVKOuqU4XkjOXdxntMXFM/6gNdDNDuOF0sBVB3AanrYQeb67V5qICkJdFSwc+
	enQMN851Qeyz8D+86N47HI4BNfalDojYyp3TxvOFGwXlDJWF8A4Iql72BPXdrUj65uPRYxdvhih
	EO9JYRtDQ==
X-Received: by 2002:a05:600c:3b99:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdb289b077mr122022555e9.12.1797864177064;
        Mon, 21 Dec 2026 06:42:57 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm220399605e9.11.2026.12.21.06.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:56 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:54 +0000
From: Chris Down <chris@chrisdown.name>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 0/2] mm/mglru: fix memory.low under MGLRU
Message-ID: <ayk67tkD4QooABMq@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <ayRzxyb-gbLgaFDN@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayRzxyb-gbLgaFDN@linux.dev>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: rr6wmzpwbgobtzfi6zbg63fgzyju7upa
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 84E8716000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797864178-82692
X-HE-Meta: U2FsdGVkX1+j3XDTvbQDhvQNtKMY87sbdU1Yx3du5KzXeW7AcEQ5qZFoQ6pRkxNE3Nsm+tMvlHXuZMuvJIYv13mQO2bC8dAJIMIIywW4tZ62AsI035UFVaIXPD4834d5clY14aoyDVrqCGuzgC2eYGUR6RGHi0Wixb6T90q5im1zwLo+eWOnf46+SIg73n8FldQmzmpzt/OSCdsaf7or1QJq4o7UNxCb0oUiDf7wreXcU1zIkXC8mUBkUPkirKbGfVXgR/nrVD8gJnsn1Aqs1meu2jyc18NdKdBg7hPdlcQKAONAM5Iuklfn5PDFbh8GeSPD4FGw27bT5FAGQ66NjQpvNjSRNpzhtPeXQKHgscxGO4l4pkuVQsSzLEux7tICnlz8uIyN+21RWiaZ12OdvsyLre0pkaoY5hmBhhpwSiogXfAsduzqTgyLsojOsZBjyE6fRHulucIcJjxuyW/Aur5ru4kIijjzzS0dxWIh1qU0UpCHGD5R+kIQhVehVFn3Umhu+9DgKjqXNIaxethAsgDX+dxE8lF2O14nogco9lSCBFQw8UiFZfLjuHlG5c3QCT3iy6B2zXkLb3Dg/1vtG6RHR4F/IAzNL7sEPFZZpHv3iD92Axq1lCCG2hHZ6syFPUANzFEVlz8A915zncC+aTGyKqwG+acxvA/2l4n1rW8VoX0OHO+97lgPKK3rt4SDXwUFZrP/fYedARC0ESae9DpYxhaf0i8s8R8A1BK7pwNa+a51Wxpt4S9FI2QnXAyoqt8HhiJlSNQLvjq8XnwNX2FZ83QQCs4GaoSEsA+u17tryZJn/Zs0TET/ELPrn0dT+Dm4VMoZZH9ju8NgXrsBdJtvy45Q8jJm02ewfa0u8CSjDqL6KpqrJZz7nUGJGrPhGjBnf+FYL/NvRdkNwKW+iQW494J1CILaSdX3IAdvhL3+4HcA5jurytPQUXYueZZng3F6fyLpVfFm+ZdjOlt
 VoBicIVb
 6ttMGCk2wo4tGE30kqHXXkgc3WvZOyH7bVykN9NRwigWoXRg4PbwFI5F96XQ8Uk/B7q3D0S8Pk81H2JNmBPhZRhONHGPxk27ULXuyFrm8BIGzgazkI1q/4lAEyvUbkccawPErI0egr6Y4I1bGRgffaHg5NRLOdivb9/XQzDzUyh974kF5gPcsPmHfgRDlUaRBWrf+JWypAwd1ZHWNAl6G51hnn/rwzH29oBhjUB7ld+gmvuJY49B9DakRJsA+14/HZA3veI81oFKL+qCqamBxH2J72w6YnYGmOrilZhn0JxGP3a2b1wRtTJt+JqG5LKHe6+8wFnY9ClJsOw49+C7LjrwxpWsgc5qbeSauL2hoWd5jLRdiorGUAk7CvEH0v4Dhl5b2ebgKielQitxxzJ1GIgnQ+jCzGAqQOcXfZN8UKWUUO9GRzDD9Fptiy0+5gCcV0VUkIKAxMzuFx+3YB9xYYInGVxWDRBwwv/3eu08z4xm9MVj1pIFdllNn0jA98Fd0YPjAKuaO9VuEkbYAeaSKf5kx890RHvyA76/gy8QGbbHUr5snUaMvJXxObSeheFrD96AYFbhz5U+HHku+h5vVOrYioo218BhlhX+S/F7AtoVOEvPej1jPInd5xVtFV84qv083n/0Mm9O5VBi0mtAxwv9qzY7jJTyNA0CXjrSZMbsrr/IxB029RBPg3m7/7gpRTacLogcAJqEbsSmTl1bZjZL8lQXKBHhhKotN1AEuIBnXnGGEYCHhAqk8h+iOAHU7cxdEWPIulZx+IOQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shakeel,

Thanks for the review!

Shakeel Butt writes:
>What's the memory size of the VM/system here?

I've tested with combinations of 4G, 8G, and 16G with varying numbers of
CPUs.

In all cases MGLRU leaves the cgroup with less than 1M and several hundred
low events with THP. Let me document this a bit better for v2.

>I assume this is global reclaim scenario. BTW does memory.low works for MGLRU
>when limit is hit of some ancestor as memcg-LRU is not used there?

Yes, it's global reclaim. And yes, limit reclaim goes through
shrink_node_memcgs(), which makes the decision about memory.low before it
calls into MGLRU.

Thanks!

Chris

