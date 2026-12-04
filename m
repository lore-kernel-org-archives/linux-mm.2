Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9A70606A339
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gw4tSKbN
Received: by kanga.kvack.org (Postfix)
	id F00026B05B6; Thu,  3 Dec 2026 22:25:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB0BD6B05B7; Thu,  3 Dec 2026 22:25:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEE806B05B8; Thu,  3 Dec 2026 22:25:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 62FD36B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:25:14 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D257A120211
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:25:13 +0000 (UTC)
X-FDA: 85504859706.27.544BEB2
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf09.hostedemail.com (Postfix) with ESMTP id DB6E9140003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:25:11 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gw4tSKbN;
	spf=pass (imf09.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796354712;
	b=0BqcGaxcTHXpYhLxOGuPncQoXyS7vg/ATw5zGgXHvPoodU9j9lT7SyPfhXV4vK1Pb2HPud
	Zp6692KmmOGRM0UIQ1+v9Yubb7wobokBFARtX75W02x+5h98NOSUw3Lp9s7PfsYh0JNJfN
	BvBNptXqOb1WeFwT+Fv4oNOIK/b37M0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796354712;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
	b=HDdIKSXzwkjbzrKiNaYG01YRuhjR/uzaokTKNOjtzuBZY9e+Karn+4VBw8QULDeq7233gH
	UzNSeWM/h9vXBUgArDcfgbx1zbmmtGYd59V/ZcEPy+ioD5GEenzxjH+dPaQRgoCnZK5e6A
	9KeiT+CaS6LSksqSZo1oImEbSmTbuJY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gw4tSKbN;
	spf=pass (imf09.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso374529b3a.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 19:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354711; x=1796959511; darn=kvack.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
        b=gw4tSKbNkAjXgRCGak9Xn9k/q8z5ywdigUXrTrAcg+vMmyCE6NjDEBWqGCGXMhyf4V
         pFDmsxIDwjIkFs8gAuixH7w2bKquy00Zj+x+K7vuBIvlhHJ/syLThwGUrVea3SE1igKX
         GfAd2wygf42F6blgeoBdOX+Eg5QIhunc+ME+jwEBzTwNX4qzHAZonecIh67AzPL1ZbGj
         ZllJwez4tB9EoaELTMbjz20rLsdrC7XthP9y/gWyH5RPiDi0xxAI5NweKzaa0bWVEcJt
         kCY1vc12gEluFhftNtjWklh3s88ozbAuGfjSVjH79khyc7g4uhhTN01Fj1PAD35UM+rM
         aOFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354711; x=1796959511;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
        b=pt46FLM739Z7W7CsmvJEfBAGDUO7IIy5TNwxZjLcWrkRIwNaEemqC1ekY1dVPv3esD
         r4c2A1nnriCcrp5vVOuN8dInTcwYoQbKK2r/RvnPYeRNkS1Moz//WGznJ9qafuy3JdYO
         lqQmdQmPCY4fcOES7y1LWBrInVOoQ+5buazu32/fsLkcREAuBMDN6KN9whjAd99dHizd
         pVRTfRAadZTiaU1aI0fPoH/2uzgDSTuorgqLSaNZWXq/qH3U/wOMWAG6tnZq9rrsbpiH
         FMEk516yroNpeOBZUUE/axiISQ+4S1ZckVVKB0lIfNfS9Yyy161ZHWG1GwK8fPOznszp
         YApQ==
X-Forwarded-Encrypted: i=1; AL+hErFMS4z5kzZWfxkGtohbuzSLvb7wSfg3aZRjl7D+833sp7FTnI0LgekvOICZv0Us2Uli1ZSVvjhWeg==@kvack.org
X-Gm-Message-State: APuU4Z+hpcF/oTg74z6p/xg9KtqPdH7fyraAW0r1dNILA/7IYmSqxD+z
	QHPgcOUiL03H9gWslFgLLI7tilPALAQKN7LjUcHb8qFP4gl01hNN2CA4
X-Gm-Gg: AZFdTZfuvn+WdKcuuez6RWGqhtO5DN4EmLoKuJW07qoFochVtp1ICtkdn22K8oDSBIL
	F2WxOUhVKxJH7WXy8e3pFAc/ZRxbxJJJpZll6ZVrJmNDuR8zsA5sTwzB8XWww9mNOTJP+EYk1sj
	AbmnQuPXh883JZCTUx0Q26GCcQL1rdF0cBcSsH9ZjD74m6BmBiLumMkc5uIw1m9xkt+4xaFWpmT
	QX+0rjPmaW9yl+8KCY2dlis0OSdeqAxxsDG8/0P86L6u4muzraYbmqX5N9UA2jC2KPoaqDyfI6S
	qcexasH54l+ZWWSrcRkY7m8fnuPtbHXihuKZsOVyi67J6yclZZ/WCRFiu8WdSVM7AcuztPTH3cI
	JP8prb5MT/BZwmsJP/PgxtBPwQwNNUSj8K9l3uc07Zr4KjVysqRozJp1i49odWw8kkS9QS7FFnn
	9oz9fBPQuF9LCgYVeAR2qFQRurEhNGRRLgiyN1maKKqi+sOskPSKSLd7u0tzXKy0mazTnq+yDbN
	fjpDc17M07zuRkd0nRyrRZi83CE8efZS7zSzJUREmA6SBkYOpItcCdHwdpCvSPKw4SFqI/wIW3I
	fJhzXhlSu7ArlC3tiF/PrXid7bw8aoMoGv2Q0kJ2hEXjI8ZRkEsY+26Ub/NhyNsjEkIyB8mxuDC
	uBFyO7LHRpUx5hleeu4nXAdKUgKEdG/1YgQ==
X-Received: by 2002:a05:6a00:4aca:b0:893:8a6:3801 with SMTP id d2e1a72fcca58-8de2cc49c50mr731042b3a.24.1796354710404;
        Thu, 03 Dec 2026 19:25:10 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm568677b3a.31.2026.12.03.19.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:25:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 03:25:09 +0000
Message-Id: <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Roman Gushchin"
 <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "JP Kobryn"
 <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202210415.517651-1-bgardon@google.com>
 <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
In-Reply-To: <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
X-Stat-Signature: 81udu9mz34ruxjiuqjgzrpi519qwmmyq
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DB6E9140003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796354711-753409
X-HE-Meta: U2FsdGVkX1+ZnLahD7HVxBOrTM60l/AAaOKT9om33DplZ9bnmrWGtz66GvqcHtcGXJXMKuWNMysehmR/yVK8VazAqmfLeUKvb8ATLclqy9lMs7iw6P7OjnXdSdYfU+TZ/MCl73NRTKuiwLQCnDu9/cG61ofmsB5i376UfFdPCy096xSWVJEHcDOQYerXno1NKXPlaoUUyHYLY9S5XA7yyqoYbdl23sYGKimAw7ctj68Vcv3ECBkhSOi/Ld9zZTDULl3/pyYoAZu1+d7hMQbZLTxDMdtu4GznKcmh7sXUv9P7uAqDE8UatwfmMsRDoHKtAj5PGGZLmLIhUO1na1vlW1+DxjWCQog2Wd3PTXkVUVzcB/CseEvZxfB3oc4a34S11HYPkWYzXrjU6juixpJ6XpzxYISYrPhyn4IA5/RO8Y1SvKtxkm9BWo+GtJZmboTOtQhUg8xiPhITKffS00woaMU61SuZfqe3N4SBf7YdgJacTlZ6C+qSZ4yj5/UaZ8lOxoA0tbg4PX3QD0xxSADsoMxiAwHZtF4qmsU5THSY0wx8zZewu3f+AkagIJ6fED1ZIgUrt559+NwU1QhopWt4Cbyd7iCj91vCkgTCV2cYiokUUhx8t+KNbrPN9D1beLh7+GFW+NR84M84uajH+EGSyuDj+kNYR0nTGKUxSPgRyqEFPC+wkr3w84NYMMM3mdyY1YQiL+gR2xTUDQ71Y8XRL5/LWgkLLMrnp1WAf80JGdaA/3Q+HB1rvPhW1F47/I9Xzd6YN//yAh+uhUko8UEfeb5wZO+rNRAofCx4mp3Za52igKomQFHwpWJt50TSs+s63fALcfwixOpT/Oj+IdlpzavGqdmS1UZ5V59LFsHxmNYUVo/ehM57MqUCShgLqHQIlW8R2G98bVTuddlYJR6SVEpT7cjDQPPWHMwIq+IWV1e+J+Wf0yKWX60Fp/MX8St8dOeQncBzneVO1vGEs94
 6BxFfmB2
 GrEnTlwsBjsnmqbMxxIgRo2DfZ7ohiRt9SIjl7XsjCff6YEmp9IK70SP0pwohd9aVu2NTg1/8FHu3Tno1u89I280UC2VP5ShBpIsQJZVtpaGxhHkXSGXrCyVW+Kz1fUL+vVkVM0Kac1bgcZcRyw4kN1Kgeo5k+OwdsDTbxX8rl8/e0VY05KOjklYsu78T6bWe6yRtD45fW69tTzCTYg81wqUhe07ps1F+jlwE5AQAm736ccdc2AO+KVCY8PhS0ZZXyFwvOEmvtIlb78NnawMoBj4VqtWNwyt2ENppsaNF2lItT9EL9/ibx/eu7guOPydCMtX6eHo9iGIjns0ZIM07YXqeT90kR7h6EWABJAgiJVojVr7cBXpU7wH4/Dg8cs7nix7iAuG3QYU61SBYEBltn4Vmq5rHHHI/9mYkKFs/gTparcHe25e3/gu6Tom9/insKPJjiH5AZJBCft6F+qwbYmmjaRtYww6K/Ii/MrK9zsbey4DgBeW7pK6fy5UJdDszZRMeNhTj7COm+S4AJR3EvYTbislCDNjAdfUd9Xcz4D7K0OrgvuaVphej1H8j0DncOmj+RipMjXaSJpsuzlcYENjuZN19iYL2h9tgHnSNpFHARU20YRn9yJ/LfWFTiiyoksgsWEIUj5tMhEETyFs/684npi+88durRYYWnBMidcdVaT/ldfvnpEUOsqNPCgoXRG2a/dd6Sbk8fSwANyJHd125RxC7XTsQrmFuy6jByj/9ESdugFGvcFNWjbMjM6aNDa/YFMzNtU9ohsFGk080H2cIN8UZ55vmzAy4CEeNpVEVq64Usd8BJVasdcgbkfZa921O1sOFsO0zfVrMRFZ8K39nHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 6:16 PM UTC, Ben Gardon wrote:
> On Wed, Dec 2, 2026 at 5:24=E2=80=AFPM Alexei Starovoitov
> <alexei.starovoitov@gmail.com> wrote:
>>
>> On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
>> > - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
>>
>> In v3 we agreed on a production ready policy that users can enable
>> without clang and kernel sources. Roman agreed in for v4:
>> https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
>> but this v4 still doesn't have it.
>
> Ah, my apologies, I missed the commitment to the policy being ready to
> load without clang or src. If the systemd-oomd example is acceptable
> for that purpose, I will figure out how to make it easily loadable.
>
> Otherwise, the first application of the policy we have at Google is
> proactively terminating processes at a global free memory watermark,
> above the OOM threshold. We use this to prevent low priority batch
> jobs from affecting other jobs. If that would be preferable, I can
> include that instead of the systemd-oomd implementation and make it
> auto-loadable.
>
> Please let me know which you prefer and, if you prefer systemd oomd,
> any feedback on it.

Not familiar with google one, so which ever is more generic is better.

