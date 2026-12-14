Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4992606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=fd+hAgiI
Received: by kanga.kvack.org (Postfix)
	id C223A6B05B1; Mon, 14 Dec 2026 17:45:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD9276B05B2; Mon, 14 Dec 2026 17:45:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A99826B05B3; Mon, 14 Dec 2026 17:45:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4035A6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:45:06 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C386280542
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:45:05 +0000 (UTC)
X-FDA: 85544070570.16.23A0FAF
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5453D1C0011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:45:03 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=fd+hAgiI;
	dmarc=pass (policy=none) header.from=cmpxchg.org;
	spf=pass (imf20.hostedemail.com: domain of hannes@cmpxchg.org designates 74.125.82.169 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797288303;
	b=p6XzAqLjya3xSy5A3xyK3+iTvnZjJB1gJ8pGbLDs3dreeWE+yITt8PTqAtBfgelMYb/hL4
	RwgWeXKdDtpsktZkitgArsCRuVA0JOKr0oQYoksIRvYx/uCgJuoAl2pI6GDYoFFvbrCogu
	CqDmTud4iFJjraE6jTYXIrNVOpnPssw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797288303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zbjU787dA9v4YA9yQqH7VwC1VbOLWxvBKVWjVMYlhaw=;
	b=BhYY5k8Avj85VVnxsITK4KP4qsdiE/i8Q20d7WbVh82ElzAZwS0rqfrUEx/z1qIewNgAoU
	TgPvn0ZfqE2PnUTwQclxc0QYU/gualW1j1tCerEmqcPjbmv+1vR4B7IIG19CWerX6x0ueZ
	6pQxJeEL+zi9GQbPzaliuiTZ8roa+Qk=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=fd+hAgiI;
	dmarc=pass (policy=none) header.from=cmpxchg.org;
	spf=pass (imf20.hostedemail.com: domain of hannes@cmpxchg.org designates 74.125.82.169 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so151648eec.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:45:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288302; cv=none;
        d=google.com; s=arc-20260327;
        b=dkOAVYhSU0JDc6FTUVdsreaUIiK27ctLk90/hKGRBbvpHFb+QFLmJX6iMeqLWwr2LV
         lMMO/wh74K4SfhJRm7n1R4vc151ads80LtH3zgqN9STkn9gbzgypvPVOJ3gIqHuXER3T
         cD0ZEIbaWWg+oCLeZv2yXgxsCspGZYPnNUSTWpVMZl/CjnHaZRHWJOh7e7e0Svk2hoGf
         HWS12np54WqaFquNkon/+EYIhRmxTv/RiKAMprMA9R6eR0rKQZXkE+uk7OyHs6BHoqt0
         lS20o+e/L+ZhwtGD07pmRQMbFz80+yoPpK//BommlscJ98Fw6bJ9Guxwu+VG1OJkAKVb
         jZHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zbjU787dA9v4YA9yQqH7VwC1VbOLWxvBKVWjVMYlhaw=;
        fh=dMXiW2LRvWb7UEMua4V4XUqWSfm/Ca6p58obiRHh64o=;
        b=o3EqYYJgZ27zI1opYTxcGPBoHYDCOs+e+j3cUkJE2Ga2ygx1hfKq5s1ifkkbvHBv6O
         rm8itA/hkMwzcnl9M4FMeVhcQ3wR+b2mYieJterznf2UNgALkRm4ERejVebTx0ZDjeHv
         wqmH5DbK/SEMqtyaVfOafrsGCM2ZkEzhmlu1Nj2MGQbBA5y/eTqN5vMGalVnS22Qbxq/
         vyB57agCQRSYEzO+9SngNzlWHJvPsYdgMLLNYhiHWW+2jMiTbxJ22BM5qLLSVf77akfi
         uFiWnjxsXVNuBtyChRN/eaxn+Tlq0/ql/uVBZjMyAjWiA/KaMEM/H0SqL78/r7Ewa2fe
         M8PQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1797288302; x=1797893102; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbjU787dA9v4YA9yQqH7VwC1VbOLWxvBKVWjVMYlhaw=;
        b=fd+hAgiIrMl8n1hcFH6p5cIFBdrFBN74bFywypyJgNtvTT/BUEl0bgkHa+XBE3XxyE
         +Mi8IDQbKgOnH6bdDAZyKN5oYbt3D3u4zXM43IzZX7gOXm5fKFdlrEdu8pn2qUs4sbVh
         bmNR4efl5Pi30+s98ixVHujFlMNkTo78xwX54/K1Yv/4grr7RlSYtjoO2njqu2zIxCtM
         geFHXJ7XlIQZx4CHtupXJHJ9/ZBc3G2lU3x40nVSbxZ+xAuX88HAfjuT1oD5xgaaSa2S
         Sq5+uhpAjUhjo1Vn//ow5lt2or/kJ6AfzYxU6zWUF0UJ+cuKDfI/sUlqC7Hm1Q74Ii05
         C5IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288302; x=1797893102;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zbjU787dA9v4YA9yQqH7VwC1VbOLWxvBKVWjVMYlhaw=;
        b=eGB4JPwf4+LI/aGfURV+jK7UTKQ3/jLbrK0yt6ZsHqNotJw9h4WPTisi29X/URojIF
         ckGQTOBXpXPTuwlSKahZTNipYHafPcn14RN6cuVAonBJBL3DliM02/TX4iA+SmYhFniV
         7OmvxoZWSACsuVR8IvOQIGFuUTd+w7scUwFG2+bvEJb8tf2eh1p4pviKq/oRF7CFl4zj
         rNvy+Zh5fZl5ciIY7obqYWOOT51mzvowTR0vhbuM2yxnjd1sHaRuOStRjYPOwy3YGBim
         rlmx7Z7Pl2AN81a6l1QPEUXRd1UftkNPohX54CEyJhEBunWDybF9RirOwqGO6qNhIiBU
         CQDg==
X-Forwarded-Encrypted: i=1; AL+hErElOiN/Q/92MPukIDBAtmIWcCy93Jx3f70BDwyI0LxXfErol3j0YWq63vpKLNbTCAlncZwJn/ZRVg==@kvack.org
X-Gm-Message-State: AB4q+uGBfIOsiyNUBhWqzEcaMP+gWGhn5AL9Ui4brJUQDKt46TtxdbGQ
	kmIDRdJ2kAgr8YXt0vejCkdQww1Iiut/cY1drFeMQDcDcMliqSkN+1VdXPyN1nPZiax/fZH4dKv
	UapzvpjP0TWYh+jGNnt8yLohXiGoqggkbBnHO7g9XBQ==
X-Gm-Gg: AZFdTZfcnP+yaps2vaApBVfJJDsoP2BH4Yrqu2UleL6OJk07KYEw2r67E0jJqkbi4Qi
	JRfHylzocYEsbrUsfBCglx4cOD39Nc7e9F6uc+7d567HhseJlpueRReyAtp1gNuliu2fedUtq6J
	ZucADlV4/PKYEq+zVMRW9q6Xpvl9C0E3RKWz47YuGxIKF/RvRZ5+nHCNAHP8CZCpXFDyT0n3Kbp
	5BGaxkSWGqIe4rWo340MrcAkcWrNQDAf2YR1z4zmbeO2qtS+9anrsigfYxeBo4qa/iRfl3lSIbP
	FU3fHPj5APa7J9Oi33hpA4OYtW6bRlbH3znKZvRScveIDXPlN/z0KsN6YmtSrHG0LiF+nroU620
	LB/O0OvxQECfEpD6xJMB4po4hLufp8uXPfFbdV+MYrvnEZ711TesmY0JYAurZXSAyKaafxu5+Nq
	uFbsxA5MANqPm3uLe7
X-Received: by 2002:a05:7300:2153:b0:386:e392:5031 with SMTP id
 5a478bee46e88-389fc93bf25mr10343532eec.14.1797288301807; Mon, 14 Dec 2026
 14:45:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org> <ayAS-KtHz67wcL-3@gremlin> <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>
 <ayAgcJRaH1a0eI_T@cmpxchg.org> <25a5eda4-2793-4e50-9e9d-729790478af0@kernel.org>
In-Reply-To: <25a5eda4-2793-4e50-9e9d-729790478af0@kernel.org>
From: Johannes Weiner <hannes@cmpxchg.org>
Date: Mon, 14 Dec 2026 17:44:52 -0500
X-Gm-Features: Aa3M54rw8bgXFyx_e6f0NwCdex5h3jdAw2WVj3hvKyJxMK8fsWtueW2HHqA2Fkc
Message-ID: <CA+mpNMn6huYj8u9O+zdm1LQi-c5z8+GL0z21isrY=DAwRMyYfA@mail.gmail.com>
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: multipart/alternative; boundary="000000000000c9dba306629fca5d"
X-Stat-Signature: ua865k1cgd41hqeat5qzatb5mgksdfmt
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5453D1C0011
X-HE-Tag: 1797288303-391252
X-HE-Meta: U2FsdGVkX1+eBLsXHNa9F/fw/A3EJArXROW2wLPzky3FPPH4gL5TnVcvdlJ8F/YaKMCj4aL1mOUbz3FhKIwZkVou6RwJej9y0HxGC/i09lLLAbMLy+6q5H0u3PRIvDurUmwirNmVPn+SgwkpqP8NS+AGtY0a71P1j76S3zOzhKYc2+tJkrPc7LHRjTde7ob7ueo6LWFxb6MuiZer7nYSqOe5SB+6DbJ8a/LFdg2A+vD3Dk/bPwhk+BUzuXuRd7osyeyAplShSS00P7e/bAyZt2Fme8GnH/PzdqYXGrJjz4bV7eBTzf0LulrlCtZuLB29wX01lSEARCAXkmdJEuAeJQHYJgOqRKCYwIXbNXLOSdywpknF4rTI4FgOnTT3kkaJJnNk0w2cpPL6BqSIuDr2y/CD3B33tDVimeMJzVswcVaYyjGWzhrSfgMccPGcnZpbFiNl81nG4pU2WFBOO3asx2vBp9PthCGV1HvkLoqh/NlatJOUSVBLSIv3GDe1VK2XuUss2/7Jg2gW9DgVXWcTAdt+y+COSRlQdId6Dlt1A/UNplZMgsp84mu0aHgaLnOBWwxx+LT+e5UVd7oOvtrkln8njtQZkPHkTcLEKM+JYOj87qsHeHif+wfWyj3P+NZ2f5HpzdTnx6GxzO34JaQ/gbD2CYedsmUuyls8iYvTfp8nLZPFdr+BnYnEYpznqzG4pV9fV3IyYROUBStziwTK8NuFcYokiXf2UhB0d9TWAqs5U52+DzBe/S+mhm2BIpGfP4h+TYjC3Qz5z9el/ToWWTeV1CfLE0bAygVrM+YPTYyuXqyLaGJEWPH44Y0Tpre1cOsAney0z0+wsCLBb5qdATERD2hvaUzisXYzbZ6d4gxL1mvwrKXm9lDZ5UfTq1uBIQfs537RKJCgaKXI26ake+MJdcOmNPCXgoErw42l2u4cjSsRfeNjrZA8ZvbWRq1A+y1gnSpCvfbsyiWMNmL
 78DIEdzf
 GsUCvLKXBfkdufAefYEgigOT4o+fa+/HILNNxMKa4UDMHFCpsn0UH/JGfruMMEffK3yyMTPWYeZbdibGlAsGb806XSeVoQU3V3MfijJiJsO6oH8PXed3uF8XaYR/MorgLIkuzhH1s10tJXOvZU5ESWHAbSi/0rHX1Com0Gm4Ui1MJXWCChiQceRMoTcyviSNkDDin5h4KnLsalxiFPYwQlNGITMbl60nXKJ92Vio0UJ4+mjZVUchtSyMesj30Ms2655wFpcjRh5rC+XpOUQSeCCdpqobRZEQTKKraRqcXoMM9x+FXBYk5t2TRBuLPdqRujIg8DDVbffGErwFDaCIXXtAO7zBhHKf0Sz5NM6P9dm8/7LlzUrdiCn9qrWd+lm8uykTdSKIuVjsmGYd1JKN0ymjXOCxPw9vHGhCSX1vbCzEcwJc5hu68gh9+HS2A8dLPasKTZFWIr3nvGokaX6RQkRzz3elvVAdEi8ntZMy62Ia4Z74PiVZKFf5y8OkJ/BBvtideqwC4oaTvP4zyNNNGNXi8tl8+WCwcji6eJfoopo3hn47QvBNBt0GlHRvi6Z1mTaUyTXpG6iOJqQZJv+cRDNHLw7NymgNjHi81cMjQDpUyoMFtZEMflDejsORx0mNZ7jqr3a46/o9vJIFhBtPBl93vTHX9tCg6KsWE0PnLTuk9DqsnWAmLDtfTYA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000c9dba306629fca5d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026, 2:58=E2=80=AFPM David Hildenbrand (Arm) <david@kernel=
.org>
wrote:

> Let's see if they manage to even look at this email :)
>

Ha. Fair enough test ;-)

And good point that there are other ways to subscribe and filter for
keywords.

Thanks guys, sorry about the noise.

--000000000000c9dba306629fca5d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 14, 2026, 2:58=E2=80=
=AFPM David Hildenbrand (Arm) &lt;<a href=3D"mailto:david@kernel.org">david=
@kernel.org</a>&gt; wrote:</div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
Let&#39;s see if they manage to even look at this email :)<br></blockquote>=
</div></div><div dir=3D"auto"><br></div><div dir=3D"auto">Ha. Fair enough t=
est ;-)</div><div dir=3D"auto"><br></div><div dir=3D"auto">And good point t=
hat there are other ways to subscribe and filter for keywords.</div><div di=
r=3D"auto"><br></div><div dir=3D"auto">Thanks guys, sorry about the noise.<=
/div></div>

--000000000000c9dba306629fca5d--

