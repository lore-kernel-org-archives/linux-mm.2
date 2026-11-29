Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9C6A606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=e6GWRfxE
Received: by kanga.kvack.org (Postfix)
	id 9F5666B05B2; Sat, 28 Nov 2026 23:30:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A6726B05B3; Sat, 28 Nov 2026 23:30:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8707E6B05B4; Sat, 28 Nov 2026 23:30:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4B8366B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:30:39 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 27D31C05FA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:30:37 +0000 (UTC)
X-FDA: 85486880514.09.329AF4D
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	by imf19.hostedemail.com (Postfix) with ESMTP id DBFEA1A0009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:30:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=e6GWRfxE;
	spf=pass (imf19.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.46 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795926635;
	b=Ocw6SMZFbO4NggrcmplmW0jV/AbH24D4cBQVo0gzoLH9+zJ0m1rFBOKYNl7BLniZoC0LFr
	h0SVney0rQeYdzku5AAhp9Xzj+MFm/wJ46R022RRRXYfSTPCLS7VDrNqvP2dRGfUgWk8It
	5MG0rmkrikJOUmx8NsK86UwVZ1bqy34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795926635;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
	b=NS04qdwPNJI6MxSYmm+qRNEkQ25hx4/alVyGrrNFm9PXAejFEQwCtqpaY5puDu2tI795Wa
	A40LEZ8KLW2tzlrmcVR6j4JOn/2KrC/QjeRY3oF11w6o6OgyeyKcH7+h61nzRrUEjwUTdK
	VdNRCTXr2fGlu2U6H5CmrZRcdBdJrjY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=e6GWRfxE;
	spf=pass (imf19.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.46 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org;
	dmarc=none
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5188e4980fso637882366b.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1795926633; x=1796531433; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=e6GWRfxEtclrkGAAZMO+QCuiHliTxFoskyg3HT6KF/RlhldXhyFNb1gslmHfO1Jxbj
         uiExr/Wc9MtJW87+9VX2uV4UdSEd/d9BMPgj8gEAYc5WEiyd50Jakc/4HxC7HcBnK+Eb
         B6jLFG9sX9aeCRsZjISW+LhremE35HxN/mE38=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795926633; x=1796531433;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=oVVMTY1lt7sf/SgC9gI6pK4JU68eazl2EdYsNTWtYQ9KaeFRxkWVfQpp3tFSZFnXcL
         DGfS4qCbKYLm5Zm/fJ9+XMwFhWI96opydztfhvT1zdVs9FXsoZjmg5c7tB6/4lT7L36F
         Kmi1vUp63KoQG80MUo94Z4lliJOod6BEMfGnVEu0imr7/lbaJ4Dkof0gbMwfUPV0e0Js
         jpRNraVZ3m08foYErE94H8y257HUwxuVr0raG36pIOt4YzcWaGPFno1TetbWBzz3XB+b
         ivi23VjYqMF3NjmmI9KtpeuDsi3IuC7EZ8OBvMFcrVfywDFQQyHVI1HsX5GTQUG/vVDx
         Aerg==
X-Forwarded-Encrypted: i=1; AL+hErHX4lnNj64NqhlyANPk0nvUnmd6FhDsnNdgXNaPXLBaAe6LD8xiZzSmm4h3DVGlo2ZjKYT01EAMiQ==@kvack.org
X-Gm-Message-State: APuU4Z/oJGdKbry+MhOxA5ln6vyM3mD3p1Xw1fODp5qoYk2YoijdaQm7
	3y/hw1gJBl9SOANyijU0yIgsbdxEQF/jPG7jZwOwttPkiXuY0Ndl2WIvSTyTajc2tLj+m+PL7Ms
	5Q3docDQ=
X-Gm-Gg: AZFdTZeEUNpQHUtrfwhHcLPFCXym2k9KJke4GXEvQbYWdUuvgHyBLzzZ6gJizEyLLZh
	u6JtGPe2D1Y+B8SMOskwvD1krd6kwsdqRVgi0GDJmeUgMgkOWvU1mn3mdNshvQSnt2W9Zy6+jfv
	GITIQiO7rryfL0VbeoqS6JGzrY3Z+6R0se7TJkh4Jp6DxJqNZvKXs7jolEZQBx2HTlKHNnJe952
	8zXBhwlHqLLDjvxD6ScsQf8yacxcy+NHRgkh4+E2a2a6OmH74jPqWNjikgssCoFDd2OJ+ZJyVc4
	FBO2+BkWiA3mvh1hZYLb3ccnTnPKx2tZCE0dse/vZXBUT1Y4DWvBwoe2Az4Dy8UnazDOad/vHvK
	9jRK9oJ9p9AxD74URr6/LcaAEQaJ5HhuOEQkEfBKvkHKhBlpCFQAkpOKa7YUX/201qBovZdXXFb
	pYZrzz5XGAfqWlOV2e3v0p0o3bIkFBWHdl8akePA7Z2BuYBs11BgaXPlhzvge8zqJUTyNxSrNdf
	kjsRLdZU0Di7Xc4dgunTZimLN0icjdNZubA7ZG/DsnBWP4ofC25Pm36PGZYVJw8XxLBhiyPS5w1
	hnoapZsaJvR1cRRrXDV1enxGoMuzSpSJ3kBJ2ldH0M3TvoD5+0p4EM2Qzp3FkLeUpNddBIpPfrU
	ChCgX
X-Received: by 2002:a17:906:d553:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c513a420146mr2295906466b.3.1795926633138;
        Sat, 28 Nov 2026 20:30:33 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1011855166b.81.2026.11.28.20.30.33
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 20:30:33 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5188e4980fso637881666b.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:30:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEpLikUIoKTmJQJj0enEcZciwloyC+mtyzqi+4c+FLM4rXb6qCFBV1AZGD5d5jiQvKkUq6LHZvgtw==@kvack.org
X-Received: by 2002:a05:6402:ea9:b0:6bb:57f0:6912 with SMTP id
 4fb4d7f45d1cf-6bb57f06ee9mr7437147a12.41.1795926133205; Sat, 28 Nov 2026
 20:22:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127230128.111933-1-ynorov@nvidia.com> <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury> <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
In-Reply-To: <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 28 Nov 2026 20:21:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
X-Gm-Features: Aa3M54pM1vyMhwS-Ru4hoStPt4tsT8sVqtyni4KzyDf6TMpNajHzoL8nMtDqZ44
Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
	Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: DBFEA1A0009
X-Rspam-User:
X-Stat-Signature: 8g5mpuo6is6iw16wwjj8rcrirx6qdgqq
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795926634-494597
X-HE-Meta: U2FsdGVkX18yMOFUQUArxxlWRi9ZrCXX3LkJUJjq7vCa/ULD2FNKw4zmvhpWOZ9e+D6wfM4QWK1EfPbpeslj7D2SOb0/iPMeK0txV59E8PIa6JA0dEPiXl5Xm2WxyUgVOAFePk41ze9k/7i1caVNYfojtv8j+zlNYVfJ1GKJEGVL0Jj7YNejXEb/y3882gpK3xB9HlaLotLa7JVjV/V6vqY+Kuby91Jz3vEwUfJ+/l6VijID0TFXec9pnC7W8Fn+70Mzm1To4EHXA5ag37fJNyRL+rBzDZZeAyJGAXL9gpLxJHD/tYh5Jtl2PCkk+Ex9Rql3Q+uH35vTaM4l1n2nbOUMB9Q5YaVgB6hWlGLk0uDijlYYXeIS7caNZ0MuVBHprCkU+wemkk+OeTlXc5J/rohU5H3y2bWEfs5fr7+/pnylDGIqzR8EpRrks5a3SBYDFTLUyz/b78BlvqBqTLgL3HlSVj16cUx5IX4/zlj7p4dE0KQTd8Frz8wI9NKjx6FQ7/1/HPPdQdtT9nzdI09pgiKY2ARxfMcN98qb8vENP+LuT05ObZy0iYrwXhiJN17us14o/Uji2+E34C1F3wFRzOSGS82SvVdYVDRGQKfkajPaa0kO44HkBGhub+3GZWRGxkFjyFQHh0QA6DCngG7IzxZ1HkDJyTbUh4dVQJE7S/0sr3/h0ofw7FeH1KW6nLVR1y2g+QoBsI/BR9+P6enEPjzX+IB1As8Bo0XRnpZi0bWGjJvaDB4/rV2++UvbSD9xVOquNw+FEaguLO1bECDRI/AzJworis9iYi4EkHUayacrXXO6hdZPZdSeHWn02623Er8hl0XF8WiiQ6nqi2akMgrwHs9p3Ctr94KOAuqId3+LK9jILA53VPrSbWUSm/csNVjFNGh3xcPdw5LUfRwvIjTMVDLN/xANRCd8voqSlNQ2UqyUllmFNgPUqvta3YnpZSpSsn2eNRDrNxE61Lg
 KpZ/E1zp
 DQMCYxQRDtIamyvMTL0o0/RkZzm8C89kEFeSGJMM5IOJ1frJ9v8J3Im2+Rd3UXF8Z4Ry2nur/tgoezOaJx/7BLW7MxLs7/GbLvhPuAePEqPHz9VIRXCRPRdYY7Vf9/L9aJIcXKt80F+0cNtQKDaUY6Ckzf+UmOd5sBBZr+qsFsnqUXpobLHMuykau6l1iLFHdh9vSMJV2PEra+cgfJkDqw3QPLcxmkYokAEzYIRCEIckKDjYFxt0wu+3L2nLkYHvnNlqCywFbLS/2masyYCw/DW7woApsGNwFzgLLm91hx/cIkJ36lmH2kxDQ6zgS2wbUd19TU1vh/9xaWL5+mcdLk6CpK+zntzmYbLovfxY1/ajG8ipi5U1J/+TevGhyNUss+ILcaIIFfD1cfHSsXuYxHFddhtMALle18jE0A/TtFWtVJHZevIGYY4wHpqxA0HqqA+zka/YWDDRmRDIynLnF+1Jj2Oi6vTWjowmiUTG+FCOe38IM9K0Vjt54L2wW+C7gvEll1CNWP2x8YMr05hLvd8R7t4Xk6LEXi5jJVk1n1puGjo656i+wAaixzEBrX5odfLyNOAINhNrye2vAF/7OxP8d5mRxnSNvDCPlxMmxDDNgo2FLu+a0+WSGfsV1WraTPemC0cdoi60RnciMToASUYfW1K+q9EjPiqgAZaa5djcthpctnrVRpFTaAeONRKMeZi+3VdX+avD5lNDAGUEnsrokQuUNuFXhOBsqcBjYKpZ965njrr/sm3xNREgTRS+CzpLd1jbMZAV6QE/kHTAj5nepAAD1c3/0bOSA+Ms3pFleywFnZa0DSmqwl51XU98gkzcM9JA/m2xuOQr94GEfhiD3z6zF4Qp8z+DTD4hZRMC6ygaPyjRvqu9fAiMoh6M7V7JsASodUZJa94dVcQPV8FQ3GA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 at 20:20, Andrew Morton <akpm@linux-foundation.org> wrote:
>
> otoh, I'm sure our downstream have considered all this and have good
> reasons for these configurations

LOL. No, I think you're giving them much too much credit.

Their configurations and complete random noise. Some of them used to
just set CONFIG_MAXSMP or something like that.

             Linus

