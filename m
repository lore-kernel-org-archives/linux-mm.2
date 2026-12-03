Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8258E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1vdX0WP
Received: by kanga.kvack.org (Postfix)
	id CB5C96B05C4; Wed,  2 Dec 2026 20:24:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8D236B05C5; Wed,  2 Dec 2026 20:24:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCA7C6B05C6; Wed,  2 Dec 2026 20:24:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 93CFF6B05C4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:24:44 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D52731A04EB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:24:43 +0000 (UTC)
X-FDA: 85500927246.12.C82D93B
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	by imf11.hostedemail.com (Postfix) with ESMTP id 1351A4000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:24:41 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=k1vdX0WP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796261082;
	b=Pt/ia2TWHbp2itk/47Ijg5HSpEnFxRRM+xQhQdp2pdvzaZx8pIWMnw/NSMPtJuYHLSD1S8
	Q4vh1MhIv9OpEiz2YidlayGdbSdB6GJRtTPypn1/JaOBdBeGK7Gd6np2P8Pzu7fuIpQXO+
	30q/hSlLKriH2p+UPOjUOg8iv9wEJVM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796261082;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
	b=HOBw33gVLGjMvItwVRZWT269zXGXGmJWTmsQoAdwnMQOgrXT6NOn1Rk5C/Tu9Isf1SDXNC
	EaXKZRsICSjynZGb+gd8C9G2r/lYRZql63jSApY70tNKLNKLPUgKAQarigPhPjmsHdsW7j
	QyGRVnPR0EIkg1l02jRCXvCXPSRxUOY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=k1vdX0WP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0464dd6b6so84435265ad.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261081; x=1796865881; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
        b=k1vdX0WPIvPjRBpwdy3nX/gUdAN/cNTstvLRG8mLgPrW2IGK0tsq5v9X34A7/QGUEB
         469/vGaZ3IOtqumkR6Z0wDtdgbdU1SYmxZDuHgB5jKqt8nKKAb964o7xWw7xK26GaVZG
         zH1Gl38ytDyDceT0Ep4ubZAmu8xYyBY64XmKl5aD2wOQktNe1jtW48VpxbYPj3bWiiJd
         /psxSeLYNQE+y1j6uuuV87a0ERi0WQd1Yq2yqB4Bb7HsMQdwSha7MI38rgwu4Ls1e89U
         ou/sDSCgAhjL6X13zvmwWneg0DH+vXOVUgwka7ouSyPY+C0a1skj/PFRdW3sSRUZT6mt
         UXEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261081; x=1796865881;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
        b=IWrhvGfwOMr2Q8oHzZ9DdEkDD6JAq1q1qRiudi/s6khRxLKpT7MwN1oicP098kGVHn
         E6NBUUHx6yg+nSZA2/fl88PIgPJNp8IAM/73aD8QPuzs5SIJLK07YgCm8O3sAXjTphUE
         6RY9xId379dRh2o1fUjNB2u5Sq0GPVZyA9Mtq2DnnusqBhNDEuYKJLNFcX7aNrXZ5QEW
         rUQuu9QZoclW7+cqbLU4CBln9/nWRBaQLHTqVDcwQbDmt223t9aQLwafgTkdNANzxXfh
         +CRQd5Ql+yQ4di05DCL2kloLHCpd42ZNUoMcU8QFXRPwsUCe1cckA0wtDa0z7wHuUmha
         9hXw==
X-Forwarded-Encrypted: i=1; AL+hErG8tTviWh0wDyBvlG4+3GtwYuRFA+up7MR0ZLJL6aUaRzYdBNdIC4Cv+WjvuMZueq4pEoIH7CPsfA==@kvack.org
X-Gm-Message-State: APuU4Z9c/DMiBSvPhP7WrxRgpvaYlIxjxxfdld4oOlVe4lm62htbXiFM
	APcY08Rbao5f9DxR13DvqL8yoq3iv4wJXeXR6kAmBs3hbyVE9M/Y0MJW
X-Gm-Gg: AZFdTZfbkwIPm5v8+/ZApRvR8f6GPHPjwqXCSe9N3vOZk3Civ3xBxr9wvGP2tSjBHlB
	odpi+NKc6xiod0BcC1unhQrVe9LQkimjp59o/ok3AlapDnaQCM87n2sh1xI8fo+3YX7ZwRVNEl9
	OJM7nW73wXNktovUDa2an5s0imIehqSIYV07poh34tlM6+28VBtt9Trcb28bMeahdkC9RFyQ3GK
	Jn23g0YXQNotoziF11dRwWl8gWkSTI/zyeeSeR4n7urUY/szqkp+Pn91pEUQ15XIwEz2Vux5Y21
	C/yO+KC+Czui6lphhz4x1FHU5cEmGmAGZ8TZ0eNn7PGXGT4hiN+/jIkjMC8pmLBGDhkt3c/vb3G
	O5zDiNAGJ3fEfyonBMXYOzWAmBV48X55+nqwQAqPDWymJkMnHHGiM2LhDGw20rsSN3JIeKM3+aC
	nR2T+p0KA+xUFiOi8wIfLp7wlx+O7ooj7tqmrS4rP9g5NwR7IXx5M+HLXhNjuAUGM/T0y/w3pVs
	XO0495iss+x1RuBsmXaPoW8Nl5Zam8xSAmvOlC77OKoVTXlh/T9gZh9y6NHPdhR6jXj6iJ3yeN8
	lkQdrLxQ7DEdat8hbvdkp3rWiQAJdTZ8L3upEedos2c8bVw0wydlvoS/gjeTklIcEKtqHeuTgP3
	v1raVag8G+G0HUVjp2kIddnI44zJBYO2s2g==
X-Received: by 2002:a17:903:2307:b0:2f1:9012:79fb with SMTP id d9443c01a7336-2f190127b52mr14859775ad.7.1796261080588;
        Wed, 02 Dec 2026 17:24:40 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f18c0cc955sm9152925ad.29.2026.12.02.17.24.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:24:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:24:39 +0000
Message-Id: <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Queue-Id: 1351A4000B
X-Stat-Signature: zanx5zaok9d3s7f5yaowniceu5tj89f1
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796261081-573992
X-HE-Meta: U2FsdGVkX19keQ+SjCdHNZw8ZvYsgS5fV5YeQZCZ7+gjn0Gji7U03J4XMZedRaF9TV2h0ovE3upDezbPQwPLWfFHY17m6MmouBiqN/gi1KIV7l3l6T1yjRNZsnSK6sTPCRhcGcgToXeERrK/Wv8ulhFFAD7QeeISEsVmMPNUSd1ICJagJJ6ZSsJuGm62r8lsbk1oB8AMts2za242dKUjZeMyhEZNb3PfHSMbApTiAl6FnbDTbXs8u6FuEw0580qbCrCu6bGf/nfYLmbB7SsYyN76lBoe51bhut6fFIBWIlaOFpAF0fGE0tz8dpROCYY2+xfs2YUDqdk5rGvDwhGHzaT5iUZUH/0NK10VSy+xqoLzQQrnd3gxlsomLJZL6wP/C8U1hHip8+ap/bryMlx5Nl+W7MH2NuNsEpCfbc1GxYbHy+MgC7XtnEC1RIg6FfMcJGoKzIkVV9n43SO8yhLJSIgFiZhN6jJeqYwHW7mBhPWhajUt3g8homcQvI+InXxYeYyFxRWSq1pkLoBoC5BJZlTPfLPKdD33A/Bo4sTqyOCb5QEt0rswuS90RxprNpGQh3PxeE+Jq7G8iOXg/hFfA55htqmyRawAXe/Pq2vKpZo/9a7Ghn96afFcLe+heodhtMRXO2eZRXtvasWYxpSaHUrMbT7X1h5/PMy8PeHyc3Un+urNThMGKTmEHxBBiHa+RcZmNzlWtKtxpOES3qC4pxDUaUojusIGWkP6IzpTsn+4Aas1awHpk2kxsG1BOFzDzfOE4P3l/lvX5sDQMhv1KZdWq2zzJiZgYSDGR0XVOymW/KMcmiI2BImriCJulzOsoHuP4GitOVSJpKGd2nMk3/rpw/Lq/l9wxa1JQ8405rQZH9k/zqA3DLYhhGRB0gIkMhPHqFoAaUJ4YDa4mxgI3vfdjyYfIfkswXUavSEbbaAWpIVgxk1KscUaO1TZEd4x/YVZHuAweReAmcLrU0N
 z4F54vBO
 hDgz0fbGvbsWDLb8EpdJdO6QnOoYkG6NgeEsDuwsFjYee0vSw7r40zpm1xcfXeCtHnMXLTvtZt5fhlD+wyfWtW0rQ678MGFDTqYp1BjzHG5xH9F+jn5L29U1qP0k8YWI4P0kqzpRvijxzGv6IpXk64+SGIm/Fxeoo67IMIqZPnh8KoM1uW/rE42BjAlarlLe/Nnd/mLlhLOYf2zLPB0qj0y5I8Qgby5+jqUmWktAZv/WxQKLFem89watSb/1SqoNS2mYp+WYVuVVAuEiO+UxdgP+tdy5P21EZi9V4CNHHYr6GItnbZ0v6qwR1heHCkdv0+9HmPcNIPZtKx75u/mlcGthMBOjiU50vH+iZ+L0X+COta5F1/T+lB4WKjbeyEzH2L1eCe/P/WEtQ+VwVJx8HymYcx2Wp/wmy9h93rj+NolRugnfIQjuT6AhIFIxzbspDPjf8Kh7+i6k+kKmcfdyergz7FQbQl4SdJCl5x8gW95Rz1v/3QPQpb0KQbtqqd+PyEGN8jozah9mJZY0VEbJQhekwue7FzOBsYivWMUShagDMAMj+VgzdaMj4ilcPBLFMEXG2h9gaBb+uoI+ScJJhF1rGAl3ADgHkhM05nRUeGBxEpFElUrwlMVknzh5FCNvuXdMb7iOH+QevsXxTdWP6tie4kBQ+R0v3XrGBQ5m6Y/ZQX+yTsy+wPd9l1XaNeFpmDKKjfnWonq2nK5twZHc4mucFX5gzGqPQVRnPG3FAANdTtEm10DYSBcg+iOnmL6n9HeMwOlwhHlxd+SXkqBsSN9fzObzJaoueF9bokRJJoTI1nVIk3V1Y0tWKONmTE5PZKkXF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
> - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.

In v3 we agreed on a production ready policy that users can enable
without clang and kernel sources. Roman agreed in for v4:
https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
but this v4 still doesn't have it.

On bpf infra side we added support for struct-ops in lskel.
So there are no blockers to have builtin bpf_oom policy in vmlinux binary
that just works out of the box.
The user should be able to load a different one, of course. Ideally signed bpf.

pw-bot: cr

