Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A170606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i7WOhphQ
Received: by kanga.kvack.org (Postfix)
	id CC9F06B05E9; Thu,  3 Dec 2026 13:16:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C7A3B6B05EA; Thu,  3 Dec 2026 13:16:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B41B26B05EB; Thu,  3 Dec 2026 13:16:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7589B6B05E9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:16:55 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 03C4B406C8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:54 +0000 (UTC)
X-FDA: 85503477990.20.DA299A2
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0DBFBC0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:52 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=i7WOhphQ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of bgardon@google.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796321813;
	b=wRqqmpju8beGMOTtKInaPSq1yNZa+iLFIzDKC0V6XlWrnalAe33k70WZ4I3QowKtNH6+0v
	DT9gf1YpOF0qjewdpIfNCal1D+VxZ+tcHjwW9eHlCh9gQTRocL4+70MS9UDKmgCzmjnOLd
	CyFKmXAKjPpqwuF/PlCRrFs8B2c5Ah4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321813;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
	b=3mI+yEDCbNPXg8qRb4G4824ooaJnVL7OnLyI7MxjVJS8HcK9OdX1B7GiiJMbGTkdb8FUdT
	yBcbpnVDlc2sBFExSfgVbgLkxF54hFKSXpU5dAxSDMPFvPnybIzyF8Q4Y1+MgAWdgWGNtZ
	gyoBY9GnRjiVyW1G78csXjgsNDeUX74=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=i7WOhphQ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of bgardon@google.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so718575e9.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 10:16:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321811; cv=none;
        d=google.com; s=arc-20260327;
        b=UTXp1OtfbhFLXWd6O6hs5BFkhybQaIfRqoLyxaCD2e0RF7r7xoqRJYLqkMBEGB+vdJ
         7kcYCMff+yW8ZltivB6yVWwV/SIJmnZV1L2TKE5P8b6JLiX8+Ddbq7X0PDH2vucUf6rK
         jV37piscLwn9C8xqkqXIdl3ucmWPv+ZwdRYM+qMj5xzuH0jgc6t1K2nrDWDGV8tWe42K
         bjshd+kYyAvKELUMhKLOk3SPkwMBOmvOWTJvf8Y1oqexxIGLsiaF/Os8PSiwUo326j5s
         wHvygXMnQFLn0PhQtgMkksJyA3wq5zaNPC6vKtr6j6m4ry9tzhcHf8VdIIwQUvGz5E/9
         RFMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        fh=G+ce5dAClSYd/kq3JyWajfEMdC2hR0pMvR/S3D2Dfe8=;
        b=iO+mS2MzdsyLcVB9ohMvgjVCZ4OlMjv0FdxCCgSXIovPDbc3LRCZN3WYLlS3WbogvQ
         93yN+IOmcjzUUUvF2lZDyd1IaWF0fT3kOoRgLcbOesMOm4oVDKuSo8/+2MRksmAk9b+c
         1bImus9zgCS21ButAkQRw/wTErjvJhP1TV3v65TYNHWRbwlFhZaKDlB2kHmw/ExNkIc9
         2tqp6Fq+zA0gWnfVDf+fbR7yDUgBnETd3rQ6GayxChh5YJQzzUGQzVXZGPyi7QXWtXSn
         fd2nSr2Jtls6T9k8/DEGe+0Z/1YyxyY9d9Z8TXgjr+mEJ8Ua6Wo/7f9G4XrngRMfHgzo
         lnTg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796321811; x=1796926611; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        b=i7WOhphQ7vuI/F4txeA9o2msN7/jVfe8DpQ1rRr7PCmMDaaZOP9I3gEuF4rUNEXVQA
         T0trcjll/PYFMor2c+lr5kVGv+SRBCFf1DSBBW+vrWqGDMzvPGrme0C4xdQkrkJeg7S4
         Y9ss/1nwcXALSe5Ug0T+VI7txXN6pg+2qv4Z2ZG2t7jC1nQcM0o/WpnGZvPt/I/n15vg
         DIUN+yar8PACarM3lmt4/Ipy9fv4HYrxWOtJUt6aWx1hgJ1Vi32eVWSij78zag1cniq2
         aYWzcp8keFU3Yx1QgjKo0fE/yqY7Y40b9bcldNCaUT027GoiWJP9uRDlEaoyIRUSk1wO
         129g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321811; x=1796926611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        b=R4Ujoh4YrhtjuyUuswtTXMH2Z6EzFzXM/Hn03S6SASR+NsSE4TCaOMSHmt8sR5g1KK
         8aMj4EZjs2n3Kpy9aP1/ITU+/lAp3qvCjjxM8AlpGmvHcFc/nEFMYcoE+MWqO3ENlUg2
         dEs+K6AXBIc4tmIgi73noY5Oco9btdrD9LfiP4vsY9n5MyqcjwhEEwhlXL6Jp9j2JKOg
         3w2+ji3fNS2JSDjumAP3W25Ed+NPFwXiPxUZyI4fLFOCtEcLoKNJkYSUm0ZTfSsDXuoN
         lwxCMRGD3Tls0NiuYyEZxW1MytSRtVOvLYmCHUyKQQDffenoHN/NkBTQ3z3+eLaE2Z28
         AyQg==
X-Forwarded-Encrypted: i=1; AL+hErGP+3EJVkpfEj/qWAFnb7WgPas7jVhhaHWMk/diwCbES+hTnYeJDtoPY8LxH0fG6r+3ZQLYFvwa9w==@kvack.org
X-Gm-Message-State: APuU4Z+z7KYKxcALh0B2RPHMrWaGLOsjZC3da0lLMSgXv5x9lXljv3nS
	jyIp/OF4pcU9w5mKTcC/WscNAIkJ61qjRH12ITlc1Gqj8px6XxptClRq+P5uqzkTYIVxPK+52ER
	3UbY9bLajiBfeTuaZ7KHTXi/XVXspCxO7RyXsbhM3
X-Gm-Gg: AZFdTZccXSyq0FQJ1UTBU91pNNKPte/jNapeBFcBtCaKLB+VIGqKOOJ1RkVGPL99E9K
	gghkB6WWvnPrkxWPSg8nI5Q5/NJYFYy6Y7O8ZIAQt1qTle8GPpRB76gt1JLZ14fdp2sr7LVx8CG
	SFNdIb3V4ThdhUPJKTXJXYcNJlH2MuJFBzUzUp9g/6yaF0IMQuJA41ysA49HZdZWyZE7YoOC248
	lqk+sOpo1XrGDW5SYYGbZPhuJBCiQd58LNLZyEP9r/RUF0INfqVz+3I3vAjwa96A1RDfs1tnbYo
	+oGDczYRvT9fAGaCPIjQJ5pl9GL3Cr5Ej7jQdFUBnpu8s5DdlDlOsOcxgIh0nEL6m9ruyDz5RKy
	ZQScMJINatYH0241N+GAo3UwtjnT8wjaS5Rz50/nSIKx85X99gp3oAT/kkw==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id
 5b1f17b1804b1-4bb8882445cmr815258585e9.26.1796321810875; Thu, 03 Dec 2026
 10:16:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
In-Reply-To: <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 3 Dec 2026 10:16:39 -0800
X-Gm-Features: Aa3M54o1wFFzoMXia1Cp20jzW-G29nvSCaxuMgXFrqee97T8DlgFtI5IdpJJfDo
Message-ID: <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 7rqcp38pm4wupj1at994qnuqdqaq36bg
X-Rspamd-Queue-Id: 0DBFBC0009
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796321812-702111
X-HE-Meta: U2FsdGVkX1+VBrtFFn+/G3UCRdjUVKGRRX9YJr/2xg9NE0wYpTtAT71eFdWu4AxqagS5A3GxnRcS/R7w/Rl8cfBVnKufcI6AA6C2OGOZTnYtbK6TM1LRf/xu57/EjbpQ9uxt91knmaFcjK4vpLsb5PWSXDHIHHzktxld3/08TIYR4rp4WAU3sk3FeSbUgAkpYy5HuUsahbhtW5lFae5Jea/0/jRIhCTpr2hVNOeMua0MhLGgohyQE6Jj2HA04ijDffTWw3PKHE7nKkU1l0fv6MbyGjDydYVGy5AVKl5oLntULnwSGV6nCr39AhT2ohw8BpG1/H+tgG6pngaL4wQIYBlRyhMGZnIO9kTmOabNZbv7f7LNpAVXEQsbDGi2XQxgo7qZCXCfTTSd8PlvpQKdPVqyZg8uNd7SaP1CupddSSmO/itcAiYN5htXGPn2YjxeFM0Al/vBQrS7eN4RNHB+mnEeDI+2QUoqfDZWH5Jhj1LdOSx6rJVskUaorPvpqeBrD4jWaZ98w9s+5tQ+ywi4Q2SDsxs+07gMF80HAuDUTi3NmgWCa13wrv4MbRoyUQwppKFKGZYXJS3s52Snu3fLvpN0FhHFdDO31KJ4nKsPpmCNOCLzenspOjKJsLpJiKVlZ1Dw6bzuWF5k+Jy677BKk329vE4WdYQLyoZH16K8Z8PFdEnQMFe5u8IGnku3MDCP7wIyQFjQK+kbNLWs3V+t6qR61SOQhXUDQkXNmraY6qrpnYEf6rJbyrV86pZCNHI/58oRy3AnJMLekyckQS0yp+fHZ5XuvAGFcCfiKNc10Wbz0OBAQjh01xw9+CjCPkAhxarfeSLvBuAa4CKWU0FWIB7P/t7forBI+lUxbscdGtrSSUIQqUZcLtXQfPkHhYyHMe+PfgBrS2JXs2nWP+hAkj6HuWTWdFtpAOXRhmmzoL96Gchz8EOqnogDnyOqeSlSReHYiPRb2+XqyjsSyK7
 2DcQ88QH
 OK10wefu2jM+DiGmNbUzCsGF5Lh+8BSm71ABkvUlKuelG1ouiNUutpLuoBGWx1554pbEjDL5Ykb9NlcNPywBVDTONrZyG/dozA3MEFyjI1qa0R4EELA2tX5YwJkV26j4lUZrFvMWYsS+VVmUZiIh63egO2jlwu18KpWwoToYovD1lXFvKMrlI1PKa7Jn3tfsXzTxP5LQ19RHSZDOZxEiPMDNumosfHzZXNY1dtnpEw3Ohcam++wG1IUtSP+G1jvfQszw6a+SV0lvkrTBJuMKA6rtUmMjbYtkFaVb1XL+lxMxb45CrEz7bXa5zvn8C8ONlVK/ZLr8hO36Gv34IU/eteH/SIJhd1U8GwKgEg8Q2YiAF48P6eDLjDFOfUInC6nVcp2qa8t/beRnlsb7cMEPdytlkQ1lcGSm2Kj25LniMV8SSn8WJn6AnwZY6vuQnfET5+Bxf5+TOUBW4k/d9GjHwSzNbCq2NU3wr7HfjN3mBjWrKHaVipWJpHEa1+GMt3wZjqMFfIzMLYh07eVfhqvtIU4HwSewDAWni4F4LBC1OHB5NaTV9u2S6EFOnRpHQnmp7sm8dA6SzaoTrcjftR+k/NiF2JkO7VieA8KLD8Z7QEhVX0Zc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:24=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
> > - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
>
> In v3 we agreed on a production ready policy that users can enable
> without clang and kernel sources. Roman agreed in for v4:
> https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
> but this v4 still doesn't have it.

Ah, my apologies, I missed the commitment to the policy being ready to
load without clang or src. If the systemd-oomd example is acceptable
for that purpose, I will figure out how to make it easily loadable.

Otherwise, the first application of the policy we have at Google is
proactively terminating processes at a global free memory watermark,
above the OOM threshold. We use this to prevent low priority batch
jobs from affecting other jobs. If that would be preferable, I can
include that instead of the systemd-oomd implementation and make it
auto-loadable.

Please let me know which you prefer and, if you prefer systemd oomd,
any feedback on it.

>
> On bpf infra side we added support for struct-ops in lskel.
> So there are no blockers to have builtin bpf_oom policy in vmlinux binary
> that just works out of the box.
> The user should be able to load a different one, of course. Ideally signe=
d bpf.
>
> pw-bot: cr

