Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0A3A606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 09:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ADQcz6Rr
Received: by kanga.kvack.org (Postfix)
	id B013B6B00EF; Tue, 29 Dec 2026 04:46:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8B256B05B4; Tue, 29 Dec 2026 04:46:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 952EA6B05B7; Tue, 29 Dec 2026 04:46:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6E87D6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:46:17 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E3F68120911
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:46:16 +0000 (UTC)
X-FDA: 85596539952.20.7FDDFBA
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf30.hostedemail.com (Postfix) with ESMTP id E4E0180003
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:46:14 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ADQcz6Rr;
	spf=pass (imf30.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798537575;
	b=R7c05frKK/jqO/aL75Ri3pZevbV02Cgq8Z/KfGUJRKNeU9uhEZd2Fc49EeEEmgAEUVVz+L
	DskheAOrDbvscHcgXLZnwdqheWuUyJodKPiPwr87b29CY/Cus207iaX9dY4Sa6oh/R/Ate
	nXN/XextC5O6HdkLJwP8syz2bXrvq7A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798537575;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jGrGeldxEUVlR2Oz6SMRfDoFWT+GH981JhJb9IXVxUA=;
	b=NkdM9c7ocDutR1rQMlEhcJSs8m9YEK3kovCCDFz6y/3GwW2r1j7+rI3LG9weKX4WFEXfqM
	vcdCDBd7a0Sr0piaxTliyLCjKbEn6On9wRZFlA3ySaDTnS3aMR26FMXNkKk9HKz6nZMRva
	WkB/tYXxQBsrxdJXkWCsfUY335K5Buc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ADQcz6Rr;
	spf=pass (imf30.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff4679153so5143095f8f.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798537573; x=1799142373; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jGrGeldxEUVlR2Oz6SMRfDoFWT+GH981JhJb9IXVxUA=;
        b=ADQcz6RrxhDnAIWy7SwitWmQVd4fvcSKCZ845RQKlDKgImBQ5GzHBaGSxOYhXeAjSn
         49gAZLmAzrdugeAanEX6Qu/TlNgO6iFVfDFNFaTsd+DRUM3TnSJ4mO2H/tqX65w1Pt9Q
         yDN4pCtBKfZNjYNDCfavjQRQA6Pxol/sdj4id+P5zF4LbygTzkFeoFmTs3LIVc9vl+tn
         mM3REl2zmKfrMBp8m5+pfrduwqzzBAohnfOOtpwEbB8u2iaA6hqunHm7r2K49m2kR5pp
         6vPcAex+mgIvpf1tSdiYXEOxNL2IWnq05+8T5gaM4AB+2oMPUAId+SN59C1ukAuI49Jn
         SbNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537573; x=1799142373;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jGrGeldxEUVlR2Oz6SMRfDoFWT+GH981JhJb9IXVxUA=;
        b=0JENxJDlRUfAUqv6nTRnhI18m1+PIZD/0gYJyHxkG4P8dx6P/9hdHLJiypokA3Wiuw
         1ZjuEW+7B+VHzEFpZJ6kRgcZQfUJhdhKVJj5tRvp+7ABIaP1/Ds0ntC0buYer7nPO23M
         KFDSEFB13of05rLVcx8Cc0QdWbh7tW26oyfDdbsQCnUWH1Fk8/KtoH7JCcWF1HX5J6xP
         dLdmicaKSS6N4rZz7PEZ2oyjLd7sIyZjCEGEMP8wrp1sh+/DQlUWRsYDT6yTYpg7qUvA
         jytgK7EIjUVr4bJN4fHoQxUFvNRIPup+uTRoq4ekJ2F0ServSitg/spZQ7I26ksoTCNn
         UVQg==
X-Forwarded-Encrypted: i=1; AL+hErHP3EJW1BxKJdds4yzeSqGICQvkY/gop/zNo5niuha39YChzkJ5mNeYr4Q4h+h3jZaj7WeTHVkZ6w==@kvack.org
X-Gm-Message-State: AB4q+uHJLT60eCT8M193JIIdGJn/u9iJlQml/zABpgVC0sseQhHlFNue
	rQTnFdJtT1c7rrcQRp5ppd6xnNu2m+/UI0nk2L3gXluoq4gXD7lZOhaBTr+fdYHoeqU=
X-Gm-Gg: AZFdTZeGsqaaNoxU0oSawJsT9C2ucV6j98hq9ekWY2Ofd271gwiSupN4mfD8VN06RFW
	bMLuHMOgICuZyytSHmM9I3TmFfccoVgUtI712k8Xb2hxjzy6EcIeLIL43tMAGOmyWlTcbL2moO3
	Y5sOCFnC41/wE5nE6dccZQTC+AbQI+b78QxLm9sDetCsux16Wi71ezRn9yaVsxfqZHKZi9dU+5s
	dPjUFJ8gpTz6EnXsr7aBgSmFMduu4PKJROEPpOLb7JCvjgKTeng+QJga+vhQUrWZxdtA6gAOeIF
	AMWzlaoUZRYtawL0hBSQ1RWacbMUEr/0rJbWBdpc13Jlt/1W2OKhfzJN3resmd8NIClsFTkVYK2
	2ybPYgNBHQ8UvFeININNkHNmusTqFVbkjo8hB1mfgyoGlDVo275+BfHYvnKMcHNZFbKB0FT9WHu
	2yeVBd81XdF1ptgY0sZTmHbReLVIXr08cvuyD5ZS8CHuibA9UmstTy3BHzf9yF7g2S3AWG7AQYT
	NHcvIcmBLZVz7/8lpxZqswUgWkAXh6xlZzECo7Cys9L1l1akm+H2nRqq2gt40CkbaA3vtM2nWKl
	IObZdPW1IJ0LwlnBfuDe/F+RLiaVrkBkMVw1jJubrO/0Ubv6Pzkez4/n6VUjSw==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr22997646f8f.57.1798537573435;
        Tue, 29 Dec 2026 01:46:13 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm58002167f8f.27.2026.12.29.01.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:46:13 -0800 (PST)
Date: Tue, 29 Dec 2026 10:46:12 +0100
From: Michal Hocko <mhocko@suse.com>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Down <chris@chrisdown.name>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Steven Barrett <steven@liquorix.net>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org,
	Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm: vmscan: fix overflow in proportional reclaim
 protection
Message-ID: <azOBZDXHzq0Eql4p@tiehlicka>
References: <20261224070423.55586-1-hui.zhu@linux.dev>
 <20261224164507.efcfb46663e46483626988e5@linux-foundation.org>
 <azI5_NXmgDI7EYzj@tiehlicka>
 <20261228104019.38383603ba640a05414604bc@linux-foundation.org>
 <b416f9a9-09b3-4d0b-bd75-0e7cb1f12720@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b416f9a9-09b3-4d0b-bd75-0e7cb1f12720@linux.dev>
X-Rspam-User:
X-Rspamd-Queue-Id: E4E0180003
X-Rspamd-Server: rspam03
X-Stat-Signature: hnwwyuixx1pefikkpxfofgfczo9op977
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798537574-562886
X-HE-Meta: U2FsdGVkX18cJ6BrR/sk6+lOZ4151qz9kwHFEHxV1/c0hIwOsZ6aDTc1aqKyb/Pfj70Nocjuf00qxfldfi/MCft7DprUBQXJ1THUaqGGM9meqGP+RZUUByGgoNdnAIrtq4/Ekfx58qTdj+Vcr4aBbq8KkoSif4aVHZKfDDeWPmFeMf92OgR6GjtlIB4+NVDgM/SY/z2u+r3RjSJbBWiWHGo1lst+zkmyjQvR2ZjAwbcjdgN/aPrLgNX1IS5Th0bnOn4uBgqfTTSuRXkKuxrl8uWULHYjakQ6YgbEIRnH8Dv+AA3vvKcOfPnle3qkGZnB0TNFu5Jt9LN6n+KG5vzdKkLAN6FniGDicBZG290lpaiPYVKWi1UmeIZc/3WZJZS0ouVOVvwAWZ9WDJ7kk12IBCpy4YUl8pIyxIdBx15C7NPICrjd8eRLHKIxcWlr5wcGfqk3vaprGLy8SGPa2r0X/Ny3KUILVVDy/05/gm50bu3bvrM37bRY6Z61HVvARsu0abKHWJtFjW3mFreEffLaeGEQL0dzSL9QILR4Nn5u3TjAby4iGV9qvylgsa9YglGKb9oo/Bw0zMcGhZ226U2rsozStdtp1fLAU0LYMzvDow3XkVj8LzSpRAHO1Y8TOyETpPem6KotCUucRjQalVG/G92agjRwfsNUr7VRrCYbT5+YM/XNlzy4OL1x96R+MS95++9fuzB3orUxADbbk1bWVFmkEA3TFF1/9q2KmoEqAGvT9LMfIp1GD9DjVfpw8EPdoTaH3DRdlfPKX/tJcXI/Q/JLaCM39i2aYKavcD2nq1l6WbuTMBs/Unbcdo/J3lonmXrgmOqU5SA7fwCwVifrXAzmAF8ulfb+tMPaE1yTlboZQZ6ds4IdPWSURRKKGZS0Z5/3PH4IcY9gRuznyrjI7/SB8ZVmwvR9j3COLEn2PWHNZxARYHhcVqjM6Qwk/A3GDGmz1e4uSO4x/SH+kWQ
 /FCQtgeh
 ZJwPTf7feyKVOrc0SjHu0d+tkrLr2HrEW/ZRSEtMvoMsyJYAxI66qwdNHYvEfL79xKTXs8DF+2Fp8iQr2c4BFz8L4ie/cGMcrM8eqIBJXF2DfjQcjoIqq6zzzqLVIN2nHS1pgEsRDhZIK6bimB5R/Ci6JcBDATz4E0Q6tVCi75Nu+vOyhODSyXmq7BwoWHwc6kA+dyHZq/yduKGXoAWO+gQeikvn7W6XiaaEtxGIb0sjJ7VACxXwbBKKTxY4EVB2wdMrjvhywZWtOkQ1cUidlos1lp9x6zVDvs47pNnHRNM7VLm5wMhsB4hj66JQQP8jxh2djc6WLcWP9Plh8Vd51JTvngd+hJGmj7aO/HjlvE8XUb5o5oYe2LHxnSAJWFsmy8f9X8qDbmZgkVboXr7MgTX7+GsubgXoNvqLdgmcfZHwpWq7yoHslsDQuoIZWM439yKo+w5TeeSuH1DCbcIuupJXhj1awnngf3p7DBIamoTYqQ5oEvy1cAZe5vTFwIlcVGbb0yaz8gS/G1EvvEXFONQ3qPjEO3eMHN/NGg6Z6tGQDjTYG6Eqi1Do6f1Ro+xh/qBK1RwMTuiwEaKZXvIbH8WVsaExIg0tIhAnsX0fqIMxFFDs3WBdPFXocdfe+9Z4vGz5b
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 29-12-26 14:00:27, Hui Zhu wrote:
> Hi Andrew and Michal,
> 
> 2026/12/29 02:40, Andrew Morton:
> > On Mon, 28 Dec 2026 11:29:16 +0100 Michal Hocko <mhocko@suse.com> wrote:
> > 
> > > On Thu 24-12-26 16:45:07, Andrew Morton wrote:
> > > > On Thu, 24 Dec 2026 15:04:23 +0800 "Hui Zhu" <hui.zhu@linux.dev> wrote:
> > > > 
> > > > > From: Hui Zhu <zhuhui@kylinos.cn>
> > > > > 
> > > > > apply_proportional_protection() computes the scan deduction as
> > > > > scan * protection / (usage + 1) in unsigned long.  On 32-bit kernels the
> > > > > product wraps once it reaches 2^32, so raising protection can increase
> > > > > the scan budget instead of lowering it: with scan and usage both 131072
> > > > > pages, going from 32767 to 32768 pages of protection jumps the pre-shift
> > > > > budget from 98306 to 131072, while the correct value is 98305.
> > > > > 
> > > > > Use mul_u64_u64_div_u64() to keep the product wide.  Since protection <=
> > > > > usage, the deduction never exceeds scan and the result still fits in
> > > > > unsigned long.
> > > > Thanks.  When fixing a bug please always include a description of the
> > > > worst-case userspace-visible runtime effects of that bug.
> > > > 
> > > > $LLM tells me
> > > > 
> > > > : The effect is that on 32-bit kernels a cgroup which is above its
> > > > : memory.low or memory.min can be reclaimed harder than its protection
> > > > : calls for, up to the pressure an unprotected cgroup gets.
> > > > 
> > > > So I'll add that to the changelog.
> > > Does this have any impact on 64b kernel builds?
> > It's a 32-bit-only bug, but yes, the change impacts 64-bit builds.
> > 
> > It would be sufficient to do
> > 
> > 	scan -= div64_ul((u64)scan * protection, usage + 1);
> > 
> > which then doesn't affect 64-bit code generation.
> 
> Thanks.
> 
> Unless there are objections, I'll switch to
> div64_ul((u64)scan * protection, usage + 1) in the next version so that
> 64-bit code generation stays unchanged.

OK, that sounds better. I am not sure we even care about 32b and memory
protection. Any larger protection would likely lead to different
problems so this seems mostly theoretical issue to me. It would be just
unfortunate to make the typical case worse as a result.

-- 
Michal Hocko
SUSE Labs

